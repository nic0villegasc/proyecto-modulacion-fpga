#ifndef CONTROL_HW_H
#define CONTROL_HW_H
/* Board side of the research control panel (control_hw.c). */
#define CONTROL_UDP_PORT   9003
#define CONTROL_HTTP_PORT  80

/* After lwIP and the netif are up. Returns 0 on success. */
int  control_hw_init(void);
/* Every main-loop pass: power log sampling + serial console. */
void control_hw_poll(void);
#endif
