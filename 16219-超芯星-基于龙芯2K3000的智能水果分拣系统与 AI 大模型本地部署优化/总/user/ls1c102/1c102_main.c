/***********************************************************************
 * 龙芯1C102 综合实验
 *
 * 功能：温湿度检测 + CO2显示 + 温控风扇 + OLED显示
 *
 * 硬件接线：
 *   DHT11      → GPIO_36
 *   OLED SCL   → GPIO_57 (I2C软模拟)
 *   OLED SDA   → GPIO_01 (I2C软模拟)
 *   PWMA       → GPIO_37 (PWM 20%)
 *   AIN2       → GPIO_39 (正转→高)
 *   STBY       → GPIO_38 (风扇A/B总使能)
 *   PWMB       → GPIO_35 (PWM 20%)
 *   BIN2       → GPIO_40 (正转→高)
 *   BEEP       → GPIO_04
 *   光敏 D0    → GPIO_14 (LM393)
 *   SW(拨码)   → GPIO_34
 *   CH340#1 TX → GPIO_06 (UART0_RX)   ← YOLO数据接收 (mycam.py COM9)
 *   CH340#1 RX → GPIO_07 (UART0_TX)
 *   CH340#2 TX → GPIO_08 (UART1_RX)    ← 网页监控 (COM3)
 *   CH340#2 RX → GPIO_09 (UART1_TX)    → 发送数据包给网页
 *   大舵机 PWM → GPIO_31 (DS3230MG)
 *   小舵机 PWM → GPIO_17 (SG90)
 *
 * 按键切换模式：
 *   按键1 → 温湿度检测 + 温控风扇
 *   按键2 → CO2显示
 *   按键3 → YOLO检测
 *   其他  → 返回主菜单
 **********************************************************************/

#include <stdio.h>
#include "ls1x.h"
#include "Config.h"
#include "ls1x_gpio.h"
#include "ls1x_latimer.h"
#include "ls1c102_ptimer.h"
#include "ls1x_common.h"
#include "ls1x_exti.h"
#include "ls1c102_touch.h"
#include "ls1x_string.h"
#include "ls1x_uart.h"
#include "ls1x_clock.h"
#include "UserGpio.h"
#include "oled.h"
#include "queue.h"
#include "LED.h"
#include "KEY.h"
#include "BEEP.h"
#include "dht11.h"
#include "FAN.h"

Circular_queue_t uart0_q;
Circular_queue_t uart1_q;
uint8_t  Read_Buffer[DATA_LEN];
uint8_t  Read_length;
uint16_t temperature, humidity;
uint8_t  send_flag = 0;
uint8_t  key_value = 0;
int      key_mode = 0;
int8_t   yolo_detect = 0;   // YOLO检测结果: 0=无, 1=apple, 2=banana
int      duty = 5;    // 舵机脉宽: 5=0°, 9=70°, 15=180° (0.1ms/格)
uint8_t  uart1_tick = 0;  // 发送数据包计数器
uint8_t  light_val = 0;   // 光敏传感器: 0=亮, 1=暗
int8_t   last_yolo = 0;   // 上一次检测结果
uint16_t apple_cnt = 0;   // apple计数
uint16_t banana_cnt = 0;  // banana计数
uint16_t orange_cnt = 0;  // orange计数
uint8_t  sg90_triggered = 0;  // SG90是否已触发（触发后保持90度）
int      sg90_duty = 5;       // SG90占空比: 5=0°, 15=90° (0.1ms/格)
int      fan_a_duty = 80;
int      fan_b_duty = 80;
#define LIGHT_PIN  GPIO_PIN_14
#define SG90_PIN   GPIO_PIN_17

static void Show_Menu(void);
static void Mode_TempHumi(void);
static void Mode_YOLO(void);

