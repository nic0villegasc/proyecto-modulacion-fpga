#ifndef BOARD_IO_H
#define BOARD_IO_H

#include "xil_types.h"

/* ---------------------------------------------------------------------------
 * Per-board identity and status LEDs (RFSoC 4x2 PL AXI GPIOs).
 *
 *   DIP switches (axi_gpio_1), read once at boot:
 *     SW0..SW1 = board id 0..3  ->  IP  192.168.1.(10 + id)
 *                                   MAC 00:0a:35:00:01:(02 + id)
 *     Two boards on one LAN MUST use different ids (else IP/MAC clash).
 *
 *   LEDs (axi_gpio_0):
 *     LED0  heartbeat (main loop running)
 *     LED1  Ethernet link up
 *     LED2  toggles per frame sent      (UDP -> DMA -> modulator -> DAC)
 *     LED3  toggles per frame received  (ADC -> demodulator -> DMA -> UDP)
 * ------------------------------------------------------------------------- */

#define BOARD_IP_BASE_LAST_OCTET   10
#define BOARD_MAC_BASE_LAST_OCTET  0x02

#define LED_HEARTBEAT  0x1
#define LED_LINK       0x2
#define LED_TX         0x4
#define LED_RX         0x8

int  board_io_init(void);            /* XST_SUCCESS / XST_FAILURE           */
u32  board_id(void);                 /* 0..3 from the DIP switches          */
void board_led_set(u32 mask, int on);
void board_led_toggle(u32 mask);

#endif /* BOARD_IO_H */
