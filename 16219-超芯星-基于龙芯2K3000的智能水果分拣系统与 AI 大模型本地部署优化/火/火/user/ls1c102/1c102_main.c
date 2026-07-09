/*************************************************
 * 功能：火焰检测 + 振动检测（持续测量，进入模式才显示）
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
uint8_t prev_flame_state = 0xFF;
uint8_t prev_vib_state = 0xFF;

static void Show_Menu(void);

int main(void)
{
    OLED_Init();
    BEEP_Init();
    LED_Init();
    KEY_Init();
    FLAME_Init();
    VIBRATION_Init();

    printf("\r\n===== 火焰/振动检测系统启动 =====\r\n");

    while (1)
    {
        key_value = KEY_Scan();
        if (key_value != 0)
        {
            key_mode = key_value;
            OLED_Clear();
        }

        // ===== 持续测量火焰和振动 =====
        uint8_t flame_now = FLAME;       // 0=有火, 1=无火
        uint8_t shake_now = VIBRATION;   // 1=振动, 0=无

        // 蜂鸣器: 火焰(低电平=有火) 或 振动(高电平=有) 任一触发则响
        if (flame_now == 0 || shake_now == 1)
            BEEP_ON;
        else
            BEEP_OFF;

        // 状态变化时通过串口发送数据
        if (flame_now != prev_flame_state)
        {
            if (flame_now == 0)
                printf("Flame: FIRE!!!\r\n");
            else
                printf("Flame: no fire\r\n");
            prev_flame_state = flame_now;
        }
        if (shake_now != prev_vib_state)
        {
            if (shake_now)
                printf("Vibration: SHAKE!\r\n");
            else
                printf("Vibration: safe\r\n");
            prev_vib_state = shake_now;
        }

        // ===== 根据模式显示 =====
        switch (key_mode)
        {
        case 1:
            OLED_Show_Str(16, 1, "火焰检测", 16);
            OLED_Show_Str(30, 4, "状态:", 16);
            if (flame_now == 0)
                OLED_Show_Str(70, 4, "有火", 16);
            else
                OLED_Show_Str(70, 4, "无火", 16);
            break;

        case 2:
            OLED_Show_Str(16, 1, "shake检测", 16);
            OLED_Show_Str(30, 4, "状态:", 16);
            if (shake_now)
                OLED_Show_Str(80, 4, "shake!", 16);
            else
                OLED_Show_Str(80, 4, "safe", 16);
            break;

        case 0:
        default:
            Show_Menu();
            break;
        }

        delay_ms(50);
    }
    return 0;
}

static void Show_Menu(void)
{
    OLED_Show_Str(10, 1, "1 火焰检测模式", 16);
    OLED_Show_Str(10, 4, "2 shake检测模式", 16);
}
