#include "flame.h"
#include "ls1x_exti.h"
#include "BEEP.h"
uint8_t display[20];

void FLAME_Init(void)
{
	gpio_set_direction(FLAME_Pin, GPIO_Mode_In);

}

void FLAME_Test(void)
{
	OLED_Show_Str(30,4,"状态：",16);
	if(FLAME){
		OLED_Show_Str(70,4,"无火",16);
		BEEP_OFF;
	}else{
		OLED_Show_Str(70,4,"有火",16);
		BEEP_ON;
	}
	
}


