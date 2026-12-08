#include "manchester_hls.h"

// ============================================================================
//  Manchester demodulator  (Vitis HLS, free-running streaming IP)
//
//  ADC samples in   (S_AXIS, signed 16-bit, one sample every clock from the RFDC)
//  Payload bytes out (M_AXIS, 8-bit, TLAST asserted on the last byte of a frame)
//
//  Pipeline, all inside one II=1 loop (one input sample per clock):
//    1. Slicer           - threshold each sample around a slow-tracked DC level.
//    2. Timing recovery  - bang-bang DPLL locks a half-bit counter to the edges;
//                          emits one half-bit decision (majority vote) per half-bit.
//    3. Frame sync       - correlate the half-bit stream against the sync word's
//                          half-bit signature (resolves BOTH frame start and the
//                          mid-bit phase that a square-wave preamble can't).
//    4. Deframe          - pair half-bits into bits, assemble bytes, read the
//                          length, un-XOR the payload, assert TLAST on the last byte.
//
//  Stage A assumptions: 1 sample/clock, OSR=16 (16 samples per half-bit). Reaching
//  150 Mbit/s is Stage C and rewrites ONLY stage 1-2 for N samples/clock (SSR);
//  stages 3-4 and the frame format are unchanged.
// ============================================================================

// ---- demod-only tuning (safe Stage-A defaults) ----
#define DC_SHIFT   6     // DC tracker time constant (larger = slower)
#define PRE_ARM    16    // consecutive preamble alternations before sync is armed
#define SYNC_TOL   2     // max Hamming distance for a sync match (0..few)

enum rx_state_t { HUNT, RX_LEN, RX_PAYLOAD };

