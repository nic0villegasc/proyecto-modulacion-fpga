#ifndef MANCHESTER_HLS_H
#define MANCHESTER_HLS_H

#include "ap_int.h"
#include "ap_axi_sdata.h"
#include "hls_stream.h"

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
#define OSR             16
#endif

#define AMPLITUDE       16384        // +/- digital DAC amplitude (-6 dBFS)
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

#define DECOUPLING_MASK 0xCA         // payload is XOR'd with this to avoid long
                                     // constant runs; 0x00 disables it (both
                                     // sides must match)

// Manchester convention: data '1' = low->high mid-bit, '0' = high->low.
// half-bit "on" (HIGH / carrier on) = !(bit ^ half)

// ---------- Top-level functions (one call = one clock = one sample) ----------
void manchester_mod_0(hls::stream<byte_stream_t>&   S_AXIS,
                      hls::stream<sample_stream_t>& M_AXIS);
void manchester_demod_0(hls::stream<sample_stream_t>& S_AXIS,
                        hls::stream<byte_stream_t>&   M_AXIS);

#endif // MANCHESTER_HLS_H
