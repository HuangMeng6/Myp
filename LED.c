#include "include.h"

void LEDBufClear(void)
{
	u8 i;
	for (i = 0;i < 10;i++)
	{
		LED1_5[i] = 0x00;
		LED6_10[i] = 0x00;
	}
}


void LED_Init_Show(void)
{
	num1 = 8;
	num2 = 8;
	num3 = 8;
	num4 = 8;
	num5 = 8;
	num6 = 8;
	num7 = 8;
	num8 = 8;
	num9 = 8;
	num10 = 8;
	num11 = 8;
	flag_led.byte = 0xff;
}



void LED_Show(void)
{
	LEDRESET;
	if (LED_Low == 0)
	{
		LED1SET = 1;
		LED1 = 0;
	}
	else if (LED_Low == 1)
	{
		LED2SET = 1;
		LED2 = 0;
	}
	else if (LED_Low == 2)
	{
		LED3SET = 1;
		LED3 = 0;
	}
	else if (LED_Low == 3)
	{
		LED4SET = 1;
		LED4 = 0;
	}
	else if (LED_Low == 4)
	{
		LED5SET = 1;
		LED5 = 0;
	}
	else if (LED_Low == 5)
	{
		LED6SET = 1;
		LED6 = 0;
	}
	else if (LED_Low == 6)
	{
		LED7SET = 1;
		LED7 = 0;
	}
	else if (LED_Low == 7)
	{
		LED8SET = 1;
		LED8 = 0;
	}
	else if (LED_Low == 8)
	{
		LED9SET = 1;
		LED9 = 0;
	}
	else if (LED_Low == 9)
	{
		LED10SET = 1;
		LED10 = 0;
	}
	
	if (LED1_5[LED_Low] & 0x01)
	{
		LED1SET = 1;
		LED1 = 1;
	}
	if (LED1_5[LED_Low] & 0x02)
	{
		LED2SET = 1;
		LED2 = 1;
	}
	if (LED1_5[LED_Low] & 0x04)
	{
		LED3SET = 1;
		LED3 = 1;
	}
	if (LED1_5[LED_Low] & 0x08)
	{
		LED4SET = 1;
		LED4 = 1;
	}
	if (LED1_5[LED_Low] & 0x10)
	{
		LED5SET = 1;
		LED5 = 1;
	}
	if (LED6_10[LED_Low] & 0x01)
	{
		LED6SET = 1;
		LED6 = 1;
	}
	if (LED6_10[LED_Low] & 0x02)
	{
		LED7SET = 1;
		LED7 = 1;
	}
	if (LED6_10[LED_Low] & 0x04)
	{
		LED8SET = 1;
		LED8 = 1;
	}
	if (LED6_10[LED_Low] & 0x08)
	{
		LED9SET = 1;
		LED9 = 1;
	}
	if (LED6_10[LED_Low] & 0x10)
	{
		LED10SET = 1;
		LED10 = 1;
	}
	LED_Low++;
	if (LED_Low >= 10)
	{
		LED_Low = 0;
	}
}





