/* Research control panel core. See control.h. */
#include "control.h"
#include "modem_defaults.h"
#include "page_html.h"
#include <stdarg.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

/* ------------------------------------------------------------ settings */
typedef struct {
    const char *name;
    int  reg1, reg2;               /* registers written (-1 = none / firmware only) */
    int32_t def, min, max, step;
    const char *group, *help;
} setting_t;

#define FW (-1)
static const setting_t S[] = {
    {"osr",        R_MOD_OSR,       R_DEM_OSR,    MODEM_OSR_DEFAULT, MODEM_OSR_MIN, MODEM_OSR_MAX, 4,
     "link", "samples per half-bit; bit rate = 153.6 MHz / (2 osr). Same value on both boards."},
    {"tx_amp",     R_MOD_TX_AMP,    FW,           MODEM_TX_AMP_DEFAULT, 0, MODEM_TX_AMP_MAX, 1,
     "link", "transmit carrier amplitude, DAC counts (sets the laser modulation depth)"},
    {"whiten",     R_MOD_WHITEN,    R_DEM_WHITEN, MODEM_WHITEN_DEFAULT, 0, 255, 1,
     "link", "payload XOR mask against long runs (0 = off). Same value on both boards."},
    {"test_tx",    R_MOD_TEST_MODE, FW,           0, 0, 1, 1,
     "test", "1 = transmit numbered PRBS-15 test frames instead of network data"},
    {"test_rx",    R_DEM_TEST_MODE, FW,           0, 0, 1, 1,
     "test", "1 = check received test frames (bit errors, lost frames) instead of forwarding"},
    {"test_len",   R_MOD_TEST_LEN,  FW,           MODEM_TEST_LEN_DEFAULT, MODEM_TEST_LEN_MIN, 1460, 1,
     "test", "test frame length, bytes"},
    {"test_gap",   R_MOD_TEST_GAP,  FW,           MODEM_TEST_GAP_DEFAULT, 0, 100000000, 1,
     "test", "idle clocks between test frames (153.6 per microsecond)"},
    {"squelch",    R_DEM_SQUELCH,   FW,           MODEM_SQUELCH_DEFAULT, 0, 65535, 1,
     "receiver", "minimum detection threshold, ADC counts (keeps noise from making frames)"},
    {"peak_shift", R_DEM_PEAK_SHIFT, FW,          MODEM_PEAK_SHIFT_DEFAULT, 1, 15, 1,
     "receiver", "threshold tracking: peak decays by peak/2^n per sample (larger = slower)"},
    {"lf_hunt",    R_DEM_LF_HUNT,   FW,           MODEM_LF_HUNT_DEFAULT, 1, 7, 1,
     "receiver", "timing loop: agreeing edges per step while searching for a frame"},
    {"lf_frame",   R_DEM_LF_FRAME,  FW,           MODEM_LF_FRAME_DEFAULT, 1, 7, 1,
     "receiver", "timing loop: agreeing edges per step inside a frame"},
    {"mid_run",    R_DEM_MID_RUN,   FW,           MODEM_MID_RUN_DEFAULT, 0, 7, 1,
     "receiver", "timing hang-up guard: mid-bit edges in a row before re-aligning (0 = off)"},
    {"sync_tol",   R_DEM_SYNC_TOL,  FW,           MODEM_SYNC_TOL_DEFAULT, 0, 7, 1,
     "receiver", "sync word: maximum wrong half-bits accepted"},
    {"env_shift",  R_DEM_ENV_SHIFT, FW,           MODEM_ENV_SHIFT_DEFAULT, 6, 15, 1,
     "receiver", "power telemetry window = 2^n samples (14 = 107 us)"},
    {"log_hz",     FW,              FW,           1000, 1, 10000, 1,
     "log", "power log sample rate, Hz"},
};
#define NS ((int)(sizeof S / sizeof S[0]))
enum { I_LOG_HZ = NS - 1 };

