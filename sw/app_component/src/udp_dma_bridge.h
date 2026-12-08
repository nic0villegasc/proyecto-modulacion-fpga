#ifndef UDP_DMA_BRIDGE_H
#define UDP_DMA_BRIDGE_H

#include "lwip/err.h"
#include "xil_types.h"

/* Initialize the UDP server and the AXI DMA engine (SG rings + interrupts). */
int setup_udp_dma_bridge(void);

/* Drain the DMA-RX queue and forward each packet out over UDP.
 * Call from the main loop. */
void process_dma_s2mm_queue(void);

/* Optional diagnostics. */
void print_bridge_dma_stats(void);
void print_pbuf_pool_stats(void);

/* Set in the S2MM ISR when an RX pbuf_alloc fails; polled/cleared in main. */
extern volatile int pbuf_starvation_flag;

#endif /* UDP_DMA_BRIDGE_H */
