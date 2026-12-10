// ============================================================================
//  virtual_link: both RFSoC 4x2 boards and the cables between them, on one PC.
//
//    PC app A --UDP--> [board A firmware] -> mod -> channel -> demod -> [board B firmware] --UDP--> PC app B
//    PC app B --UDP--> [board B firmware] -> mod -> channel -> demod -> [board A firmware] --UDP--> PC app A
//
//  The modem is the real HLS C++ (sw/modulator, sw/demodulator), bit-exact with
//  the IPs in the bitstream; each direction gets its own copy (own namespace,
//  since the HLS tops keep their state in statics). The channel is the
//  testbench model (baluns as high-pass filters, clock offset, gain, noise).
//  The "firmware" mirrors sw/app_component/src/udp_dma_bridge.c: payloads of
//  1..1456 bytes, CRC-32 appended (link_frame.h), 256-frame TX queue (drop when
//  full), RX frames CRC-checked and sent to the PC that last talked to the
//  board (or registered on the register port).
//
//  Ports (localhost by default; on hardware every board uses 9000/9001/9002):
//    board A: listens 9000, register 9002, delivers to <last sender IP>:9001
//    board B: listens 9010, register 9012, delivers to <last sender IP>:9011
//  The sim runs slower than real time; it prints its speed ("sim x0.25" =
//  one simulated second takes four wall seconds). Idle air time is skipped.
//
//  Build:  g++ -O2 -std=c++17 -pthread -I../hls_common -I<Vitis>/include \
//              virtual_link.cpp -o virtual_link        (add -lws2_32 on Windows)
//  Run:    ./virtual_link [--channel ideal|cable|weak|noisy|laser] [--snr dB]
//          laser: free-space optical link, lognormal turbulence
//                 [--nvar 0.5] [--tau 0.01] [--lognmean 1.0]
//                 [--fade-file h.f32 --fade-dt 1e-5]  (play back Jaime's logn_corr_samples)
//          --dilation D: wall seconds per link second of the senders, so
//                 idle wall time also moves the turbulence on
//                         [--port-a 9000] [--port-b 9010] [--bind 127.0.0.1]
//                         [--deliver-a 9001] [--deliver-b 9011] [--seconds N]
// ============================================================================
#include <atomic>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <deque>
#include <mutex>
#include <string>
#include <thread>
#include <csignal>
#include <vector>

#ifdef _WIN32
#include <winsock2.h>
#include <ws2tcpip.h>
typedef int socklen_t;
#define CLOSESOCK closesocket
#else
#ifdef __APPLE__
#include <pthread/qos.h>
#endif
#include <arpa/inet.h>
#include <netinet/in.h>
#include <poll.h>
#include <sys/socket.h>
#include <unistd.h>
#define CLOSESOCK close
#endif

// Every hls::stream below is created before the threads start and then used
// by one thread only, so the C-sim stream mutexes are not needed (2x faster).
#ifndef HLS_STREAM_THREAD_UNSAFE
#define HLS_STREAM_THREAD_UNSAFE
#endif
#include "manchester_hls.h"
#include "channel_model.h"
#include "../app_component/src/link_frame.h"
// Research control panel: the firmware's own control core (plain C, also valid C++)
#include "../app_component/src/control.c"

// Two independent modem instances (A->B and B->A).
namespace ab {
#include "../modulator/modulator.cpp"
#include "../demodulator/demodulator.cpp"
}
namespace ba {
#include "../modulator/modulator.cpp"
#include "../demodulator/demodulator.cpp"
}

static const int    TX_QUEUE_FRAMES = 256;     // NUM_TX_BDS in the firmware
static const double FS = 153.6e6;

static std::atomic<bool> g_stop{false};

// ---------------------------------------------------------------- one board
struct Board {
    char        name;
    int         sock = -1;          // BRIDGE_LISTEN_PORT
    int         reg_sock = -1;      // BRIDGE_REGISTER_PORT
    uint16_t    deliver_port = 9001;
    std::mutex  mu;
    std::deque<std::vector<uint8_t>> txq;     // sealed frames waiting for air
    sockaddr_in dest{};             // where demodulated frames go (firmware:
    bool        dest_known = false; //  192.168.1.(125 + id) until a PC talks)
    // counters (same names as bridge_counters_t)
    std::atomic<uint32_t> tx_frames{0}, tx_dropped{0}, rx_frames{0}, rx_dropped{0}, rx_crc_errors{0};
    // modem registers (AXI-Lite in hardware): this board's modulator and demodulator
    ModCtrl   mod_regs;
    DemodCtrl demod_regs;
    // control panel (firmware control.c), driven by this board's control thread
    ctl_t ctl;
    std::vector<ctl_log_entry_t> log_store = std::vector<ctl_log_entry_t>(CTL_LOG_LEN);
    int ctl_sock = -1, http_sock = -1;

