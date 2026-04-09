#ifndef __DEFINE__
#define __DEFINE__



#define		ADC_CH_AN0	0
#define		ADC_CH_AN1	1
#define		ADC_CH_AN2	2
#define		ADC_CH_AN3	3
#define		ADC_CH_AN4	4
#define		ADC_CH_AN5	5
#define		ADC_CH_AN6	6
#define		ADC_CH_1_4VDD	7
#define		ADC_CH_AN8	8
#define		ADC_CH_AN9	9
#define		ADC_CH_AN10	10
#define		ADC_CH_AN11	11
#define		ADC_CH_AN12	12
#define		ADC_CH_AN13	13
#define		ADC_CH_AN14	14
#define		ADC_CH_AN15	15
#define		ADC_CH_AN16	16
#define		ADC_CH_AN17	17
#define		ADC_CH_AN18	18
#define		ADC_CH_AN19	19
#define		ADC_CH_AN20	20
#define		ADC_CH_AN21	21
#define		ADC_CH_AN22	22
#define		ADC_CH_OPO	23
#define		ADC_CH_GND	24

#define		ADC_Vref_1_3V	3
#define		ADC_Vref_2V	2
#define		ADC_Vref_3V	1
#define		ADC_Vref_VDD	0

#define		ADC_Fre_CPU_1	0
#define		ADC_Fre_CPU_2	1
#define		ADC_Fre_CPU_4	2
#define		ADC_Fre_CPU_8	3
#define		ADC_Fre_CPU_16	4
#define		ADC_Fre_CPU_32	5
#define		ADC_Fre_CPU_128	6
#define		ADC_Fre_CPU_FRC	7

#define	ENABLE 		1
#define	DISABLE		0

	typedef unsigned char  	u8;
	typedef unsigned short 	u16;
	typedef unsigned long  	u32;
	
	typedef signed char    	i8;
	typedef signed short int i16;
	typedef signed long    	i32;
	
typedef union {
 u8 byte;
 struct {
 u8 bit0 : 1;
 u8 bit1 : 1;
 u8 bit2 : 1;
 u8 bit3 : 1;
 u8 bit4 : 1;
 u8 bit5 : 1;
 u8 bit6 : 1;
 u8 bit7 : 1;
 } bits;
} bits8_t;


bits8_t flag;
#define tick_flag	flag.bits.bit0
#define adc_flag	flag.bits.bit1
#define LEDON_Flag	flag.bits.bit2
#define UP_Flag		flag.bits.bit3


bits8_t flag_led;
#define DET1Flag	flag_led.bits.bit0
#define DETVFlag	flag_led.bits.bit1
#define DETAFlag	flag_led.bits.bit2
#define DET2Flag	flag_led.bits.bit3
#define DETWFlag	flag_led.bits.bit4
#define DETPDFlag	flag_led.bits.bit5
#define DET3Flag	flag_led.bits.bit6
#define DET4Flag	flag_led.bits.bit7


int number = 0;
int	ADC_NEGATIVE_FLAG = 0;	//ADC_offset负偏标志位
int	ADC_POSITIVE_FLAG = 0;	//ADC_offset正偏标志位	
int	ADC_TIM_FLAG = 0;		//ADC_offset校准标志位
volatile u16 Gui_AdcValue; 	//可仿真在view-watch窗口查看采集值


u8 LED1_5[10];
u8 LED6_10[10];
u8 LED_Low;



#define LED1        PORTC7
#define LED2        PORTC6
#define LED3        PORTC5
#define LED4        PORTC3
#define LED5        PORTC2
#define LED6        PORTB4
#define LED7        PORTA2
#define LED8        PORTA3
#define LED9        PORTB3
#define LED10       PORTB2


#define LED1SET		TRISC7
#define LED2SET		TRISC6
#define LED3SET     TRISC5
#define LED4SET     TRISC3
#define LED5SET     TRISC2
#define LED6SET     TRISB4
#define LED7SET     TRISA2
#define LED8SET     TRISA3
#define LED9SET     TRISB3
#define LED10SET    TRISB2
#define LEDRESET	{LED1SET = 0;LED2SET = 0;LED3SET = 0;LED4SET = 0;LED5SET = 0;LED6SET = 0;LED7SET = 0;LED8SET = 0;LED9SET = 0;LED10SET = 0;}


#define LED1A	LED1_5[5] |= 0x01
#define LED1B	LED1_5[0] |= 0x10
#define LED1C	LED1_5[2] |= 0x10
#define LED1D	LED1_5[5] |= 0x02
#define LED1E	LED1_5[5] |= 0x04
#define LED1F	LED1_5[5] |= 0x08
#define LED1G	LED1_5[5] |= 0x10

