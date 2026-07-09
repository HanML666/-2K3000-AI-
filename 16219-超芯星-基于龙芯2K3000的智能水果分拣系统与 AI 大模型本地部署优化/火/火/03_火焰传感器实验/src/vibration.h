#ifndef __VIBRATION_H
#define __VIBRATION_H

#include "ls1x.h"
#include "ls1x_gpio.h"

#define VIBRATION_Pin   GPIO_PIN_40
#define VIBRATION       gpio_get_pin(VIBRATION_Pin)  /* 1=检测到振动, 0=无振动 */

void VIBRATION_Init(void);
void VIBRATION_Test(void);

#endif
