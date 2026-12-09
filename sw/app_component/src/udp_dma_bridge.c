#include "udp_dma_bridge.h"
#include "lwip/udp.h"
#include "lwip/pbuf.h"
#include "lwip/inet.h"
#include "lwip/ip_addr.h"
#include "lwip/sys.h"
#include "xil_printf.h"
#include "xil_cache.h"
#include "xil_mmu.h"

#include "lwip/stats.h"

#include "netif/xpqueue.h"

#include "xinterrupt_wrap.h"

#include "xaxidma.h"
#include "xparameters.h"
#include "board_io.h"

#define UDP_LISTEN_PORT BRIDGE_LISTEN_PORT
#define MAX_PKT_LEN     BRIDGE_MAX_PAYLOAD

#define NUM_TX_BDS 256
#define NUM_RX_BDS 256

#define MM2S_INTR_ID       XPAR_FABRIC_AXI_DMA_0_INTR
#define S2MM_INTR_ID       XPAR_FABRIC_AXI_DMA_0_INTR_1
#define INTC_DEVICE_ID   XPAR_XSCUGIC_0_BASEADDR

static XAxiDma AxiDma;
/* Descriptor memory must be UNCACHED on the Cortex-A53: the AXI DMA driver's
 * XAXIDMA_CACHE_FLUSH/INVALIDATE are empty under __aarch64__ (xaxidma_bd.h),
 * so descriptors in cached RAM are never written back and the DMA reads stale
 * DDR (seen on hardware 2026-12-09 as S2MM DMAIntErr / SGIntErr and both
 * channels halted).  The A53 MMU maps DDR in 2 MB blocks, so the descriptors get
 * a 2 MB-aligned block of their own that is switched to normal non-cacheable. */
#define BD_REGION_SIZE 0x200000u
static u8 BdRegion[BD_REGION_SIZE] __attribute__((aligned(BD_REGION_SIZE)));
#define TxBdSpace (BdRegion)
#define RxBdSpace (BdRegion + 0x100000u)
_Static_assert(NUM_TX_BDS * sizeof(XAxiDma_Bd) <= 0x100000u, "TX descriptors exceed half the BD region");
_Static_assert(NUM_RX_BDS * sizeof(XAxiDma_Bd) <= 0x100000u, "RX descriptors exceed half the BD region");

static void bd_region_uncached(void)
{
    Xil_DCacheFlushRange((UINTPTR)BdRegion, BD_REGION_SIZE);   /* no dirty lines left behind */
    Xil_SetTlbAttributes((UINTPTR)BdRegion, NORM_NONCACHE);
    xil_printf("[dma] descriptors at 0x%08x (2 MB, uncached)\r\n", (unsigned)(UINTPTR)BdRegion);
}

/* TX frames are copied out of the lwIP pbuf into one of these buffers (one
 * per TX descriptor, same index), with the CRC appended. This frees the pbuf
 * at once and gives the DMA a cache-line aligned, contiguous source, so the
 * MM2S channel never sees an unaligned or chained buffer. */
#define TX_SLOT_SIZE 1536   /* >= LINK_MAX_FRAME, multiple of the cache line */
static u8 TxSlots[NUM_TX_BDS][TX_SLOT_SIZE] __attribute__((aligned(64)));

static struct udp_pcb *global_udp_pcb = NULL;
static struct udp_pcb *register_udp_pcb = NULL;

static pq_queue_t *dma_rx_queue = NULL;
static ip_addr_t   bridge_dest_ip;

bridge_counters_t bridge_counters = {0, 0, 0, 0, 0};

void print_bridge_counters(void) {
    xil_printf("[bridge] tx=%u (dropped %u)  rx=%u (dropped %u, crc errors %u)  -> %s:%d\r\n",
               (unsigned)bridge_counters.tx_frames, (unsigned)bridge_counters.tx_dropped,
               (unsigned)bridge_counters.rx_frames, (unsigned)bridge_counters.rx_dropped,
               (unsigned)bridge_counters.rx_crc_errors,
               ipaddr_ntoa(&bridge_dest_ip), BRIDGE_DEST_PORT);
}