#define LED2A	LED1_5[1] |= 0x04
#define LED2B	LED1_5[2] |= 0x02
#define LED2C	LED1_5[3] |= 0x04
#define LED2D	LED1_5[3] |= 0x02
#define LED2E	LED1_5[4] |= 0x02
#define LED2F	LED1_5[4] |= 0x04
#define LED2G	LED1_5[4] |= 0x08

#define LED3A	LED1_5[0] |= 0x02
#define LED3B	LED1_5[1] |= 0x01
#define LED3C	LED1_5[0] |= 0x04
#define LED3D	LED1_5[2] |= 0x01
#define LED3E	LED1_5[0] |= 0x08
#define LED3F	LED1_5[3] |= 0x01
#define LED3G	LED1_5[4] |= 0x01

#define LED4A	LED1_5[6] |= 0x01
#define LED4B	LED1_5[6] |= 0x02
#define LED4C	LED1_5[6] |= 0x04
#define LED4D	LED6_10[0] |= 0x01
#define LED4E	LED1_5[6] |= 0x10
#define LED4F	LED6_10[6] |= 0x01
#define LED4G	LED6_10[3] |= 0x01

#define LED5A	LED6_10[0] |= 0x04
#define LED5B	LED6_10[1] |= 0x04
#define LED5C	LED6_10[2] |= 0x04
#define LED5D	LED6_10[3] |= 0x04
#define LED5E	LED6_10[4] |= 0x04
#define LED5F	LED6_10[5] |= 0x04
#define LED5G	LED6_10[6] |= 0x04

#define LED6A	LED1_5[7] |= 0x01
#define LED6B	LED1_5[7] |= 0x02
#define LED6C	LED1_5[7] |= 0x04
#define LED6D	LED1_5[7] |= 0x08
#define LED6E	LED1_5[7] |= 0x10
#define LED6F	LED6_10[7] |= 0x01
#define LED6G	LED6_10[7] |= 0x02


#define LED7A	LED6_10[0] |= 0x08
#define LED7B	LED6_10[1] |= 0x08
#define LED7C	LED6_10[2] |= 0x08
#define LED7D	LED6_10[3] |= 0x08
#define LED7E	LED6_10[4] |= 0x08
#define LED7F	LED6_10[5] |= 0x08
#define LED7G	LED6_10[6] |= 0x08


#define LED8A	LED1_5[8] |= 0x01
#define LED8B	LED1_5[8] |= 0x02
#define LED8C	LED1_5[8] |= 0x04
#define LED8D	LED1_5[8] |= 0x08
#define LED8E	LED1_5[8] |= 0x10
#define LED8F	LED6_10[8] |= 0x01
#define LED8G	LED6_10[8] |= 0x02


#define LED9A	LED6_10[4] |= 0x01
#define LED9B	LED6_10[1] |= 0x02
#define LED9C	LED6_10[2] |= 0x02
#define LED9D	LED6_10[3] |= 0x02
#define LED9E	LED6_10[4] |= 0x02
#define LED9F	LED6_10[5] |= 0x02
#define	LED9G	LED1_5[6] |= 0x08


#define LED10A	LED6_10[0] |= 0x10
#define LED10B	LED6_10[1] |= 0x10
#define LED10C	LED6_10[2] |= 0x10
#define LED10D	LED6_10[3] |= 0x10
#define LED10E	LED6_10[4] |= 0x10
#define LED10F	LED6_10[5] |= 0x10
#define LED10G	LED6_10[6] |= 0x10


#define LED11A	LED1_5[9] |= 0x01
#define LED11B	LED1_5[9] |= 0x02
#define LED11C	LED1_5[9] |= 0x04
#define LED11D	LED1_5[9] |= 0x08
#define LED11E	LED1_5[9] |= 0x10
#define LED11F	LED6_10[9] |= 0x01
#define LED11G	LED6_10[9] |= 0x02


#define LED12D	LED6_10[9] |= 0x08
#define LED12E	LED6_10[9] |= 0x04
#define LED12G	LED6_10[7] |= 0x10



u8 num1;
u8 num2;
u8 num3;
u8 num4;
u8 num5;
u8 num6;
u8 num7;
u8 num8;
u8 num9;
u8 num10;
u8 num11;


void LED_Show(void);
void LEDSETSWHO(void);
void LED_Init_Show(void);

#endif