    void learn(const sockaddr_in &from) {
        std::lock_guard<std::mutex> l(mu);
        if (!dest_known || dest.sin_addr.s_addr != from.sin_addr.s_addr) {
            dest = from;
            dest.sin_port = htons(deliver_port);
            dest_known = true;
            char ip[64];
            inet_ntop(AF_INET, &dest.sin_addr, ip, sizeof ip);
            printf("[board %c] RX frames now go to %s:%u\n", name, ip, deliver_port);
            fflush(stdout);
        }
    }
    // udp_receive_callback()
    void on_udp(const uint8_t *p, int len, const sockaddr_in &from) {
        learn(from);
        if (len <= 0 || len > LINK_MAX_UDP_PAYLOAD) { tx_dropped++; return; }
        std::vector<uint8_t> f(len + LINK_CRC_BYTES);
        memcpy(f.data(), p, len);
        link_frame_seal(f.data(), len);
        std::lock_guard<std::mutex> l(mu);
        if ((int)txq.size() >= TX_QUEUE_FRAMES) { tx_dropped++; return; }
        txq.push_back(std::move(f));
        tx_frames++;
    }
    bool pop_tx(std::vector<uint8_t> &f) {
        std::lock_guard<std::mutex> l(mu);
        if (txq.empty()) return false;
        f = std::move(txq.front());
        txq.pop_front();
        return true;
    }
    size_t queued() { std::lock_guard<std::mutex> l(mu); return txq.size(); }
    // process_dma_s2mm_queue()
    void on_demod_frame(const std::vector<uint8_t> &f) {
        int n = link_frame_check(f.data(), f.size());
        if (n < 0) { rx_crc_errors++; return; }
        sockaddr_in d;
        bool known;
        { std::lock_guard<std::mutex> l(mu); d = dest; known = dest_known; }
        if (!known) { rx_dropped++; return; }
        if (sendto(sock, (const char *)f.data(), n, 0, (const sockaddr *)&d, sizeof d) == n) rx_frames++;
        else rx_dropped++;
    }
};

static int udp_socket(const char *bind_ip, uint16_t port) {
    int s = (int)socket(AF_INET, SOCK_DGRAM, 0);
    if (s < 0) { perror("socket"); exit(1); }
    int big = 4 << 20;
    setsockopt(s, SOL_SOCKET, SO_RCVBUF, (const char *)&big, sizeof big);
    setsockopt(s, SOL_SOCKET, SO_SNDBUF, (const char *)&big, sizeof big);
    sockaddr_in a{};
    a.sin_family = AF_INET;
    a.sin_port = htons(port);
    inet_pton(AF_INET, bind_ip, &a.sin_addr);
    if (bind(s, (sockaddr *)&a, sizeof a) < 0) {
        fprintf(stderr, "bind %s:%u failed\n", bind_ip, port);
        exit(1);
    }
    return s;
}

static double g_dilation = 0;   // --dilation

// ------------------------------------------------- one direction of the air
// Two threads per direction: TX side (DMA feed + modulator + channel) and RX
// side (demodulator + firmware RX), joined by a lock-free sample ring, so the
// two halves run in parallel.
struct SampleRing {
    static const size_t N = 1 << 20;            // power of two
    std::vector<int16_t> buf = std::vector<int16_t>(N);
    std::atomic<size_t> head{0}, tail{0};       // head: producer, tail: consumer
    bool push(int16_t v) {
        size_t h = head.load(std::memory_order_relaxed);
        if (h - tail.load(std::memory_order_acquire) >= N) return false;
        buf[h & (N - 1)] = v;
        head.store(h + 1, std::memory_order_release);
        return true;
    }
};