/* Demodulated frames go to whichever PC last talked to this board. */
static void bridge_learn_dest(const ip_addr_t *addr)
{
    if (addr != NULL && !ip_addr_cmp(&bridge_dest_ip, addr)) {
        ip_addr_copy(bridge_dest_ip, *addr);
        xil_printf("[bridge] RX frames now go to %s:%d\r\n",
                   ipaddr_ntoa(&bridge_dest_ip), BRIDGE_DEST_PORT);
    }
}

volatile int pbuf_starvation_flag = 0;
volatile u32 dma_tx_ioc_zero_bds = 0;
volatile u32 dma_tx_err_irqs = 0;

void print_bridge_dma_stats(void) {
    XAxiDma_BdRing *txring = XAxiDma_GetTxRing(&AxiDma);
    XAxiDma_BdRing *rxring = XAxiDma_GetRxRing(&AxiDma);

    int tx_free = XAxiDma_BdRingGetFreeCnt(txring);
    int rx_free = XAxiDma_BdRingGetFreeCnt(rxring);

    xil_printf("--- Bridge DMA PBUF Usage ---\r\n");
    xil_printf("Bridge RX In-Stack: %d / 256\r\n", 256 - rx_free);
    xil_printf("Bridge TX In-Transit: %d / 256\r\n", 256 - tx_free);
    
    // Add the new debug counters here:
    xil_printf("Bridge TX IOC 0-BDs: %u\r\n", dma_tx_ioc_zero_bds);
    xil_printf("Bridge TX Err IRQs : %u\r\n", dma_tx_err_irqs);
}

void print_pbuf_pool_stats(void) {
#if LWIP_STATS && MEMP_STATS
    xil_printf("\r\n--- PBUF POOL STATS ---\r\n");
    xil_printf("Currently Used : %u\r\n", (unsigned int)lwip_stats.memp[MEMP_PBUF_POOL]->used);
    xil_printf("Max Used (Peak): %u\r\n", (unsigned int)lwip_stats.memp[MEMP_PBUF_POOL]->max);
    xil_printf("Alloc Errors   : %u\r\n", (unsigned int)lwip_stats.memp[MEMP_PBUF_POOL]->err);
    xil_printf("-----------------------\r\n");
#else
    xil_printf("lwIP stats are not enabled in lwipopts.h!\r\n");
#endif
}

static int init_axi_dma_mm2s(void) {
    XAxiDma_Config *Config;
    XAxiDma_BdRing *TxRingPtr;
    XAxiDma_Bd BdTemplate;
    int Status;

    Config = XAxiDma_LookupConfig(XPAR_AXI_DMA_0_BASEADDR); 
    if (!Config) {
        xil_printf("No DMA configuration found.\r\n");
        return -1;
    }

    bd_region_uncached();
    Status = XAxiDma_CfgInitialize(&AxiDma, Config);
    if (Status != XST_SUCCESS) {
        xil_printf("DMA Initialization failed.\r\n");
        return -1;
    }

    if (!XAxiDma_HasSg(&AxiDma)) {
        xil_printf("Error: Device configured as Simple mode. SG is required!\r\n");
        return -1;
    }

    TxRingPtr = XAxiDma_GetTxRing(&AxiDma);

    Status = XAxiDma_BdRingCreate(TxRingPtr, (UINTPTR)TxBdSpace, (UINTPTR)TxBdSpace, XAXIDMA_BD_MINIMUM_ALIGNMENT, NUM_TX_BDS);
    if (Status != XST_SUCCESS) {
        xil_printf("Failed to create TX BD ring.\r\n");
        return -1;
    }

    XAxiDma_BdClear(&BdTemplate);
    Status = XAxiDma_BdRingClone(TxRingPtr, &BdTemplate);
    if (Status != XST_SUCCESS) {
        xil_printf("Failed to clone BD template.\r\n");
        return -1;
    }

    Status = XAxiDma_BdRingStart(TxRingPtr);
    if (Status != XST_SUCCESS) {
        xil_printf("Failed to start TX ring.\r\n");
        return -1;
    }

    xil_printf("AXI DMA SG TX Ring Initialized!\r\n");
    return 0; 
}

