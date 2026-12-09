/*****************************************************************************/
/**
* Unified entry point: RFSoC 4x2 UDP <-> DMA <-> Manchester modem.
*
* Boot order matters:
*   init_platform() -> rfdc_bringup() -> lwIP -> setup_udp_dma_bridge() -> loop
*
* The converters come up FIRST because they generate clk_dac0, which clocks the
* AXI DMA stream side and the Manchester modulator/demodulator. Starting the DMA
* before the RFDC would leave those stream engines without a clock.
*
* NOTE: the D-cache is intentionally left ENABLED. DMA coherency is handled by
* the bridge's explicit Xil_DCacheFlushRange/InvalidateRange calls (required,
* since the plain AXI DMA does not issue coherent transactions even on the HPC
* port) and by the xemacps/xaxidma drivers' own descriptor cache maintenance.
******************************************************************************/

#include <stdio.h>
#include "xparameters.h"
#include "netif/xadapter.h"
#include "platform.h"
#include "platform_config.h"
#include "lwipopts.h"
#include "xil_printf.h"
#include "xstatus.h"
#include "sleep.h"
#include "lwip/priv/tcp_priv.h"
#include "lwip/init.h"
#include "lwip/inet.h"

#include "netif/xemacpsif.h"
#include "xemacps.h"
#include "xlwipconfig.h"

#include "rfdc_bringup.h"     /* converter + clock bring-up */
#include "udp_dma_bridge.h"   /* DMA rings + UDP bridge      */
#include "board_io.h"         /* DIP-switch board id + LEDs  */
#include "control_hw.h"       /* research control panel: web page, UDP 9003, console */
#include "xgpiops.h"
#include "lwip/ip4_addr.h"

/* Print every PHY that answers on GEM1's MDIO bus (all 32 addresses,
 * including 0, which the lwIP detect_phy() scan skips). Boot-time diagnostic
 * for the DP83867 bring-up; set to 0 once the PHY address is known. */
#define PHY_MDIO_SCAN 1

extern volatile int TcpFastTmrFlag;
extern volatile int TcpSlowTmrFlag;

/* IP = 192.168.1.(BOARD_IP_BASE_LAST_OCTET + board id), see board_io.h */
#define DEFAULT_IP_MASK     "255.255.255.0"
#define DEFAULT_GW_ADDRESS  "192.168.1.1"

struct netif server_netif;

static void phy_reset(void) {
    XGpioPs_Config *cfg = XGpioPs_LookupConfig(XPAR_XGPIOPS_0_BASEADDR);
    XGpioPs gpio;
    XGpioPs_CfgInitialize(&gpio, cfg, cfg->BaseAddr);
    XGpioPs_SetDirectionPin(&gpio, 26, 1);   // output
    XGpioPs_SetOutputEnablePin(&gpio, 26, 1);
    XGpioPs_WritePin(&gpio, 26, 0);          // assert reset
    usleep(10000);
    XGpioPs_WritePin(&gpio, 26, 1);          // release
    usleep(50000);                            // let PHY come up before MDIO
}

#if PHY_MDIO_SCAN
static void mdio_scan(void)
{
    XEmacPs emac;
    XEmacPs_Config *c = XEmacPs_LookupConfig(PLATFORM_EMAC_BASEADDR);
    int found = 0;
    if (!c || XEmacPs_CfgInitialize(&emac, c, c->BaseAddress) != XST_SUCCESS) {
        xil_printf("[mdio] EMAC init failed\r\n");
        return;
    }
    XEmacPs_SetMdioDivisor(&emac, MDC_DIV_224);
    for (u32 a = 0; a < 32; a++) {
        u16 id1 = 0, id2 = 0;
        XEmacPs_PhyRead(&emac, a, 2, &id1);
        XEmacPs_PhyRead(&emac, a, 3, &id2);
        if (id1 != 0xFFFF && id1 != 0x0000) {
            xil_printf("[mdio] PHY @%d: ID1=%04x ID2=%04x%s\r\n", (int)a, id1, id2,
                       id1 == 0x2000 ? "  (TI DP83867)" : "");
            found++;
        }
    }
    if (!found) xil_printf("[mdio] no PHY answered on any address (check reset/clock/power)\r\n");
}
#endif

/* ---- IP helpers (from the Ethernet example) ---- */
static void print_ip(char *msg, ip_addr_t *ip)
{
    print(msg);
    xil_printf("%d.%d.%d.%d\r\n", ip4_addr1(ip), ip4_addr2(ip), ip4_addr3(ip), ip4_addr4(ip));
}