void LEDSETSWHO(void)
{
	LEDBufClear();
	switch (num1)
	{
		case 8:
			LED1G;
		case 0:
			LED1D;
			LED1E;
			LED1F;
		case 7:
			LED1A;
		case 1:
			LED1B;
			LED1C;
			break;
		case 2:
			LED1A;
			LED1B;
			LED1D;
			LED1E;
			LED1G;
			break;
		case 6:
			LED1E;
		case 5:
			LED1A;
			LED1C;
			LED1D;
			LED1G;
			LED1F;
			break;
		case 9:
			LED1A;
			LED1D;
		case 4:
			LED1B;
			LED1C;
			LED1F;
			LED1G;
			break;
		case 3:
			LED1A;
			LED1B;
			LED1C;
			LED1D;
			LED1G;
			break;
		case 10:
			LED1D;
			break;
		case 11:
			LED1A;
			break;	
	}
	
	switch (num2)
	{
		case 8:
			LED2G;
		case 0:
			LED2D;
			LED2E;
			LED2F;
		case 7:
			LED2A;
		case 1:
			LED2B;
			LED2C;
			break;
		case 2:
			LED2A;
			LED2B;
			LED2D;
			LED2E;
			LED2G;
			break;
		case 6:
			LED2E;
		case 5:
			LED2A;
			LED2C;
			LED2D;
			LED2G;
			LED2F;
			break;
		case 9:
			LED2A;
			LED2D;
		case 4:
			LED2B;
			LED2C;
			LED2F;
			LED2G;
			break;
		case 3:
			LED2A;
			LED2B;
			LED2C;
			LED2D;
			LED2G;
			break;
		case 10:
			LED2B;
			LED2C;
			LED2D;
			LED2E;
			LED2F;
			break;
		case 11:
			LED2A;
			LED2B;
			LED2C;
			LED2E;
			LED2F;
			break;
	}
	
	switch (num3)
	{
		case 8:
			LED3G;
		case 0:
			LED3D;
			LED3E;
			LED3F;
		case 7:
			LED3A;
		case 1:
			LED3B;
			LED3C;
			break;
		case 2:
			LED3A;
			LED3B;
			LED3D;
			LED3E;
			LED3G;
			break;
		case 6:
			LED3E;
		case 5:
			LED3A;
			LED3C;
			LED3D;
			LED3G;
			LED3F;
			break;
		case 9:
			LED3A;
			LED3D;
		case 4:
			LED3B;
			LED3C;
			LED3F;
			LED3G;
			break;
		case 3:
			LED3A;
			LED3B;
			LED3C;
			LED3D;
			LED3G;
			break;
		case 10:
			LED3D;
			break;
		case 11:
			LED3A;
			break;
	}
	
	
	switch (num4)
	{
		case 8:
			LED4G;
		case 0:
			LED4D;
			LED4E;
			LED4F;
		case 7:
			LED4A;
		case 1:
			LED4B;
			LED4C;
			break;
		case 2:
			LED4A;
			LED4B;
			LED4D;
			LED4E;
			LED4G;
			break;
		case 6:
			LED4E;
		case 5:
			LED4A;
			LED4C;
			LED4D;
			LED4G;
			LED4F;
			break;
		case 9:
			LED4A;
			LED4D;
		case 4:
			LED4B;
			LED4C;
			LED4F;
			LED4G;
			break;
		case 3:
			LED4A;
			LED4B;
			LED4C;
			LED4D;
			LED4G;
			break;
	}
	
	switch (num5)
	{
		case 8:
			LED5G;
		case 0:
			LED5D;
			LED5E;
			LED5F;
		case 7:
			LED5A;
		case 1:
			LED5B;
			LED5C;
			break;
		case 2:
			LED5A;
			LED5B;
			LED5D;
			LED5E;
			LED5G;
			break;
		case 6:
			LED5E;
		case 5:
			LED5A;
			LED5C;
			LED5D;
			LED5G;
			LED5F;
			break;
		case 9:
			LED5A;
			LED5D;
		case 4:
			LED5B;
			LED5C;
			LED5F;
			LED5G;
			break;
		case 3:
			LED5A;
			LED5B;
			LED5C;
			LED5D;
			LED5G;
			break;
	}
	
	switch (num6)
	{
		case 8:
			LED6G;
		case 0:
			LED6D;
			LED6E;
			LED6F;
		case 7:
			LED6A;
		case 1:
			LED6B;
			LED6C;
			break;
		case 2:
			LED6A;
			LED6B;
			LED6D;
			LED6E;
			LED6G;
			break;
		case 6:
			LED6E;
		case 5:
			LED6A;
			LED6C;
			LED6D;
			LED6G;
			LED6F;
			break;
		case 9:
			LED6A;
			LED6D;
		case 4:
			LED6B;
			LED6C;
			LED6F;
			LED6G;
			break;
		case 3:
			LED6A;
			LED6B;
			LED6C;
			LED6D;
			LED6G;
			break;
	}
	
	switch (num7)
	{
		case 8:
			LED7G;
		case 0:
			LED7D;
			LED7E;
			LED7F;
		case 7:
			LED7A;
		case 1:
			LED7B;
			LED7C;
			break;
		case 2:
			LED7A;
			LED7B;
			LED7D;
			LED7E;
			LED7G;
			break;
		case 6:
			LED7E;
		case 5:
			LED7A;
			LED7C;
			LED7D;
			LED7G;
			LED7F;
			break;
		case 9:
			LED7A;
			LED7D;
		case 4:
			LED7B;
			LED7C;
			LED7F;
			LED7G;
			break;
		case 3:
			LED7A;
			LED7B;
			LED7C;
			LED7D;
			LED7G;
			break;
	}
	
	switch (num8)
	{
		case 8:
			LED8G;
		case 0:
			LED8D;
			LED8E;
			LED8F;
		case 7:
			LED8A;
		case 1:
			LED8B;
			LED8C;
			break;
		case 2:
			LED8A;
			LED8B;
			LED8D;
			LED8E;
			LED8G;
			break;
		case 6:
			LED8E;
		case 5:
			LED8A;
			LED8C;
			LED8D;
			LED8G;
			LED8F;
			break;
		case 9:
			LED8A;
			LED8D;
		case 4:
			LED8B;
			LED8C;
			LED8F;
			LED8G;
			break;
		case 3:
			LED8A;
			LED8B;
			LED8C;
			LED8D;
			LED8G;
			break;
	}
	
	switch (num9)
	{
		case 8:
			LED9G;
		case 0:
			LED9D;
			LED9E;
			LED9F;
		case 7:
			LED9A;
		case 1:
			LED9B;
			LED9C;
			break;
		case 2:
			LED9A;
			LED9B;
			LED9D;
			LED9E;
			LED9G;
			break;
		case 6:
			LED9E;
		case 5:
			LED9A;
			LED9C;
			LED9D;
			LED9G;
			LED9F;
			break;
		case 9:
			LED9A;
			LED9D;
		case 4:
			LED9B;
			LED9C;
			LED9F;
			LED9G;
			break;
		case 3:
			LED9A;
			LED9B;
			LED9C;
			LED9D;
			LED9G;
			break;
	}
	
	switch (num10)
	{
		case 8:
			LED10G;
		case 0:
			LED10D;
			LED10E;
			LED10F;
		case 7:
			LED10A;
		case 1:
			LED10B;
			LED10C;
			break;
		case 2:
			LED10A;
			LED10B;
			LED10D;
			LED10E;
			LED10G;
			break;
		case 6:
			LED10E;
		case 5:
			LED10A;
			LED10C;
			LED10D;
			LED10G;
			LED10F;
			break;
		case 9:
			LED10A;
			LED10D;
		case 4:
			LED10B;
			LED10C;
			LED10F;
			LED10G;
			break;
		case 3:
			LED10A;
			LED10B;
			LED10C;
			LED10D;
			LED10G;
			break;
	}
	
	switch (num11)
	{
		case 8:
			LED11G;
		case 0:
			LED11D;
			LED11E;
			LED11F;
		case 7:
			LED11A;
		case 1:
			LED11B;
			LED11C;
			break;
		case 2:
			LED11A;
			LED11B;
			LED11D;
			LED11E;
			LED11G;
			break;
		case 6:
			LED11E;
		case 5:
			LED11A;
			LED11C;
			LED11D;
			LED11G;
			LED11F;
			break;
		case 9:
			LED11A;
			LED11D;
		case 4:
			LED11B;
			LED11C;
			LED11F;
			LED11G;
			break;
		case 3:
			LED11A;
			LED11B;
			LED11C;
			LED11D;
			LED11G;
			break;
	}
	if (DET1Flag)
		LED1_5[1] |= 0x10;
	if (DETVFlag)
		LED1_5[1] |= 0x08;
	if (DETAFlag)
		LED1_5[3] |= 0x10;
	if (DET2Flag)
		LED6_10[7] |= 0x08;
	if (DETWFlag)LED1_5[2] |= 0x08;
	if (DET3Flag)LED6_10[8] |= 0x04;
	if (DETPDFlag)
		LED6_10[0] |= 0x02;
	if (DET4Flag)LED6_10[8] |= 0x10;
	LED12D;
	LED12E;
	LED12G;
}