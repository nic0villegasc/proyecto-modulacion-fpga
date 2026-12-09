// ============================================================================
//  End-to-end link testbench:  bytes -> manchester_mod_0 -> Channel ->
//                              manchester_demod_0 -> bytes, compared.
//
//  One loop iteration = one TX clock. Each DUT call is one clock of that IP.
//  The channel turns TX samples into RX samples at the other board's clock.
//
//  Usage:  tb_link            all scenarios, full traffic (C simulation)
//          tb_link quick      one realistic scenario, short traffic (co-sim)
//          tb_link <n>        only scenario n
//          tb_link sweep      noise sweep on the two-board channel (margin report)
//  Build with -DTB_QUICK to make "quick" the default (for co-simulation).
//  Returns 0 only if every scenario marked expect_ok decodes with no errors.
// ============================================================================
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
#include <vector>
#include "manchester_hls.h"
#include "channel_model.h"

static const bool OOK = (LINE_MODE == LINE_MODE_OOK);

// name, hpf_hz, stages, ppm, gain, snr_db, invert, delay, expect_ok
static const ChannelCfg SCENARIOS[] = {
    {"ideal wire (DC-coupled, same clock)",     0,    0,    0, 1.00, 300, false, 0.0,  true},
    {"two boards: 10 MHz baluns, +50 ppm",   10e6,    2,   50, 0.30,  30, false, 7.3,  OOK},
    {"two boards: 25 MHz baluns, -200 ppm, inverted, weak",
                                            25e6,    2, -200, 0.05,  20, true, 3.71, OOK},
    {"two boards: noisy (SNR 15 dB)",        10e6,    2,  100, 0.30,  15, false, 1.5,  OOK},
};
static const int N_SCEN = sizeof(SCENARIOS) / sizeof(SCENARIOS[0]);

struct Stats { int sent = 0, recv = 0, bad_frames = 0, byte_err = 0, missing = 0, extra = 0; long bytes = 0; };

static std::vector<std::vector<uint8_t>> make_traffic(bool quick, uint32_t seed) {
    std::mt19937 rng(seed);
    std::vector<std::vector<uint8_t>> pk;
    auto rnd = [&](int len) {
        std::vector<uint8_t> v(len);
        for (auto &b : v) b = (uint8_t)(rng() & 0xFF);
        return v;
    };
    if (quick) {
        pk.push_back(rnd(5));
        pk.push_back(rnd(40));
        pk.push_back(std::vector<uint8_t>(16, DECOUPLING_MASK)); // payload sent as 0x00s
        return pk;
    }
    pk.push_back(rnd(1));
    pk.push_back(rnd(2));
    pk.push_back(std::vector<uint8_t>(64, 0x00));
    pk.push_back(std::vector<uint8_t>(64, 0xFF));
    pk.push_back(std::vector<uint8_t>(64, DECOUPLING_MASK));     // on-air run of zeros
    pk.push_back(rnd(MAX_PAYLOAD));                              // largest frame,
    pk.push_back(rnd(MAX_PAYLOAD));                              // twice back-to-back
    for (int i = 0; i < 12; i++) pk.push_back(rnd(1 + (int)(rng() % 600)));
    return pk;
}

