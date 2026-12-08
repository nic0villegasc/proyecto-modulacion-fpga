#ifndef UDP_DMA_BRIDGE_H
#define UDP_DMA_BRIDGE_H

#include "lwip/err.h"
#include "xil_types.h"
#include "link_frame.h"

/* ---------------------------------------------------------------------------
 * Ethernet <-> Manchester radio bridge.
 *
 *   PC --UDP:9000--> board --CRC-32 + DMA--> modulator --> DAC ~~> other board
 *   other board ~~> ADC --> demodulator --DMA + CRC check--> board --UDP:9001--> PC
 *
 * Where demodulated frames go ("this board's PC"):
 *   1. the source IP of the last datagram received on BRIDGE_LISTEN_PORT
 *      (a PC that sends through this board also receives from it), or
 *   2. the source IP of the last datagram received on BRIDGE_REGISTER_PORT
 *      (a receive-only PC registers itself; nothing is transmitted), else
 *   3. 192.168.1.(BRIDGE_DEFAULT_PC_LAST_OCTET + board id), i.e.
 *      board 0 -> 192.168.1.125, board 1 -> 192.168.1.126.
 *   Always to UDP port BRIDGE_DEST_PORT.
 * ------------------------------------------------------------------------- */
#define BRIDGE_LISTEN_PORT              9000
#define BRIDGE_DEST_PORT                9001
#define BRIDGE_REGISTER_PORT            9002
#define BRIDGE_DEFAULT_PC_LAST_OCTET    125

/* Largest frame on air (= MAX_PAYLOAD in sw/hls_common/manchester_hls.h and
 * one RX DMA buffer) and largest UDP payload accepted (frame minus CRC). */
#define BRIDGE_MAX_PAYLOAD      LINK_MAX_FRAME
#define BRIDGE_MAX_UDP_PAYLOAD  LINK_MAX_UDP_PAYLOAD

/* Frame counters (written by the bridge, read by main for LEDs/stats). */
typedef struct {
    volatile u32 tx_frames;      /* UDP packets handed to the modulator DMA    */
    volatile u32 tx_dropped;     /* oversize, or no free TX descriptor (busy)  */
    volatile u32 rx_frames;      /* demodulated frames forwarded to the PC     */
    volatile u32 rx_dropped;     /* queue full / UDP send error                */
    volatile u32 rx_crc_errors;  /* demodulated frames failing the CRC check   */
} bridge_counters_t;

extern bridge_counters_t bridge_counters;

/* Initialize the UDP server and the AXI DMA engine (SG rings + interrupts).
 * Call after board_io_init() (the default destination uses the board id). */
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
