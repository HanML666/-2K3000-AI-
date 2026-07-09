#ifndef __BEEP_H
#define __BEEP_H

#ifdef __cplusplus
extern "C" {
#endif

#include "ls1x.h"


#define BEEP        GPIO_PIN_4
#define BEEP_ON     gpio_write_pin(BEEP, 0)
#define BEEP_OFF    gpio_write_pin(BEEP, 1)

#define SW        GPIO_PIN_34

void BEEP_Init(void);
void SW_Init(void);
void SW_OPEN(void);

#ifdef __cplusplus
}
#endif

#endif // __BEEP_H