/* ------------------------------------------------------------ counters */
typedef struct { const char *name; int reg; int bridge; const char *help; } counter_t;
static const counter_t C[] = {
    {"tx_frames",    R_MOD_TX_FRAMES,   -1, "frames sent on air"},
    {"sync_hits",    R_DEM_SYNC_HITS,   -1, "frame starts found"},
    {"frames_out",   R_DEM_FRAMES_OUT,  -1, "frames received"},
    {"hdr_rejects",  R_DEM_HDR_REJECTS, -1, "frames dropped: corrupt header"},
    {"violations",   R_DEM_VIOL_COUNT,  -1, "Manchester code violations in payloads"},
    {"test_frames",  R_DEM_TEST_FRAMES, -1, "test frames checked"},
    {"test_lost",    R_DEM_TEST_LOST,   -1, "test frames missing"},
    {"test_bits",    R_DEM_TEST_BITS,   -1, "test bits compared"},
    {"test_errors",  R_DEM_TEST_ERRS,   -1, "test bits wrong"},
    {"udp_in",       -1, 0, "UDP packets from the PC sent to the link"},
    {"udp_in_drop",  -1, 1, "UDP packets dropped (too big / link busy)"},
    {"udp_out",      -1, 2, "frames delivered to the PC"},
    {"udp_out_drop", -1, 3, "frames not delivered (no PC / queue full)"},
    {"crc_errors",   -1, 4, "received frames with a bad CRC"},
};
#define NC ((int)(sizeof C / sizeof C[0]))

/* 64-bit totals of the 32-bit hardware counters (they wrap in minutes at
 * high rates), kept per context. */
static struct { const ctl_t *owner; uint32_t last[NC]; uint64_t total[NC]; } acc[4];

static int acc_slot(const ctl_t *c)
{
    int i;
    for (i = 0; i < 4; i++) if (acc[i].owner == c) return i;
    for (i = 0; i < 4; i++) if (!acc[i].owner) { acc[i].owner = c; return i; }
    return 0;
}

static uint32_t raw_counter(ctl_t *c, int k)
{
    if (C[k].reg >= 0) return c->be.reg_read(c->be.user, C[k].reg);
    {
        uint32_t b[5] = {0, 0, 0, 0, 0};
        if (c->be.bridge_counters) c->be.bridge_counters(c->be.user, b);
        return b[C[k].bridge];
    }
}

static void update_counters(ctl_t *c)
{
    int s = acc_slot(c), k;
    for (k = 0; k < NC; k++) {
        uint32_t v = raw_counter(c, k);
        acc[s].total[k] += (uint32_t)(v - acc[s].last[k]);
        acc[s].last[k] = v;
    }
}

static uint64_t counter(ctl_t *c, int k) { return acc[acc_slot(c)].total[k]; }

static void reset_counters(ctl_t *c)
{
    int s = acc_slot(c), k;
    update_counters(c);
    for (k = 0; k < NC; k++) acc[s].total[k] = 0;
}

/* ------------------------------------------------------------ output */
void ctl_printf(ctl_out_t *o, const char *fmt, ...)
{
    va_list ap;
    int n;
    if (o->len >= o->cap) return;
    va_start(ap, fmt);
    n = vsnprintf(o->buf + o->len, o->cap - o->len, fmt, ap);
    va_end(ap);
    if (n < 0) return;
    o->len += ((size_t)n < o->cap - o->len) ? (size_t)n : o->cap - o->len - 1;
}

/* uint64 -> decimal without relying on %llu support */
static const char *u64s(uint64_t v, char *b)
{
    char t[24]; int n = 0, i = 0;
    do { t[n++] = (char)('0' + v % 10); v /= 10; } while (v);
    while (n) b[i++] = t[--n];
    b[i] = 0;
    return b;
}

/* ------------------------------------------------------------ settings */
static int find_setting(const char *name)
{
    int i;
    for (i = 0; i < NS; i++) if (!strcmp(S[i].name, name)) return i;
    return -1;
}

static void write_setting(ctl_t *c, int i)
{
    if (S[i].reg1 >= 0) c->be.reg_write(c->be.user, S[i].reg1, (uint32_t)c->val[i]);
    if (S[i].reg2 >= 0) c->be.reg_write(c->be.user, S[i].reg2, (uint32_t)c->val[i]);
}

/* Returns NULL on success, else an error message. */
static const char *set_value(ctl_t *c, const char *name, const char *text)
{
    int i = find_setting(name);
    char *end;
    long v;
    if (i < 0) return "unknown setting";
    v = strtol(text, &end, 0);
    if (end == text || *end) return "not a number";
    if (v < S[i].min || v > S[i].max) return "out of range";
    if (S[i].step > 1 && (v % S[i].step)) return "must be a multiple of 4";
    c->val[i] = (int32_t)v;
    write_setting(c, i);
    if (i == I_LOG_HZ) c->log_next_us = 0;
    return NULL;
}

