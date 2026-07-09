/*************************************************
 * 功能：火焰检测 + 振动检测
 *
 * 硬件接线：
 *   火焰传感器 → GPIO_35
 *   振动传感器(LM393) → GPIO_40
 *
 * 按键切换模式：
 *   按键1 → 火焰检测
 *   按键2 → 振动检测
 *   其他  → 主菜单
 **************************************************/
#include "ls1x.h"
#include "ls1x_gpio.h"
#include "UserGpio.h"
#include "Config.h"
#include "ls1x_clock.h"
#include "ls1x_latimer.h"
#include "ls1c102_ptimer.h"
#include "LED.h"
#include "KEY.h"
#include "BEEP.h"
#include "oled.h"
#include "flame.h"
#include "vibration.h"

uint8_t key_value = 0;
int     key_mode = 0;

static void Show_Menu(void);

int main(void)
{
    OLED_Init();
    BEEP_Init();
    LED_Init();
    KEY_Init();
    FLAME_Init();
    VIBRATION_Init();

    while (1)
    {
        key_value = KEY_Scan();
        if (key_value != 0)
        {
            key_mode = key_value;
            OLED_Clear();
        }

        switch (key_mode)
        {
        case 1:
            OLED_Show_Str(16, 1, "火焰检测", 16);
            FLAME_Test();
            break;

        case 2:
            OLED_Show_Str(16, 1, "shake检测", 16);
            VIBRATION_Test();
            break;

        case 0:
        default:
            Show_Menu();
            break;
        }
    }
    return 0;
}

static void Show_Menu(void)
{
    OLED_Show_Str(10, 1, "1 火焰检测模式", 16);
    OLED_Show_Str(10, 4, "2 shake检测模式", 16);
}
