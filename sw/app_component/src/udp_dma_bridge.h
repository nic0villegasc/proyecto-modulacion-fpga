#ifndef UDP_DMA_BRIDGE_H
#define UDP_DMA_BRIDGE_H

#include "lwip/err.h"
#include "xil_types.h"

/* Where demodulated frames are sent (the test PC). Both boards send here;
 * the PC tells them apart by source IP. */
#define BRIDGE_DEST_IP     "192.168.1.125"
#define BRIDGE_DEST_PORT   9001
#define BRIDGE_LISTEN_PORT 9000

/* Largest UDP payload carried in one radio frame. Must equal MAX_PAYLOAD in
 * sw/hls_common/manchester_hls.h and fit one RX DMA buffer (MAX_PKT_LEN). */
#define BRIDGE_MAX_PAYLOAD 1460

/* Frame counters (written by the bridge, read by main for LEDs/stats). */
typedef struct {
    volatile u32 tx_frames;      /* UDP packets handed to the modulator DMA   */
    volatile u32 tx_dropped;     /* oversize or no free TX descriptor         */
    volatile u32 rx_frames;      /* demodulated frames forwarded to the PC    */
    volatile u32 rx_dropped;     /* queue full / UDP send error               */
} bridge_counters_t;

extern bridge_counters_t bridge_counters;

/* Initialize the UDP server and the AXI DMA engine (SG rings + interrupts). */
int setup_udp_dma_bridge(void);

/* Drain the DMA-RX queue and forward each packet out over UDP.
 * Call from the main loop. */
void process_dma_s2mm_queue(void);

/* Optional diagnostics. */
void print_bridge_dma_stats(void);
void print_pbuf_pool_stats(void);
void print_bridge_counters(void);

/* Set in the S2MM ISR when an RX pbuf_alloc fails; polled/cleared in main. */
extern volatile int pbuf_starvation_flag;

#endif /* UDP_DMA_BRIDGE_H */