void manchester_demod_0(hls::stream<sample_stream_t>& S_AXIS,
                        hls::stream<byte_stream_t>&   M_AXIS) {
#pragma HLS INTERFACE axis port=S_AXIS
#pragma HLS INTERFACE axis port=M_AXIS
#pragma HLS INTERFACE ap_ctrl_none port=return

    // ---- build the sync word's half-bit signature once (constant) ----
    // Each data bit -> 2 half-bits, H=1 / L=0:  '1' = (L,H)=(0,1),  '0' = (H,L)=(1,0).
    // First half-bit to arrive ends up in the MSB after the shift register fills.
    ap_uint<32> sync_pat = 0;
build_sync:
    for (int i = 0; i < SYNC_LEN * 8; i++) {
#pragma HLS UNROLL
        int shift = (SYNC_LEN * 8 - 1) - i;          // MSB-first bit of SYNC_WORD
        ap_uint<1> b  = (SYNC_WORD >> shift) & 0x1;
        ap_uint<1> fh = b ? 0 : 1;                   // first half-bit
        ap_uint<1> sh = b ? 1 : 0;                   // second half-bit
        sync_pat = (sync_pat << 1) | fh;
        sync_pat = (sync_pat << 1) | sh;
    }

    // ---- persistent state ----
    ap_int<16>  dc         = 0;      // tracked DC level for the slicer
    ap_uint<1>  prev_level = 0;
    ap_uint<6>  cnt        = 0;      // half-bit DPLL counter (0..OSR-1)
    ap_uint<6>  acc        = 0;      // count of HIGH samples in current half-bit

    rx_state_t  state      = HUNT;
    ap_uint<32> hb_shift   = 0;      // last 32 half-bits (for sync correlation)
    ap_uint<1>  last_hb    = 0;
    ap_uint<8>  pre_run    = 0;      // consecutive preamble alternations
    bool        armed      = false;  // preamble seen -> sync detection enabled

    ap_uint<1>  hb_parity  = 0;      // 0 = expecting first half-bit of a bit
    ap_uint<1>  first_half = 0;
    ap_uint<8>  rx_bits    = 0;      // byte being assembled (MSB first)
    ap_uint<4>  rx_bit_cnt = 0;
    ap_uint<1>  len_idx    = 0;      // which length byte (0 = high, 1 = low)
    ap_uint<16> frame_len  = 0;
    ap_uint<16> payload_cnt= 0;

    while (true) {
#pragma HLS PIPELINE II=1

        // -------- read one ADC sample --------
        sample_stream_t in = S_AXIS.read();
        ap_int<16> sample = in.data;

        // -------- 1. slice --------
        dc = dc + ((sample - dc) >> DC_SHIFT);       // slow DC track (~0 when AC-coupled)
        ap_uint<1> level = (sample > dc) ? 1 : 0;
        ap_uint<1> edge  = (level != prev_level) ? 1 : 0;
        prev_level = level;

        // -------- 2. half-bit DPLL (bang-bang) + majority vote --------
        acc = acc + level;
        ap_uint<7> nxt = cnt + 1;                     // default advance
        if (edge) {
            if (cnt != 0 && cnt < (OSR >> 1)) nxt = cnt;       // counter ahead -> retard
            else if (cnt >= (OSR >> 1))       nxt = cnt + 2;   // counter behind -> advance
            // cnt == 0 : edge is on time, keep default advance
        }
        bool boundary = false;
        if (nxt >= OSR) { nxt -= OSR; boundary = true; }
        cnt = nxt;

        ap_uint<1> hb_val   = 0;
        bool       hb_ready = false;
        if (boundary) {
            hb_val   = (acc > (OSR >> 1)) ? 1 : 0;   // majority HIGH over the half-bit
            hb_ready = true;
            acc = 0;
        }

        // -------- 3/4. framing + deframe (runs once per half-bit) --------
        if (hb_ready) {
            if (state == HUNT) {
                hb_shift = (hb_shift << 1) | hb_val;

                // arm on a run of clean preamble alternations (square wave)
                if (hb_val != last_hb) { if (pre_run < 255) pre_run++; }
                else                   { pre_run = 0; }
                last_hb = hb_val;
                if (pre_run >= PRE_ARM) armed = true;

                // correlate against the sync signature
                if (armed) {
                    ap_uint<32> diff = hb_shift ^ sync_pat;
                    ap_uint<6> ham = 0;
                    for (int i = 0; i < 32; i++) {
#pragma HLS UNROLL
                        ham += diff[i];
                    }
                    if (ham <= SYNC_TOL) {           // frame + phase locked
                        state       = RX_LEN;
                        hb_parity   = 0;
                        rx_bits     = 0;
                        rx_bit_cnt  = 0;
                        len_idx     = 0;
                        frame_len   = 0;
                        armed       = false;
                        pre_run     = 0;
                    }
                }
            } else {
                // RX_LEN or RX_PAYLOAD: pair half-bits into Manchester bits
                if (hb_parity == 0) {
                    first_half = hb_val;
                    hb_parity  = 1;
                } else {
                    hb_parity = 0;
                    ap_uint<1> bit = 0;
                    bool viol = false;
                    if      (first_half == 0 && hb_val == 1) bit = 1;   // L->H
                    else if (first_half == 1 && hb_val == 0) bit = 0;   // H->L
                    else                                     viol = true;

                    if (viol) {
                        state = HUNT;                // code violation -> resync
                    } else {
                        rx_bits = (rx_bits << 1) | bit;    // MSB first
                        rx_bit_cnt++;
                        if (rx_bit_cnt == 8) {
                            ap_uint<8> b = rx_bits;
                            rx_bit_cnt = 0;

                            if (state == RX_LEN) {
                                if (len_idx == 0) {
                                    frame_len = ((ap_uint<16>)b) << 8;
                                    len_idx = 1;
                                } else {
                                    frame_len |= b;
                                    if (frame_len == 0 || frame_len > MAX_PAYLOAD) {
                                        state = HUNT;            // implausible length
                                    } else {
                                        state = RX_PAYLOAD;
                                        payload_cnt = 0;
                                    }
                                }
                            } else { // RX_PAYLOAD
                                byte_stream_t o;
                                o.data = b ^ DECOUPLING_MASK;
                                o.keep = -1;
                                o.strb = -1;
                                o.last = (payload_cnt == frame_len - 1) ? 1 : 0;
                                M_AXIS.write(o);
                                payload_cnt++;
                                if (payload_cnt == frame_len) state = HUNT; // frame done
                            }
                        }
                    }
                }
            }
        }
    }
}