void ctl_apply_all(ctl_t *c)
{
    int i;
    for (i = 0; i < NS; i++) write_setting(c, i);
}

static void set_defaults(ctl_t *c)
{
    int i;
    for (i = 0; i < NS; i++) c->val[i] = S[i].def;
    ctl_apply_all(c);
}

void ctl_init(ctl_t *c, const ctl_backend_t *be, ctl_log_entry_t *log_storage)
{
    memset(c, 0, sizeof *c);
    c->be = *be;
    c->log = log_storage;
    set_defaults(c);
    update_counters(c);
    reset_counters(c);
}

/* ------------------------------------------------------------ power log */
static uint32_t rx_power(ctl_t *c)
{
    uint32_t sum = c->be.reg_read(c->be.user, R_DEM_ENV_ON_SUM);
    uint32_t cnt = c->be.reg_read(c->be.user, R_DEM_ENV_ON_CNT);
    return cnt ? sum / cnt : 0;
}

void ctl_poll(ctl_t *c)
{
    uint64_t now = c->be.now_us(c->be.user);
    static uint64_t last_cnt_us[4];
    int s = acc_slot(c);
    /* counters: often enough that no 32-bit counter wraps twice (>= 10 Hz) */
    if (now - last_cnt_us[s] >= 100000) { update_counters(c); last_cnt_us[s] = now; }

    if (!c->log_running || !c->log) return;
    if (c->log_next_us == 0) c->log_next_us = now;
    if (now < c->log_next_us) return;
    {
        ctl_log_entry_t e;
        uint32_t p = rx_power(c), pk = c->be.reg_read(c->be.user, R_DEM_ENV_PEAK);
        uint32_t period = 1000000u / (uint32_t)c->val[I_LOG_HZ];
        e.t_ms  = (uint32_t)((now - c->log_t0_us) / 1000u);
        e.power = (uint16_t)(p > 65535 ? 65535 : p);
        e.peak  = (uint16_t)(pk > 65535 ? 65535 : pk);
        c->log[c->log_head] = e;
        c->log_head = (c->log_head + 1) % CTL_LOG_LEN;
        if (c->log_n < CTL_LOG_LEN) c->log_n++;
        c->log_next_us += period;
        if (c->log_next_us < now) c->log_next_us = now + period;   /* fell behind: skip */
    }
}

size_t ctl_log_csv_chunk(ctl_t *c, uint32_t *pos, char *buf, size_t max)
{
    /* *pos: 0 = header not sent yet, k >= 1 = next entry is k-1 (oldest first) */
    size_t n = 0;
    uint32_t first = (c->log_n < CTL_LOG_LEN) ? 0 : c->log_head;
    if (*pos == 0) { n += (size_t)snprintf(buf, max, "t_ms,rx_power,rx_peak\n"); *pos = 1; }
    while (*pos - 1 < c->log_n && n + 40 < max) {
        const ctl_log_entry_t *e = &c->log[(first + *pos - 1) % CTL_LOG_LEN];
        n += (size_t)snprintf(buf + n, max - n, "%u,%u,%u\n",
                              (unsigned)e->t_ms, (unsigned)e->power, (unsigned)e->peak);
        (*pos)++;
    }
    return n;   /* 0 = done */
}

/* ------------------------------------------------------------ status */
static uint32_t bit_rate_kbps(ctl_t *c) { return 153600u / (2u * (uint32_t)c->val[0]); }

void ctl_json_status(ctl_t *c, ctl_out_t *o)
{
    int i;
    char b[24];
    update_counters(c);
    ctl_printf(o, "{\"board\":%d,\"platform\":\"%s\",\"bit_rate_kbps\":%u,",
               c->be.board_id, c->be.platform ? c->be.platform : "board", (unsigned)bit_rate_kbps(c));
    ctl_printf(o, "\"rx_power\":%u,\"rx_peak\":%u,", (unsigned)rx_power(c),
               (unsigned)c->be.reg_read(c->be.user, R_DEM_ENV_PEAK));
    ctl_printf(o, "\"settings\":{");
    for (i = 0; i < NS; i++) ctl_printf(o, "%s\"%s\":%d", i ? "," : "", S[i].name, (int)c->val[i]);
    ctl_printf(o, "},\"counters\":{");
    for (i = 0; i < NC; i++) ctl_printf(o, "%s\"%s\":%s", i ? "," : "", C[i].name, u64s(counter(c, i), b));
    ctl_printf(o, "},\"log\":{\"running\":%d,\"n\":%u,\"hz\":%d}}", c->log_running,
               (unsigned)c->log_n, (int)c->val[I_LOG_HZ]);
}

