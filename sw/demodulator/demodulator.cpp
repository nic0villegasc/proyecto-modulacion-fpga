#include "manchester_hls.h"

// ============================================================================
//  Manchester demodulator  (Vitis HLS, free-running streaming IP)
//
//  ADC samples in   (S_AXIS, signed 16-bit, one sample every clock from the RFDC)
//  Payload bytes out (M_AXIS, 8-bit, TLAST asserted on the last byte of a frame)
//
//  Pipeline, all in one II=1 function call per input sample:
//    1. Detector         - OOK: envelope of the Fs/4 carrier, sliced at half
//                          of a tracked peak (with a squelch floor).
//                          BASEBAND: slice around a slow-tracked DC level.
//    2. Timing recovery  - bang-bang DPLL locks a half-bit counter to the edges;
//                          emits one half-bit decision (majority vote) per half-bit.
//    3. Frame sync       - correlate the half-bit stream against the sync word's
//                          half-bit signature (resolves BOTH frame start and the
//                          mid-bit phase that a square-wave preamble can't).
//    4. Deframe          - pair half-bits into bits, assemble bytes, read the
//                          length, un-XOR the payload, assert TLAST on the last byte.
//
//  Once a frame's length has been read, the frame is ALWAYS completed (TLAST
//  is always sent). A Manchester code violation inside the payload is decoded
//  as a best guess instead of aborting: aborting would leave the DMA buffer
//  open and glue this frame to the next one.
// ============================================================================

// ---- demod-only tuning ----
#define DC_SHIFT    6     // BASEBAND: DC tracker time constant (larger = slower)
#define PRE_ARM     16    // consecutive preamble alternations before sync is armed
// Runtime settings (AXI-Lite registers, defaults in modem_defaults.h):
//   osr        samples per half-bit
//   squelch    OOK minimum envelope threshold (ADC counts, ~15x the ADC noise
//              floor; keeps idle noise quiet)
//   peak_shift OOK peak-hold decay per sample = peak / 2^peak_shift
//   lf_hunt / lf_frame  DPLL loop filter: agreeing edges per 1-sample step
//              while hunting (fast pull-in) / inside a frame (low jitter)
//   mid_run    mid-half-bit edges in a row that mean a DPLL hang-up (0 = off)
//   sync_tol   max Hamming distance for a sync match (0..few)
//   whiten     payload XOR mask (must match the modulator)
//   test_mode  check PRBS test frames instead of passing frames to the DMA
//   env_shift  received-power telemetry window, 2^env_shift samples (<= 15)

enum rx_state_t { HUNT, RX_LEN, RX_PAYLOAD };

// Sync word's half-bit signature. Each data bit -> 2 half-bits ("on" = 1):
// '1' = (0,1), '0' = (1,0). The first half-bit to arrive ends up in the MSB.
static ap_uint<32> make_sync_pattern() {
    ap_uint<32> pat = 0;
    for (int i = 0; i < SYNC_LEN * 8; i++) {
#pragma HLS UNROLL
        int shift = (SYNC_LEN * 8 - 1) - i;          // MSB-first bit of SYNC_WORD
        ap_uint<1> b = (SYNC_WORD >> shift) & 0x1;
        pat = (pat << 1) | (ap_uint<32>)(b ? 0 : 1); // first half-bit
        pat = (pat << 1) | (ap_uint<32>)(b ? 1 : 0); // second half-bit
    }
    return pat;
}

