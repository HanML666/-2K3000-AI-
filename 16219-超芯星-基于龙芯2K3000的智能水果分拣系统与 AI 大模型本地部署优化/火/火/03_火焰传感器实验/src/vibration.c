#include "vibration.h"
#include "BEEP.h"
void VIBRATION_Init(void)
{
    gpio_set_direction(VIBRATION_Pin, GPIO_Mode_In);
}

void VIBRATION_Test(void)
{
    OLED_Show_Str(30, 4, "状态:", 16);
    if (VIBRATION)
    {BEEP_ON;
        OLED_Show_Str(80, 4, "shake!", 16);}
        
    else{
        BEEP_OFF;
        OLED_Show_Str(80, 4, "safe", 16);
    }
        
}