static void json_meta(ctl_out_t *o)
{
    int i;
    ctl_printf(o, "{\"settings\":[");
    for (i = 0; i < NS; i++)
        ctl_printf(o, "%s{\"name\":\"%s\",\"def\":%d,\"min\":%d,\"max\":%d,\"step\":%d,\"group\":\"%s\",\"help\":\"%s\"}",
                   i ? "," : "", S[i].name, (int)S[i].def, (int)S[i].min, (int)S[i].max,
                   (int)S[i].step, S[i].group, S[i].help);
    ctl_printf(o, "],\"counters\":[");
    for (i = 0; i < NC; i++)
        ctl_printf(o, "%s{\"name\":\"%s\",\"help\":\"%s\"}", i ? "," : "", C[i].name, C[i].help);
    ctl_printf(o, "]}");
}

/* ------------------------------------------------------------ commands */
static void print_status(ctl_t *c, ctl_out_t *o)
{
    int i;
    char b[24];
    update_counters(c);
    ctl_printf(o, "board %d (%s)  bit rate %u kbit/s  rx power %u  peak %u\r\n",
               c->be.board_id, c->be.platform ? c->be.platform : "board",
               (unsigned)bit_rate_kbps(c), (unsigned)rx_power(c),
               (unsigned)c->be.reg_read(c->be.user, R_DEM_ENV_PEAK));
    for (i = 0; i < NC; i++) ctl_printf(o, "  %-13s %12s  %s\r\n", C[i].name, u64s(counter(c, i), b), C[i].help);
    ctl_printf(o, "  log: %s, %u samples at %d Hz\r\n", c->log_running ? "running" : "stopped",
               (unsigned)c->log_n, (int)c->val[I_LOG_HZ]);
}

static void print_ber(ctl_t *c, ctl_out_t *o)
{
    char b1[24], b2[24], b3[24], b4[24];
    update_counters(c);
    ctl_printf(o, "test frames %s  lost %s  bits %s  errors %s\r\n",
               u64s(counter(c, 5), b1), u64s(counter(c, 6), b2),
               u64s(counter(c, 7), b3), u64s(counter(c, 8), b4));
}

static const char *HELP =
    "commands:\r\n"
    "  status                 counters and received power\r\n"
    "  get [name]             one setting, or all with ranges\r\n"
    "  set <name> <value>     change a setting (takes effect at once)\r\n"
    "  defaults               all settings back to defaults\r\n"
    "  reset                  zero the counters\r\n"
    "  test start | stop      bit-error test (sets test_tx and test_rx, zeroes counters)\r\n"
    "  ber                    bit-error test results\r\n"
    "  log start | stop | clear   received-power log (download: http://<board>/api/log.csv)\r\n"
    "  json                   status as JSON\r\n"
    "  peek <hex addr> [n]    read registers (DMA 0xA0020000, modem 0xA0030000 / 0xA0080000)\r\n";