struct Direction {
    const char *name;
    Board *tx, *rx;
    Channel ch;
    mod_fn_t mod;
    demod_fn_t demod;
    ModCtrl   *mctl;           // TX board's modulator registers
    DemodCtrl *dctl;           // RX board's demodulator registers
    hls::stream<byte_stream_t>   s_in, s_out;
    hls::stream<sample_stream_t> s_dac, s_adc;
    SampleRing ring;
    std::atomic<uint64_t> samples{0};
    std::atomic<uint64_t> busy_ns{0};      // wall time the TX side spent simulating
    std::atomic<uint32_t> frames_out{0};

    Direction(const char *n, Board *t, Board *r, const ChannelCfg &cfg, uint32_t seed,
              mod_fn_t m, demod_fn_t d)
        : name(n), tx(t), rx(r), ch(cfg, seed), mod(m), demod(d),
          mctl(&t->mod_regs), dctl(&r->demod_regs) {}

    static void fast_thread() {
#ifdef __APPLE__
        pthread_set_qos_class_self_np(QOS_CLASS_USER_INTERACTIVE, 0);   // performance cores
#endif
    }

    void run_tx() {
        fast_thread();
        std::vector<uint8_t> frame;
        uint64_t t = 0, busy_until = 0;
        // A frame occupies (12 + len) bytes * 8 bits * 2 halves * OSR samples.
        const uint64_t tail = 6000;   // channel + demod latency, mod turnaround
        while (!g_stop) {
            // DMA: hand the next queued frame to the modulator when it can take one
            if (s_in.empty() && tx->pop_tx(frame)) {
                for (size_t i = 0; i < frame.size(); i++) {
                    byte_stream_t b;
                    b.data = frame[i]; b.keep = -1; b.strb = -1;
                    b.last = (i + 1 == frame.size());
                    s_in.write(b);
                }
                uint64_t air = (uint64_t)(PREAMBLE_LEN + SYNC_LEN + LEN_BYTES + frame.size()) * 8 * 2 * OSR;
                busy_until = (busy_until > t ? busy_until : t) + air + tail;
            }
            // nothing on air: skip idle time (not during a bit-error test, where
            // the modulator itself starts frames after test_gap idle clocks)
            if (t >= busy_until && s_in.empty() && !mctl->test_mode) {
                auto w0 = std::chrono::steady_clock::now();
                std::this_thread::sleep_for(std::chrono::microseconds(200));
                if (g_dilation > 0)
                    ch.idle(std::chrono::duration<double>(std::chrono::steady_clock::now() - w0).count()
                            / g_dilation * Channel::FS);
                continue;
            }
            auto b0 = std::chrono::steady_clock::now();
            for (int k = 0; k < 4096; k++) {           // one TX clock per iteration
                mod_step(mod, *mctl, s_in, s_dac);
                int16_t x = (int16_t)s_dac.read().data;
                for (int16_t y : ch.push(x)) {
                    while (!ring.push(y)) {            // RX side behind: wait
                        if (g_stop) return;
                        std::this_thread::yield();
                    }
                }
                t++;
            }
            samples += 4096;
            busy_ns += (uint64_t)std::chrono::duration_cast<std::chrono::nanoseconds>(
                           std::chrono::steady_clock::now() - b0).count();
        }
    }

    void run_rx() {
        fast_thread();
        std::vector<uint8_t> cur;
        while (!g_stop) {
            size_t t = ring.tail.load(std::memory_order_relaxed);
            size_t h = ring.head.load(std::memory_order_acquire);
            if (h == t) {
                std::this_thread::sleep_for(std::chrono::microseconds(100));
                continue;
            }
            for (; t != h; t++) {
                sample_stream_t s;
                s.data = ring.buf[t & (SampleRing::N - 1)]; s.keep = -1; s.strb = -1; s.last = 0;
                s_adc.write(s);
                demod_step(demod, *dctl, s_adc, s_out);
                while (!s_out.empty()) {
                    byte_stream_t o = s_out.read();
                    cur.push_back((uint8_t)o.data);
                    if (o.last) {
                        rx->on_demod_frame(cur);
                        frames_out++;
                        cur.clear();
                    }
                }
                if ((t & 1023) == 1023) ring.tail.store(t + 1, std::memory_order_release);
            }
            ring.tail.store(t, std::memory_order_release);
        }
    }
};

// ---------------------------------------------------------------- channels
struct FadeOpts { double nvar = 0.5, tau = 0.01, mean = 1.0, dt = 10e-6; std::string file; };

