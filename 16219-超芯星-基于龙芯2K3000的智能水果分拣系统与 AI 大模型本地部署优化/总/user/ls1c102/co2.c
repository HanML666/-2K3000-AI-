/**********************************************************************
 * CO2/TVOC 传感器驱动（Y01 V2，UART0通信）
 *
 * Y01 V2 通过 UART0 与龙芯1C102通信
 *   TX → GPIO_06 (UART0_RX)
 *   RX → GPIO_07 (UART0_TX)
 *
 * 协议：13字节帧
 *   Byte0:  0xAA     帧头
 *   Byte1:  0xC0     数据帧
 *   Byte2~3: CO2 (ppm)，大端
 *   Byte4~5: TVOC (ug/m³ = mg/m³×1000)，大端
 *   Byte12:  校验和 = 前12字节累加取低8位
 **********************************************************************/

#include "co2.h"
#include "queue.h"
#include "ls1x_uart.h"
#include "ls1x.h"

/* ========== 协议常量 ========== */
#define Y01_FRAME_LEN      13
#define Y01_HEADER         0xAA

/* 查询命令：AA 01 ... AB */
static const unsigned char g_query_cmd[Y01_FRAME_LEN] = {
    0xAA, 0x01, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xAB
};

/* ========== 全局变量 ========== */
unsigned short g_co2_ppm     = 0;
unsigned short g_tvoc_x1000  = 0;
unsigned int   g_co2_rx_cnt  = 0;
unsigned char  g_co2_lsr     = 0;       /* UART0状态寄存器（调试用） */

extern Circular_queue_t uart0_q;

/**********************************************************************
 * 累加和校验
 **********************************************************************/
static unsigned char Y01_CheckSum(const unsigned char *data)
{
    unsigned char sum = 0;
    unsigned char i;
    for (i = 0; i < Y01_FRAME_LEN - 1; i++)
        sum += data[i];
    return sum - data[Y01_FRAME_LEN - 1];
}

/**********************************************************************
 * 解析一帧数据
 **********************************************************************/
static void Y01_ParseFrame(const unsigned char *data)
{
    if (data[0] != Y01_HEADER) return;
    if (data[1] != 0xC0 && data[1] != 0x01) return;
    if (Y01_CheckSum(data) != 0) return;

    g_co2_ppm    = ((unsigned short)data[2] << 8) | data[3];
    g_tvoc_x1000 = ((unsigned short)data[4] << 8) | data[5];
}

/**********************************************************************
 * 从队列中读取一帧（含帧对齐）
 **********************************************************************/
static unsigned char Y01_TryReadFrame(void)
{
    unsigned char buf[Y01_FRAME_LEN];

    if (Queue_HadUse(&uart0_q) < Y01_FRAME_LEN)
        return 0;

    Queue_Read(&uart0_q, buf, Y01_FRAME_LEN);

    if (buf[0] != Y01_HEADER)
    {
        /* 丢1字节，剩下的写回 */
        Queue_Wirte(&uart0_q, buf + 1, Y01_FRAME_LEN - 1);
        return 0;
    }

    Y01_ParseFrame(buf);
    return 1;
}

/**********************************************************************
 * 初始化
 **********************************************************************/
void CO2_Init(void)
{
    g_co2_ppm     = 0;
    g_tvoc_x1000  = 0;
    g_co2_rx_cnt  = 0;
    g_co2_lsr     = 0;
}

/**********************************************************************
 * 发送查询命令
 **********************************************************************/
void CO2_Query(void)
{
    UART_SendDataALL(UART0, (unsigned char *)g_query_cmd, Y01_FRAME_LEN);
}

/**********************************************************************
 * CO2 扫描任务（主循环中周期调用）
 *
 * 1. 记录 UART0_LSR 状态（调试用）
 * 2. 直接轮询 UART0 硬件读字节
 * 3. 从队列解析数据帧
 **********************************************************************/
void CO2_Scan_Task(void)
{
    unsigned char ch;

    /* 记录当前UART状态寄存器 */
    g_co2_lsr = UART0_LSR;

    /* 轮询UART0硬件——读走所有可用字节 */
    while (UART0_LSR & 0x01)
    {
        ch = UART0_RxData;               /* 读数据，同时清除RXNE标志 */
        g_co2_rx_cnt++;
        Queue_Wirte(&uart0_q, &ch, 1);
    }

    /* 从队列解析帧 */
    for (int i = 0; i < 3; i++)
    {
        if (Queue_HadUse(&uart0_q) < Y01_FRAME_LEN)
            break;
        if (Y01_TryReadFrame())
            break;
    }
}
