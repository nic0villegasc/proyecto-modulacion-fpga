#ifndef RFDC_BRINGUP_H
#define RFDC_BRINGUP_H

/*
 * RFSoC 4x2 clock + RF Data Converter bring-up.
 *
 * This is the guts of the working tone-example main.c, repackaged as a single
 * call. It programs the LMK04828 + LMX2594 clock chips over SPI, initializes
 * the RFdc driver, and starts the tiles.
 *
 * IMPORTANT ordering constraint: rfdc_bringup() MUST run before the AXI DMA is
 * started, because the DMA stream side and the Manchester modulator/demodulator
 * are clocked by clk_dac0, which the RFDC only produces once the tiles are up.
 */

#include "xparameters.h"
#include "xil_types.h"
#include "xrfdc.h"

/* ---- RFDC device mapping (unchanged from the tone example) ---- */
#ifndef SDT
    #define RFDC_DEVICE_ID   XPAR_XRFDC_0_DEVICE_ID
    #define XRFDC_BASE_ADDR  XPAR_XRFDC_0_BASEADDR
#else
    #define RFDC_DEVICE_ID   0
    #define XRFDC_BASE_ADDR  XPAR_XRFDC_0_BASEADDR
#endif

/* Indices into the xrfclk register tables (LMK_CKin[], LMX2594[]) */
#define LMK_CONFIG_INDEX  0
#define LMX_CONFIG_INDEX  0

/* RFdc driver instance (defined in rfdc_bringup.c) */
extern XRFdc RFdcInst;

/*
 * Program clocks, init the RFdc driver, start the tiles.
 * Returns XST_SUCCESS on success, XST_FAILURE otherwise.
 */
int rfdc_bringup(void);

#endif /* RFDC_BRINGUP_H */
