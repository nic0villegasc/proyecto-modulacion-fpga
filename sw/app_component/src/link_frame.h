#ifndef LINK_FRAME_H
#define LINK_FRAME_H
/* ---------------------------------------------------------------------------
 * Radio-frame integrity check shared by the board firmware (udp_dma_bridge.c)
 * and the PC link simulator (sw/sim/virtual_link.cpp).
 *
 * The Manchester link itself has no error detection: the demodulator always
 * emits a frame, even a corrupted one, and lwIP would then wrap it in a UDP
 * packet with a fresh (valid) checksum. So the TX side appends a CRC-32 to
 * every UDP payload before it goes on air, and the RX side drops frames whose
 * CRC does not match and strips it from those that do.
 *
 *   on air:  [ UDP payload (1..LINK_MAX_UDP_PAYLOAD) ][ CRC-32, little endian ]
 *
 * CRC-32 is the IEEE 802.3 one (reflected, poly 0xEDB88320, init/xorout
 * 0xFFFFFFFF), i.e. zlib.crc32() in Python.
 * ------------------------------------------------------------------------- */
#include <stdint.h>
#include <stddef.h>

#define LINK_CRC_BYTES        4
#define LINK_MAX_FRAME        1460   /* = MAX_PAYLOAD in sw/hls_common/manchester_hls.h */
#define LINK_MAX_UDP_PAYLOAD  (LINK_MAX_FRAME - LINK_CRC_BYTES)

static inline uint32_t link_crc32(const uint8_t *p, size_t n)
{
    static uint32_t table[256];
    static int ready = 0;
    uint32_t c;
    size_t i;
    if (!ready) {
        for (uint32_t k = 0; k < 256; k++) {
            c = k;
            for (int b = 0; b < 8; b++) c = (c & 1) ? 0xEDB88320u ^ (c >> 1) : c >> 1;
            table[k] = c;
        }
        ready = 1;
    }
    c = 0xFFFFFFFFu;
    for (i = 0; i < n; i++) c = table[(c ^ p[i]) & 0xFF] ^ (c >> 8);
    return c ^ 0xFFFFFFFFu;
}

/* Append the CRC after len payload bytes; buf must hold len + 4 bytes.
 * Returns the frame length to transmit. */
static inline size_t link_frame_seal(uint8_t *buf, size_t len)
{
    uint32_t c = link_crc32(buf, len);
    buf[len + 0] = (uint8_t)(c);
    buf[len + 1] = (uint8_t)(c >> 8);
    buf[len + 2] = (uint8_t)(c >> 16);
    buf[len + 3] = (uint8_t)(c >> 24);
    return len + LINK_CRC_BYTES;
}

/* Check a received frame. Returns the payload length (frame minus CRC), or
 * -1 if the frame is too short or the CRC does not match. */
static inline int link_frame_check(const uint8_t *buf, size_t len)
{
    uint32_t got;
    if (len <= LINK_CRC_BYTES || len > LINK_MAX_FRAME) return -1;
    len -= LINK_CRC_BYTES;
    got = (uint32_t)buf[len] | ((uint32_t)buf[len + 1] << 8) |
          ((uint32_t)buf[len + 2] << 16) | ((uint32_t)buf[len + 3] << 24);
    return (got == link_crc32(buf, len)) ? (int)len : -1;
}

#endif /* LINK_FRAME_H */
