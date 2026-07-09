#ifndef __DHT11_H
#define __DHT11_H

#include "ls1x.h"
#include "ls1x_gpio.h"    
#include "ls1x_latimer.h"
#include "oled.h" 
#include "ls1c102_ptimer.h"

#define DQ_Pin 			GPIO_PIN_36
#define DHT11_IO_IN()    DQ_IN()
#define DHT11_IO_OUT()   DQ_OUT()

////IO操作函数			  					    			   
#define	DHT11_DQ_OUT_1 	gpio_write_pin(DQ_Pin, 1);
#define	DHT11_DQ_OUT_0 	gpio_write_pin(DQ_Pin, 0);
#define	DHT11_DQ_IN()  	gpio_get_pin(DQ_Pin)


uint8_t DHT11_Read_Data(uint16_t *temp,uint16_t *humi);	//读取温湿度
uint8_t DHT11_Read_Byte(void);				//读出一个字节
uint8_t DHT11_Read_Bit(void);				//读出一个位
uint8_t DHT11_Check(void);					//检测是否存在DHT11
void DHT11_Rst(void);						//复位DHT11   
void DQ_OUT(void);
void DQ_IN(void);
void DHT11_WHILE(void);
void DHT11_Init(void);
void DHT11_Test(void);
void dht11_uart(void);
#endif 
