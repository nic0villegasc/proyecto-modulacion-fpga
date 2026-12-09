#include "manchester_hls.h"

// ============================================================================
//  Manchester modulator  (Vitis HLS, free-running streaming IP)
//
//  Payload bytes in  (S_AXIS, 8-bit, TLAST = end of packet)
//  DAC samples out    (M_AXIS, signed 16-bit, one sample every clock)
//
//  Design rules that matter for the RFDC:
//   * The DAC side cannot be back-pressured, so we emit EXACTLY one sample per
//     clock, always -- an idle level between frames, encoded samples during a
//     frame. Never a gap.
//   * We buffer a whole packet first (so we know its length before sending the
//     length field), then transmit. Between frames the line idles.
//   * ap_ctrl_none + function-level PIPELINE II=1 + static state makes this a
//     free-running block in hardware, and lets a C testbench step it one
//     clock per call (the old while(1) form could not be simulated).
// ============================================================================

enum tx_phase_t { FILLING, TX_PREAMBLE, TX_SYNC, TX_LENGTH, TX_PAYLOAD };

void manchester_mod_0(hls::stream<byte_stream_t>&   S_AXIS,
                      hls::stream<sample_stream_t>& M_AXIS,
                      ap_uint<6>  osr,
                      ap_uint<15> tx_amp,
                      ap_uint<8>  whiten,
                      ap_uint<1>  test_mode,
                      ap_uint<16> test_len,
                      ap_uint<32> test_gap,
                      cnt32_t    *tx_frames) {
#pragma HLS INTERFACE axis port=S_AXIS
#pragma HLS INTERFACE axis port=M_AXIS
#pragma HLS INTERFACE s_axilite port=osr       bundle=ctrl
#pragma HLS INTERFACE s_axilite port=tx_amp    bundle=ctrl
#pragma HLS INTERFACE s_axilite port=whiten    bundle=ctrl
#pragma HLS INTERFACE s_axilite port=test_mode bundle=ctrl
#pragma HLS INTERFACE s_axilite port=test_len  bundle=ctrl
#pragma HLS INTERFACE s_axilite port=test_gap  bundle=ctrl
#pragma HLS INTERFACE s_axilite port=tx_frames bundle=ctrl
#pragma HLS INTERFACE ap_ctrl_none port=return
#pragma HLS PIPELINE II=1

    // ---- persistent datapath state ----
    static ap_uint<8>  pkt_buf[MAX_PAYLOAD];
#pragma HLS BIND_STORAGE variable=pkt_buf type=ram_2p impl=bram

    static tx_phase_t  phase      = FILLING;
    static ap_uint<16> fill_idx   = 0;     // bytes captured so far this packet
    static ap_uint<16> frame_len  = 0;     // payload length of the frame being sent
    static ap_uint<16> sect_idx   = 0;     // byte index within the current section
    static ap_uint<8>  cur_byte   = 0;     // byte being shifted out (MSB first)
    static ap_uint<3>  bit_idx    = 0;     // 0..7, which bit of cur_byte
    static ap_uint<1>  half       = 0;     // 0 = first half-bit, 1 = second
    static ap_uint<6>  osr_idx    = 0;     // 0..OSR-1, sample within the half-bit
    static bool        byte_start = true;  // need to load a fresh byte?
    static ap_uint<2>  car_ph     = 0;     // Fs/4 carrier phase (free-running)
    // Runtime settings are latched at the start of each frame, so a register
    // write never changes the waveform in the middle of a frame.
    static ap_uint<6>  osr_l      = OSR;
    static ap_uint<15> amp_l      = AMPLITUDE;
    static ap_uint<8>  white_l    = DECOUPLING_MASK;
    // Test frames (test_mode): [seq32][PRBS-15 ...], see modem_defaults.h
    static bool        test_frame = false; // frame being sent is a test frame
    static ap_uint<32> test_seq   = 0;
    static ap_uint<15> prbs       = MODEM_PRBS_SEED;
    static ap_uint<32> gap_cnt    = 0;
    static cnt32_t     n_tx       = 0;

    sample_stream_t out;
    out.keep = -1;                   // all bytes valid
    out.strb = -1;
    out.last = 0;                    // DAC stream is continuous: no packet boundary
    ap_int<16> sample = IDLE_LEVEL;

    const ap_int<16> amp = (ap_int<16>)amp_l;
#if LINE_MODE == LINE_MODE_OOK
    // Carrier = +A,+A,-A,-A: a pure Fs/4 tone, sqrt(2)*A peak-equivalent.
    ap_int<16> carrier = car_ph[1] ? (ap_int<16>)(-amp) : amp;
#endif
    car_ph++;

    if (phase == FILLING) {
        bool start = false;
        if (test_mode) {
            // Test frames: drop any DMA data, start a frame every test_gap clocks.
            if (!S_AXIS.empty()) S_AXIS.read();
            if (gap_cnt >= test_gap) {
                ap_uint<16> L = test_len;
                if (L < MODEM_TEST_LEN_MIN) L = MODEM_TEST_LEN_MIN;
                if (L > MAX_PAYLOAD)        L = MAX_PAYLOAD;
                frame_len  = L;
                test_frame = true;
                start      = true;
            } else {
                gap_cnt++;
            }
        } else if (!S_AXIS.empty()) {
            // Capture one incoming payload byte per clock (non-blocking).
            byte_stream_t in = S_AXIS.read();
            if (fill_idx < MAX_PAYLOAD) {
                pkt_buf[fill_idx] = in.data;
                fill_idx++;
            }
            if (in.last) {                 // whole packet is now buffered
                frame_len  = fill_idx;
                fill_idx   = 0;
                test_frame = false;
                start      = true;
            }
        }
        if (start) {
            sect_idx   = 0;
            bit_idx    = 0;
            half       = 0;
            osr_idx    = 0;
            byte_start = true;
            gap_cnt    = 0;
            prbs       = MODEM_PRBS_SEED;
            ap_uint<6> o = osr;
            if (o < MODEM_OSR_MIN) o = MODEM_OSR_MIN;
            if (o > MODEM_OSR_MAX) o = MODEM_OSR_MAX;
            osr_l      = o;
            amp_l      = (tx_amp > MODEM_TX_AMP_MAX) ? (ap_uint<15>)MODEM_TX_AMP_MAX : tx_amp;
            white_l    = whiten;
            n_tx++;
            phase      = TX_PREAMBLE;
        }
        // sample stays at IDLE_LEVEL while we wait / fill
    } else {
        // -------- transmitting a frame --------
        ap_uint<8> byte_now = cur_byte;
        if (byte_start) {
            switch (phase) {
                case TX_PREAMBLE:
                    byte_now = PREAMBLE_BYTE;
                    break;
                case TX_SYNC:
                    byte_now = (sect_idx == 0) ? (ap_uint<8>)(SYNC_WORD >> 8)
                                               : (ap_uint<8>)(SYNC_WORD & 0xFF);
                    break;
                case TX_LENGTH:
                    byte_now = (sect_idx == 0) ? (ap_uint<8>)(frame_len >> 8)
                                               : (ap_uint<8>)(frame_len & 0xFF);
                    break;
                default: { // TX_PAYLOAD
                    ap_uint<8> d;
                    if (!test_frame) {
                        d = pkt_buf[sect_idx];
                    } else if (sect_idx < MODEM_TEST_HDR) {
                        d = test_seq >> (8 * (MODEM_TEST_HDR - 1 - sect_idx));  // seq, big endian
                    } else {
                        ap_uint<15> st = prbs; ap_uint<8> pb = 0;
                        for (int k = 0; k < 8; k++) {
#pragma HLS UNROLL
                            ap_uint<1> nb = st[14] ^ st[13];
                            st = (st << 1) | nb;
                            pb = (pb << 1) | nb;
                        }
                        prbs = st;
                        d = pb;
                    }
                    byte_now = d ^ white_l;
                    break;
                }
            }
            cur_byte   = byte_now;
            byte_start = false;
        }

        // Manchester half-bit (MSB-first bit order): "on" = !(bit ^ half).
        ap_uint<1> b  = byte_now[7 - bit_idx];
        bool       on = ((b ^ half) == 0);
#if LINE_MODE == LINE_MODE_OOK
        sample = on ? carrier : (ap_int<16>)IDLE_LEVEL;
#else
        sample = on ? amp : (ap_int<16>)(-amp);
#endif

        // Advance sample -> half-bit -> bit -> byte -> section.
        if (osr_idx == osr_l - 1) {
            osr_idx = 0;
            if (half == 1) {
                half = 0;
                if (bit_idx == 7) {
                    bit_idx    = 0;
                    byte_start = true;
                    sect_idx++;
                    ap_uint<16> sect_len =
                        (phase == TX_PREAMBLE) ? (ap_uint<16>)PREAMBLE_LEN :
                        (phase == TX_SYNC)     ? (ap_uint<16>)SYNC_LEN    :
                        (phase == TX_LENGTH)   ? (ap_uint<16>)LEN_BYTES   :
                                                 frame_len;   // TX_PAYLOAD
                    if (sect_idx >= sect_len) {
                        sect_idx = 0;
                        switch (phase) {
                            case TX_PREAMBLE: phase = TX_SYNC;    break;
                            case TX_SYNC:     phase = TX_LENGTH;  break;
                            case TX_LENGTH:   phase = TX_PAYLOAD; break;
                            default:          phase = FILLING;          // frame done
                                              if (test_frame) test_seq++;
                                              break;
                        }
                    }
                } else {
                    bit_idx++;
                }
            } else {
                half = 1;
            }
        } else {
            osr_idx++;
        }
    }

    out.data = sample;
    M_AXIS.write(out);
    *tx_frames = n_tx;
}
