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
//     length field), then transmit. Between/behind that, the line idles at 0.
//   * ap_ctrl_none + while(1) + II=1 makes this a continuous free-running block.
// ============================================================================

enum tx_phase_t { FILLING, TX_PREAMBLE, TX_SYNC, TX_LENGTH, TX_PAYLOAD };

void manchester_mod_0(hls::stream<byte_stream_t>&   S_AXIS,
                      hls::stream<sample_stream_t>& M_AXIS) {
#pragma HLS INTERFACE axis port=S_AXIS
#pragma HLS INTERFACE axis port=M_AXIS
#pragma HLS INTERFACE ap_ctrl_none port=return

    // ---- persistent datapath state (function never returns) ----
    ap_uint<8>  pkt_buf[MAX_PAYLOAD];
#pragma HLS BIND_STORAGE variable=pkt_buf type=ram_2p impl=bram

    tx_phase_t  phase      = FILLING;
    ap_uint<16> fill_idx   = 0;      // bytes captured so far this packet
    ap_uint<16> frame_len  = 0;      // payload length of the frame being sent
    ap_uint<16> sect_idx   = 0;      // byte index within the current section
    ap_uint<8>  cur_byte   = 0;      // byte currently being shifted out (MSB first)
    ap_uint<3>  bit_idx    = 0;      // 0..7, which bit of cur_byte
    ap_uint<1>  half       = 0;      // 0 = first half-bit, 1 = second half-bit
    ap_uint<6>  osr_idx    = 0;      // 0..OSR-1, sample within the half-bit
    bool        byte_start = true;   // need to load a fresh byte?

    while (true) {
#pragma HLS PIPELINE II=1

        sample_stream_t out;
        out.keep = -1;               // all bytes valid
        out.strb = -1;
        out.last = 0;                // DAC stream is continuous: no packet boundary
        ap_int<16> sample = IDLE_LEVEL;

        if (phase == FILLING) {
            // Capture one incoming payload byte per clock (non-blocking).
            if (!S_AXIS.empty()) {
                byte_stream_t in = S_AXIS.read();
                if (fill_idx < MAX_PAYLOAD) {
                    pkt_buf[fill_idx] = in.data;
                    fill_idx++;
                }
                if (in.last) {                 // whole packet is now buffered
                    frame_len  = fill_idx;
                    sect_idx   = 0;
                    bit_idx    = 0;
                    half       = 0;
                    osr_idx    = 0;
                    byte_start = true;
                    phase      = TX_PREAMBLE;
                }
            }
            // sample stays at IDLE_LEVEL while we wait / fill
        } else {
            // -------- transmitting a frame --------
            if (byte_start) {
                switch (phase) {
                    case TX_PREAMBLE:
                        cur_byte = PREAMBLE_BYTE;
                        break;
                    case TX_SYNC:
                        cur_byte = (sect_idx == 0) ? (ap_uint<8>)(SYNC_WORD >> 8)
                                                   : (ap_uint<8>)(SYNC_WORD & 0xFF);
                        break;
                    case TX_LENGTH:
                        cur_byte = (sect_idx == 0) ? (ap_uint<8>)(frame_len >> 8)
                                                   : (ap_uint<8>)(frame_len & 0xFF);
                        break;
                    default: // TX_PAYLOAD
                        cur_byte = (ap_uint<8>)(pkt_buf[sect_idx] ^ DECOUPLING_MASK);
                        break;
                }
                byte_start = false;
            }

            // Manchester level for this half-bit (MSB-first bit order).
            ap_uint<1> b = cur_byte[7 - bit_idx];
            sample = (b ^ half) ? (ap_int<16>)MANCH_LOW : (ap_int<16>)MANCH_HIGH;

            // Advance sample -> half-bit -> bit -> byte -> section.
            if (osr_idx == OSR - 1) {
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
                                default:          phase = FILLING;    break; // frame done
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
    }
}