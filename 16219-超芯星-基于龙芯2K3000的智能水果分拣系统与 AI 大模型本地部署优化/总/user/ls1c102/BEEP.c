#include "BEEP.h"
#include "ls1x_gpio.h"
#include "ls1x_latimer.h"

void BEEP_Init(void)
{
    gpio_write_pin(BEEP, 1);
    gpio_set_direction(BEEP, GPIO_Mode_Out);
}
void SW_Init(void)
{
    gpio_write_pin(SW, 0);
    gpio_set_direction(SW, GPIO_Mode_In);
}
void SW_OPEN(void)
{
    if (gpio_get_pin(SW) == 1)
    {
        BEEP_ON ;
        delay_ms(100);
    }
}