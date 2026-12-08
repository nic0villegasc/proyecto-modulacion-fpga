#ifndef MANCHESTER_HLS_H
#define MANCHESTER_HLS_H

#include "ap_int.h"
#include "ap_axi_sdata.h"
#include "hls_stream.h"

// ============================================================================
//  Shared contract for the Manchester modulator / demodulator (Vitis HLS)
//  The modulator emits exactly what the demodulator expects, so every value
//  in this file MUST be identical in both builds. Keep it in one header.
// ============================================================================

// ---------- AXI4-Stream types ----------
// Payload side  -> faces the AXI DMA. Bytes, carries TLAST at packet boundaries.
typedef ap_axiu<8, 0, 0, 0>  byte_stream_t;
// Converter side -> faces the RFDC. Signed 16-bit samples = 2 bytes per beat.
// This is what makes TDATA_NUM_BYTES match s00_axis / m20_axis (the 4-vs-2 warning).
typedef ap_axis<16, 0, 0, 0> sample_stream_t;

// ---------- Line coding / oversampling ----------
// Stage A runs 1 sample per clock.  bit_rate = Fs / (2 * OSR).
//   Fs = 153.6 MHz, OSR = 16  ->  ~4.8 Mbit/s   (16 samples per half-bit: very robust)
//   OSR = 8  -> ~9.6 Mbit/s,   OSR = 4 -> ~19.2 Mbit/s (about the 1-sample/clock ceiling)
// Getting to 150 Mbit/s is Stage C: it needs super-sample-rate (N samples/clock),
// which is a rewrite of the demod inner loop only -- not of this framing.
#define OSR             16

#define AMPLITUDE       16384        // +/- digital DAC amplitude (headroom below full-scale)
#define IDLE_LEVEL      0            // between-frame level (DC-balanced idle)
#define MANCH_HIGH      ( AMPLITUDE)
#define MANCH_LOW       (-AMPLITUDE)

// ---------- Frame format:  [preamble][sync][length][payload] ----------
#define PREAMBLE_BYTE   0x00         // all-zero bits -> clean square wave at the half-bit
                                     // rate, ideal for the demod's timing lock
#define PREAMBLE_LEN    8            // number of preamble bytes

#define SYNC_WORD       0x8FD3       // 16-bit frame-start marker (must not look like preamble);
                                     // also lets the RX resolve mid-bit phase
#define SYNC_LEN        2            // sync bytes (SYNC_WORD, big-endian)

#define LEN_BYTES       2            // payload length field, 16-bit big-endian
#define MAX_PAYLOAD     2048         // TX/RX packet buffer (>= largest UDP payload you send)

#define DECOUPLING_MASK 0xCA         // payload is XOR'd with this to avoid long constant runs;
                                     // set to 0x00 to disable (demod must use the same value)

// Manchester convention: data '1' = low->high mid-bit, '0' = high->low mid-bit.
// Compact form used by the modulator:  half-bit level = (bit ^ half) ? LOW : HIGH

#endif // MANCHESTER_HLS_H