void manchester_demod_0(hls::stream<sample_stream_t>& S_AXIS,
                        hls::stream<byte_stream_t>&   M_AXIS,
                        ap_uint<6>  osr,
                        ap_uint<16> squelch,
                        ap_uint<4>  peak_shift,
                        ap_uint<3>  lf_hunt,
                        ap_uint<3>  lf_frame,
                        ap_uint<3>  mid_run,
                        ap_uint<3>  sync_tol,
                        ap_uint<8>  whiten,
                        ap_uint<1>  test_mode,
                        ap_uint<5>  env_shift,
                        cnt32_t *sync_hits,  cnt32_t *frames_out, cnt32_t *hdr_rejects,
                        cnt32_t *viol_count, cnt32_t *test_frames, cnt32_t *test_lost,
                        cnt32_t *test_bits,  cnt32_t *test_errs,
                        cnt32_t *env_on_sum, cnt32_t *env_on_cnt, cnt32_t *env_peak) {
#pragma HLS INTERFACE axis port=S_AXIS
#pragma HLS INTERFACE axis port=M_AXIS
#pragma HLS INTERFACE s_axilite port=osr         bundle=ctrl
#pragma HLS INTERFACE s_axilite port=squelch     bundle=ctrl
#pragma HLS INTERFACE s_axilite port=peak_shift  bundle=ctrl
#pragma HLS INTERFACE s_axilite port=lf_hunt     bundle=ctrl
#pragma HLS INTERFACE s_axilite port=lf_frame    bundle=ctrl
#pragma HLS INTERFACE s_axilite port=mid_run     bundle=ctrl
#pragma HLS INTERFACE s_axilite port=sync_tol    bundle=ctrl
#pragma HLS INTERFACE s_axilite port=whiten      bundle=ctrl
#pragma HLS INTERFACE s_axilite port=test_mode   bundle=ctrl
#pragma HLS INTERFACE s_axilite port=env_shift   bundle=ctrl
#pragma HLS INTERFACE s_axilite port=sync_hits   bundle=ctrl
#pragma HLS INTERFACE s_axilite port=frames_out  bundle=ctrl
#pragma HLS INTERFACE s_axilite port=hdr_rejects bundle=ctrl
#pragma HLS INTERFACE s_axilite port=viol_count  bundle=ctrl
#pragma HLS INTERFACE s_axilite port=test_frames bundle=ctrl
#pragma HLS INTERFACE s_axilite port=test_lost   bundle=ctrl
#pragma HLS INTERFACE s_axilite port=test_bits   bundle=ctrl
#pragma HLS INTERFACE s_axilite port=test_errs   bundle=ctrl
#pragma HLS INTERFACE s_axilite port=env_on_sum  bundle=ctrl
#pragma HLS INTERFACE s_axilite port=env_on_cnt  bundle=ctrl
#pragma HLS INTERFACE s_axilite port=env_peak    bundle=ctrl
#pragma HLS INTERFACE ap_ctrl_none port=return
#pragma HLS PIPELINE II=1

    const ap_uint<32> sync_pat = make_sync_pattern();

    // ---- persistent state ----
#if LINE_MODE == LINE_MODE_OOK
    static ap_int<16>  x_prev     = 0;    // previous sample (quadrature partner)
    static ap_uint<17> env_d1 = 0, env_d2 = 0, env_d3 = 0;  // envelope history
    static ap_uint<17> peak       = 0;    // peak-hold of the smoothed envelope
#else
    static ap_int<16>  dc         = 0;    // tracked DC level for the slicer
#endif
    static ap_uint<1>  prev_level = 0;
    static ap_uint<6>  cnt        = 0;    // half-bit DPLL counter (0..OSR-1)
    static ap_uint<6>  acc        = 0;    // count of HIGH samples in current half-bit
    static ap_int<4>   lf         = 0;    // DPLL loop-filter integrator
    static ap_uint<3>  mid_cnt    = 0;    // consecutive mid-half-bit edges (hang-up)

    // ---- counters and telemetry (read through AXI-Lite) ----
    static cnt32_t n_sync = 0, n_frames = 0, n_hdr = 0, n_viol = 0;
    static cnt32_t n_tframes = 0, n_tlost = 0, n_tbits = 0, n_terrs = 0;
    static bool        t_check   = false; // frame being received is checked as a test frame
    static ap_uint<32> t_seq     = 0;     // sequence number being assembled
    static ap_uint<32> t_last    = 0;     // last good sequence number
    static bool        t_have    = false; // t_last valid
    static ap_uint<15> t_prbs    = MODEM_PRBS_SEED;
    static ap_uint<32> on_sum = 0, on_cnt = 0, win = 0;
    static cnt32_t     lat_sum = 0, lat_cnt = 0;
    const  ap_uint<6>  half_osr = osr >> 1;

    static rx_state_t  state      = HUNT;
    static ap_uint<32> hb_shift   = 0;    // last 32 half-bits (for sync correlation)
    static ap_uint<1>  last_hb    = 0;
    static ap_uint<8>  pre_run    = 0;    // consecutive preamble alternations
    static bool        armed      = false;// preamble seen -> sync detection enabled
    static ap_uint<1>  invert     = 0;    // BASEBAND: cable polarity is inverted

    static ap_uint<1>  hb_parity  = 0;    // 0 = expecting first half-bit of a bit
    static ap_uint<1>  first_half = 0;
    static ap_uint<8>  rx_bits    = 0;    // byte being assembled (MSB first)
    static ap_uint<4>  rx_bit_cnt = 0;
    static ap_uint<1>  len_idx    = 0;    // which length byte (0 = high, 1 = low)
    static ap_uint<16> frame_len  = 0;
    static ap_uint<16> payload_cnt= 0;

    // ---- pipeline registers between the stages ----
    // Each stage keeps only its own short feedback loop inside one clock:
    // a single-cycle path from slicer -> DPLL -> frame state machine was
    // ~10 ns (Fmax ~100 MHz) and could not run on the 153.6 MHz clk_dac0.
    static ap_uint<1>  s1_level    = 0;      // stage 1 -> 2: sliced level
    static bool        s2_boundary = false;  // stage 2 -> 3: half-bit ended
    static ap_uint<1>  s2_hb       = 0;      // stage 2 -> 3: half-bit value
    static bool        s3_hunting  = true;   // stage 3 -> 2: state == HUNT
    // Sync correlation is itself pipelined over 2 clocks (half-bits are 16
    // clocks apart, so there is plenty of time before the next one):
    //   boundary clock: shift the half-bit in, request a check
    //   +1 clock:       Hamming distance -> ham_r
    //   +2 clock:       compare ham_r and lock
    static bool        ham_req     = false;
    static bool        ham_valid   = false;
    static ap_uint<6>  ham_r       = 0;

    // The stages run in reverse order so each reads its input register before
    // the upstream stage overwrites it (= one clock of delay per stage).

    // -------- stage 3: framing + deframe (once per half-bit) --------
    // Works on the half-bit decided one clock earlier (s2_boundary/s2_hb).
    // (+2) act on the distance computed last clock
    if (ham_valid) {
        ham_valid = false;
        bool match     = (ham_r <= sync_tol);
#if LINE_MODE == LINE_MODE_BASEBAND
        bool match_inv = (ham_r >= 32 - sync_tol);  // inverted cable
#else
        bool match_inv = false;                      // envelope has no polarity
#endif
        if (state == HUNT && (match || match_inv)) { // frame + phase locked
            invert      = match ? 0 : 1;
            state       = RX_LEN;
            hb_parity   = 0;
            rx_bits     = 0;
            rx_bit_cnt  = 0;
            len_idx     = 0;
            frame_len   = 0;
            armed       = false;
            pre_run     = 0;
            t_check     = (test_mode == 1);
            t_seq       = 0;
            t_prbs      = MODEM_PRBS_SEED;
            n_sync++;
        }
    }
    // (+1) Hamming distance of the registered shift register
    if (ham_req) {
        ham_req = false;
        ap_uint<32> diff = hb_shift ^ sync_pat;
        ap_uint<6> ham = 0;
        for (int i = 0; i < 32; i++) {
#pragma HLS UNROLL
            ham += diff[i];
        }
        ham_r     = ham;
        ham_valid = true;
    }

    if (s2_boundary) {
        ap_uint<1> hb_val = s2_hb;
        if (state == HUNT) {
            hb_shift = (hb_shift << 1) | (ap_uint<32>)hb_val;

            // arm on a run of clean preamble alternations (square wave)
            if (hb_val != last_hb) { if (pre_run < 255) pre_run++; }
            else                   { pre_run = 0; }
            last_hb = hb_val;
            if (pre_run >= PRE_ARM) armed = true;

            if (armed) ham_req = true;          // check sync on the next clocks
        } else {
            // RX_LEN or RX_PAYLOAD: pair half-bits into Manchester bits
            ap_uint<1> hb = hb_val ^ invert;
            if (hb_parity == 0) {
                first_half = hb;
                hb_parity  = 1;
            } else {
                hb_parity = 0;
                // '1' = (0,1), '0' = (1,0). On a violation (0,0)/(1,1) the
                // second half-bit is the best single guess.
                ap_uint<1> bit  = hb;
                bool       viol = (first_half == hb);

                if (viol && state == RX_LEN) {
                    state = HUNT;                // header corrupt -> resync
                    n_hdr++;
                } else {
                    if (viol) n_viol++;
                    ap_uint<8> b = (rx_bits << 1) | (ap_uint<8>)bit;   // MSB first
                    rx_bits = b;
                    rx_bit_cnt++;
                    if (rx_bit_cnt == 8) {
                        rx_bit_cnt = 0;

                        if (state == RX_LEN) {
                            if (len_idx == 0) {
                                frame_len = ((ap_uint<16>)b) << 8;
                                len_idx = 1;
                            } else {
                                ap_uint<16> len = frame_len | (ap_uint<16>)b;
                                frame_len = len;
                                if (len == 0 || len > MAX_PAYLOAD) {
                                    state = HUNT;        // implausible length
                                    n_hdr++;
                                } else {
                                    state = RX_PAYLOAD;
                                    payload_cnt = 0;
                                }
                            }
                        } else { // RX_PAYLOAD
                            ap_uint<8> d = b ^ whiten;
                            bool last_byte = (payload_cnt == frame_len - 1);
                            if (!t_check) {
                                byte_stream_t o;
                                o.data = d;
                                o.keep = -1;
                                o.strb = -1;
                                o.last = last_byte ? 1 : 0;
                                M_AXIS.write(o);
                            } else if (payload_cnt < MODEM_TEST_HDR) {
                                // sequence number; account for missing frames once complete
                                ap_uint<32> sq = (t_seq << 8) | (ap_uint<32>)d;
                                t_seq = sq;
                                if (payload_cnt == MODEM_TEST_HDR - 1) {
                                    ap_uint<32> gap = sq - t_last - 1;
                                    if (t_have && gap < 1000) n_tlost += gap;  // ignore corrupt seq
                                    t_last = sq;
                                    t_have = true;
                                }
                            } else {
                                // PRBS part: compare with the local generator
                                ap_uint<15> st = t_prbs; ap_uint<8> pb = 0;
                                for (int k = 0; k < 8; k++) {
#pragma HLS UNROLL
                                    ap_uint<1> nb = st[14] ^ st[13];
                                    st = (st << 1) | nb;
                                    pb = (pb << 1) | nb;
                                }
                                t_prbs = st;
                                ap_uint<8> x = d ^ pb;
                                ap_uint<4> e = 0;
                                for (int k = 0; k < 8; k++) {
#pragma HLS UNROLL
                                    e += x[k];
                                }
                                n_terrs += e;
                                n_tbits += 8;
                            }
                            payload_cnt++;
                            if (payload_cnt == frame_len) {       // frame done
                                state = HUNT;
                                n_frames++;
                                if (t_check) n_tframes++;
                            }
                        }
                    }
                }
            }
        }
    }
    bool hunting_now = (state == HUNT);         // -> stage 2 (next clock)

    // -------- stage 2: half-bit DPLL (bang-bang) + majority vote --------
    // Works on the level sliced one clock earlier (s1_level).
    ap_uint<1> level = s1_level;
    ap_uint<1> edge  = (level != prev_level) ? 1 : 0;
    prev_level = level;
    ap_uint<6> acc_now = acc + level;
    // Each edge votes: counter ahead (edge seen early in our half-bit) or
    // behind (edge late in our half-bit, i.e. it belongs to the next one).
    // The vote is integrated and the counter moves one sample only when
    // enough edges agree, so isolated noise edges do not jerk the timing.
    // Hang-up guard: the vote has a second balance point with the edges in the
    // MIDDLE of our half-bit. There, rising and falling edges that land one
    // sample apart (e.g. cnt 7 and 8) vote in opposite directions and cancel,
    // so on a clean, noise-free signal the counter can stay half a half-bit
    // off and the payload slips a few bytes after sync. Noise used to hide it.
    // While hunting (preamble), mid_run edges in a row in the middle zone snap
    // the counter straight to the last one. A real hang-up puts every edge
    // there; noise puts only scattered ones, so it does not trigger a snap.
    // Inside a frame the vote alone runs.
    const bool mid_edge = (cnt >= half_osr - 2) && (cnt <= half_osr + 1);
    ap_uint<7> nxt = cnt + 1;                     // default advance
    bool snap = false;
    if (edge) {
        if (s3_hunting && mid_edge) { if (mid_cnt < 7) mid_cnt++; }
        else                        { mid_cnt = 0; }
        snap = (mid_run != 0) && (mid_cnt >= mid_run);
    }
    if (snap) {
        nxt = osr + 1;                            // close this half-bit now; the
        lf  = 0;                                  // edge sample becomes cnt 0
        mid_cnt = 0;
    } else if (edge && cnt != 0) {
        ap_int<4> lim = s3_hunting ? (ap_int<4>)lf_hunt : (ap_int<4>)lf_frame;
        if (lim < 1) lim = 1;
        ap_int<4> lf_n = lf + ((cnt < half_osr) ? 1 : -1);
        if (lf_n >= lim)       { nxt = cnt;     lf_n = 0; }   // ahead -> retard
        else if (lf_n <= -lim) { nxt = cnt + 2; lf_n = 0; }   // behind -> advance
        lf = lf_n;
    }
    bool boundary = false;
    if (nxt >= osr) { nxt -= osr; boundary = true; }
    cnt = nxt;

    ap_uint<1> hb_val = 0;
    s2_boundary = boundary;                       // -> stage 3 (next clock)
    if (boundary) {
        hb_val = (acc_now > half_osr) ? 1 : 0;    // majority HIGH over the half-bit
        acc = 0;
    } else {
        acc = acc_now;
    }
    s2_hb = hb_val;
    s3_hunting = hunting_now;   // update only after stage 2 has read the old value

    // -------- read one ADC sample --------
    sample_stream_t in = S_AXIS.read();
    ap_int<16> sample = in.data;

    // -------- stage 1: detect + slice --------
#if LINE_MODE == LINE_MODE_OOK
    // Fs/4 carrier: consecutive samples are ~90 degrees apart, so
    // max(|x[n]|,|x[n-1]|) + min/2 approximates the envelope (within ~12%)
    // whatever the carrier phase.
    ap_uint<16> a0 = (sample < 0) ? (ap_uint<16>)(-sample) : (ap_uint<16>)sample;
    ap_uint<16> a1 = (x_prev < 0) ? (ap_uint<16>)(-x_prev) : (ap_uint<16>)x_prev;
    x_prev = sample;
    ap_uint<16> mx = (a0 > a1) ? a0 : a1;
    ap_uint<16> mn = (a0 > a1) ? a1 : a0;
    ap_uint<17> env_raw = (ap_uint<17>)mx + (ap_uint<17>)(mn >> 1);
    // 4-sample boxcar (a quarter half-bit): ~6 dB less noise on the decision
    ap_uint<19> env_sum = (ap_uint<19>)env_raw + env_d1 + env_d2 + env_d3;
    env_d3 = env_d2; env_d2 = env_d1; env_d1 = env_raw;
    ap_uint<17> env = env_sum >> 2;

    // Decay by peak/2^peak_shift but at least 1 count, otherwise the decay
    // stalls at 2^peak_shift-1 and a past strong burst keeps the threshold
    // (~511) above any weaker signal forever.
    ap_uint<17> dec = peak >> peak_shift;
    if (dec == 0 && peak != 0) dec = 1;
    if (env > peak) peak = env;
    else            peak = peak - dec;
    ap_uint<17> thr = peak >> 1;
    if (thr < squelch) thr = squelch;
    ap_uint<1> slice = (env > thr) ? 1 : 0;

    // Received-power telemetry: mean envelope over the "carrier on" samples
    // of the last full window (sum and count, the processor divides).
    // For a laser link this follows the received optical power h(t).
    {
        ap_uint<5> sh = (env_shift > 15) ? (ap_uint<5>)15 : env_shift;
        if (slice) { on_sum += env; on_cnt++; }
        win++;
        if (win >> sh) {                         // window of 2^sh samples done
            lat_sum = on_sum; lat_cnt = on_cnt;
            on_sum = 0; on_cnt = 0; win = 0;
        }
    }
    *env_peak = peak;
#else
    *env_peak = 0;
    dc = dc + ((sample - dc) >> DC_SHIFT);       // slow DC track (~0 when AC-coupled)
    ap_uint<1> slice = (sample > dc) ? 1 : 0;
#endif
    s1_level = slice;                             // -> stage 2 (next clock)

    *sync_hits = n_sync;   *frames_out = n_frames; *hdr_rejects = n_hdr;
    *viol_count = n_viol;  *test_frames = n_tframes; *test_lost = n_tlost;
    *test_bits = n_tbits;  *test_errs = n_terrs;
    *env_on_sum = lat_sum; *env_on_cnt = lat_cnt;
}