int main(void)
{
    SystemClockInit();
    GPIOInit();
    IIC_Init();
    OLED_Init();
    SW_Init();
    BEEP_Init();
    LED_Init();
    KEY_Init();
    DHT11_Init();
    // 大舵机 DS3230MG (GPIO_31)
    /* TB6612 初始化（风扇A + 风扇B）*/
    gpio_pin_remap(GPIO_PIN_37, GPIO_FUNC_GPIO);
    gpio_pin_remap(GPIO_PIN_39, GPIO_FUNC_GPIO);
    gpio_pin_remap(GPIO_PIN_35, GPIO_FUNC_GPIO);
    gpio_pin_remap(GPIO_PIN_40, GPIO_FUNC_GPIO);
    gpio_pin_remap(GPIO_PIN_38, GPIO_FUNC_GPIO);
    // PWMA (GPIO_37) — PWM控制，不在main里写死
    gpio_set_direction(GPIO_PIN_37, GPIO_Mode_Out);
    // AIN2 (GPIO_39) — 方向正转→高
    gpio_set_direction(GPIO_PIN_39, GPIO_Mode_Out);
    gpio_write_pin(GPIO_PIN_39, 1);
    // PWMB (GPIO_35) — PWM控制，不在main里写死
    gpio_set_direction(GPIO_PIN_35, GPIO_Mode_Out);
    // BIN2 (GPIO_40) — 方向正转→高
    gpio_set_direction(GPIO_PIN_40, GPIO_Mode_Out);
    gpio_write_pin(GPIO_PIN_40, 1);
    // STBY (GPIO_38) — 使能
    gpio_set_direction(GPIO_PIN_38, GPIO_Mode_Out);
    gpio_write_pin(GPIO_PIN_38, 1);
    FAN_Init();

    // 小舵机 SG90 (GPIO_17)
    gpio_pin_remap(SG90_PIN, GPIO_FUNC_GPIO);
    gpio_set_direction(SG90_PIN, GPIO_Mode_Out);
    gpio_write_pin(SG90_PIN, 0);

    // 光敏传感器 GPIO_14 (输入)
    gpio_pin_remap(LIGHT_PIN, GPIO_FUNC_GPIO);
    gpio_set_direction(LIGHT_PIN, GPIO_Mode_In);

    Queue_Init(&uart0_q);
    Queue_Init(&uart1_q);
    timer_init(1);
    Uart0_init(115200);   // 接收YOLO水果类型
    Uart1_init(115200);   // 发送数据包给网页
    EnableInt();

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
            Mode_TempHumi();
            break;
        case 2:
            Mode_YOLO();
            break;
        case 0:
        default:
            Show_Menu();
            break;
        }

        // ======== 持续测量温湿度和光敏（不管在哪个模式）========
        DHT11_Read_Data(&temperature, &humidity);
        light_val = gpio_get_pin(LIGHT_PIN);  // 0=亮, 1=暗

        gpio_write_pin(GPIO_PIN_20, send_flag);
        SW_OPEN();

        if (!Queue_isEmpty(&uart0_q))
        {
            Read_length = Queue_HadUse(&uart0_q);
            if (Read_length > DATA_LEN)
                Read_length = DATA_LEN;
            Queue_Read(&uart0_q, Read_Buffer, Read_length);

            if (Read_length > 0)
            {
                uint8_t ch = Read_Buffer[Read_length - 1];
                if (ch >= '0' && ch <= '3')
                    yolo_detect = ch - '0';
            }
            memset(Read_Buffer, 0, DATA_LEN);
        }

        // 水果计数（只有新水果进入时才加1）
        if (yolo_detect != last_yolo && yolo_detect > 0)
        {
            if (yolo_detect == 1) apple_cnt++;
            else if (yolo_detect == 2) banana_cnt++;
            else if (yolo_detect == 3) orange_cnt++;
        }
        last_yolo = yolo_detect;

        if (yolo_detect == 1)
            duty = 5;    // apple → 0°
        else if (yolo_detect == 2)
            duty = 9;    // banana → 70°
        else if (yolo_detect == 3)
            duty = 13;   // orange → ~140°

        // SG90小舵机：首次识别到水果后触发90度并保持
        if (yolo_detect > 0 && sg90_triggered == 0)
        {
            sg90_triggered = 1;
            sg90_duty = 24;  // 2.0ms → ~135°
        }

        LED1_CTRL(send_flag);
        LED2_CTRL(yolo_detect == 1);
        LED3_CTRL(yolo_detect == 2 || yolo_detect == 3);
        LED4_CTRL(yolo_detect != 0);

        // ======== 通过UART1发送数据包给网页 ========
        uart1_tick++;
        if (uart1_tick >= 3)  // 约3秒发一次
        {
            uart1_tick = 0;
            char packet[48];
            sprintf(packet, "T:%d H:%d F:%d L:%d A:%d B:%d O:%d\r\n",
                    temperature, humidity, yolo_detect, light_val,
                    apple_cnt, banana_cnt, orange_cnt);
            UART_SendDataALL(UART1, (uint8_t *)packet, strlen(packet));
        }

        delay_ms(20);
    }
    return 0;
}

static void Show_Menu(void)
{
    OLED_Show_Str(10, 0, "实验", 16);
    OLED_Show_Str(16, 3, "1 温湿度检测", 16);
    OLED_Show_Str(16, 5, "2 YOLO检测", 16);
}

static void Mode_YOLO(void)
{
    OLED_Show_Str(10, 0,  "YOLO检测   ", 16);
    if (yolo_detect == 0)
    {
        OLED_Show_Str(16, 3, "当前: ---   ", 16);
    }
    else if (yolo_detect == 1)
    {
        OLED_Show_Str(16, 3, "当前: APPLE ", 16);
    }
    else if (yolo_detect == 2)
    {
        OLED_Show_Str(16, 3, "当前: BANANA", 16);
    }
    else if (yolo_detect == 3)
    {
        OLED_Show_Str(16, 3, "当前: ORANGE", 16);
    }

    // 根据实际舵机角度显示
    if (duty == 5)
        OLED_Show_Str(16, 5, "舵机: 0度  ", 16);
    else if (duty == 9)
        OLED_Show_Str(16, 5, "舵机: 70度 ", 16);
    else if (duty == 13)
        OLED_Show_Str(16, 5, "舵机: 140度", 16);

}

static void Mode_TempHumi(void)
{
    OLED_Show_Str(10, 0, "温湿度检测", 16);
    OLED_Show_Str(16, 3, "湿度:      %", 16);
    OLED_Show_Str(16, 6, "温度:      .C", 16);

    OLED_ShowInt32Num(56, 3, humidity, 3, 16);
    OLED_ShowInt32Num(56, 6, temperature, 3, 16);

    if (send_flag)
    {
        char uart_buf[32];
        sprintf(uart_buf, "Temp:%2d C Humi:%2d %%", temperature, humidity);
        UART_SendDataALL(UART0, (uint8_t *)uart_buf, strlen(uart_buf));
    }
}

