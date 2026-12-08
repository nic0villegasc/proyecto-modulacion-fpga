#include "board_io.h"
#include "xgpio.h"
#include "xparameters.h"
#include "xstatus.h"
#include "xil_printf.h"

#define GPIO_CH 1                    /* both AXI GPIOs are single-channel */

static XGpio leds, dips;
static u32   led_state = 0;
static u32   id        = 0;
static int   ready     = 0;

int board_io_init(void)
{
    if (XGpio_Initialize(&leds, XPAR_XGPIO_0_BASEADDR) != XST_SUCCESS ||
        XGpio_Initialize(&dips, XPAR_XGPIO_1_BASEADDR) != XST_SUCCESS) {
        xil_printf("[board] AXI GPIO init failed; using board id 0\r\n");
        id = 0;
        return XST_FAILURE;
    }
    XGpio_SetDataDirection(&leds, GPIO_CH, 0x0);   /* all outputs */
    XGpio_SetDataDirection(&dips, GPIO_CH, 0xF);   /* all inputs  */
    XGpio_DiscreteWrite(&leds, GPIO_CH, 0);

    u32 sw = XGpio_DiscreteRead(&dips, GPIO_CH) & 0xF;
    id = sw & 0x3;
    ready = 1;
    xil_printf("[board] DIP switches = 0x%x -> board id %d\r\n", (int)sw, (int)id);
    return XST_SUCCESS;
}

u32 board_id(void) { return id; }

static void led_write(void)
{
    if (ready) XGpio_DiscreteWrite(&leds, GPIO_CH, led_state);
}

void board_led_set(u32 mask, int on)
{
    led_state = on ? (led_state | mask) : (led_state & ~mask);
    led_write();
}

void board_led_toggle(u32 mask)
{
    led_state ^= mask;
    led_write();
}