static Stats run_scenario(const ChannelCfg &cfg, bool quick, uint32_t seed) {
    hls::stream<byte_stream_t>   s_in("s_in");
    hls::stream<sample_stream_t> s_dac("s_dac"), s_adc("s_adc");
    hls::stream<byte_stream_t>   s_out("s_out");

    Channel ch(cfg, seed);
    ModCtrl mc; DemodCtrl dc;               // registers at their power-on defaults
    std::mt19937 rng(seed * 7 + 3);
    auto traffic = make_traffic(quick, seed);

    Stats st;
    std::vector<std::vector<uint8_t>> rx_frames;
    std::vector<uint8_t> cur;

    size_t next_pkt = 0;
    long t = 0, push_at = 200;
    long last_push = 0;
    size_t max_len = 0;
    for (const auto &p : traffic) if (p.size() > max_len) max_len = p.size();
    // After the last push up to two frames can still be queued (one on air,
    // one buffered in the modulator), plus the channel/demod latency.
    const long tail = 3 * (long)(LEN_BYTES + SYNC_LEN + PREAMBLE_LEN + max_len) * 8 * 2 * OSR + 5000;

    while (true) {
        // ---- feed the modulator's input like the DMA would ----
        if (next_pkt < traffic.size() && t >= push_at && s_in.empty()) {
            const auto &p = traffic[next_pkt];
            for (size_t i = 0; i < p.size(); i++) {
                byte_stream_t b;
                b.data = p[i]; b.keep = -1; b.strb = -1;
                b.last = (i + 1 == p.size());
                s_in.write(b);
            }
            next_pkt++;
            st.sent++;
            last_push = t;
            // half the time back-to-back, otherwise a random idle gap
            push_at = t + ((rng() & 1) ? 0 : (long)(rng() % 5000));
        }
        if (next_pkt == traffic.size() && t > last_push + tail) break;

        // ---- one TX clock ----
        mod_step(manchester_mod_0, mc, s_in, s_dac);
        int16_t tx = (int16_t)s_dac.read().data;

        // ---- channel -> RX clocks ----
        for (int16_t y : ch.push(tx)) {
            sample_stream_t s;
            s.data = y; s.keep = -1; s.strb = -1; s.last = 0;
            s_adc.write(s);
            demod_step(manchester_demod_0, dc, s_adc, s_out);
            while (!s_out.empty()) {
                byte_stream_t o = s_out.read();
                cur.push_back((uint8_t)o.data);
                if (o.last) { rx_frames.push_back(cur); cur.clear(); }
            }
        }
        t++;
        if (rx_frames.size() == traffic.size() && next_pkt == traffic.size() &&
            s_in.empty() && t > last_push + 4000) {
            // all frames back; let the modulator finish so state is idle
            if (t > last_push + tail / 4) break;
        }
    }

    // ---- compare in order (the link has no reordering) ----
    st.recv = (int)rx_frames.size();
    size_t r = 0;
    for (size_t i = 0; i < traffic.size(); i++) {
        const auto &p = traffic[i];
        if (r >= rx_frames.size()) { st.missing++; continue; }
        const auto &q = rx_frames[r];
        if (q.size() != p.size()) {
            // lost frame: if the next TX frame matches this RX length, count a miss
            if (i + 1 < traffic.size() && traffic[i + 1].size() == q.size()) { st.missing++; continue; }
            st.bad_frames++; r++; continue;
        }
        int e = 0;
        for (size_t k = 0; k < p.size(); k++) e += (p[k] != q[k]);
        st.byte_err += e;
        st.bytes += (long)p.size();
        if (e) st.bad_frames++;
        r++;
    }
    if (r < rx_frames.size()) st.extra = (int)(rx_frames.size() - r);
    if (!cur.empty()) st.extra++;   // a frame never closed with TLAST

    // ---- flush: idle the RX long enough that every IP is back to idle ----
    // (worst case: the RX is stuck in a max-length frame that never came)
    const long flush = quick ? 0 :
        (long)(LEN_BYTES + SYNC_LEN + PREAMBLE_LEN + MAX_PAYLOAD) * 8 * 2 * OSR + 5000;
    for (long k = 0; k < flush; k++) {
        mod_step(manchester_mod_0, mc, s_in, s_dac);
        s_dac.read();
        sample_stream_t s; s.data = 0; s.keep = -1; s.strb = -1; s.last = 0;
        s_adc.write(s);
        demod_step(manchester_demod_0, dc, s_adc, s_out);
        while (!s_out.empty()) s_out.read();
    }
    return st;
}

