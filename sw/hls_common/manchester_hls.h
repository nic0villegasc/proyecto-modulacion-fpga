#ifndef MANCHESTER_HLS_H
#define MANCHESTER_HLS_H

#include "ap_int.h"
#include "ap_axi_sdata.h"
#include "hls_stream.h"
#include "../app_component/src/modem_defaults.h"   // runtime-setting defaults (plain C)

// ============================================================================
//  Shared contract for the Manchester modulator / demodulator (Vitis HLS)
//  The ONE copy of this header lives in sw/hls_common/. The modulator and
//  demodulator folders only forward to it, so both IPs can never disagree.
// ============================================================================

// ---------- AXI4-Stream types ----------
// Payload side  -> faces the AXI DMA. Bytes, carries TLAST at packet boundaries.
typedef ap_axiu<8, 0, 0, 0>  byte_stream_t;
// Converter side -> faces the RFDC. Signed 16-bit samples = 2 bytes per beat.
typedef ap_axis<16, 0, 0, 0> sample_stream_t;

// ---------- Line coding ----------
// LINE_MODE_OOK (default): each Manchester half-bit switches a carrier at
//   Fs/4 (38.4 MHz) on or off. The RFSoC 4x2 DAC/ADC SMAs are AC-coupled
//   through baluns rated 10 MHz-10 GHz, so plain baseband Manchester
//   (energy mostly < 10 MHz at 4.8 Mbit/s) does not survive a board-to-board
//   cable. The carrier puts the energy at 33-43 MHz, and the receiver detects
//   the envelope, so carrier phase, the two boards' clock offset and cable
//   polarity do not matter.
// LINE_MODE_BASEBAND: the original bipolar +/-A Manchester waveform. Kept for
//   comparison and for DC-coupled setups; the receiver also accepts an inverted
//   cable in this mode.
#define LINE_MODE_BASEBAND 0
#define LINE_MODE_OOK      1
#ifndef LINE_MODE
#define LINE_MODE          LINE_MODE_OOK
#endif

// ---------- Oversampling ----------
// One sample per clock. bit_rate = Fs / (2 * OSR).
//   Fs = 153.6 MHz, OSR = 16 -> 4.8 Mbit/s (16 samples per half-bit).
// In OOK mode each half-bit holds OSR/4 carrier cycles, so OSR must be a
// multiple of 4.
#ifndef OSR
#define OSR             MODEM_OSR_DEFAULT   // compile-time default; runtime: osr register
#endif

#define AMPLITUDE       MODEM_TX_AMP_DEFAULT // default +/- DAC amplitude (-6 dBFS); runtime: tx_amp
#define IDLE_LEVEL      0            // between-frame level (carrier off / 0 V)
#define MANCH_HIGH      ( AMPLITUDE)
#define MANCH_LOW       (-AMPLITUDE)

// ---------- Frame format:  [preamble][sync][length][payload] ----------
#define PREAMBLE_BYTE   0x00         // all-zero bits -> clean square wave at the
                                     // half-bit rate, for the RX timing lock
#define PREAMBLE_LEN    8            // number of preamble bytes

#define SYNC_WORD       0x8FD3       // 16-bit frame-start marker (must not look
                                     // like preamble); also resolves the
                                     // mid-bit phase
#define SYNC_LEN        2            // sync bytes (SYNC_WORD, big-endian)

#define LEN_BYTES       2            // payload length field, 16-bit big-endian
// Largest payload per frame. Matches the PS bridge's DMA RX buffer
// (MAX_PKT_LEN in udp_dma_bridge.c): a longer frame could not be delivered in
// one DMA buffer, so the RX rejects it and the TX truncates it.
#define MAX_PAYLOAD     1460

#define DECOUPLING_MASK MODEM_WHITEN_DEFAULT         // payload is XOR'd with this to avoid long
                                     // constant runs; 0x00 disables it (both
                                     // sides must match)

// Manchester convention: data '1' = low->high mid-bit, '0' = high->low.
// half-bit "on" (HIGH / carrier on) = !(bit ^ half)

// ---------- Top-level functions (one call = one clock = one sample) ----------
// The scalar arguments are AXI-Lite control registers (bundle "ctrl"): the
// processor reads/writes them at runtime (firmware control.c). Inputs are
// settings, pointer arguments are counters/telemetry the core updates.
typedef ap_uint<32> cnt32_t;

void manchester_mod_0(hls::stream<byte_stream_t>&   S_AXIS,
                      hls::stream<sample_stream_t>& M_AXIS,
                      ap_uint<6>  osr,        // samples per half-bit (MODEM_OSR_MIN..MAX)
                      ap_uint<15> tx_amp,     // carrier amplitude, DAC counts
                      ap_uint<8>  whiten,     // payload XOR mask
                      ap_uint<1>  test_mode,  // 1 = send PRBS test frames, ignore DMA data
                      ap_uint<16> test_len,   // test frame payload bytes
                      ap_uint<32> test_gap,   // idle clocks between test frames
                      cnt32_t    *tx_frames); // frames sent (data or test)

