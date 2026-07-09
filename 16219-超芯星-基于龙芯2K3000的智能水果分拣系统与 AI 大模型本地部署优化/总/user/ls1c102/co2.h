#ifndef __CO2_H
#define __CO2_H

#ifdef __cplusplus
extern "C" {
#endif

#include "ls1x.h"

/* Y01 V2 CO2/TVOC 传感器
 *
 * 通信：UART 9600bps 8N1（默认）
 * 协议：13字节帧，AA开头，累加和校验
 *   Byte0:  0xAA     帧头
 *   Byte1:  0xC0     数据帧 / 0x01 查询响应
 *   Byte2~3: CO2 (ppm)，大端
 *   Byte4~5: TVOC (ug/m³)，大端
 *   Byte6~7: 保留/状态
 *   Byte8~11: 保留
 *   Byte12:  校验和 = 前12字节累加取低8位
 *
 * 查询命令（发送后传感器返回一帧数据）：
 *   AA 01 00 00 00 00 00 00 00 00 00 00 AB
 */

void CO2_Init(void);
void CO2_Query(void);          /* 发送查询命令 */
void CO2_Scan_Task(void);      /* 接收并解析数据 */

/* 全局变量（供外部显示） */
extern unsigned short g_co2_ppm;
extern unsigned short g_tvoc_x1000;  /* mg/m³ × 1000 */
extern unsigned int   g_co2_rx_cnt;  /* 已接收字节总数 */
extern unsigned char  g_co2_lsr;     /* UART0线路状态寄存器 */

#ifdef __cplusplus
}
#endif

#endif /* __CO2_H */