// ---------------------------------------------------------------------------
// "regs": runtime registers, built-in bit-error test, counters and telemetry.
// Runs the cores in test mode (no DMA data) for `clocks` TX clocks.
struct RegRun { DemodCtrl d; ModCtrl m; uint32_t env_sum = 0, env_cnt = 0; };
static RegRun run_test_mode(ChannelCfg cfg, int osr, int amp, int clocks, uint32_t seed,
                            int rx_whiten = MODEM_WHITEN_DEFAULT) {
    hls::stream<byte_stream_t>   s_in, s_out;
    hls::stream<sample_stream_t> s_dac, s_adc;
    Channel ch(cfg, seed);
    RegRun r;
    r.m.test_mode = 1; r.m.osr = osr; r.m.tx_amp = amp; r.m.test_len = 256; r.m.test_gap = 3000;
    r.d.test_mode = 1; r.d.osr = osr; r.d.whiten = rx_whiten;
    for (int t = 0; t < clocks; t++) {
        mod_step(manchester_mod_0, r.m, s_in, s_dac);
        int16_t tx = (int16_t)s_dac.read().data;
        for (int16_t y : ch.push(tx)) {
            sample_stream_t sm; sm.data = y; sm.keep = -1; sm.strb = -1; sm.last = 0;
            s_adc.write(sm);
            demod_step(manchester_demod_0, r.d, s_adc, s_out);
            while (!s_out.empty()) s_out.read();     // test mode must not output
        }
    }
    // Telemetry of the last full window while the test frames were running
    r.env_sum = r.d.env_on_sum; r.env_cnt = r.d.env_on_cnt;
    // Idle out THROUGH the channel (the frame on air must finish), so both
    // cores are back to FILLING/HUNT for the next run.
    r.m.test_mode = 0;
    for (int t = 0; t < 400000; t++) {
        mod_step(manchester_mod_0, r.m, s_in, s_dac);
        int16_t tx = (int16_t)s_dac.read().data;
        for (int16_t y : ch.push(tx)) {
            sample_stream_t sm; sm.data = y; sm.keep = -1; sm.strb = -1; sm.last = 0;
            s_adc.write(sm); demod_step(manchester_demod_0, r.d, s_adc, s_out);
            while (!s_out.empty()) s_out.read();
        }
    }
    return r;
}

static int regs_tests() {
    int fails = 0;
    auto check = [&](bool ok, const char *what) {
        printf("  [%s] %s\n", ok ? "PASS" : "FAIL", what); if (!ok) fails++; };
    ChannelCfg c = SCENARIOS[1];                      // two boards, +50 ppm, 30 dB
    static uint32_t base_tf = 0, base_bits = 0, base_err = 0, base_lost = 0;
    auto delta = [&](const RegRun &r, uint32_t &tf, uint32_t &bits, uint32_t &err, uint32_t &lost) {
        tf = (uint32_t)r.d.test_frames - base_tf; bits = (uint32_t)r.d.test_bits - base_bits;
        err = (uint32_t)r.d.test_errs - base_err; lost = (uint32_t)r.d.test_lost - base_lost;
        base_tf = r.d.test_frames; base_bits = r.d.test_bits; base_err = r.d.test_errs; base_lost = r.d.test_lost; };
    uint32_t tf, bits, err, lost;

    // 1. clean channel, default rate: test frames, no errors
    RegRun r = run_test_mode(c, 16, 16384, 3000000, 5);
    delta(r, tf, bits, err, lost);
    printf("  osr 16, 30 dB: tx %u frames, rx checked %u, lost %u, bits %u, errors %u\n",
           (unsigned)r.m.tx_frames, tf, lost, bits, err);
    check(tf > 20 && err == 0 && lost == 0, "bit-error test on a clean channel: 0 errors, 0 lost");
    check(bits == tf * (256 - MODEM_TEST_HDR) * 8, "bits counted = frames x PRBS bytes x 8");
    double m16 = r.env_cnt ? (double)r.env_sum / (double)r.env_cnt : 0;

    // 2. double rate (osr 8)
    r = run_test_mode(c, 8, 16384, 3000000, 6);
    delta(r, tf, bits, err, lost);
    printf("  osr 8 (9.6 Mbit/s), 30 dB: checked %u, lost %u, errors %u / %u bits\n", tf, lost, err, bits);
    check(tf > 40 && err == 0 && lost == 0, "9.6 Mbit/s on a clean channel: 0 errors");

    // 3. noisy channel: the test must measure errors
    ChannelCfg n = c; n.snr_db = 11;
    r = run_test_mode(n, 16, 16384, 3000000, 7);
    delta(r, tf, bits, err, lost);
    printf("  osr 16, 11 dB: checked %u, lost %u, errors %u / %u bits (BER %.1e)\n",
           tf, lost, err, bits, bits ? (double)err / bits : 0.0);
    check(err > 0 && bits > 0, "noisy channel: bit errors are counted");

    // 4. received-power telemetry follows the TX amplitude
    r = run_test_mode(c, 16, 8192, 1000000, 8);
    delta(r, tf, bits, err, lost);
    double m8 = r.env_cnt ? (double)r.env_sum / (double)r.env_cnt : 0;
    printf("  telemetry: mean 'on' envelope %.0f at amp 16384, %.0f at amp 8192 (ratio %.2f)\n",
           m16, m8, m8 > 0 ? m16 / m8 : 0.0);
    check(m8 > 0 && m16 / m8 > 1.8 && m16 / m8 < 2.2, "telemetry halves when the TX amplitude halves");

    // 5. whitening mismatch is detected as bit errors
    r = run_test_mode(c, 16, 16384, 1000000, 9, 0x00);
    delta(r, tf, bits, err, lost);
    check(bits > 0 && err > bits / 4, "whitening mismatch shows up as ~50 % bit errors");

    printf("  counters: sync %u, frames %u, header rejects %u, violations %u\n",
           (unsigned)r.d.sync_hits, (unsigned)r.d.frames_out, (unsigned)r.d.hdr_rejects,
           (unsigned)r.d.viol_count);
    printf(fails ? "RESULT: FAIL (%d)\n" : "RESULT: PASS\n", fails);
    return fails ? 1 : 0;
}

