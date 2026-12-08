/*****************************************************************************/
/**
* RFSoC 4x2 clock + RF Data Converter bring-up.
*
* Derived from the known-good tone example by
*   A. Garcia-Requejo, A. Hernandez  (University of Alcala, GEINTRA).
* The clock/converter logic is unchanged; only main(), the GPIO/LED demo and
* init_platform() have been removed so this can be called from the unified main.
******************************************************************************/

#include <stdio.h>
#include <stdarg.h>
#include "rfdc_bringup.h"
#include "xparameters.h"
#include "xil_io.h"
#include "sleep.h"
#include "xstatus.h"
#include "xil_printf.h"

#include "xrfdc.h"
#include "LMK_display.h"
#include "LMX_display.h"
#include "xrfclk.h"

#include <metal/log.h>
#include <metal/sys.h>

/************************** Variable Definitions *****************************/

const char clkoutBrdNames[][18] = {
    "RFIN_RF1",   "RF1_ADC_SYNC",
    "NC",         "AMS_SYSREF",
    "RFIN_RF2",   "RF2_DAC_SYNC",
    "DAC_REFCLK", "DDR_PL_CAP_SYNC",
    "PL_CLK",     "PL_SYSREF",
    "NC",         "J10 SINGLE END",
    "ADC_REFCLK", "NC",
};

lmk_config_t lmkConfig;
lmx_config_t lmxConfig;

extern const u32 LMK_CKin[LMK_FREQ_NUM][LMK_COUNT];
extern const u32 LMX2594[LMX_ADC_NUM][LMX2594_COUNT];

XRFdc RFdcInst;      /* RFdc driver instance */

/* ---- forward decls (file-local) ---- */
static int  initAll_LMK_LMX(void);
static int  resetAll_LMK_LMX(void);
static void print_LMK_LMX_settings(void);
static void printLMKsettings(lmk_config_t *lmkInstPtr);
static void printLMXsettings(long int clkin, lmx_config_t *lmxInstPtr);
static void reverse32bArray(u32 *src, int size);
static void rfdcStartup(void);

/*****************************************************************************/
/**
* Program clocks, initialize the RFdc driver, and start the tiles.
* Call once, before the AXI DMA is started.
******************************************************************************/
int rfdc_bringup(void)
{
    u32 Val, Minor, Major;
    int Status;
    XRFdc_Config *ConfigPtr;

    xil_printf("\n\r--- RFDC / clock bring-up ---\n\r");

    /* RFDC IP version */
    Val   = Xil_In32(XRFDC_BASE_ADDR + 0x00000);
    Major = (Val >> 24) & 0xFF;
    Minor = (Val >> 16) & 0xFF;
    xil_printf("RFDC IP Version: %d.%d\r\n", Major, Minor);

    /* 1) Program LMK04828 + LMX2594 over SPI (this is what makes clk_dac0 exist) */
    Status = initAll_LMK_LMX();
    if (Status != XST_SUCCESS) {
        xil_printf("Failed to init LMK and LMXs\r\n");
        return XST_FAILURE;
    }

    /* 2) Initialize the RFdc driver */
    ConfigPtr = XRFdc_LookupConfig(RFDC_DEVICE_ID);
    if (ConfigPtr == NULL) {
        xil_printf("Failed to init RFdc driver\r\n");
        return XST_FAILURE;
    }
    xil_printf("\n\rBaseAddr: 0x%x \r\nSilicon Revision: %d\r\n",
               ConfigPtr->BaseAddr, ConfigPtr->SiRevision);

    Status = XRFdc_CfgInitialize(&RFdcInst, ConfigPtr);
    if (Status != XST_SUCCESS) {
        xil_printf("Failed to init RFdc controller\r\n");
        return XST_FAILURE;
    }
    xil_printf("The RFDC controller is initialized.\r\n");

    /* 3) Start the tiles (DAC + ADC) */
    rfdcStartup();

    xil_printf("\n\r------------- RFDC bring-up complete ----------------\r\n\n");
    return XST_SUCCESS;
}

/****************************************************************************/
/* Program the LMK and LMX clocks.                                          */
/****************************************************************************/
static int initAll_LMK_LMX(void)
{
    xil_printf("\nConfiguring the data converter clocks...\r\n");

    /* init + reset the LMK/LMX devices via SPI */
    XRFClk_Init();

    if (resetAll_LMK_LMX() == EXIT_FAILURE) {
        xil_printf("resetAll_LMK_LMX() failed\n\r");
        return XST_FAILURE;
    }

    xil_printf("Configuring LMK and LMX devices\r\n");

    if (XST_FAILURE == XRFClk_SetConfigOnAllChipsFromConfigId(
                           LMK_CONFIG_INDEX, LMX_CONFIG_INDEX, LMX_CONFIG_INDEX)) {
        xil_printf("Failure in XRFClk_SetConfigOnAllChipsFromConfigId()\n\r");
        return XST_FAILURE;
    }

    print_LMK_LMX_settings();

    XRFClk_Close();
    return EXIT_SUCCESS;
}