static int init_axi_dma_s2mm(void) {
    XAxiDma_BdRing *RxRingPtr = XAxiDma_GetRxRing(&AxiDma); // Get the RX Ring
    XAxiDma_Bd BdTemplate;
    XAxiDma_Bd *BdSetPtr;
    XAxiDma_Bd *CurBdPtr;
    struct pbuf *p;
    int Status;
    int FreeBds;
    int i;

    XAxiDma_BdRingIntDisable(RxRingPtr, XAXIDMA_IRQ_ALL_MASK);
    
    Status = XAxiDma_BdRingCreate(RxRingPtr, (UINTPTR)RxBdSpace, (UINTPTR)RxBdSpace, 
                                  XAXIDMA_BD_MINIMUM_ALIGNMENT, NUM_RX_BDS);
    if (Status != XST_SUCCESS) return -1;

    XAxiDma_BdClear(&BdTemplate);
    Status = XAxiDma_BdRingClone(RxRingPtr, &BdTemplate);
    if (Status != XST_SUCCESS) return -1;
    
    FreeBds = XAxiDma_BdRingGetFreeCnt(RxRingPtr);

    Status = XAxiDma_BdRingAlloc(RxRingPtr, FreeBds, &BdSetPtr);
    if (Status != XST_SUCCESS) {
        xil_printf("Failed to allocate RX BDs.\r\n");
        return -1;
    }

    CurBdPtr = BdSetPtr;

    for (i = 0; i < FreeBds; i++) {
        
        p = pbuf_alloc(PBUF_TRANSPORT, MAX_PKT_LEN, PBUF_POOL);
        if (!p) {
            xil_printf("lwIP out of memory during RX init!\r\n");
            // In a robust system, you'd un-allocate the BDs and fail gracefully here
            return -1;
        }

        Xil_DCacheFlushRange((UINTPTR)p->payload, p->len);
        XAxiDma_BdSetBufAddr(CurBdPtr, (UINTPTR)p->payload);
        XAxiDma_BdSetLength(CurBdPtr, p->len, 0x03FFFFFF);
        XAxiDma_BdSetCtrl(CurBdPtr, 0);
        XAxiDma_BdSetId(CurBdPtr, (UINTPTR)p);

        CurBdPtr = (XAxiDma_Bd *)XAxiDma_BdRingNext(RxRingPtr, CurBdPtr);
    }

    /* Ensure all BD memory writes are complete before notifying HW */
    dsb();

    Status = XAxiDma_BdRingToHw(RxRingPtr, FreeBds, BdSetPtr);
    if (Status != XST_SUCCESS) {
        xil_printf("Failed to hand RX BDs to hardware.\r\n");
        return -1;
    }

    Status = XAxiDma_BdRingStart(RxRingPtr);
    if (Status != XST_SUCCESS) {
        xil_printf("Failed to start RX ring.\r\n");
        return -1;
    }

    xil_printf("AXI DMA SG RX Ring Initialized and Armed!\r\n");
    return 0;
}

void mm2s_interrupt_handler(void *CallbackRef) {
    XAxiDma_BdRing *TxRingPtr = (XAxiDma_BdRing *)CallbackRef;
    XAxiDma_Bd *BdSetPtr;
    u32 IrqStatus;
    int NumBd;

    IrqStatus = XAxiDma_BdRingGetIrq(TxRingPtr);
    XAxiDma_BdRingAckIrq(TxRingPtr, IrqStatus);
    
    if (IrqStatus & XAXIDMA_IRQ_IOC_MASK) {
        
        NumBd = XAxiDma_BdRingFromHw(TxRingPtr, XAXIDMA_ALL_BDS, &BdSetPtr);
        
        if (NumBd > 0) {
            /* Frames were copied into TxSlots, so there is nothing to free
             * but the descriptors (and with them their slots). */
            XAxiDma_BdRingFree(TxRingPtr, NumBd, BdSetPtr);
        }else {
            dma_tx_ioc_zero_bds++;
        }
    }

    if (IrqStatus & XAXIDMA_IRQ_ERROR_MASK) {
        xil_printf("DMA TX Error! Hardware halted.\r\n");
        dma_tx_err_irqs++;
        // In a production system, you would trigger a DMA reset here.
    }
}

