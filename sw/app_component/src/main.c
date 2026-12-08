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
#include "xgpiops.h"

extern volatile int TcpFastTmrFlag;
extern volatile int TcpSlowTmrFlag;

#define DEFAULT_IP_ADDRESS  "192.168.1.10"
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
    xil_printf("Configuring default IP %s \r\n", DEFAULT_IP_ADDRESS);
    err = inet_aton(DEFAULT_IP_ADDRESS, ip);
    if (!err) xil_printf("Invalid default IP address\r\n");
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
    
    phy_reset();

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

    /* 4) Service loop */
    while (1) {
        if (TcpFastTmrFlag) { tcp_fasttmr(); TcpFastTmrFlag = 0; }
        if (TcpSlowTmrFlag) { tcp_slowtmr(); TcpSlowTmrFlag = 0; }

        xemacif_input(netif);           /* pump RX frames into lwIP        */
        process_dma_s2mm_queue();       /* forward demod packets out UDP   */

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