static ChannelCfg channel_by_name(const std::string &n, double snr_override, bool reverse,
                                  const FadeOpts &fo = FadeOpts()) {
    // name, hpf_hz, stages, ppm, gain, snr_db, invert, delay, expect_ok
    ChannelCfg c{"ideal wire", 0, 0, 0, 1.0, 300, false, 0.0, true};
    if (n == "cable")      c = {"two boards, short SMA cables (10 MHz baluns, +50 ppm, 30 dB)",
                                10e6, 2, 50, 0.30, 30, false, 7.3, true};
    else if (n == "weak")  c = {"25 MHz baluns, -200 ppm, inverted, -26 dB, 20 dB SNR",
                                25e6, 2, -200, 0.05, 20, true, 3.71, true};
    else if (n == "noisy") c = {"10 MHz baluns, +100 ppm, 15 dB SNR",
                                10e6, 2, 100, 0.30, 15, false, 1.5, true};
    else if (n == "laser") {
        // Laser + photodiode/TIA into the ADC: AC-coupled path like the
        // cable, 25 dB electrical SNR at mean received power, turbulence.
        c = {"free-space laser, lognormal turbulence, 25 dB SNR at mean power",
             10e6, 2, 50, 0.30, 25, false, 7.3, true};
        c.fade_nvar = fo.nvar; c.fade_tau = fo.tau; c.fade_mean = fo.mean;
        if (!fo.file.empty()) { c.fade_file = fo.file.c_str(); c.fade_dt = fo.dt; c.fade_offset = reverse ? 0.5 : 0.0; }
    }
    else if (n != "ideal") { fprintf(stderr, "unknown channel %s\n", n.c_str()); exit(2); }
    if (snr_override > 0) c.snr_db = snr_override;
    if (reverse) { c.ppm = -c.ppm; c.delay += 2.4; }   // the other board's clock
    return c;
}

// ------------------------------------------------- control panel backend
static void reg_write(void *u, int reg, uint32_t v) {
    Board *b = (Board *)u; ModCtrl &m = b->mod_regs; DemodCtrl &d = b->demod_regs;
    switch (reg) {
        case R_MOD_OSR: m.osr = v; break;            case R_MOD_TX_AMP: m.tx_amp = v; break;
        case R_MOD_WHITEN: m.whiten = v; break;      case R_MOD_TEST_MODE: m.test_mode = v; break;
        case R_MOD_TEST_LEN: m.test_len = v; break;  case R_MOD_TEST_GAP: m.test_gap = v; break;
        case R_DEM_OSR: d.osr = v; break;            case R_DEM_SQUELCH: d.squelch = v; break;
        case R_DEM_PEAK_SHIFT: d.peak_shift = v; break; case R_DEM_LF_HUNT: d.lf_hunt = v; break;
        case R_DEM_LF_FRAME: d.lf_frame = v; break;  case R_DEM_MID_RUN: d.mid_run = v; break;
        case R_DEM_SYNC_TOL: d.sync_tol = v; break;  case R_DEM_WHITEN: d.whiten = v; break;
        case R_DEM_TEST_MODE: d.test_mode = v; break; case R_DEM_ENV_SHIFT: d.env_shift = v; break;
        default: break;                               // counters are read-only
    }
}
static uint32_t reg_read(void *u, int reg) {
    Board *b = (Board *)u; ModCtrl &m = b->mod_regs; DemodCtrl &d = b->demod_regs;
    switch (reg) {
        case R_MOD_TX_FRAMES: return (uint32_t)m.tx_frames;
        case R_DEM_SYNC_HITS: return (uint32_t)d.sync_hits;   case R_DEM_FRAMES_OUT: return (uint32_t)d.frames_out;
        case R_DEM_HDR_REJECTS: return (uint32_t)d.hdr_rejects; case R_DEM_VIOL_COUNT: return (uint32_t)d.viol_count;
        case R_DEM_TEST_FRAMES: return (uint32_t)d.test_frames; case R_DEM_TEST_LOST: return (uint32_t)d.test_lost;
        case R_DEM_TEST_BITS: return (uint32_t)d.test_bits;   case R_DEM_TEST_ERRS: return (uint32_t)d.test_errs;
        case R_DEM_ENV_ON_SUM: return (uint32_t)d.env_on_sum; case R_DEM_ENV_ON_CNT: return (uint32_t)d.env_on_cnt;
        case R_DEM_ENV_PEAK: return (uint32_t)d.env_peak;
        default: return 0;
    }
}
static uint64_t now_us(void *) {
    return (uint64_t)std::chrono::duration_cast<std::chrono::microseconds>(
        std::chrono::steady_clock::now().time_since_epoch()).count();
}
static void bridge_counters(void *u, uint32_t out[5]) {
    Board *b = (Board *)u;
    out[0] = b->tx_frames; out[1] = b->tx_dropped; out[2] = b->rx_frames;
    out[3] = b->rx_dropped; out[4] = b->rx_crc_errors;
}