void s2mm_interrupt_handler(void *CallbackRef) {
    XAxiDma_BdRing *RxRingPtr = (XAxiDma_BdRing *)CallbackRef;
    XAxiDma_Bd *BdSetPtr;
    XAxiDma_Bd *CurBdPtr;
    struct pbuf *p;
    struct pbuf *p_new;
    u32 IrqStatus;
    int Status;
    int NumBd;
    int i;
    u32 rx_len;

    IrqStatus = XAxiDma_BdRingGetIrq(RxRingPtr);
    XAxiDma_BdRingAckIrq(RxRingPtr, IrqStatus);

    if (IrqStatus & XAXIDMA_IRQ_IOC_MASK) {
        
        NumBd = XAxiDma_BdRingFromHw(RxRingPtr, XAXIDMA_ALL_BDS, &BdSetPtr);
        
        if (NumBd > 0) {
            CurBdPtr = BdSetPtr;
            
            for (i = 0; i < NumBd; i++) {
                
                p = (struct pbuf *)(UINTPTR)XAxiDma_BdGetId(CurBdPtr);
                
                if (p != NULL) {
                    p_new = pbuf_alloc(PBUF_TRANSPORT, MAX_PKT_LEN, PBUF_POOL);
                    
                    if (p_new != NULL) {
                        rx_len = XAxiDma_BdGetActualLength(CurBdPtr, 0x03FFFFFF);

                        // TODO: Implement RX Scatter-Gather (Chained) Packets handling.
                        // Currently assumes all packets fit within a single MAX_PKT_LEN BD.
                        // If PL sends > 1460 bytes, need to check XAXIDMA_BD_STS_RXSOF_MASK 
                        // and RXEOF_MASK, and use pbuf_cat() to link fragments.
                        
                        Xil_DCacheInvalidateRange((UINTPTR)p->payload, rx_len);

                        p->len = rx_len;
                        p->tot_len = rx_len;
                        
                        if (pq_enqueue(dma_rx_queue, (void*)p) < 0) {
                            // Queue is full, drop the packet
                            bridge_counters.rx_dropped++;
                            pbuf_free(p);
                        }

                        Xil_DCacheFlushRange((UINTPTR)p_new->payload, p_new->len);
                        XAxiDma_BdSetBufAddr(CurBdPtr, (UINTPTR)p_new->payload);
                        XAxiDma_BdSetLength(CurBdPtr, p_new->len, 0x03FFFFFF);
                        XAxiDma_BdSetCtrl(CurBdPtr, 0); 
                        XAxiDma_BdSetId(CurBdPtr, (UINTPTR)p_new); 

                    } else {
                        pbuf_starvation_flag = 1;

                        Xil_DCacheFlushRange((UINTPTR)p->payload, MAX_PKT_LEN);
                        XAxiDma_BdSetBufAddr(CurBdPtr, (UINTPTR)p->payload);
                        XAxiDma_BdSetLength(CurBdPtr, MAX_PKT_LEN, 0x03FFFFFF); 
                        XAxiDma_BdSetCtrl(CurBdPtr, 0);
                    }
                }

                CurBdPtr = (XAxiDma_Bd *)XAxiDma_BdRingNext(RxRingPtr, CurBdPtr);
            }

            Status = XAxiDma_BdRingFree(RxRingPtr, NumBd, BdSetPtr);
            Status = XAxiDma_BdRingAlloc(RxRingPtr, NumBd, &BdSetPtr);

            /* Ensure all BD memory writes are complete before notifying HW */
            dsb();

            Status = XAxiDma_BdRingToHw(RxRingPtr, NumBd, BdSetPtr);
        }
    }

    if (IrqStatus & XAXIDMA_IRQ_ERROR_MASK) {
        xil_printf("DMA RX Error!\r\n");
    }
}

