#include "include.h"


void Time1_Init(void)
{
	PR1CON = 0x00;
	T1CON = 0x11;
	T1IF = 0;
	T1IE = 1;
	GIE = 1;
}


u16 adc_value_buf[4];
u8 adc_ch_num;
void adc_value_gat(void)
{
	if (!adc_flag)
	{
		adc_flag = 1;
		if (adc_ch_num == 0)
		{
			Get_ADC_Int(ADC_CH_AN14,ADC_Vref_VDD,ADC_Fre_CPU_128);//NTC电压
		}
		else if (adc_ch_num == 1)
		{
			Get_ADC_Int(ADC_CH_AN15,ADC_Vref_3V,ADC_Fre_CPU_128);//VIN电压
		}
		else if (adc_ch_num == 2)
		{
			Get_ADC_Int(ADC_CH_AN16,ADC_Vref_3V,ADC_Fre_CPU_128);//+电流
		}
		else if (adc_ch_num == 3)
		{
			Get_ADC_Int(ADC_CH_AN19,ADC_Vref_3V,ADC_Fre_CPU_128);//-电流
		}
		else if (adc_ch_num == 4)
		{
			adc_flag = 0;
			adc_ch_num = 0;
		}
	}
	else
	{
		adc_flag = 0;
		adc_value_buf[adc_ch_num] = Get_Adc_Value();
		adc_ch_num++;
		if (adc_ch_num > 4)
		{
			adc_ch_num = 0;
			
		}
	}
}


const u16 TemValue[86] = {3112,3074,3034,2994,2953,2912,2870,2827,2784,2741,2697,2653,2608,2564,2519,2475,2430,2386,\
	2342,2297,2254,2210,2167,2123,2080,2038,1986,1936,1888,1841,1796,1752,1709,1667,1627,1587,1548,1510,1473,1436,1400,\
	1365,1330,1295,1261,1228,1195,1163,1131,1100,1069,1039,1009,980,952,924,897,871,845,821,796,773,750,728,707,687,667,\
	647,629,611,594,577,560,545,529,514,500,485,471,458,444,430,417,403,390,377};

u8 temp;
void get_temp(void)
{
    u8 i = 0;
    // 1. 处理超出量程的情况（温度>80℃）
    if (adc_value_buf[0] < TemValue[85])
    {
        temp = 85;  // 用81表示超过80℃（可自定义）
        return;
    }
    // 2. 处理温度=0℃的情况（ADC值≥TemValue[0]）
    if (adc_value_buf[0] >= TemValue[0])
    {
        temp = 0;
        return;
    }
    // 3. 正常范围：遍历数组找对应温度
    while (adc_value_buf[0] < TemValue[i])
    {
        i++;
        // 防止极端情况数组越界（冗余保护）
        if (i >= 85)
        {
            break;
        }
    }
    temp = i;
}


u8 value_cunt;
u16 vin;
u16 vin_buf;
u8 timcunt;
u8 SysCunt;


void delay_up(void)
{
	for	(vin = 0;vin < 10000;vin++)
		for(value_cunt = 0;value_cunt < 100;value_cunt++);
	UP_Flag = 1;
	vin = 0;
	value_cunt = 0;
	num1 = 0;
	num2 = 0;
	num3 = 0;
	num4 = 0;
	num5 = 0;
	num6 = 0;
	num7 = 0;
	num8 = 0;
	num9 = 0;
	num10 = 0;
	num11 = 0;
}

void main(void)
{
	////初始化函数 需要串口以及OP等功能，请在Sys_Int.c文件中修改
	System_Int();
	Time1_Init();
	TRISA5 = 1;
	LED_Init_Show();
	LEDON_Flag = 1;
	delay_up();
	flag_led.byte = 0;
	while(1)
	{
		if (SysCunt >= 10)//10ms
		{
			SysCunt -= 10;
			timcunt++;
		}
		if (timcunt == 10)//100ms
		{
			adc_value_gat();
			//vin
			vin_buf = adc_value_buf[1] << 1;
			vin = vin_buf / 13;
			//temp
			get_temp();
//			num10 = temp / 10;
//			num11 = temp % 10;
			num1 = adc_value_buf[2] / 1000;
			num2 = adc_value_buf[2] % 1000 / 100;
			num3 = adc_value_buf[2] % 100 / 10;
			num4 = adc_value_buf[2] % 10;
			num7 = adc_value_buf[3] / 1000;
			num8 = adc_value_buf[3] % 1000 / 100;
			num9 = adc_value_buf[3] % 100 / 10;
			num10 = adc_value_buf[3] % 10;
		}
	}
}


#define tim_value	4246
///中断服务函数
void interrupt Timer0_Isr(void)
{   
	if(T1IF)
	{
		T1IF = 0;  ///清零T1IF中断标志位100us
		T1H  = (0xffff - tim_value) / 0xff;
		T1L  = (0xffff - tim_value) % 0xff;
		LEDSETSWHO();
		if (LEDON_Flag)
		{
			LED_Show();
		}
		else
		{
			LEDRESET;
		}
		SysCunt++;
	}
}