static int tcp_listen(const char *ip, uint16_t port) {
    int s = (int)socket(AF_INET, SOCK_STREAM, 0);
    int one = 1;
    setsockopt(s, SOL_SOCKET, SO_REUSEADDR, (const char *)&one, sizeof one);
    sockaddr_in a{}; a.sin_family = AF_INET; a.sin_port = htons(port);
    inet_pton(AF_INET, ip, &a.sin_addr);
    if (bind(s, (sockaddr *)&a, sizeof a) < 0 || listen(s, 8) < 0) {
        fprintf(stderr, "cannot listen on %s:%u\n", ip, port); exit(1);
    }
    return s;
}

static void send_all(int s, const char *p, size_t n) {
    while (n) { int k = (int)send(s, p, (int)n, 0); if (k <= 0) return; p += k; n -= (size_t)k; }
}

// One HTTP/1.0 request: same routes as the firmware (control.c ctl_http).
static void http_serve(Board *b, int cs) {
    std::string req; char tmp[2048];
    while (req.find("\r\n\r\n") == std::string::npos && req.size() < 8192) {
        int k = (int)recv(cs, tmp, sizeof tmp, 0); if (k <= 0) break; req.append(tmp, (size_t)k);
    }
    char method[8] = {0}, path[512] = {0};
    sscanf(req.c_str(), "%7s %511s", method, path);
    std::vector<char> body(65536);
    ctl_out_t o{body.data(), 0, body.size()};
    const char *ctype = "text/plain"; int stream = 0;
    int code = strcmp(method, "GET") ? 405 : ctl_http(&b->ctl, path, &o, &ctype, &stream);
    char hdr[256];
    if (stream) {
        snprintf(hdr, sizeof hdr, "HTTP/1.0 200 OK\r\nContent-Type: %s\r\nContent-Disposition: attachment; filename=\"rx_power_board%d.csv\"\r\nConnection: close\r\n\r\n", ctype, b->ctl.be.board_id);
        send_all(cs, hdr, strlen(hdr));
        uint32_t pos = 0; size_t n;
        while ((n = ctl_log_csv_chunk(&b->ctl, &pos, body.data(), body.size())) > 0) send_all(cs, body.data(), n);
    } else {
        snprintf(hdr, sizeof hdr, "HTTP/1.0 %d %s\r\nContent-Type: %s\r\nContent-Length: %zu\r\nCache-Control: no-store\r\nConnection: close\r\n\r\n",
                 code, code == 200 ? "OK" : code == 404 ? "Not Found" : "Bad Request", ctype, o.len);
        send_all(cs, hdr, strlen(hdr)); send_all(cs, o.buf, o.len);
    }
    CLOSESOCK(cs);
}

// Control thread of one board: UDP commands (port+3), HTTP, power-log sampling.
static void control_thread(Board *b) {
    std::vector<char> buf(2048), out(65536);
    while (!g_stop) {
        fd_set rd; FD_ZERO(&rd);
        int mx = b->ctl_sock;
        FD_SET(b->ctl_sock, &rd);
        if (b->http_sock >= 0) { FD_SET(b->http_sock, &rd); if (b->http_sock > mx) mx = b->http_sock; }
        timeval tv{0, 500};                       // 0.5 ms: power log up to ~1-2 kHz
        int r = select(mx + 1, &rd, nullptr, nullptr, &tv);
        ctl_poll(&b->ctl);
        if (r <= 0) continue;
        if (FD_ISSET(b->ctl_sock, &rd)) {
            sockaddr_in from{}; socklen_t fl = sizeof from;
            int n = (int)recvfrom(b->ctl_sock, buf.data(), (int)buf.size() - 1, 0, (sockaddr *)&from, &fl);
            if (n > 0) {
                buf[(size_t)n] = 0;
                ctl_out_t o{out.data(), 0, out.size()};
                ctl_exec(&b->ctl, buf.data(), &o);
                sendto(b->ctl_sock, o.buf, (int)o.len, 0, (sockaddr *)&from, fl);
            }
        }
        if (b->http_sock >= 0 && FD_ISSET(b->http_sock, &rd)) {
            int cs = (int)accept(b->http_sock, nullptr, nullptr);
            if (cs >= 0) http_serve(b, cs);
        }
    }
}