void manchester_demod_0(hls::stream<sample_stream_t>& S_AXIS,
                        hls::stream<byte_stream_t>&   M_AXIS,
                        ap_uint<6>  osr,
                        ap_uint<16> squelch,     // min envelope threshold
                        ap_uint<4>  peak_shift,  // peak-hold decay 2^-n per sample
                        ap_uint<3>  lf_hunt,     // timing loop gain while hunting
                        ap_uint<3>  lf_frame,    // ... inside a frame
                        ap_uint<3>  mid_run,     // hang-up guard (0 = off)
                        ap_uint<3>  sync_tol,    // max sync Hamming distance
                        ap_uint<8>  whiten,
                        ap_uint<1>  test_mode,   // 1 = check PRBS test frames, no DMA output
                        ap_uint<5>  env_shift,   // telemetry window 2^n samples
                        cnt32_t *sync_hits,      // frame starts found
                        cnt32_t *frames_out,     // frames completed (TLAST sent / test checked)
                        cnt32_t *hdr_rejects,    // header violation or bad length
                        cnt32_t *viol_count,     // Manchester violations inside payloads
                        cnt32_t *test_frames,    // test frames checked
                        cnt32_t *test_lost,      // test frames missing (sequence gaps)
                        cnt32_t *test_bits,      // payload bits compared (PRBS part)
                        cnt32_t *test_errs,      // of which wrong
                        cnt32_t *env_on_sum,     // telemetry: sum of envelope over "on" samples
                        cnt32_t *env_on_cnt,     //   ... and their number, last full window
                        cnt32_t *env_peak);      // current peak-hold value

#ifndef __SYNTHESIS__
// ---------- testbench helpers (C simulation only) ----------
// Register values with their power-on defaults, and one-clock step functions,
// so testbenches and the link simulator do not repeat the long argument lists.
struct ModCtrl {
    ap_uint<6> osr = MODEM_OSR_DEFAULT; ap_uint<15> tx_amp = MODEM_TX_AMP_DEFAULT;
    ap_uint<8> whiten = MODEM_WHITEN_DEFAULT; ap_uint<1> test_mode = 0;
    ap_uint<16> test_len = MODEM_TEST_LEN_DEFAULT; ap_uint<32> test_gap = MODEM_TEST_GAP_DEFAULT;
    cnt32_t tx_frames = 0;
};
struct DemodCtrl {
    ap_uint<6> osr = MODEM_OSR_DEFAULT; ap_uint<16> squelch = MODEM_SQUELCH_DEFAULT;
    ap_uint<4> peak_shift = MODEM_PEAK_SHIFT_DEFAULT;
    ap_uint<3> lf_hunt = MODEM_LF_HUNT_DEFAULT, lf_frame = MODEM_LF_FRAME_DEFAULT;
    ap_uint<3> mid_run = MODEM_MID_RUN_DEFAULT, sync_tol = MODEM_SYNC_TOL_DEFAULT;
    ap_uint<8> whiten = MODEM_WHITEN_DEFAULT; ap_uint<1> test_mode = 0;
    ap_uint<5> env_shift = MODEM_ENV_SHIFT_DEFAULT;
    cnt32_t sync_hits = 0, frames_out = 0, hdr_rejects = 0, viol_count = 0,
            test_frames = 0, test_lost = 0, test_bits = 0, test_errs = 0,
            env_on_sum = 0, env_on_cnt = 0, env_peak = 0;
};
typedef void (*mod_fn_t)(hls::stream<byte_stream_t>&, hls::stream<sample_stream_t>&,
                         ap_uint<6>, ap_uint<15>, ap_uint<8>, ap_uint<1>, ap_uint<16>,
                         ap_uint<32>, cnt32_t *);
typedef void (*demod_fn_t)(hls::stream<sample_stream_t>&, hls::stream<byte_stream_t>&,
                           ap_uint<6>, ap_uint<16>, ap_uint<4>, ap_uint<3>, ap_uint<3>,
                           ap_uint<3>, ap_uint<3>, ap_uint<8>, ap_uint<1>, ap_uint<5>,
                           cnt32_t *, cnt32_t *, cnt32_t *, cnt32_t *, cnt32_t *, cnt32_t *,
                           cnt32_t *, cnt32_t *, cnt32_t *, cnt32_t *, cnt32_t *);
static inline void mod_step(mod_fn_t f, ModCtrl &c, hls::stream<byte_stream_t> &in,
                            hls::stream<sample_stream_t> &out) {
    f(in, out, c.osr, c.tx_amp, c.whiten, c.test_mode, c.test_len, c.test_gap, &c.tx_frames);
}
static inline void demod_step(demod_fn_t f, DemodCtrl &c, hls::stream<sample_stream_t> &in,
                              hls::stream<byte_stream_t> &out) {
    f(in, out, c.osr, c.squelch, c.peak_shift, c.lf_hunt, c.lf_frame, c.mid_run, c.sync_tol,
      c.whiten, c.test_mode, c.env_shift, &c.sync_hits, &c.frames_out, &c.hdr_rejects,
      &c.viol_count, &c.test_frames, &c.test_lost, &c.test_bits, &c.test_errs,
      &c.env_on_sum, &c.env_on_cnt, &c.env_peak);
}
#endif

#endif // MANCHESTER_HLS_H