/****************************************************************************/
/* Reset all clock chips.                                                   */
/****************************************************************************/
static int resetAll_LMK_LMX(void)
{
    int ret = EXIT_FAILURE;

    if (XST_FAILURE == XRFClk_ResetChip(RFCLK_LMK)) {
        printf("Failure in XRFClk_ResetChip(RFCLK_LMK)\n\r");
        return ret;
    }
    if (XST_FAILURE == XRFClk_ResetChip(RFCLK_LMX2594_1)) {
        printf("Failure in XRFClk_ResetChip(RFCLK_LMX2594_1)\n\r");
        return ret;
    }
    if (XST_FAILURE == XRFClk_ResetChip(RFCLK_LMX2594_2)) {
        printf("Failure in XRFClk_ResetChip(RFCLK_LMX2594_2)\n\r");
        return ret;
    }
    return EXIT_SUCCESS;
}

/****************************************************************************/
/* Print LMK input/output clock frequencies.                                */
/****************************************************************************/
static void printLMKsettings(lmk_config_t *lmkInstPtr)
{
    if (lmkInstPtr->clkin_sel_mode == LMK_CLKin_SEL_MODE_AUTO_MODE) {
        xil_printf("CLKin Auto Mode Enabled\n\r");
    }
    for (int i = 0; i < 3; i++) {
        if (lmkInstPtr->clkin[i].freq != -1) {
            xil_printf("CLKin%d_freq: %12ldKHz\n\r", i, lmkInstPtr->clkin[i].freq / 1000);
        }
    }
    for (int i = 0; i < 7; i++) {
        xil_printf("DCLKout%02d(%-10s):", i * 2, clkoutBrdNames[i * 2]);
        if (lmkInstPtr->clkout[i].dclk_freq == -1) xil_printf("%12s", "-----");
        else                                       xil_printf("%9ldKHz", lmkInstPtr->clkout[i].dclk_freq / 1000);

        xil_printf(" SDCLKout%02d(%-15s):", i * 2 + 1, clkoutBrdNames[i * 2 + 1]);
        if (lmkInstPtr->clkout[i].sclk_freq == -1) xil_printf("%12s\n\r", "-----");
        else                                       xil_printf("%9ldKHz\n\r", lmkInstPtr->clkout[i].sclk_freq / 1000);
    }
}

/****************************************************************************/
/* Print LMX output clock frequencies.                                      */
/****************************************************************************/
static void printLMXsettings(long int clkin, lmx_config_t *lmxInstPtr)
{
#ifdef LMX_DEBUG
    LMX_intermediateDump(lmxInstPtr);
#endif
    xil_printf("CLKin_freq: %10ldKHz\n\r", clkin / 1000);

    xil_printf("RFoutA Freq:");
    if (lmxInstPtr->RFoutA_freq == -1) xil_printf("%13s\n\r", "-----");
    else                               xil_printf("%10ldKHz\n\r", lmxInstPtr->RFoutA_freq / 1000);

    xil_printf("RFoutB Freq:");
    if (lmxInstPtr->RFoutB_freq == -1) xil_printf("%13s\n\r", "-----");
    else                               xil_printf("%10ldKHz\n\r", lmxInstPtr->RFoutB_freq / 1000);
}

/****************************************************************************/
/* Read back and display LMK/LMX settings.                                  */
/****************************************************************************/
static void print_LMK_LMX_settings(void)
{
    u32 data[256];
    char pllNames[3][9] = {"LMK ----", "LMX_RF1", "LMX_RF2"};
    u32  chipIds[3] = {RFCLK_LMK, RFCLK_LMX2594_1, RFCLK_LMX2594_2};

    for (int i = 0; i < 3; i++) {
        if (XST_FAILURE == XRFClk_GetConfigFromOneChip(chipIds[i], data)) {
            printf("Failure in XRFClk_GetConfigFromOneChip()\n\r");
            return;
        }

        /* LMX readback is reversed vs the exported register order */
        if (chipIds[i] != RFCLK_LMK) {
            reverse32bArray(data, LMX2594_COUNT - 3);
        }

        printf("Clk settings read from %s ---------------------\n\r", pllNames[i]);
        if (chipIds[i] == RFCLK_LMK) {
            LMK_init(data, &lmkConfig);
            printLMKsettings(&lmkConfig);
        } else {
            /* clkout index: i=1 -> 0, i=2 -> 2  (i & 2) */
            LMX_SettingsInit(lmkConfig.clkout[(i & 2)].dclk_freq, data, &lmxConfig);
            printLMXsettings(lmkConfig.clkout[(i & 2)].dclk_freq, &lmxConfig);
        }
        xil_printf("\n\r");
    }
}