static int setup_dma_interrupts(void) {
    int Status;
    
    XAxiDma_BdRing *TxRingPtr = XAxiDma_GetTxRing(&AxiDma);
    XAxiDma_BdRing *RxRingPtr = XAxiDma_GetRxRing(&AxiDma); // Get the RX ring

    // 1. Setup MM2S PBUF Freeing Interrupt
    Status = XSetupInterruptSystem(
        (void *)TxRingPtr,           
        mm2s_interrupt_handler,    
        MM2S_INTR_ID,                  
        INTC_DEVICE_ID,              
        0x90
    );
    if (Status != XST_SUCCESS) {
        xil_printf("Failed to route DMA MM2S Interrupt to GIC.\r\n");
        return -1;
    }

    // 2. Setup S2MM Packet Reception and Sent Interrupt
    Status = XSetupInterruptSystem(
        (void *)RxRingPtr,           // Pass the RX ring pointer as the callback ref
        s2mm_interrupt_handler,    // The specific RX callback function
        S2MM_INTR_ID,                  // The hardware IRQ number for RX
        INTC_DEVICE_ID,
        0xA0
    );
    if (Status != XST_SUCCESS) {
        xil_printf("Failed to route DMA S2MM Interrupt to GIC.\r\n");
        return -1;
    }

    // 3. Enable Interrupts on both DMA rings
    XAxiDma_BdRingIntEnable(TxRingPtr, XAXIDMA_IRQ_IOC_MASK | XAXIDMA_IRQ_ERROR_MASK); 
    XAxiDma_BdRingIntEnable(RxRingPtr, XAXIDMA_IRQ_IOC_MASK | XAXIDMA_IRQ_ERROR_MASK); 

    xil_printf("DMA MM2S and S2MM Interrupts routed and enabled!\r\n");
    return 0;
}

static void udp_receive_callback(void *arg, struct udp_pcb *pcb, struct pbuf *p, const ip_addr_t *addr, u16_t port)
{
    XAxiDma_BdRing *TxRingPtr = XAxiDma_GetTxRing(&AxiDma);
    XAxiDma_Bd *Bd;
    u8 *slot;
    u32 len;
    int Status;
    SYS_ARCH_DECL_PROTECT(lev);

    if (p == NULL) return;

    bridge_learn_dest(addr);

    /* A frame carries at most BRIDGE_MAX_UDP_PAYLOAD bytes plus the CRC; the
     * modulator would silently truncate a longer one. Drop it and count it. */
    if (p->tot_len == 0 || p->tot_len > BRIDGE_MAX_UDP_PAYLOAD) {
        bridge_counters.tx_dropped++;
        pbuf_free(p);
        return;
    }

    /* The MM2S ISR frees descriptors on the same ring: keep it out while the
     * ring bookkeeping changes. */
    SYS_ARCH_PROTECT(lev);
    Status = XAxiDma_BdRingAlloc(TxRingPtr, 1, &Bd);
    SYS_ARCH_UNPROTECT(lev);
    if (Status != XST_SUCCESS) {
        bridge_counters.tx_dropped++;   /* link busy: all 256 frames queued */
        pbuf_free(p);
        return;
    }

    slot = TxSlots[((UINTPTR)Bd - TxRingPtr->FirstBdAddr) / TxRingPtr->Separation];
    pbuf_copy_partial(p, slot, p->tot_len, 0);
    len = (u32)link_frame_seal(slot, p->tot_len);
    pbuf_free(p);
    Xil_DCacheFlushRange((UINTPTR)slot, len);

    XAxiDma_BdSetBufAddr(Bd, (UINTPTR)slot);
    XAxiDma_BdSetLength(Bd, len, 0x03FFFFFF);
    XAxiDma_BdSetCtrl(Bd, XAXIDMA_BD_CTRL_TXSOF_MASK | XAXIDMA_BD_CTRL_TXEOF_MASK);
    XAxiDma_BdSetId(Bd, (UINTPTR)NULL);

    /* Ensure all BD memory writes are complete before notifying HW */
    dsb();

    SYS_ARCH_PROTECT(lev);
    Status = XAxiDma_BdRingToHw(TxRingPtr, 1, Bd);
    if (Status != XST_SUCCESS) {
        XAxiDma_BdRingUnAlloc(TxRingPtr, 1, Bd);
    }
    SYS_ARCH_UNPROTECT(lev);
    if (Status != XST_SUCCESS) {
        xil_printf("Failed to commit BD to HW. Dropping packet.\r\n");
        bridge_counters.tx_dropped++;
        return;
    }
    bridge_counters.tx_frames++;
}