void ctl_exec(ctl_t *c, const char *line, ctl_out_t *o)
{
    char w[4][32];
    int n = 0, i;
    const char *p = line;
    memset(w, 0, sizeof w);
    while (*p && n < 4) {                      /* split into up to 4 words */
        int k = 0;
        while (*p == ' ' || *p == '\t' || *p == '\r' || *p == '\n') p++;
        if (!*p) break;
        while (*p && *p != ' ' && *p != '\t' && *p != '\r' && *p != '\n' && k < 31) w[n][k++] = *p++;
        while (*p && *p != ' ' && *p != '\t' && *p != '\r' && *p != '\n') p++;
        n++;
    }
    if (n == 0) return;
    if (!strcmp(w[0], "help") || !strcmp(w[0], "?")) { ctl_printf(o, "%s", HELP); return; }
    if (!strcmp(w[0], "status")) { print_status(c, o); return; }
    if (!strcmp(w[0], "json"))   { ctl_json_status(c, o); ctl_printf(o, "\r\n"); return; }
    if (!strcmp(w[0], "ber"))    { print_ber(c, o); return; }
    if (!strcmp(w[0], "reset"))  { reset_counters(c); ctl_printf(o, "counters zeroed\r\n"); return; }
    if (!strcmp(w[0], "defaults")) { set_defaults(c); ctl_printf(o, "defaults applied\r\n"); return; }
    if (!strcmp(w[0], "get")) {
        for (i = 0; i < NS; i++)
            if (n < 2 || !strcmp(w[1], S[i].name))
                ctl_printf(o, "  %-10s %8d   [%d..%d, default %d]  %s\r\n", S[i].name, (int)c->val[i],
                           (int)S[i].min, (int)S[i].max, (int)S[i].def, S[i].help);
        if (n >= 2 && find_setting(w[1]) < 0) ctl_printf(o, "error: unknown setting %s\r\n", w[1]);
        return;
    }
    if (!strcmp(w[0], "set")) {
        const char *err;
        if (n < 3) { ctl_printf(o, "usage: set <name> <value>\r\n"); return; }
        err = set_value(c, w[1], w[2]);
        if (err) ctl_printf(o, "error: %s %s: %s\r\n", w[1], w[2], err);
        else     ctl_printf(o, "%s = %d\r\n", w[1], (int)c->val[find_setting(w[1])]);
        return;
    }
    if (!strcmp(w[0], "test")) {
        int on = (n >= 2 && !strcmp(w[1], "start"));
        if (n < 2 || (!on && strcmp(w[1], "stop"))) { ctl_printf(o, "usage: test start | stop\r\n"); return; }
        set_value(c, "test_tx", on ? "1" : "0");
        set_value(c, "test_rx", on ? "1" : "0");
        if (on) reset_counters(c);
        ctl_printf(o, "bit-error test %s\r\n", on ? "started (counters zeroed)" : "stopped");
        return;
    }
    if (!strcmp(w[0], "dma")) {
        uint32_t v[4]; int ch, k;
        if (!c->be.peek) { ctl_printf(o, "not available here\r\n"); return; }
        for (ch = 0; ch < 2; ch++) {
            for (k = 0; k < 4; k++) c->be.peek(c->be.user, 0xA0020000u + (ch ? 0x30u : 0u) + (k == 3 ? 0x10u : 4u * k), &v[k]);
            ctl_printf(o, "%s CR %08X SR %08X CUR %08X TAIL %08X  %s\r\n", ch ? "S2MM" : "MM2S",
                       (unsigned)v[0], (unsigned)v[1], (unsigned)v[2], (unsigned)v[3], (v[1] & 1u) ? "HALTED" : "running");
        }
        return;
    }
    if (!strcmp(w[0], "poke")) {
        uint32_t addr, v, r;
        if (n < 3) { ctl_printf(o, "usage: poke <hex addr> <hex value>   (DMA registers only)\r\n"); return; }
        if (!c->be.poke) { ctl_printf(o, "poke not available here\r\n"); return; }
        addr = (uint32_t)strtoul(w[1], NULL, 16); v = (uint32_t)strtoul(w[2], NULL, 16);
        if (!c->be.poke(c->be.user, addr, v)) { ctl_printf(o, "refused (DMA registers 0xA0020000-0xA002005C only)\r\n"); return; }
        c->be.peek(c->be.user, addr, &r);
        ctl_printf(o, "0x%08X <- 0x%08X, reads back 0x%08X\r\n", (unsigned)addr, (unsigned)v, (unsigned)r);
        return;
    }
    if (!strcmp(w[0], "peek")) {
        uint32_t addr, v; int k, cnt;
        if (n < 2) { ctl_printf(o, "usage: peek <hex address> [count]\r\n"); return; }
        if (!c->be.peek) { ctl_printf(o, "peek not available here\r\n"); return; }
        addr = (uint32_t)strtoul(w[1], NULL, 16);
        cnt = n >= 3 ? atoi(w[2]) : 1; if (cnt < 1) cnt = 1; if (cnt > 32) cnt = 32;
        for (k = 0; k < cnt; k++, addr += 4) {
            if (c->be.peek(c->be.user, addr, &v)) ctl_printf(o, "0x%08X: 0x%08X\r\n", (unsigned)addr, (unsigned)v);
            else { ctl_printf(o, "0x%08X: refused (outside DMA/GPIO/modem blocks)\r\n", (unsigned)addr); break; }
        }
        return;
    }
    if (!strcmp(w[0], "log")) {
        if (n >= 2 && !strcmp(w[1], "start")) {
            c->log_n = 0; c->log_head = 0; c->log_running = 1;
            c->log_t0_us = c->be.now_us(c->be.user); c->log_next_us = 0;
            ctl_printf(o, "log started at %d Hz\r\n", (int)c->val[I_LOG_HZ]);
        } else if (n >= 2 && !strcmp(w[1], "stop")) {
            c->log_running = 0; ctl_printf(o, "log stopped, %u samples\r\n", (unsigned)c->log_n);
        } else if (n >= 2 && !strcmp(w[1], "clear")) {
            c->log_n = 0; c->log_head = 0; ctl_printf(o, "log cleared\r\n");
        } else {
            ctl_printf(o, "usage: log start | stop | clear\r\n");
        }
        return;
    }
    ctl_printf(o, "unknown command '%s' (try help)\r\n", w[0]);
}