int main(int argc, char **argv) {
#ifdef TB_QUICK
    bool quick = true;
#else
    bool quick = false;
#endif
    int only = -1;
    bool sweep = false;
    for (int i = 1; i < argc; i++) {
        if (!strcmp(argv[i], "regs")) return regs_tests();
        if (!strcmp(argv[i], "sweep")) sweep = true;
        else if (!strcmp(argv[i], "quick")) quick = true;
        else if (!strcmp(argv[i], "full")) quick = false;
        else only = atoi(argv[i]);
    }

    printf("Manchester link testbench: mode=%s  OSR=%d  bit rate=%.2f Mbit/s  %s traffic\n",
           OOK ? "OOK on Fs/4 carrier" : "BASEBAND", OSR, 153.6 / (2.0 * OSR),
           quick ? "quick" : "full");

    if (sweep) {
        const double snrs[] = {30, 20, 16, 14, 12, 10, 8};
        for (double snr : snrs) {
            ChannelCfg c = SCENARIOS[1];
            c.snr_db = snr;
            Stats st = run_scenario(c, false, 77);
            printf("  SNR %4.1f dB: recv=%d/%d bad_frames=%d byte_err=%d/%ld (%.2e)\n", snr,
                   st.recv, st.sent, st.bad_frames, st.byte_err, st.bytes,
                   st.bytes ? (double)st.byte_err / st.bytes : 1.0);
        }
        return 0;
    }

    int fails = 0;
    for (int s = 0; s < N_SCEN; s++) {
        if (only >= 0 && s != only) continue;
        if (quick && only < 0 && s != 1) continue;      // quick: realistic two-board case
        const ChannelCfg &c = SCENARIOS[s];
        Stats st = run_scenario(c, quick, 1000 + s);
        bool clean = st.missing == 0 && st.extra == 0 && st.bad_frames == 0 && st.recv == st.sent;
        bool ok = clean || !c.expect_ok;
        printf("[%s] #%d %-52s sent=%d recv=%d bad=%d missing=%d extra=%d byte_err=%d/%ld%s\n",
               clean ? "PASS" : (c.expect_ok ? "FAIL" : "xfail"), s, c.name,
               st.sent, st.recv, st.bad_frames, st.missing, st.extra, st.byte_err, st.bytes,
               c.expect_ok ? "" : "  (not expected to work in this mode)");
        if (!ok) fails++;
    }
    printf(fails ? "RESULT: FAIL (%d scenario(s))\n" : "RESULT: PASS\n", fails);
    return fails ? 1 : 0;
}