/* Datagrams on BRIDGE_REGISTER_PORT only say "send RX frames to me". */
static void register_receive_callback(void *arg, struct udp_pcb *pcb, struct pbuf *p, const ip_addr_t *addr, u16_t port)
{
    bridge_learn_dest(addr);
    if (p != NULL) pbuf_free(p);
}

void process_dma_s2mm_queue(void) {
    struct pbuf *p;
    err_t err;
    
    /* Declare the variable used to store the interrupt state */
    SYS_ARCH_DECL_PROTECT(lev);

    if (dma_rx_queue == NULL) return;

    while (1) {
        /* Disable interrupts to safely read and modify the queue */
        SYS_ARCH_PROTECT(lev);
        
        if (pq_qlength(dma_rx_queue) > 0) {
            p = (struct pbuf *)pq_dequeue(dma_rx_queue);
        } else {
            p = NULL;
        }
        
        /* Re-enable interrupts immediately after grabbing the pointer */
        SYS_ARCH_UNPROTECT(lev);

        /* If the queue was empty, break out of the processing loop */
        if (p == NULL) {
            break; 
        }

        /* Now we safely own 'p', and interrupts are running normally.
         * Drop frames the link corrupted; strip the CRC from good ones. */
        {
            int n = link_frame_check((const u8 *)p->payload, p->len);
            if (n < 0) {
                bridge_counters.rx_crc_errors++;
                pbuf_free(p);
                continue;
            }
            pbuf_realloc(p, (u16_t)n);
        }

        if (global_udp_pcb != NULL) {
            /* udp_sendto() never takes ownership of p: we free it below
             * whether or not the send worked. */
            err = udp_sendto(global_udp_pcb, p, &bridge_dest_ip, BRIDGE_DEST_PORT);
            if (err == ERR_OK) bridge_counters.rx_frames++;
            else               bridge_counters.rx_dropped++;
        }

        /* Free the pbuf back to the pool */
        pbuf_free(p);
    }
}

int setup_udp_dma_bridge(void)
{
    err_t err;

    xil_printf("Initializing UDP to DMA Bridge...\r\n");

    IP4_ADDR(ip_2_ip4(&bridge_dest_ip), 192, 168, 1,
             BRIDGE_DEFAULT_PC_LAST_OCTET + board_id());

    dma_rx_queue = pq_create_queue();
    if (!dma_rx_queue) {
        xil_printf("Error creating DMA RX queue.\r\n");
        return -1;
    }

    if (init_axi_dma_mm2s() != 0) return -1;
    if (init_axi_dma_s2mm() != 0) return -1;
    if (setup_dma_interrupts() != 0) return -1;

    global_udp_pcb = udp_new();
    if (!global_udp_pcb) {
        xil_printf("Error creating PCB.\r\n");
        return -1;
    }

    err = udp_bind(global_udp_pcb, IP_ANY_TYPE, UDP_LISTEN_PORT);
    if (err != ERR_OK) {
        xil_printf("Unable to bind to port %d: err = %d\r\n", UDP_LISTEN_PORT, err);
        return -2;
    }

    udp_recv(global_udp_pcb, udp_receive_callback, NULL);

    register_udp_pcb = udp_new();
    if (!register_udp_pcb || udp_bind(register_udp_pcb, IP_ANY_TYPE, BRIDGE_REGISTER_PORT) != ERR_OK) {
        xil_printf("Unable to bind register port %d\r\n", BRIDGE_REGISTER_PORT);
        return -2;
    }
    udp_recv(register_udp_pcb, register_receive_callback, NULL);

    xil_printf("Bridge Initialized! UDP in on port %d (max %d B), RX frames to %s:%d "
               "(until a PC sends to port %d or %d)\r\n",
               UDP_LISTEN_PORT, BRIDGE_MAX_UDP_PAYLOAD, ipaddr_ntoa(&bridge_dest_ip),
               BRIDGE_DEST_PORT, UDP_LISTEN_PORT, BRIDGE_REGISTER_PORT);
    return 0;
}