/* ---------------------------------------------------------------------------
 * Board side of the research control panel (see control.h):
 *   - backend: AXI-Lite registers of the modem cores, timer, bridge counters
 *   - serial console: the same text commands as UDP/HTTP (fallback path)
 *   - UDP 9003: one text command per datagram, reply = command output
 *   - HTTP 80: web page + JSON API (lwIP raw TCP)
 * ------------------------------------------------------------------------- */
#include <string.h>
#include "xil_io.h"
#include "xil_printf.h"
#include "xiltimer.h"
#include "xuartps_hw.h"
#include "bspconfig.h"
#include "lwip/udp.h"
#include "lwip/tcp.h"
#include "control.h"
#include "control_hw.h"
#include "modem_regmap.h"      /* register offsets, generated from the HLS drivers */
#include "udp_dma_bridge.h"
#include "board_io.h"

static ctl_t g_ctl;
static ctl_log_entry_t g_log[CTL_LOG_LEN];   /* 2 MB in DDR (.bss) */

/* ------------------------------------------------------------ backend */
static UINTPTR reg_addr(int reg)
{
    return (UINTPTR)((MODEM_REG_CORE[reg] ? MODEM_DEMOD_BASE : MODEM_MOD_BASE) + MODEM_REG_OFF[reg]);
}
static void hw_write(void *u, int reg, uint32_t v)
{
    (void)u;
    if (reg >= 0 && reg < R_COUNT && MODEM_REG_WRITABLE[reg]) Xil_Out32(reg_addr(reg), v);
}
static uint32_t hw_read(void *u, int reg)
{
    (void)u;
    if (reg < 0 || reg >= R_COUNT) return 0;
    return Xil_In32(reg_addr(reg));
}
static uint64_t hw_now_us(void *u)
{
    XTime t;
    (void)u;
    XTime_GetTime(&t);
    return (uint64_t)t / (COUNTS_PER_SECOND / 1000000u);
}
/* ---- DMA watchdog: a channel found halted without an error flag is restarted
 * (run bit set, tail descriptor rewritten so the engine fetches again).       */
#define DMA_BASE 0xA0020000u
static uint32_t dma_kicks[2];
static void dma_kick_channel(int ch, int verbose)
{
    UINTPTR b = DMA_BASE + (ch ? 0x30u : 0x00u);
    uint32_t sr = Xil_In32(b + 4);
    if (!(sr & 1u) || (sr & 0x770u)) return;          /* running, or a real error */
    Xil_Out32(b, Xil_In32(b) | 1u);
    if (Xil_In32(b + 0x10) || Xil_In32(b + 0x14))
        Xil_Out32(b + 0x10, Xil_In32(b + 0x10));      /* rewrite TAILDESC: resume */
    dma_kicks[ch]++;
    if (verbose || dma_kicks[ch] <= 3)
        xil_printf("[dma] %s halted (SR %08x): restarted, now CR %08x SR %08x\r\n",
                   ch ? "S2MM" : "MM2S", sr, Xil_In32(b), Xil_In32(b + 4));
}
void control_hw_dma_report(void)
{
    int ch;
    for (ch = 0; ch < 2; ch++) {
        UINTPTR b = DMA_BASE + (ch ? 0x30u : 0x00u);
        xil_printf("[dma] %s CR %08x SR %08x CUR %08x TAIL %08x kicks %u\r\n", ch ? "S2MM" : "MM2S",
                   Xil_In32(b), Xil_In32(b + 4), Xil_In32(b + 8), Xil_In32(b + 0x10), dma_kicks[ch]);
    }
}

static int hw_peek(void *u, uint32_t addr, uint32_t *v)
{
    (void)u;
    if (addr & 3u) return 0;
    if ((addr >= 0xA0000000u && addr < 0xA0030000u) ||       /* GPIO 0/1, AXI DMA */
        (addr >= 0x00100000u && addr < 0x01000000u) ||       /* firmware RAM: BDs, buffers */
        (addr >= MODEM_MOD_BASE && addr < MODEM_MOD_BASE + 0x80u) ||
        (addr >= MODEM_DEMOD_BASE && addr < MODEM_DEMOD_BASE + 0x110u)) {
        *v = Xil_In32((UINTPTR)addr);
        return 1;
    }
    return 0;
}

static int hw_poke(void *u, uint32_t addr, uint32_t v)
{
    (void)u;
    if (addr & 3u) return 0;
    if (addr >= 0xA0020000u && addr < 0xA0020060u) { Xil_Out32((UINTPTR)addr, v); return 1; }
    return 0;
}

static void hw_bridge(void *u, uint32_t out[5])
{
    (void)u;
    out[0] = bridge_counters.tx_frames;  out[1] = bridge_counters.tx_dropped;
    out[2] = bridge_counters.rx_frames;  out[3] = bridge_counters.rx_dropped;
    out[4] = bridge_counters.rx_crc_errors;
}