/* ------------------------------------------------------------ HTTP */
static int hexv(char ch)
{
    if (ch >= '0' && ch <= '9') return ch - '0';
    if (ch >= 'a' && ch <= 'f') return ch - 'a' + 10;
    if (ch >= 'A' && ch <= 'F') return ch - 'A' + 10;
    return -1;
}

static void url_decode(const char *in, char *out, size_t max)
{
    size_t n = 0;
    while (*in && *in != '&' && n + 1 < max) {
        if (*in == '%' && hexv(in[1]) >= 0 && hexv(in[2]) >= 0) {
            out[n++] = (char)(hexv(in[1]) * 16 + hexv(in[2])); in += 3;
        } else if (*in == '+') { out[n++] = ' '; in++; }
        else out[n++] = *in++;
    }
    out[n] = 0;
}

int ctl_http(ctl_t *c, const char *path, ctl_out_t *o, const char **ctype, int *stream)
{
    const char *q = strchr(path, '?');
    size_t plen = q ? (size_t)(q - path) : strlen(path);
    *stream = 0;
    *ctype = "application/json";
#define IS(p) (plen == strlen(p) && !strncmp(path, p, plen))
    if (IS("/") || IS("/index.html")) {
        *ctype = "text/html; charset=utf-8";
        ctl_printf(o, "%s", PAGE_HTML);
        return 200;
    }
    if (IS("/api/status")) { ctl_json_status(c, o); return 200; }
    if (IS("/api/meta"))   { json_meta(o); return 200; }
    if (IS("/api/set")) {
        /* /api/set?name=value[&name=value...] */
        const char *p = q ? q + 1 : "";
        while (*p) {
            char name[32], val[32];
            const char *eq = strchr(p, '='), *amp = strchr(p, '&');
            const char *err;
            size_t nl;
            if (!eq || (amp && amp < eq)) { ctl_printf(o, "{\"error\":\"expected name=value\"}"); return 400; }
            nl = (size_t)(eq - p); if (nl >= sizeof name) nl = sizeof name - 1;
            memcpy(name, p, nl); name[nl] = 0;
            url_decode(eq + 1, val, sizeof val);
            err = set_value(c, name, val);
            if (err) { ctl_printf(o, "{\"error\":\"%s: %s\"}", name, err); return 400; }
            p = amp ? amp + 1 : p + strlen(p);
        }
        ctl_json_status(c, o);
        return 200;
    }
    if (IS("/api/cmd")) {
        char line[96];
        const char *p = q ? strstr(q, "c=") : NULL;
        if (!p) { ctl_printf(o, "{\"error\":\"use /api/cmd?c=<command>\"}"); return 400; }
        url_decode(p + 2, line, sizeof line);
        *ctype = "text/plain; charset=utf-8";
        ctl_exec(c, line, o);
        return 200;
    }
    if (IS("/api/log.csv")) { *ctype = "text/csv"; *stream = 1; return 200; }
#undef IS
    *ctype = "text/plain";
    ctl_printf(o, "not found\n");
    return 404;
}
