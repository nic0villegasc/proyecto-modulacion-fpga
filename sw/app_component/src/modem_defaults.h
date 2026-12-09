#ifndef MODEM_DEFAULTS_H
#define MODEM_DEFAULTS_H
/* ---------------------------------------------------------------------------
 * Default values and limits of the modem's runtime settings.
 *
 * Plain C, shared by:
 *   - the HLS cores (sw/hls_common/manchester_hls.h): power-on defaults of
 *     the AXI-Lite control registers' testbench wrappers,
 *   - the board firmware (control.c): the settings table,
 *   - the PC link simulator (sw/sim/virtual_link.cpp).
 * One copy, so the three can never disagree.
 * ------------------------------------------------------------------------- */

/* Samples per Manchester half-bit. Bit rate = 153.6 MHz / (2 * osr):
 * 16 -> 4.8 Mbit/s, 8 -> 9.6 Mbit/s. OOK needs a multiple of 4 (whole
 * carrier cycles per half-bit). */
#define MODEM_OSR_DEFAULT        16
#define MODEM_OSR_MIN            8
#define MODEM_OSR_MAX            32

/* DAC amplitude of the carrier (+/- counts of 32767). 16384 = -6 dBFS. */
#define MODEM_TX_AMP_DEFAULT     16384
#define MODEM_TX_AMP_MAX         32000

/* Payload XOR mask against long constant runs. Both ends must match. */
#define MODEM_WHITEN_DEFAULT     0xCA

/* Receiver */
#define MODEM_SQUELCH_DEFAULT    200   /* min envelope threshold, ADC counts */
#define MODEM_PEAK_SHIFT_DEFAULT 10    /* peak-hold decay = peak / 2^n per sample */
#define MODEM_LF_HUNT_DEFAULT    2     /* timing loop: agreeing edges per step, hunting */
#define MODEM_LF_FRAME_DEFAULT   4     /*              ... inside a frame */
#define MODEM_MID_RUN_DEFAULT    4     /* hang-up guard: mid edges in a row */
#define MODEM_SYNC_TOL_DEFAULT   2     /* max sync-word Hamming distance */
#define MODEM_ENV_SHIFT_DEFAULT  14    /* telemetry window = 2^n samples (107 us) */

/* Built-in bit-error test (test_mode = 1).
 * The modulator sends test frames instead of DMA data:
 *   [seq, 32-bit big endian][PRBS-15 bytes ...]   (test_len bytes)
 * separated by test_gap idle clocks. The PRBS restarts at every frame
 * (seed MODEM_PRBS_SEED), so the receiver can check each frame on its own.
 * PRBS-15: x^15 + x^14 + 1, output bit = new bit, MSB-first bytes. */
#define MODEM_TEST_LEN_DEFAULT   1024
#define MODEM_TEST_LEN_MIN       8
#define MODEM_TEST_GAP_DEFAULT   2000
#define MODEM_PRBS_SEED          0x7FFF
#define MODEM_TEST_HDR           4     /* sequence number bytes */

/* Shared PRBS-15 byte generator (also used by the firmware/sim self-checks). */
static inline unsigned char modem_prbs_byte(unsigned *lfsr)
{
    unsigned s = *lfsr, b = 0;
    int i;
    for (i = 0; i < 8; i++) {
        unsigned nb = ((s >> 14) ^ (s >> 13)) & 1u;
        s = ((s << 1) | nb) & 0x7FFFu;
        b = (b << 1) | nb;
    }
    *lfsr = s;
    return (unsigned char)b;
}

#endif /* MODEM_DEFAULTS_H */