/* ------------------------------------------------------------ output buffers */
static char cmd_out[16384];

/* ------------------------------------------------------------ serial console */
static char cli_line[128];
static int  cli_len = 0;

static void cli_poll(void)
{
    while (XUartPs_IsReceiveData(STDIN_BASEADDRESS)) {
        char ch = (char)XUartPs_ReadReg(STDIN_BASEADDRESS, XUARTPS_FIFO_OFFSET);
        if (ch == '\r' || ch == '\n') {
            ctl_out_t o = {cmd_out, 0, sizeof cmd_out};
            xil_printf("\r\n");
            cli_line[cli_len] = 0;
            if (cli_len) ctl_exec(&g_ctl, cli_line, &o);
            cmd_out[o.len < sizeof cmd_out ? o.len : sizeof cmd_out - 1] = 0;
            if (o.len) xil_printf("%s", cmd_out);
            xil_printf("modem> ");
            cli_len = 0;
        } else if ((ch == 8 || ch == 127) && cli_len > 0) {
            cli_len--; xil_printf("\b \b");
        } else if (ch >= 32 && ch < 127 && cli_len < (int)sizeof cli_line - 1) {
            cli_line[cli_len++] = ch; xil_printf("%c", ch);
        }
    }
}

/* ------------------------------------------------------------ UDP 9003 */
static void udp_cmd_recv(void *arg, struct udp_pcb *pcb, struct pbuf *p, const ip_addr_t *addr, u16_t port)
{
    char line[128];
    u16_t n;
    ctl_out_t o = {cmd_out, 0, sizeof cmd_out};
    struct pbuf *q;
    (void)arg;
    if (!p) return;
    n = pbuf_copy_partial(p, line, sizeof line - 1, 0);
    line[n] = 0;
    pbuf_free(p);
    ctl_exec(&g_ctl, line, &o);
    if (o.len > 1400) o.len = 1400;        /* one datagram */
    q = pbuf_alloc(PBUF_TRANSPORT, (u16_t)o.len, PBUF_RAM);
    if (!q) return;
    memcpy(q->payload, o.buf, o.len);
    udp_sendto(pcb, q, addr, port);
    pbuf_free(q);
}

/* ------------------------------------------------------------ HTTP 80 */
#define HTTP_CONNS 4
typedef struct {
    int      used;
    char     req[1024];
    int      req_len;
    char     out[16384];                   /* response being sent */
    size_t   out_len, out_off;
    int      stream;                       /* CSV log: refill from ctl_log_csv_chunk */
    uint32_t csv_pos;
    int      done;                         /* nothing more to produce */
} http_conn_t;
static http_conn_t conns[HTTP_CONNS];

static void http_free(http_conn_t *c) { if (c) c->used = 0; }

static void http_close(struct tcp_pcb *pcb, http_conn_t *c)
{
    tcp_arg(pcb, NULL); tcp_recv(pcb, NULL); tcp_sent(pcb, NULL); tcp_err(pcb, NULL);
    http_free(c);
    if (tcp_close(pcb) != ERR_OK) tcp_abort(pcb);
}

/* Send as much as the TCP buffer takes; refill the CSV stream; close when done. */
static void http_pump(struct tcp_pcb *pcb, http_conn_t *c)
{
    for (;;) {
        if (c->out_off == c->out_len) {
            if (c->stream && !c->done) {
                c->out_len = ctl_log_csv_chunk(&g_ctl, &c->csv_pos, c->out, sizeof c->out);
                c->out_off = 0;
                if (c->out_len == 0) c->done = 1;
            } else {
                c->done = 1;
            }
            if (c->done) { tcp_output(pcb); http_close(pcb, c); return; }
        }
        {
            u16_t room = tcp_sndbuf(pcb);
            size_t n = c->out_len - c->out_off;
            if (room == 0) break;
            if (n > room) n = room;
            if (tcp_write(pcb, c->out + c->out_off, (u16_t)n, TCP_WRITE_FLAG_COPY) != ERR_OK) break;
            c->out_off += n;
        }
    }
    tcp_output(pcb);
}