int main(int argc, char **argv) {
    std::string chan = "cable", bind_ip = "127.0.0.1";
    double snr = -1, seconds = 0;
    int port_a = 9000, port_b = 9010, deliver_a = 9001, deliver_b = 9011;
    int http_a = 8080, http_b = 8081;
    FadeOpts fo;
    for (int i = 1; i < argc; i++) {
        std::string a = argv[i];
        auto next = [&]() { if (i + 1 >= argc) { fprintf(stderr, "%s needs a value\n", a.c_str()); exit(2); } return std::string(argv[++i]); };
        if (a == "--channel") chan = next();
        else if (a == "--snr") snr = atof(next().c_str());
        else if (a == "--bind") bind_ip = next();
        else if (a == "--port-a") port_a = atoi(next().c_str());
        else if (a == "--port-b") port_b = atoi(next().c_str());
        else if (a == "--deliver-a") deliver_a = atoi(next().c_str());
        else if (a == "--deliver-b") deliver_b = atoi(next().c_str());
        else if (a == "--seconds") seconds = atof(next().c_str());
        else if (a == "--http-a") http_a = atoi(next().c_str());
        else if (a == "--http-b") http_b = atoi(next().c_str());
        else if (a == "--nvar") fo.nvar = atof(next().c_str());
        else if (a == "--tau") fo.tau = atof(next().c_str());
        else if (a == "--lognmean") fo.mean = atof(next().c_str());
        else if (a == "--fade-file") fo.file = next();      // float32 h(t), e.g. logn_corr_samples.py
        else if (a == "--fade-dt") fo.dt = atof(next().c_str());
        else if (a == "--dilation") g_dilation = atof(next().c_str());
        else { fprintf(stderr, "unknown option %s (see the header of virtual_link.cpp)\n", a.c_str()); return 2; }
    }
#ifdef _WIN32
    WSADATA w; WSAStartup(MAKEWORD(2, 2), &w);
#else
    signal(SIGPIPE, SIG_IGN);   // a browser closing a download early must not kill the sim
#endif
    Board A, B;
    A.name = 'A'; B.name = 'B';
    A.deliver_port = (uint16_t)deliver_a; B.deliver_port = (uint16_t)deliver_b;
    A.sock = udp_socket(bind_ip.c_str(), (uint16_t)port_a);
    A.reg_sock = udp_socket(bind_ip.c_str(), (uint16_t)(port_a + 2));
    B.sock = udp_socket(bind_ip.c_str(), (uint16_t)port_b);
    B.reg_sock = udp_socket(bind_ip.c_str(), (uint16_t)(port_b + 2));
    for (Board *b : {&A, &B}) {     // default destination, like the firmware's
        b->dest.sin_family = AF_INET;
        b->dest.sin_port = htons(b->deliver_port);
        inet_pton(AF_INET, bind_ip.c_str(), &b->dest.sin_addr);
        b->dest_known = true;
    }

    // control panels: board A id 0, board B id 1; UDP commands on port+3, HTTP pages
    int bid = 0;
    for (Board *b : {&A, &B}) {
        ctl_backend_t be{reg_write, reg_read, now_us, bridge_counters, nullptr, nullptr, b, bid++, "simulator"};
        ctl_init(&b->ctl, &be, b->log_store.data());
    }
    A.ctl_sock = udp_socket(bind_ip.c_str(), (uint16_t)(port_a + 3));
    B.ctl_sock = udp_socket(bind_ip.c_str(), (uint16_t)(port_b + 3));
    if (http_a > 0) A.http_sock = tcp_listen(bind_ip.c_str(), (uint16_t)http_a);
    if (http_b > 0) B.http_sock = tcp_listen(bind_ip.c_str(), (uint16_t)http_b);

    ChannelCfg cab = channel_by_name(chan, snr, false, fo), cba = channel_by_name(chan, snr, true, fo);
    Direction dab("A->B", &A, &B, cab, 11, ab::manchester_mod_0, ab::manchester_demod_0);
    Direction dba("B->A", &B, &A, cba, 23, ba::manchester_mod_0, ba::manchester_demod_0);
    printf("virtual_link: channel '%s' (SNR %.0f dB)\n", cab.name, cab.snr_db);
    if (cab.fade_file)
        printf("  turbulence: h(t) from %s (dt %.0f us)%s\n", cab.fade_file, cab.fade_dt * 1e6,
               g_dilation > 0 ? "" : " (frozen while idle: no --dilation)");
    else if (cab.fade_nvar > 0)
        printf("  turbulence: lognormal, mean %.2f, nvar %.2f, tau %.1f ms%s\n", cab.fade_mean,
               cab.fade_nvar, cab.fade_tau * 1e3, g_dilation > 0 ? "" : " (frozen while idle: no --dilation)");
    printf("  board A: UDP in %s:%d, register :%d, delivers to <last sender, default %s>:%d\n",
           bind_ip.c_str(), port_a, port_a + 2, bind_ip.c_str(), deliver_a);
    printf("  board B: UDP in %s:%d, register :%d, delivers to <last sender, default %s>:%d\n",
           bind_ip.c_str(), port_b, port_b + 2, bind_ip.c_str(), deliver_b);
    printf("  control: board A UDP :%d, http://%s:%d   board B UDP :%d, http://%s:%d\n",
           port_a + 3, bind_ip.c_str(), http_a, port_b + 3, bind_ip.c_str(), http_b);
    fflush(stdout);

    std::thread ca([&] { control_thread(&A); }), cb([&] { control_thread(&B); });
    std::thread t1([&] { dab.run_tx(); }), t2([&] { dba.run_tx(); });
    std::thread r1([&] { dab.run_rx(); }), r2([&] { dba.run_rx(); });
    std::thread net([&] {
        std::vector<uint8_t> buf(65536);
        Board *boards[2] = {&A, &B};
        while (!g_stop) {
#ifdef _WIN32
            fd_set rd; FD_ZERO(&rd);
            for (Board *b : boards) { FD_SET((SOCKET)b->sock, &rd); FD_SET((SOCKET)b->reg_sock, &rd); }
            timeval tv{0, 100000};
            if (select(0, &rd, nullptr, nullptr, &tv) <= 0) continue;
#else
            pollfd fds[4] = {{A.sock, POLLIN, 0}, {A.reg_sock, POLLIN, 0}, {B.sock, POLLIN, 0}, {B.reg_sock, POLLIN, 0}};
            if (poll(fds, 4, 100) <= 0) continue;
#endif
            for (int bi = 0; bi < 2; bi++) {
                Board *b = boards[bi];
                for (int which = 0; which < 2; which++) {
                    int s = which ? b->reg_sock : b->sock;
#ifdef _WIN32
                    if (!FD_ISSET((SOCKET)s, &rd)) continue;
#else
                    if (!(fds[bi * 2 + which].revents & POLLIN)) continue;
#endif
                    sockaddr_in from{};
                    socklen_t fl = sizeof from;
                    int n = (int)recvfrom(s, (char *)buf.data(), (int)buf.size(), 0, (sockaddr *)&from, &fl);
                    if (n < 0) continue;
                    if (which) b->learn(from);          // register_receive_callback()
                    else b->on_udp(buf.data(), n, from);
                }
            }
        }
    });

    auto t0 = std::chrono::steady_clock::now();
    while (!g_stop) {
        std::this_thread::sleep_for(std::chrono::seconds(5));
        double wall = std::chrono::duration<double>(std::chrono::steady_clock::now() - t0).count();
        double bab = dab.busy_ns * 1e-9, bba = dba.busy_ns * 1e-9;
        double speed = (bab + bba > 0) ? (dab.samples + dba.samples) / FS / (bab + bba) : 0.0;
        for (Board *b : {&A, &B})
            printf("[board %c] tx=%u (dropped %u, queued %zu)  rx=%u (dropped %u, crc errors %u)\n",
                   b->name, (unsigned)b->tx_frames, (unsigned)b->tx_dropped, b->queued(),
                   (unsigned)b->rx_frames, (unsigned)b->rx_dropped, (unsigned)b->rx_crc_errors);
        printf("[sim] t=%.0fs  air simulated A->B %.2fs, B->A %.2fs, sim speed x%.3f of real time\n",
               wall, dab.samples / FS, dba.samples / FS, speed);
        fflush(stdout);
        if (seconds > 0 && wall >= seconds) g_stop = true;
    }
    t1.join(); t2.join(); r1.join(); r2.join(); net.join(); ca.join(); cb.join();
    return 0;
}