static void print_ip_settings(ip_addr_t *ip, ip_addr_t *mask, ip_addr_t *gw)
{
    print_ip("Board IP:       ", ip);
    print_ip("Netmask :       ", mask);
    print_ip("Gateway :       ", gw);
}

static void assign_default_ip(ip_addr_t *ip, ip_addr_t *mask, ip_addr_t *gw)
{
    int err;
    IP4_ADDR(ip, 192, 168, 1, BOARD_IP_BASE_LAST_OCTET + board_id());
    xil_printf("Configuring static IP for board id %d\r\n", (int)board_id());
    err = inet_aton(DEFAULT_IP_MASK, mask);
    if (!err) xil_printf("Invalid default IP mask\r\n");
    err = inet_aton(DEFAULT_GW_ADDRESS, gw);
    if (!err) xil_printf("Invalid default gateway address\r\n");
}

int main(void)
{
    struct netif *netif = &server_netif;
    unsigned char mac_ethernet_address[] = { 0x00, 0x0a, 0x35, 0x00, 0x01, 0x02 };

    /* Cache stays ON (see header note). Do NOT call Xil_DCacheDisable(). */
    init_platform();                      /* once, and only once */

    xil_printf("\r\n\r\n----- Ethernet to Manchester DMA Bridge -----\r\n");
    
    board_io_init();                      /* DIP switches -> board id, LEDs off */
    mac_ethernet_address[5] = BOARD_MAC_BASE_LAST_OCTET + board_id();

    phy_reset();
#if PHY_MDIO_SCAN
    mdio_scan();
#endif

    /* 1) Converters + clocks first -> produces clk_dac0 for the PL datapath */
    if (rfdc_bringup() != XST_SUCCESS) {
        xil_printf("[FATAL] RFDC/clock bring-up failed. Halting.\r\n");
        while (1);
    }

    /* 2) Network stack */
    lwip_init();

    if (!xemac_add(netif, NULL, NULL, NULL, mac_ethernet_address, PLATFORM_EMAC_BASEADDR)) {
        xil_printf("Error adding N/W interface\r\n");
        return -1;
    }
    netif_set_default(netif);
    netif_set_up(netif);

    assign_default_ip(&(netif->ip_addr), &(netif->netmask), &(netif->gw));
    print_ip_settings(&(netif->ip_addr), &(netif->netmask), &(netif->gw));
    xil_printf("\r\n");

    /* 3) Bridge: DMA SG rings + interrupts + UDP bind. Needs clk_dac0 live
     *    (step 1) and the GIC initialized (step 2). */
    if (setup_udp_dma_bridge() != 0) {
        xil_printf("Failed to initialize UDP/DMA Bridge. Halting.\r\n");
        while (1);
    }

    /* 3b) Control panel: modem settings, counters, bit-error test, power log.
     *     http://<board IP>/ , UDP 9003, or type "help" on this console. */
    control_hw_init();

    /* 4) Service loop */
    u32 last_tx = 0, last_rx = 0, slow_ticks = 0;
    while (1) {
        if (TcpFastTmrFlag) { tcp_fasttmr(); TcpFastTmrFlag = 0; }
        if (TcpSlowTmrFlag) {
            tcp_slowtmr(); TcpSlowTmrFlag = 0;
            board_led_toggle(LED_HEARTBEAT);
            board_led_set(LED_LINK, netif_is_link_up(netif));
            if (++slow_ticks % 20 == 0) print_bridge_counters();   /* every ~10 s */
        }
        if (bridge_counters.tx_frames != last_tx) { last_tx = bridge_counters.tx_frames; board_led_toggle(LED_TX); }
        if (bridge_counters.rx_frames != last_rx) { last_rx = bridge_counters.rx_frames; board_led_toggle(LED_RX); }

        xemacif_input(netif);           /* pump RX frames into lwIP        */
        process_dma_s2mm_queue();       /* forward demod packets out UDP   */
        control_hw_poll();              /* power log + serial console      */

        if (pbuf_starvation_flag) {
            xil_printf("\r\n[CRITICAL] pbuf_alloc failed in RX Interrupt!\r\n");
            print_pbuf_pool_stats();
            print_bridge_dma_stats();
            pbuf_starvation_flag = 0;
        }
    }

    cleanup_platform();
    return 0;
}