static void http_respond(struct tcp_pcb *pcb, http_conn_t *c)
{
    char method[8] = {0}, path[256] = {0};
    static char body[12288];
    ctl_out_t o = {body, 0, sizeof body};
    const char *ctype = "text/plain";
    int stream = 0, code, hl;
    int i = 0, k = 0;
    while (c->req[i] && c->req[i] != ' ' && k < 7) method[k++] = c->req[i++];
    while (c->req[i] == ' ') i++;
    k = 0;
    while (c->req[i] && c->req[i] != ' ' && c->req[i] != '\r' && k < 255) path[k++] = c->req[i++];
    code = strcmp(method, "GET") ? 405 : ctl_http(&g_ctl, path, &o, &ctype, &stream);
    if (stream) {
        hl = snprintf(c->out, sizeof c->out,
                      "HTTP/1.0 200 OK\r\nContent-Type: %s\r\nContent-Disposition: attachment; "
                      "filename=\"rx_power_board%d.csv\"\r\nConnection: close\r\n\r\n", ctype, (int)board_id());
        c->stream = 1; c->csv_pos = 0;
    } else {
        hl = snprintf(c->out, sizeof c->out,
                      "HTTP/1.0 %d %s\r\nContent-Type: %s\r\nContent-Length: %u\r\nCache-Control: no-store\r\n"
                      "Connection: close\r\n\r\n", code,
                      code == 200 ? "OK" : code == 404 ? "Not Found" : "Bad Request", ctype, (unsigned)o.len);
        if ((size_t)hl + o.len > sizeof c->out) o.len = sizeof c->out - (size_t)hl;
        memcpy(c->out + hl, o.buf, o.len);
        hl += (int)o.len;
    }
    c->out_len = (size_t)hl; c->out_off = 0;
    http_pump(pcb, c);
}

static err_t http_sent(void *arg, struct tcp_pcb *pcb, u16_t len)
{
    (void)len;
    if (arg) http_pump(pcb, (http_conn_t *)arg);
    return ERR_OK;
}

static void http_err(void *arg, err_t err) { (void)err; http_free((http_conn_t *)arg); }

static err_t http_recv(void *arg, struct tcp_pcb *pcb, struct pbuf *p, err_t err)
{
    http_conn_t *c = (http_conn_t *)arg;
    if (!p || err != ERR_OK) { if (p) pbuf_free(p); http_close(pcb, c); return ERR_OK; }
    {
        int ready = 0;
        if (c && c->out_len == 0) {
            u16_t n = pbuf_copy_partial(p, c->req + c->req_len, (u16_t)(sizeof c->req - 1 - c->req_len), 0);
            c->req_len += n; c->req[c->req_len] = 0;
            ready = strstr(c->req, "\r\n\r\n") || c->req_len >= (int)sizeof c->req - 1;
        }
        /* acknowledge first: lwIP resets (RST) a connection closed with unacknowledged rx data */
        tcp_recved(pcb, p->tot_len);
        pbuf_free(p);
        if (ready) http_respond(pcb, c);     /* may close pcb: do not touch it afterwards */
    }
    return ERR_OK;
}

static err_t http_accept(void *arg, struct tcp_pcb *pcb, err_t err)
{
    int i;
    (void)arg; (void)err;
    for (i = 0; i < HTTP_CONNS; i++) if (!conns[i].used) break;
    if (i == HTTP_CONNS) { tcp_abort(pcb); return ERR_ABRT; }
    memset(&conns[i], 0, sizeof conns[i]);
    conns[i].used = 1;
    tcp_arg(pcb, &conns[i]);
    tcp_recv(pcb, http_recv);
    tcp_sent(pcb, http_sent);
    tcp_err(pcb, http_err);
    return ERR_OK;
}

/* ------------------------------------------------------------ public */
int control_hw_init(void)
{
    control_hw_dma_report();
    control_hw_dma_report();

    ctl_backend_t be;
    struct udp_pcb *u;
    struct tcp_pcb *t;
    be.reg_write = hw_write; be.reg_read = hw_read; be.now_us = hw_now_us;
    be.bridge_counters = hw_bridge; be.peek = hw_peek; be.poke = hw_poke; be.user = NULL;
    be.board_id = (int)board_id(); be.platform = "board";
    ctl_init(&g_ctl, &be, g_log);

    u = udp_new();
    if (!u || udp_bind(u, IP_ANY_TYPE, CONTROL_UDP_PORT) != ERR_OK) {
        xil_printf("[control] cannot bind UDP %d\r\n", CONTROL_UDP_PORT); return -1;
    }
    udp_recv(u, udp_cmd_recv, NULL);

    t = tcp_new_ip_type(IPADDR_TYPE_ANY);
    if (!t || tcp_bind(t, IP_ANY_TYPE, CONTROL_HTTP_PORT) != ERR_OK) {
        xil_printf("[control] cannot bind TCP %d\r\n", CONTROL_HTTP_PORT); return -1;
    }
    t = tcp_listen(t);
    tcp_accept(t, http_accept);

    xil_printf("[control] web page http://<board IP>/  commands: UDP %d or this console (type help)\r\nmodem> ",
               CONTROL_UDP_PORT);
    return 0;
}

void control_hw_poll(void)
{
    {   static XTime last; XTime now; XTime_GetTime(&now);
        if (0 && now - last > COUNTS_PER_SECOND / 4) { last = now; dma_kick_channel(0, 0); dma_kick_channel(1, 0); } }

    ctl_poll(&g_ctl);
    cli_poll();
}