static void reverse32bArray(u32 *src, int size)
{
    u32 tmp[200];
    int i, j;
    for (i = 0, j = size - 1; i < size; i++, j--) tmp[i] = src[j];
    for (i = 0; i < size; i++) src[i] = tmp[i];
}

/*****************************************************************************/
/* Start up the DACs and ADCs.                                               */
/*****************************************************************************/
static void rfdcStartup(void)
{
    int Tile_Id;
    XRFdc_IPStatus ipStatus;
    XRFdc *RFdcInstPtr = &RFdcInst;
    u32 val;

    XRFdc_GetIPStatus(RFdcInstPtr, &ipStatus);
    xil_printf("Data Converter startup in progress...\n\r");

    /* Master reset */
    Xil_Out32(XRFDC_BASE_ADDR + 0x0004, 1);
    sleep(1);

    for (Tile_Id = 0; Tile_Id <= 3; Tile_Id++) {
        if (ipStatus.DACTileStatus[Tile_Id].IsEnabled == 1) {
            val = XRFdc_ReadReg16(RFdcInstPtr, XRFDC_ADC_TILE_CTRL_STATS_ADDR(Tile_Id), XRFDC_ADC_DEBUG_RST_OFFSET);
            if (val & XRFDC_DBG_RST_CAL_MASK) xil_printf("  Tile: %d NOT ready.\r\n", Tile_Id);
            else { XRFdc_StartUp(RFdcInstPtr, 1, Tile_Id); usleep(200000); }
        }
    }

    for (Tile_Id = 0; Tile_Id <= 3; Tile_Id++) {
        if (ipStatus.ADCTileStatus[Tile_Id].IsEnabled == 1) {
            val = XRFdc_ReadReg16(RFdcInstPtr, XRFDC_ADC_TILE_CTRL_STATS_ADDR(Tile_Id), XRFDC_ADC_DEBUG_RST_OFFSET);
            if (val & XRFDC_DBG_RST_CAL_MASK) xil_printf("  ADC Tile%d NOT ready.\r\n", Tile_Id);
            else { XRFdc_StartUp(RFdcInstPtr, 0, Tile_Id); usleep(200000); }
        }
    }

    xil_printf("\r\nThe Power-on sequence step 0xF is complete.\r\n");

    for (Tile_Id = 0; Tile_Id <= 3; Tile_Id++) {
        if (ipStatus.DACTileStatus[Tile_Id].IsEnabled == 1) {
            val = XRFdc_ReadReg16(RFdcInstPtr, XRFDC_ADC_TILE_CTRL_STATS_ADDR(Tile_Id), XRFDC_ADC_DEBUG_RST_OFFSET);
            if (val & XRFDC_DBG_RST_CAL_MASK) xil_printf("  Tile: %d NOT ready.\r\n", Tile_Id);
            else xil_printf("   DAC Tile%d Power-on Sequence Step: 0x%08x\r\n", Tile_Id,
                            Xil_In32(XRFDC_BASE_ADDR + 0x0000C + 0x04000 + Tile_Id * 0x4000));
        }
    }

    for (Tile_Id = 0; Tile_Id <= 3; Tile_Id++) {
        if (ipStatus.ADCTileStatus[Tile_Id].IsEnabled == 1) {
            val = XRFdc_ReadReg16(RFdcInstPtr, XRFDC_ADC_TILE_CTRL_STATS_ADDR(Tile_Id), XRFDC_ADC_DEBUG_RST_OFFSET);
            if (val & XRFDC_DBG_RST_CAL_MASK) xil_printf("  ADC Tile%d NOT ready.\r\n", Tile_Id);
            else xil_printf("   ADC Tile%d Power-on Sequence Step: 0x%08x\r\n", Tile_Id,
                            Xil_In32(XRFDC_BASE_ADDR + 0x0000C + 0x14000 + Tile_Id * 0x4000));
        }
    }

    xil_printf("\n\rData Converter start up is complete!\r\n");
}
