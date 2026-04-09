opt subtitle "Microchip Technology Omniscient Code Generator v1.45 (PRO mode) build 201711160504"

opt pagewidth 120

	opt pm

	processor	18m584xa
opt include "E:\Program Files (x86)\HC-IDE\picc_compiler\include\18m584xa.cgen.inc"
clrc	macro
	bcf	3,0
	endm
clrz	macro
	bcf	3,2
	endm
setc	macro
	bsf	3,0
	endm
setz	macro
	bsf	3,2
	endm
skipc	macro
	btfss	3,0
	endm
skipz	macro
	btfss	3,2
	endm
skipnc	macro
	btfsc	3,0
	endm
skipnz	macro
	btfsc	3,2
	endm
	FNCALL	_main,_LED_Init_Show
	FNCALL	_main,_System_Int
	FNCALL	_main,_Time1_Init
	FNCALL	_main,___lwdiv
	FNCALL	_main,___lwmod
	FNCALL	_main,_adc_value_gat
	FNCALL	_main,_delay_up
	FNCALL	_main,_get_temp
	FNCALL	_adc_value_gat,_Get_ADC_Int
	FNCALL	_adc_value_gat,_Get_Adc_Value
	FNCALL	_Get_ADC_Int,_Adc_Ch_Choose_Int
	FNCALL	_System_Int,_Adc_Offset1
	FNCALL	_System_Int,_Gpio_Int
	FNCALL	_System_Int,_Ram_Int
	FNCALL	_Adc_Offset1,_Delay_Us
	FNCALL	_Adc_Offset1,_Get_Adc_Value
	FNROOT	_main
	FNCALL	_Timer0_Isr,_LEDSETSWHO
	FNCALL	_Timer0_Isr,_LED_Show
	FNCALL	_LEDSETSWHO,_LEDBufClear
	FNCALL	intlevel1,_Timer0_Isr
	global	intlevel1
	FNROOT	intlevel1
	global	_TemValue
psect	strings,class=STRING,delta=2,noexec
global __pstrings
__pstrings:
stringtab:
	global    __stringtab
__stringtab:
;	String table - string pointers are 1 byte each
stringcode:stringdir:
movlw high(stringdir)
movwf pclath
movf fsr,w
incf fsr
	addwf pc
	global __stringbase
__stringbase:
	retlw	0
psect	strings
	global    __end_of__stringtab
__end_of__stringtab:
	file	"main.c"
	line	57
_TemValue:
	retlw	028h
	retlw	0Ch

	retlw	02h
	retlw	0Ch

	retlw	0DAh
	retlw	0Bh

	retlw	0B2h
	retlw	0Bh

	retlw	089h
	retlw	0Bh

	retlw	060h
	retlw	0Bh

	retlw	036h
	retlw	0Bh

	retlw	0Bh
	retlw	0Bh

	retlw	0E0h
	retlw	0Ah

	retlw	0B5h
	retlw	0Ah

	retlw	089h
	retlw	0Ah

	retlw	05Dh
	retlw	0Ah

	retlw	030h
	retlw	0Ah

	retlw	04h
	retlw	0Ah

	retlw	0D7h
	retlw	09h

	retlw	0ABh
	retlw	09h

	retlw	07Eh
	retlw	09h

	retlw	052h
	retlw	09h

	retlw	026h
	retlw	09h

	retlw	0F9h
	retlw	08h

	retlw	0CEh
	retlw	08h

	retlw	0A2h
	retlw	08h

	retlw	077h
	retlw	08h

	retlw	04Bh
	retlw	08h

	retlw	020h
	retlw	08h

	retlw	0F6h
	retlw	07h

	retlw	0C2h
	retlw	07h

	retlw	090h
	retlw	07h

	retlw	060h
	retlw	07h

	retlw	031h
	retlw	07h

	retlw	04h
	retlw	07h

	retlw	0D8h
	retlw	06h

	retlw	0ADh
	retlw	06h

	retlw	083h
	retlw	06h

	retlw	05Bh
	retlw	06h

	retlw	033h
	retlw	06h

	retlw	0Ch
	retlw	06h

	retlw	0E6h
	retlw	05h

	retlw	0C1h
	retlw	05h

	retlw	09Ch
	retlw	05h

	retlw	078h
	retlw	05h

	retlw	055h
	retlw	05h

	retlw	032h
	retlw	05h

	retlw	0Fh
	retlw	05h

	retlw	0EDh
	retlw	04h

	retlw	0CCh
	retlw	04h

	retlw	0ABh
	retlw	04h

	retlw	08Bh
	retlw	04h

	retlw	06Bh
	retlw	04h

	retlw	04Ch
	retlw	04h

	retlw	02Dh
	retlw	04h

	retlw	0Fh
	retlw	04h

	retlw	0F1h
	retlw	03h

	retlw	0D4h
	retlw	03h

	retlw	0B8h
	retlw	03h

	retlw	09Ch
	retlw	03h

	retlw	081h
	retlw	03h

	retlw	067h
	retlw	03h

	retlw	04Dh
	retlw	03h

	retlw	035h
	retlw	03h

	retlw	01Ch
	retlw	03h

	retlw	05h
	retlw	03h

	retlw	0EEh
	retlw	02h

	retlw	0D8h
	retlw	02h

	retlw	0C3h
	retlw	02h

	retlw	0AFh
	retlw	02h

	retlw	09Bh
	retlw	02h

	retlw	087h
	retlw	02h

	retlw	075h
	retlw	02h

	retlw	063h
	retlw	02h

	retlw	052h
	retlw	02h

	retlw	041h
	retlw	02h

	retlw	030h
	retlw	02h

	retlw	021h
	retlw	02h

	retlw	011h
	retlw	02h

	retlw	02h
	retlw	02h

	retlw	0F4h
	retlw	01h

	retlw	0E5h
	retlw	01h

	retlw	0D7h
	retlw	01h

	retlw	0CAh
	retlw	01h

	retlw	0BCh
	retlw	01h

	retlw	0AEh
	retlw	01h

	retlw	0A1h
	retlw	01h

	retlw	093h
	retlw	01h

	retlw	086h
	retlw	01h

	retlw	079h
	retlw	01h

	global __end_of_TemValue
__end_of_TemValue:
	global	_TemValue
	global	_adc_ch_num
	global	_LED_Low
	global	_flag_led
	global	_flag
	global	_Gui_AdcValue
	global	_value_cunt
	global	_num4
	global	_num3
	global	_num2
	global	_num1
	global	_LED6_10
	global	_LED1_5
	global	_number
	global	_SysCunt
	global	_timcunt
	global	_num11
	global	_num10
	global	_num9
	global	_num8
	global	_num7
	global	_num6
	global	_num5
	global	_adc_value_buf
	global	_vin_buf
	global	_vin
	global	_ADC_TIM_FLAG
	global	_ADC_POSITIVE_FLAG
	global	_ADC_NEGATIVE_FLAG
	global	_ADCJMD
_ADCJMD	set	61
	global	_ADCON1
_ADCON1	set	60
	global	_ADCON0
_ADCON0	set	59
	global	_ADRESH
_ADRESH	set	58
	global	_ADRESL
_ADRESL	set	57
	global	_PR1CON
_PR1CON	set	52
	global	_T1H
_T1H	set	51
	global	_T1L
_T1L	set	50
	global	_T1CON
_T1CON	set	49
	global	_ANSELC
_ANSELC	set	36
	global	_ANSELB
_ANSELB	set	35
	global	_ANSELA
_ANSELA	set	34
	global	_IOCC
_IOCC	set	30
	global	_IOCB
_IOCB	set	29
	global	_IOCA
_IOCA	set	28
	global	_WPDC
_WPDC	set	27
	global	_WPDB
_WPDB	set	26
	global	_WPDA
_WPDA	set	25
	global	_WPUC
_WPUC	set	24
	global	_WPUB
_WPUB	set	23
	global	_WPUA
_WPUA	set	22
	global	_PORTC
_PORTC	set	21
	global	_PORTB
_PORTB	set	20
	global	_PORTA
_PORTA	set	19
	global	_TRISC
_TRISC	set	18
	global	_TRISB
_TRISB	set	17
	global	_TRISA
_TRISA	set	16
	global	_FSR
_FSR	set	4
	global	_INDF
_INDF	set	0
	global	_ADON
_ADON	set	473
	global	_ADEN
_ADEN	set	472
	global	_T1IE
_T1IE	set	351
	global	_T1IF
_T1IF	set	350
	global	_ANSELC7
_ANSELC7	set	295
	global	_ANSELC6
_ANSELC6	set	294
	global	_ANSELC5
_ANSELC5	set	293
	global	_ANSELC4
_ANSELC4	set	292
	global	_ANSELC3
_ANSELC3	set	291
	global	_ANSELC2
_ANSELC2	set	290
	global	_ANSELC1
_ANSELC1	set	289
	global	_ANSELC0
_ANSELC0	set	288
	global	_ANSELB6
_ANSELB6	set	286
	global	_ANSELB5
_ANSELB5	set	285
	global	_ANSELB4
_ANSELB4	set	284
	global	_ANSELB3
_ANSELB3	set	283
	global	_ANSELB2
_ANSELB2	set	282
	global	_ANSELB1
_ANSELB1	set	281
	global	_ANSELB0
_ANSELB0	set	280
	global	_ANSELA6
_ANSELA6	set	278
	global	_ANSELA5
_ANSELA5	set	277
	global	_ANSELA4
_ANSELA4	set	276
	global	_ANSELA3
_ANSELA3	set	275
	global	_ANSELA2
_ANSELA2	set	274
	global	_ANSELA1
_ANSELA1	set	273
	global	_ANSELA0
_ANSELA0	set	272
	global	_PORTC7
_PORTC7	set	175
	global	_PORTC6
_PORTC6	set	174
	global	_PORTC5
_PORTC5	set	173
	global	_PORTC3
_PORTC3	set	171
	global	_PORTC2
_PORTC2	set	170
	global	_PORTB4
_PORTB4	set	164
	global	_PORTB3
_PORTB3	set	163
	global	_PORTB2
_PORTB2	set	162
	global	_PORTA3
_PORTA3	set	155
	global	_PORTA2
_PORTA2	set	154
	global	_TRISC7
_TRISC7	set	151
	global	_TRISC6
_TRISC6	set	150
	global	_TRISC5
_TRISC5	set	149
	global	_TRISC4
_TRISC4	set	148
	global	_TRISC3
_TRISC3	set	147
	global	_TRISC2
_TRISC2	set	146
	global	_TRISC1
_TRISC1	set	145
	global	_TRISC0
_TRISC0	set	144
	global	_TRISB6
_TRISB6	set	142
	global	_TRISB5
_TRISB5	set	141
	global	_TRISB4
_TRISB4	set	140
	global	_TRISB3
_TRISB3	set	139
	global	_TRISB2
_TRISB2	set	138
	global	_TRISB1
_TRISB1	set	137
	global	_TRISB0
_TRISB0	set	136
	global	_TRISA6
_TRISA6	set	134
	global	_TRISA5
_TRISA5	set	133
	global	_TRISA4
_TRISA4	set	132
	global	_TRISA3
_TRISA3	set	131
	global	_TRISA2
_TRISA2	set	130
	global	_TRISA1
_TRISA1	set	129
	global	_TRISA0
_TRISA0	set	128
	global	_GIE
_GIE	set	79
	global	_IRP
_IRP	set	31
; #config settings
	file	"main.as"
	line	#
psect cinit,class=CODE,delta=2
global start_initialization
start_initialization:

global __initialization
__initialization:
psect	bssCOMMON,class=COMMON,space=1,noexec
global __pbssCOMMON
__pbssCOMMON:
_adc_ch_num:
       ds      1

_LED_Low:
       ds      1

_flag_led:
       ds      1

_flag:
       ds      1

psect	bssBANK0,class=BANK0,space=1,noexec
global __pbssBANK0
__pbssBANK0:
_Gui_AdcValue:
       ds      2

_value_cunt:
       ds      1

_num4:
       ds      1

_num3:
       ds      1

_num2:
       ds      1

_num1:
       ds      1

psect	bssBANK1,class=BANK1,space=1,noexec
global __pbssBANK1
__pbssBANK1:
_LED6_10:
       ds      10

_LED1_5:
       ds      10

_number:
       ds      2

_SysCunt:
       ds      1

_timcunt:
       ds      1

_num11:
       ds      1

_num10:
       ds      1

_num9:
       ds      1

_num8:
       ds      1

_num7:
       ds      1

_num6:
       ds      1

_num5:
       ds      1

psect	bssBANK3,class=BANK3,space=1,noexec
global __pbssBANK3
__pbssBANK3:
_adc_value_buf:
       ds      8

_vin_buf:
       ds      2

_vin:
       ds      2

_ADC_TIM_FLAG:
       ds      2

_ADC_POSITIVE_FLAG:
       ds      2

_ADC_NEGATIVE_FLAG:
       ds      2

	file	"main.as"
	line	#
psect clrtext,class=CODE,delta=2
global clear_ram0
;	Called with FSR containing the base address, and
;	W with the last address+1
clear_ram0:
	clrwdt			;clear the watchdog before getting into this loop
clrloop0:
	clrf	indf		;clear RAM location pointed to by FSR
	incf	fsr,f		;increment pointer
	xorwf	fsr,w		;XOR with final address
	btfsc	status,2	;have we reached the end yet?
	retlw	0		;all done for this memory range, return
	xorwf	fsr,w		;XOR again to restore value
	goto	clrloop0		;do the next byte

; Clear objects allocated to COMMON
psect cinit,class=CODE,delta=2,merge=1
	clrf	((__pbssCOMMON)+0)&07Fh
	clrf	((__pbssCOMMON)+1)&07Fh
	clrf	((__pbssCOMMON)+2)&07Fh
	clrf	((__pbssCOMMON)+3)&07Fh
; Clear objects allocated to BANK0
psect cinit,class=CODE,delta=2,merge=1
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	((__pbssBANK0)+0)&07Fh
	clrf	((__pbssBANK0)+1)&07Fh
	clrf	((__pbssBANK0)+2)&07Fh
	clrf	((__pbssBANK0)+3)&07Fh
	clrf	((__pbssBANK0)+4)&07Fh
	clrf	((__pbssBANK0)+5)&07Fh
	clrf	((__pbssBANK0)+6)&07Fh
; Clear objects allocated to BANK1
psect cinit,class=CODE,delta=2,merge=1
	bcf	status, 7	;select IRP bank0
	movlw	low(__pbssBANK1)
	movwf	fsr
	movlw	low((__pbssBANK1)+01Fh)
	fcall	clear_ram0
; Clear objects allocated to BANK3
psect cinit,class=CODE,delta=2,merge=1
	bsf	status, 7	;select IRP bank2
	movlw	low(__pbssBANK3)
	movwf	fsr
	movlw	low((__pbssBANK3)+012h)
	fcall	clear_ram0
psect cinit,class=CODE,delta=2,merge=1
global end_of_initialization,__end_of__initialization

;End of C runtime variable initialization code

end_of_initialization:
__end_of__initialization:
clrf status
ljmp _main	;jump to C main() function
psect	cstackBANK3,class=BANK3,space=1,noexec
global __pcstackBANK3
__pcstackBANK3:
	global	___lwdiv@counter
___lwdiv@counter:	; 1 bytes @ 0x0
	global	Get_Adc_Value@Data_Sum
Get_Adc_Value@Data_Sum:	; 2 bytes @ 0x0
	ds	1
	global	___lwdiv@quotient
___lwdiv@quotient:	; 2 bytes @ 0x1
	ds	1
	global	Get_Adc_Value@Data_Max
Get_Adc_Value@Data_Max:	; 2 bytes @ 0x2
	ds	2
	global	Get_Adc_Value@Data_Min
Get_Adc_Value@Data_Min:	; 2 bytes @ 0x4
	ds	2
	global	Get_Adc_Value@i
Get_Adc_Value@i:	; 1 bytes @ 0x6
	ds	1
	global	Get_Adc_Value@result
Get_Adc_Value@result:	; 2 bytes @ 0x7
	ds	2
psect	cstackCOMMON,class=COMMON,space=1,noexec
global __pcstackCOMMON
__pcstackCOMMON:
?_System_Int:	; 1 bytes @ 0x0
?_Ram_Int:	; 1 bytes @ 0x0
?_Gpio_Int:	; 1 bytes @ 0x0
?_Adc_Offset1:	; 1 bytes @ 0x0
?_LEDBufClear:	; 1 bytes @ 0x0
??_LEDBufClear:	; 1 bytes @ 0x0
?_LED_Init_Show:	; 1 bytes @ 0x0
?_LED_Show:	; 1 bytes @ 0x0
??_LED_Show:	; 1 bytes @ 0x0
?_LEDSETSWHO:	; 1 bytes @ 0x0
?_Time1_Init:	; 1 bytes @ 0x0
?_adc_value_gat:	; 1 bytes @ 0x0
?_get_temp:	; 1 bytes @ 0x0
?_delay_up:	; 1 bytes @ 0x0
?_main:	; 1 bytes @ 0x0
?_Timer0_Isr:	; 1 bytes @ 0x0
?_Adc_Ch_Choose_Int:	; 1 bytes @ 0x0
	global	LEDBufClear@i
LEDBufClear@i:	; 1 bytes @ 0x0
	ds	1
??_LEDSETSWHO:	; 1 bytes @ 0x1
??_Timer0_Isr:	; 1 bytes @ 0x1
	ds	3
??_Ram_Int:	; 1 bytes @ 0x4
??_Gpio_Int:	; 1 bytes @ 0x4
??_LED_Init_Show:	; 1 bytes @ 0x4
??_Time1_Init:	; 1 bytes @ 0x4
??_get_temp:	; 1 bytes @ 0x4
??_delay_up:	; 1 bytes @ 0x4
??_Adc_Ch_Choose_Int:	; 1 bytes @ 0x4
?_Delay_Us:	; 1 bytes @ 0x4
??___lwmod:	; 1 bytes @ 0x4
	global	?_Get_Adc_Value
?_Get_Adc_Value:	; 2 bytes @ 0x4
	global	Adc_Ch_Choose_Int@Adc_Ch
Adc_Ch_Choose_Int@Adc_Ch:	; 1 bytes @ 0x4
	global	___lwmod@counter
___lwmod@counter:	; 1 bytes @ 0x4
	global	Delay_Us@t
Delay_Us@t:	; 2 bytes @ 0x4
	ds	1
??_Get_ADC_Int:	; 1 bytes @ 0x5
??___lwdiv:	; 1 bytes @ 0x5
	ds	1
??_System_Int:	; 1 bytes @ 0x6
??_Adc_Offset1:	; 1 bytes @ 0x6
??_adc_value_gat:	; 1 bytes @ 0x6
??_main:	; 1 bytes @ 0x6
??_Delay_Us:	; 1 bytes @ 0x6
psect	cstackBANK0,class=BANK0,space=1,noexec
global __pcstackBANK0
__pcstackBANK0:
?_Get_ADC_Int:	; 1 bytes @ 0x0
??_Get_Adc_Value:	; 1 bytes @ 0x0
	global	?___lwmod
?___lwmod:	; 2 bytes @ 0x0
	global	get_temp@i
get_temp@i:	; 1 bytes @ 0x0
	global	Get_ADC_Int@Adc_Vref
Get_ADC_Int@Adc_Vref:	; 1 bytes @ 0x0
	global	___lwmod@divisor
___lwmod@divisor:	; 2 bytes @ 0x0
	ds	1
	global	Get_ADC_Int@Adc_Fre
Get_ADC_Int@Adc_Fre:	; 2 bytes @ 0x1
	ds	1
	global	___lwmod@dividend
___lwmod@dividend:	; 2 bytes @ 0x2
	ds	1
	global	Get_ADC_Int@Adc_Ch
Get_ADC_Int@Adc_Ch:	; 1 bytes @ 0x3
	ds	1
	global	?___lwdiv
?___lwdiv:	; 2 bytes @ 0x4
	global	___lwdiv@divisor
___lwdiv@divisor:	; 2 bytes @ 0x4
	ds	2
	global	___lwdiv@dividend
___lwdiv@dividend:	; 2 bytes @ 0x6
	ds	2
;!
;!Data Sizes:
;!    Strings     0
;!    Constant    172
;!    Data        0
;!    BSS         60
;!    Persistent  0
;!    Stack       0
;!
;!Auto Spaces:
;!    Space          Size  Autos    Used
;!    COMMON           14      6      10
;!    BANK0            16      8      15
;!    BANK1            32      0      31
;!    BANK3            96      9      27
;!    BANK2            96      0       0

;!
;!Pointer List with Targets:
;!
;!    None.


;!
;!Critical Paths under _main in COMMON
;!
;!    _main->_get_temp
;!    _adc_value_gat->_Get_ADC_Int
;!    _adc_value_gat->_Get_Adc_Value
;!    _Get_ADC_Int->_Adc_Ch_Choose_Int
;!    ___lwdiv->___lwmod
;!    _Adc_Offset1->_Delay_Us
;!    _Adc_Offset1->_Get_Adc_Value
;!
;!Critical Paths under _Timer0_Isr in COMMON
;!
;!    _LEDSETSWHO->_LEDBufClear
;!
;!Critical Paths under _main in BANK0
;!
;!    _main->___lwdiv
;!    _adc_value_gat->_Get_ADC_Int
;!    ___lwdiv->___lwmod
;!    _Adc_Offset1->_Get_Adc_Value
;!
;!Critical Paths under _Timer0_Isr in BANK0
;!
;!    None.
;!
;!Critical Paths under _main in BANK1
;!
;!    None.
;!
;!Critical Paths under _Timer0_Isr in BANK1
;!
;!    None.
;!
;!Critical Paths under _main in BANK3
;!
;!    _adc_value_gat->_Get_Adc_Value
;!    _Adc_Offset1->_Get_Adc_Value
;!
;!Critical Paths under _Timer0_Isr in BANK3
;!
;!    None.
;!
;!Critical Paths under _main in BANK2
;!
;!    None.
;!
;!Critical Paths under _Timer0_Isr in BANK2
;!
;!    None.

;;
;;Main: autosize = 0, tempsize = 0, incstack = 0, save=0
;;

;!
;!Call Graph Tables:
;!
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (0) _main                                                 0     0      0    3648
;!                      _LED_Init_Show
;!                         _System_Int
;!                         _Time1_Init
;!                            ___lwdiv
;!                            ___lwmod
;!                      _adc_value_gat
;!                           _delay_up
;!                           _get_temp
;! ---------------------------------------------------------------------------------
;! (1) _get_temp                                             3     3      0      81
;!                                              4 COMMON     2     2      0
;!                                              0 BANK0      1     1      0
;! ---------------------------------------------------------------------------------
;! (1) _delay_up                                             0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _adc_value_gat                                        0     0      0    1091
;!                        _Get_ADC_Int
;!                      _Get_Adc_Value
;! ---------------------------------------------------------------------------------
;! (2) _Get_ADC_Int                                          5     2      3     587
;!                                              5 COMMON     1     1      0
;!                                              0 BANK0      4     1      3
;!                  _Adc_Ch_Choose_Int
;! ---------------------------------------------------------------------------------
;! (3) _Adc_Ch_Choose_Int                                    1     1      0      31
;!                                              4 COMMON     1     1      0
;! ---------------------------------------------------------------------------------
;! (1) ___lwmod                                              5     1      4     880
;!                                              4 COMMON     1     1      0
;!                                              0 BANK0      4     0      4
;! ---------------------------------------------------------------------------------
;! (1) ___lwdiv                                              7     3      4     997
;!                                              4 BANK0      4     0      4
;!                                              0 BANK3      3     3      0
;!                            ___lwmod (ARG)
;! ---------------------------------------------------------------------------------
;! (1) _Time1_Init                                           0     0      0       0
;! ---------------------------------------------------------------------------------
;! (1) _System_Int                                           0     0      0     599
;!                        _Adc_Offset1
;!                           _Gpio_Int
;!                            _Ram_Int
;! ---------------------------------------------------------------------------------
;! (2) _Ram_Int                                              0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _Gpio_Int                                             0     0      0       0
;! ---------------------------------------------------------------------------------
;! (2) _Adc_Offset1                                          0     0      0     599
;!                           _Delay_Us
;!                      _Get_Adc_Value
;! ---------------------------------------------------------------------------------
;! (2) _Get_Adc_Value                                       13    11      2     504
;!                                              4 COMMON     2     0      2
;!                                              0 BANK0      2     2      0
;!                                              0 BANK3      9     9      0
;! ---------------------------------------------------------------------------------
;! (3) _Delay_Us                                             2     0      2      95
;!                                              4 COMMON     2     0      2
;! ---------------------------------------------------------------------------------
;! (1) _LED_Init_Show                                        0     0      0       0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 3
;! ---------------------------------------------------------------------------------
;! (Depth) Function   	        Calls       Base Space   Used Autos Params    Refs
;! ---------------------------------------------------------------------------------
;! (4) _Timer0_Isr                                           3     3      0      90
;!                                              1 COMMON     3     3      0
;!                         _LEDSETSWHO
;!                           _LED_Show
;! ---------------------------------------------------------------------------------
;! (5) _LED_Show                                             0     0      0       0
;! ---------------------------------------------------------------------------------
;! (5) _LEDSETSWHO                                           0     0      0      90
;!                        _LEDBufClear
;! ---------------------------------------------------------------------------------
;! (6) _LEDBufClear                                          1     1      0      90
;!                                              0 COMMON     1     1      0
;! ---------------------------------------------------------------------------------
;! Estimated maximum stack depth 6
;! ---------------------------------------------------------------------------------
;!
;! Call Graph Graphs:
;!
;! _main (ROOT)
;!   _LED_Init_Show
;!   _System_Int
;!     _Adc_Offset1
;!       _Delay_Us
;!       _Get_Adc_Value
;!     _Gpio_Int
;!     _Ram_Int
;!   _Time1_Init
;!   ___lwdiv
;!     ___lwmod (ARG)
;!   ___lwmod
;!   _adc_value_gat
;!     _Get_ADC_Int
;!       _Adc_Ch_Choose_Int
;!     _Get_Adc_Value
;!   _delay_up
;!   _get_temp
;!
;! _Timer0_Isr (ROOT)
;!   _LEDSETSWHO
;!     _LEDBufClear
;!   _LED_Show
;!

;! Address spaces:

;!Name               Size   Autos  Total    Cost      Usage
;!BITCOMMON            E      0       0       0        0.0%
;!NULL                 0      0       0       0        0.0%
;!CODE                 0      0       0       0        0.0%
;!COMMON               E      6       A       1       71.4%
;!BITSFR0              0      0       0       1        0.0%
;!SFR0                 0      0       0       1        0.0%
;!BITSFR1              0      0       0       2        0.0%
;!SFR1                 0      0       0       2        0.0%
;!STACK                0      0       0       2        0.0%
;!BANK0               10      8       F       3       93.8%
;!BITBANK0            10      0       0       4        0.0%
;!BITSFR3              0      0       0       4        0.0%
;!SFR3                 0      0       0       4        0.0%
;!BITBANK1            20      0       0       5        0.0%
;!BITSFR2              0      0       0       5        0.0%
;!SFR2                 0      0       0       5        0.0%
;!BANK1               20      0      1F       6       96.9%
;!BITBANK3            60      0       0       7        0.0%
;!BANK3               60      9      1B       8       28.1%
;!DATA                 0      0      53       9        0.0%
;!BITBANK2            60      0       0      10        0.0%
;!BANK2               60      0       0      11        0.0%
;!ABS                  0      0      53      12        0.0%

	global	_main

;; *************** function _main *****************
;; Defined at:
;;		line 119 in file "main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath, cstack
;; Tracked objects:
;;		On entry : B00/0
;;		On exit  : 300/100
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels required when called:    6
;; This function calls:
;;		_LED_Init_Show
;;		_System_Int
;;		_Time1_Init
;;		___lwdiv
;;		___lwmod
;;		_adc_value_gat
;;		_delay_up
;;		_get_temp
;; This function is called by:
;;		Startup code after reset
;; This function uses a non-reentrant model
;;
psect	maintext,global,class=CODE,delta=2,split=1,group=0
	file	"main.c"
	line	119
global __pmaintext
__pmaintext:	;psect for function _main
psect	maintext
	file	"main.c"
	line	119
	global	__size_of_main
	__size_of_main	equ	__end_of_main-_main
	
_main:	
;incstack = 0
	opt	stack 2
; Regs used in _main: [wreg-fsr0h+status,2+status,0+btemp+1+pclath+cstack]
	line	122
	
l5385:	
;main.c: 122: System_Int();
	fcall	_System_Int
	line	123
;main.c: 123: Time1_Init();
	fcall	_Time1_Init
	line	124
	
l5387:	
;main.c: 124: TRISA5 = 1;
	bsf	(133/8),(133)&7	;volatile
	line	125
;main.c: 125: LED_Init_Show();
	fcall	_LED_Init_Show
	line	126
	
l5389:	
;main.c: 126: flag.bits.bit2 = 1;
	bsf	(_flag),2
	line	127
;main.c: 127: delay_up();
	fcall	_delay_up
	line	128
	
l5391:	
;main.c: 128: flag_led.byte = 0;
	clrf	(_flag_led)
	line	131
	
l5393:	
;main.c: 130: {
;main.c: 131: if (SysCunt >= 10)
	movlw	low(0Ah)
	subwf	(_SysCunt)^080h,w
	skipc
	goto	u1941
	goto	u1940
u1941:
	goto	l5399
u1940:
	line	133
	
l5395:	
;main.c: 132: {
;main.c: 133: SysCunt -= 10;
	movlw	0Ah
	subwf	(_SysCunt)^080h,f
	line	134
	
l5397:	
;main.c: 134: timcunt++;
	incf	(_timcunt)^080h,f
	line	136
	
l5399:	
;main.c: 135: }
;main.c: 136: if (timcunt == 10)
		movlw	10
	xorwf	((_timcunt)^080h),w
	btfss	status,2
	goto	u1951
	goto	u1950
u1951:
	goto	l5393
u1950:
	line	138
	
l5401:	
;main.c: 137: {
;main.c: 138: adc_value_gat();
	fcall	_adc_value_gat
	line	140
	
l5403:	
;main.c: 140: vin_buf = adc_value_buf[1] << 1;
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	1+(_adc_value_buf)^0180h+02h,w
	movwf	(_vin_buf+1)^0180h
	movf	0+(_adc_value_buf)^0180h+02h,w
	movwf	(_vin_buf)^0180h
	
l5405:	
	clrc
	rlf	(_vin_buf)^0180h,f
	rlf	(_vin_buf+1)^0180h,f
	line	141
	
l5407:	
;main.c: 141: vin = vin_buf / 13;
	movlw	0Dh
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwdiv@divisor)
	clrf	(___lwdiv@divisor+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(_vin_buf+1)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwdiv@dividend+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(_vin_buf)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwdiv@dividend)
	fcall	___lwdiv
	movf	(1+(?___lwdiv)),w
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(_vin+1)^0180h
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(0+(?___lwdiv)),w
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(_vin)^0180h
	line	143
	
l5409:	
;main.c: 143: get_temp();
	fcall	_get_temp
	line	146
	
l5411:	
;main.c: 146: num1 = adc_value_buf[2] / 1000;
	movlw	0E8h
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwdiv@divisor)
	movlw	03h
	movwf	((___lwdiv@divisor))+1
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	1+(_adc_value_buf)^0180h+04h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwdiv@dividend+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	0+(_adc_value_buf)^0180h+04h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwdiv@dividend)
	fcall	___lwdiv
	movf	(0+(?___lwdiv)),w
	movwf	(_num1)
	line	147
	
l5413:	
;main.c: 147: num2 = adc_value_buf[2] % 1000 / 100;
	movlw	064h
	movwf	(___lwdiv@divisor)
	clrf	(___lwdiv@divisor+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	1+(_adc_value_buf)^0180h+04h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwmod@dividend+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	0+(_adc_value_buf)^0180h+04h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwmod@dividend)
	movlw	0E8h
	movwf	(___lwmod@divisor)
	movlw	03h
	movwf	((___lwmod@divisor))+1
	fcall	___lwmod
	movf	(1+(?___lwmod)),w
	movwf	(___lwdiv@dividend+1)
	movf	(0+(?___lwmod)),w
	movwf	(___lwdiv@dividend)
	fcall	___lwdiv
	movf	(0+(?___lwdiv)),w
	movwf	(_num2)
	line	148
	
l5415:	
;main.c: 148: num3 = adc_value_buf[2] % 100 / 10;
	movlw	0Ah
	movwf	(___lwdiv@divisor)
	clrf	(___lwdiv@divisor+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	1+(_adc_value_buf)^0180h+04h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwmod@dividend+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	0+(_adc_value_buf)^0180h+04h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwmod@dividend)
	movlw	064h
	movwf	(___lwmod@divisor)
	clrf	(___lwmod@divisor+1)
	fcall	___lwmod
	movf	(1+(?___lwmod)),w
	movwf	(___lwdiv@dividend+1)
	movf	(0+(?___lwmod)),w
	movwf	(___lwdiv@dividend)
	fcall	___lwdiv
	movf	(0+(?___lwdiv)),w
	movwf	(_num3)
	line	149
	
l5417:	
;main.c: 149: num4 = adc_value_buf[2] % 10;
	movlw	0Ah
	movwf	(___lwmod@divisor)
	clrf	(___lwmod@divisor+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	1+(_adc_value_buf)^0180h+04h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwmod@dividend+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	0+(_adc_value_buf)^0180h+04h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwmod@dividend)
	fcall	___lwmod
	movf	(0+(?___lwmod)),w
	movwf	(_num4)
	line	150
	
l5419:	
;main.c: 150: num7 = adc_value_buf[3] / 1000;
	movlw	0E8h
	movwf	(___lwdiv@divisor)
	movlw	03h
	movwf	((___lwdiv@divisor))+1
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	1+(_adc_value_buf)^0180h+06h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwdiv@dividend+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	0+(_adc_value_buf)^0180h+06h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwdiv@dividend)
	fcall	___lwdiv
	movf	(0+(?___lwdiv)),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_num7)^080h
	line	151
	
l5421:	
;main.c: 151: num8 = adc_value_buf[3] % 1000 / 100;
	movlw	064h
	bcf	status, 5	;RP0=0, select bank0
	movwf	(___lwdiv@divisor)
	clrf	(___lwdiv@divisor+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	1+(_adc_value_buf)^0180h+06h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwmod@dividend+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	0+(_adc_value_buf)^0180h+06h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwmod@dividend)
	movlw	0E8h
	movwf	(___lwmod@divisor)
	movlw	03h
	movwf	((___lwmod@divisor))+1
	fcall	___lwmod
	movf	(1+(?___lwmod)),w
	movwf	(___lwdiv@dividend+1)
	movf	(0+(?___lwmod)),w
	movwf	(___lwdiv@dividend)
	fcall	___lwdiv
	movf	(0+(?___lwdiv)),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_num8)^080h
	line	152
	
l5423:	
;main.c: 152: num9 = adc_value_buf[3] % 100 / 10;
	movlw	0Ah
	bcf	status, 5	;RP0=0, select bank0
	movwf	(___lwdiv@divisor)
	clrf	(___lwdiv@divisor+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	1+(_adc_value_buf)^0180h+06h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwmod@dividend+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	0+(_adc_value_buf)^0180h+06h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwmod@dividend)
	movlw	064h
	movwf	(___lwmod@divisor)
	clrf	(___lwmod@divisor+1)
	fcall	___lwmod
	movf	(1+(?___lwmod)),w
	movwf	(___lwdiv@dividend+1)
	movf	(0+(?___lwmod)),w
	movwf	(___lwdiv@dividend)
	fcall	___lwdiv
	movf	(0+(?___lwdiv)),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_num9)^080h
	line	153
	
l5425:	
;main.c: 153: num10 = adc_value_buf[3] % 10;
	movlw	0Ah
	bcf	status, 5	;RP0=0, select bank0
	movwf	(___lwmod@divisor)
	clrf	(___lwmod@divisor+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	1+(_adc_value_buf)^0180h+06h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwmod@dividend+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	0+(_adc_value_buf)^0180h+06h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(___lwmod@dividend)
	fcall	___lwmod
	movf	(0+(?___lwmod)),w
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_num10)^080h
	goto	l5393
	global	start
	ljmp	start
	opt stack 0
	line	156
GLOBAL	__end_of_main
	__end_of_main:
	signat	_main,89
	global	_get_temp

;; *************** function _get_temp *****************
;; Defined at:
;;		line 63 in file "main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               1    0[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, btemp+1, pclath
;; Tracked objects:
;;		On entry : 300/300
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       1       0       0       0
;;      Temps:          2       0       0       0       0
;;      Totals:         2       1       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text1,local,class=CODE,delta=2,merge=1,group=0
	line	63
global __ptext1
__ptext1:	;psect for function _get_temp
psect	text1
	file	"main.c"
	line	63
	global	__size_of_get_temp
	__size_of_get_temp	equ	__end_of_get_temp-_get_temp
	
_get_temp:	
;incstack = 0
	opt	stack 4
; Regs used in _get_temp: [wreg-fsr0h+status,2+status,0+btemp+1+pclath]
	line	65
	
l5319:	
;main.c: 65: u8 i = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(get_temp@i)
	line	67
	
l5321:	
;main.c: 68: {
;main.c: 69: temp = 85;
	movlw	low((((_TemValue+0AAh)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(??_get_temp+0)+0
	fcall	stringdir
	movwf	(??_get_temp+0)+0+1
	movf	1+(??_get_temp+0)+0,w
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	subwf	(_adc_value_buf+1)^0180h,w
	skipz
	goto	u1825
	movf	0+(??_get_temp+0)+0,w
	subwf	(_adc_value_buf)^0180h,w
u1825:
	skipnc
	goto	u1821
	goto	u1820
u1821:
	goto	l5325
u1820:
	goto	l2452
	line	73
	
l5325:	
;main.c: 74: {
;main.c: 75: temp = 0;
	movlw	low((_TemValue-__stringbase))
	movwf	fsr0
	fcall	stringdir
	movwf	(??_get_temp+0)+0
	fcall	stringdir
	movwf	(??_get_temp+0)+0+1
	movf	1+(??_get_temp+0)+0,w
	subwf	(_adc_value_buf+1)^0180h,w
	skipz
	goto	u1835
	movf	0+(??_get_temp+0)+0,w
	subwf	(_adc_value_buf)^0180h,w
u1835:
	skipc
	goto	u1831
	goto	u1830
u1831:
	goto	l5335
u1830:
	goto	l2452
	line	81
	
l5329:	
;main.c: 80: {
;main.c: 81: i++;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	incf	(get_temp@i),f
	line	83
	
l5331:	
;main.c: 83: if (i >= 85)
	movlw	low(055h)
	subwf	(get_temp@i),w
	skipc
	goto	u1841
	goto	u1840
u1841:
	goto	l5335
u1840:
	goto	l2452
	line	79
	
l5335:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rlf	(get_temp@i),w
	addlw	low((((_TemValue)-__stringbase)|8000h))
	movwf	fsr0
	fcall	stringdir
	movwf	(??_get_temp+0)+0
	fcall	stringdir
	movwf	(??_get_temp+0)+0+1
	movf	1+(??_get_temp+0)+0,w
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	subwf	(_adc_value_buf+1)^0180h,w
	skipz
	goto	u1855
	movf	0+(??_get_temp+0)+0,w
	subwf	(_adc_value_buf)^0180h,w
u1855:
	skipc
	goto	u1851
	goto	u1850
u1851:
	goto	l5329
u1850:
	line	89
	
l2452:	
	return
	opt stack 0
GLOBAL	__end_of_get_temp
	__end_of_get_temp:
	signat	_get_temp,89
	global	_delay_up

;; *************** function _delay_up *****************
;; Defined at:
;;		line 99 in file "main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/100
;;		On exit  : 300/100
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text2,local,class=CODE,delta=2,merge=1,group=0
	line	99
global __ptext2
__ptext2:	;psect for function _delay_up
psect	text2
	file	"main.c"
	line	99
	global	__size_of_delay_up
	__size_of_delay_up	equ	__end_of_delay_up-_delay_up
	
_delay_up:	
;incstack = 0
	opt	stack 4
; Regs used in _delay_up: [wreg+status,2+status,0]
	line	101
	
l5045:	
;main.c: 101: for (vin = 0;vin < 10000;vin++)
	bsf	status, 6	;RP1=1, select bank3
	clrf	(_vin)^0180h
	clrf	(_vin+1)^0180h
	
l5047:	
	movlw	027h
	subwf	(_vin+1)^0180h,w
	movlw	010h
	skipnz
	subwf	(_vin)^0180h,w
	skipc
	goto	u1431
	goto	u1430
u1431:
	goto	l5051
u1430:
	goto	l2471
	line	102
	
l5051:	
;main.c: 102: for(value_cunt = 0;value_cunt < 100;value_cunt++);
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_value_cunt)
	
l5057:	
	incf	(_value_cunt),f
	
l5059:	
	movlw	low(064h)
	subwf	(_value_cunt),w
	skipc
	goto	u1441
	goto	u1440
u1441:
	goto	l5057
u1440:
	line	101
	
l5061:	
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	incf	(_vin)^0180h,f
	skipnz
	incf	(_vin+1)^0180h,f
	goto	l5047
	
l2471:	
	line	103
;main.c: 103: flag.bits.bit3 = 1;
	bsf	(_flag),3
	line	104
	
l5065:	
;main.c: 104: vin = 0;
	clrf	(_vin)^0180h
	clrf	(_vin+1)^0180h
	line	105
;main.c: 105: value_cunt = 0;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(_value_cunt)
	line	106
;main.c: 106: num1 = 0;
	clrf	(_num1)
	line	107
;main.c: 107: num2 = 0;
	clrf	(_num2)
	line	108
;main.c: 108: num3 = 0;
	clrf	(_num3)
	line	109
;main.c: 109: num4 = 0;
	clrf	(_num4)
	line	110
;main.c: 110: num5 = 0;
	bsf	status, 5	;RP0=1, select bank1
	clrf	(_num5)^080h
	line	111
;main.c: 111: num6 = 0;
	clrf	(_num6)^080h
	line	112
;main.c: 112: num7 = 0;
	clrf	(_num7)^080h
	line	113
;main.c: 113: num8 = 0;
	clrf	(_num8)^080h
	line	114
;main.c: 114: num9 = 0;
	clrf	(_num9)^080h
	line	115
;main.c: 115: num10 = 0;
	clrf	(_num10)^080h
	line	116
;main.c: 116: num11 = 0;
	clrf	(_num11)^080h
	line	117
	
l2474:	
	return
	opt stack 0
GLOBAL	__end_of_delay_up
	__end_of_delay_up:
	signat	_delay_up,89
	global	_adc_value_gat

;; *************** function _adc_value_gat *****************
;; Defined at:
;;		line 16 in file "main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 300/100
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_Get_ADC_Int
;;		_Get_Adc_Value
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text3,local,class=CODE,delta=2,merge=1,group=0
	line	16
global __ptext3
__ptext3:	;psect for function _adc_value_gat
psect	text3
	file	"main.c"
	line	16
	global	__size_of_adc_value_gat
	__size_of_adc_value_gat	equ	__end_of_adc_value_gat-_adc_value_gat
	
_adc_value_gat:	
;incstack = 0
	opt	stack 2
; Regs used in _adc_value_gat: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	18
	
l5285:	
;main.c: 18: if (!flag.bits.bit1)
	btfsc	(_flag),1
	goto	u1751
	goto	u1750
u1751:
	goto	l2432
u1750:
	line	20
	
l5287:	
;main.c: 19: {
;main.c: 20: flag.bits.bit1 = 1;
	bsf	(_flag),1
	line	21
	
l5289:	
;main.c: 21: if (adc_ch_num == 0)
	movf	((_adc_ch_num)),w
	btfss	status,2
	goto	u1761
	goto	u1760
u1761:
	goto	l5293
u1760:
	line	23
	
l5291:	
;main.c: 22: {
;main.c: 23: Get_ADC_Int(14,0,6);
	bcf	status, 5	;RP0=0, select bank0
	clrf	(Get_ADC_Int@Adc_Vref)
	movlw	06h
	movwf	(Get_ADC_Int@Adc_Fre)
	clrf	(Get_ADC_Int@Adc_Fre+1)
	movlw	low(0Eh)
	fcall	_Get_ADC_Int
	line	24
;main.c: 24: }
	goto	l2444
	line	25
	
l5293:	
;main.c: 25: else if (adc_ch_num == 1)
		decf	((_adc_ch_num)),w
	btfss	status,2
	goto	u1771
	goto	u1770
u1771:
	goto	l5297
u1770:
	line	27
	
l5295:	
;main.c: 26: {
;main.c: 27: Get_ADC_Int(15,1,6);
	bcf	status, 5	;RP0=0, select bank0
	clrf	(Get_ADC_Int@Adc_Vref)
	incf	(Get_ADC_Int@Adc_Vref),f
	movlw	06h
	movwf	(Get_ADC_Int@Adc_Fre)
	clrf	(Get_ADC_Int@Adc_Fre+1)
	movlw	low(0Fh)
	fcall	_Get_ADC_Int
	line	28
;main.c: 28: }
	goto	l2444
	line	29
	
l5297:	
;main.c: 29: else if (adc_ch_num == 2)
		movlw	2
	xorwf	((_adc_ch_num)),w
	btfss	status,2
	goto	u1781
	goto	u1780
u1781:
	goto	l5301
u1780:
	line	31
	
l5299:	
;main.c: 30: {
;main.c: 31: Get_ADC_Int(16,1,6);
	bcf	status, 5	;RP0=0, select bank0
	clrf	(Get_ADC_Int@Adc_Vref)
	incf	(Get_ADC_Int@Adc_Vref),f
	movlw	06h
	movwf	(Get_ADC_Int@Adc_Fre)
	clrf	(Get_ADC_Int@Adc_Fre+1)
	movlw	low(010h)
	fcall	_Get_ADC_Int
	line	32
;main.c: 32: }
	goto	l2444
	line	33
	
l5301:	
;main.c: 33: else if (adc_ch_num == 3)
		movlw	3
	xorwf	((_adc_ch_num)),w
	btfss	status,2
	goto	u1791
	goto	u1790
u1791:
	goto	l5305
u1790:
	line	35
	
l5303:	
;main.c: 34: {
;main.c: 35: Get_ADC_Int(19,1,6);
	bcf	status, 5	;RP0=0, select bank0
	clrf	(Get_ADC_Int@Adc_Vref)
	incf	(Get_ADC_Int@Adc_Vref),f
	movlw	06h
	movwf	(Get_ADC_Int@Adc_Fre)
	clrf	(Get_ADC_Int@Adc_Fre+1)
	movlw	low(013h)
	fcall	_Get_ADC_Int
	line	36
;main.c: 36: }
	goto	l2444
	line	37
	
l5305:	
;main.c: 37: else if (adc_ch_num == 4)
		movlw	4
	xorwf	((_adc_ch_num)),w
	btfss	status,2
	goto	u1801
	goto	u1800
u1801:
	goto	l2436
u1800:
	line	39
	
l5307:	
;main.c: 38: {
;main.c: 39: flag.bits.bit1 = 0;
	bcf	(_flag),1
	line	40
	
l5309:	
;main.c: 40: adc_ch_num = 0;
	clrf	(_adc_ch_num)
	goto	l2444
	line	42
	
l2436:	
	goto	l2444
	line	43
	
l2432:	
	line	45
;main.c: 43: else
;main.c: 44: {
;main.c: 45: flag.bits.bit1 = 0;
	bcf	(_flag),1
	line	46
	
l5311:	
;main.c: 46: adc_value_buf[adc_ch_num] = Get_Adc_Value();
	fcall	_Get_Adc_Value
	clrc
	rlf	(_adc_ch_num),w
	addlw	low(_adc_value_buf|((0x1)<<8))&0ffh
	movwf	fsr0
	movf	(0+(?_Get_Adc_Value)),w
	bsf	status, 7	;select IRP bank3
	movwf	indf
	incf	fsr0,f
	movf	(1+(?_Get_Adc_Value)),w
	movwf	indf
	line	47
	
l5313:	
;main.c: 47: adc_ch_num++;
	incf	(_adc_ch_num),f
	line	48
	
l5315:	
;main.c: 48: if (adc_ch_num > 4)
	movlw	low(05h)
	subwf	(_adc_ch_num),w
	skipc
	goto	u1811
	goto	u1810
u1811:
	goto	l2444
u1810:
	goto	l5309
	line	54
	
l2444:	
	return
	opt stack 0
GLOBAL	__end_of_adc_value_gat
	__end_of_adc_value_gat:
	signat	_adc_value_gat,89
	global	_Get_ADC_Int

;; *************** function _Get_ADC_Int *****************
;; Defined at:
;;		line 157 in file "sys_int.c"
;; Parameters:    Size  Location     Type
;;  Adc_Ch          1    wreg     unsigned char 
;;  Adc_Vref        1    0[BANK0 ] unsigned char 
;;  Adc_Fre         2    1[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;  Adc_Ch          1    3[BANK0 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       3       0       0       0
;;      Locals:         0       1       0       0       0
;;      Temps:          1       0       0       0       0
;;      Totals:         1       4       0       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_Adc_Ch_Choose_Int
;; This function is called by:
;;		_adc_value_gat
;; This function uses a non-reentrant model
;;
psect	text4,local,class=CODE,delta=2,merge=1,group=0
	file	"sys_int.c"
	line	157
global __ptext4
__ptext4:	;psect for function _Get_ADC_Int
psect	text4
	file	"sys_int.c"
	line	157
	global	__size_of_Get_ADC_Int
	__size_of_Get_ADC_Int	equ	__end_of_Get_ADC_Int-_Get_ADC_Int
	
_Get_ADC_Int:	
;incstack = 0
	opt	stack 2
; Regs used in _Get_ADC_Int: [wreg-fsr0h+status,2+status,0+pclath+cstack]
;Get_ADC_Int@Adc_Ch stored from wreg
	movwf	(Get_ADC_Int@Adc_Ch)
	line	160
	
l5211:	
;sys_int.c: 160: ADCON0 = 0x00;
	clrf	(59)	;volatile
	line	161
	
l5213:	
;sys_int.c: 161: ADCON0 |= Adc_Ch << 2;
	movf	(Get_ADC_Int@Adc_Ch),w
	movwf	(??_Get_ADC_Int+0)+0
	movlw	(02h)-1
u1635:
	clrc
	rlf	(??_Get_ADC_Int+0)+0,f
	addlw	-1
	skipz
	goto	u1635
	clrc
	rlf	(??_Get_ADC_Int+0)+0,w
	iorwf	(59),f	;volatile
	line	162
	
l5215:	
;sys_int.c: 162: Adc_Ch_Choose_Int(Adc_Ch);
	movf	(Get_ADC_Int@Adc_Ch),w
	fcall	_Adc_Ch_Choose_Int
	line	164
	
l5217:	
;sys_int.c: 164: ADCON1 = 0x00;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrf	(60)	;volatile
	line	165
	
l5219:	
;sys_int.c: 165: ADCON1 |= ((Adc_Fre << 4) | (Adc_Vref << 1));
	movf	(Get_ADC_Int@Adc_Vref),w
	movwf	(??_Get_ADC_Int+0)+0
	clrc
	rlf	(??_Get_ADC_Int+0)+0,f
	swapf	(Get_ADC_Int@Adc_Fre),w
	andlw	(0ffh shl 4) & 0ffh
	iorwf	0+(??_Get_ADC_Int+0)+0,w
	iorwf	(60),f	;volatile
	line	167
	
l5221:	
;sys_int.c: 167: ADEN = 1;
	bsf	(472/8),(472)&7	;volatile
	line	169
	
l3648:	
	return
	opt stack 0
GLOBAL	__end_of_Get_ADC_Int
	__end_of_Get_ADC_Int:
	signat	_Get_ADC_Int,12409
	global	_Adc_Ch_Choose_Int

;; *************** function _Adc_Ch_Choose_Int *****************
;; Defined at:
;;		line 49 in file "sys_int.c"
;; Parameters:    Size  Location     Type
;;  Adc_Ch          1    wreg     unsigned char 
;; Auto vars:     Size  Location     Type
;;  Adc_Ch          1    4[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 0/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         1       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         1       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Get_ADC_Int
;; This function uses a non-reentrant model
;;
psect	text5,local,class=CODE,delta=2,merge=1,group=0
	line	49
global __ptext5
__ptext5:	;psect for function _Adc_Ch_Choose_Int
psect	text5
	file	"sys_int.c"
	line	49
	global	__size_of_Adc_Ch_Choose_Int
	__size_of_Adc_Ch_Choose_Int	equ	__end_of_Adc_Ch_Choose_Int-_Adc_Ch_Choose_Int
	
_Adc_Ch_Choose_Int:	
;incstack = 0
	opt	stack 2
; Regs used in _Adc_Ch_Choose_Int: [wreg-fsr0h+status,2+status,0]
;Adc_Ch_Choose_Int@Adc_Ch stored from wreg
	movwf	(Adc_Ch_Choose_Int@Adc_Ch)
	line	51
	
l5205:	
;sys_int.c: 51: switch(Adc_Ch)
	goto	l5209
	line	53
;sys_int.c: 52: {
;sys_int.c: 53: case 0:
	
l3618:	
	line	54
;sys_int.c: 54: ANSELA0 = 0;
	bcf	(272/8),(272)&7	;volatile
	line	55
;sys_int.c: 55: TRISA0 = 0;
	bcf	(128/8),(128)&7	;volatile
	line	56
;sys_int.c: 56: break;
	goto	l3645
	line	57
;sys_int.c: 57: case 1:
	
l3620:	
	line	58
;sys_int.c: 58: ANSELA1 = 0;
	bcf	(273/8),(273)&7	;volatile
	line	59
;sys_int.c: 59: TRISA1 = 0;
	bcf	(129/8),(129)&7	;volatile
	line	60
;sys_int.c: 60: break;
	goto	l3645
	line	61
;sys_int.c: 61: case 2:
	
l3621:	
	line	62
;sys_int.c: 62: ANSELA2 = 0;
	bcf	(274/8),(274)&7	;volatile
	line	63
;sys_int.c: 63: TRISA2 = 0;
	bcf	(130/8),(130)&7	;volatile
	line	64
;sys_int.c: 64: break;
	goto	l3645
	line	65
;sys_int.c: 65: case 3:
	
l3622:	
	line	66
;sys_int.c: 66: ANSELA3 = 0;
	bcf	(275/8),(275)&7	;volatile
	line	67
;sys_int.c: 67: TRISA3 = 0;
	bcf	(131/8),(131)&7	;volatile
	line	68
;sys_int.c: 68: break;
	goto	l3645
	line	69
;sys_int.c: 69: case 4:
	
l3623:	
	line	70
;sys_int.c: 70: ANSELA4 = 0;
	bcf	(276/8),(276)&7	;volatile
	line	71
;sys_int.c: 71: TRISA4 = 0;
	bcf	(132/8),(132)&7	;volatile
	line	72
;sys_int.c: 72: break;
	goto	l3645
	line	73
;sys_int.c: 73: case 5:
	
l3624:	
	line	74
;sys_int.c: 74: ANSELA5 = 0;
	bcf	(277/8),(277)&7	;volatile
	line	75
;sys_int.c: 75: TRISA5 = 0;
	bcf	(133/8),(133)&7	;volatile
	line	76
;sys_int.c: 76: break;
	goto	l3645
	line	77
;sys_int.c: 77: case 6:
	
l3625:	
	line	78
;sys_int.c: 78: ANSELA6 = 0;
	bcf	(278/8),(278)&7	;volatile
	line	79
;sys_int.c: 79: TRISA6 = 0;
	bcf	(134/8),(134)&7	;volatile
	line	80
;sys_int.c: 80: break;
	goto	l3645
	line	81
;sys_int.c: 81: case 7:
	
l3626:	
	line	82
# 82 "sys_int.c"
nop ;# 
	line	83
# 83 "sys_int.c"
nop ;# 
psect	text5
	line	84
;sys_int.c: 84: break;
	goto	l3645
	line	85
;sys_int.c: 85: case 8:
	
l3627:	
	line	86
;sys_int.c: 86: ANSELB0 = 0;
	bcf	(280/8),(280)&7	;volatile
	line	87
;sys_int.c: 87: TRISB0 = 0;
	bcf	(136/8),(136)&7	;volatile
	line	88
;sys_int.c: 88: break;
	goto	l3645
	line	89
;sys_int.c: 89: case 9:
	
l3628:	
	line	90
;sys_int.c: 90: ANSELB1 = 0;
	bcf	(281/8),(281)&7	;volatile
	line	91
;sys_int.c: 91: TRISB1 = 0;
	bcf	(137/8),(137)&7	;volatile
	line	92
;sys_int.c: 92: break;
	goto	l3645
	line	93
;sys_int.c: 93: case 10:
	
l3629:	
	line	94
;sys_int.c: 94: ANSELB2 = 0;
	bcf	(282/8),(282)&7	;volatile
	line	95
;sys_int.c: 95: TRISB2 = 0;
	bcf	(138/8),(138)&7	;volatile
	line	96
;sys_int.c: 96: break;
	goto	l3645
	line	97
;sys_int.c: 97: case 11:
	
l3630:	
	line	98
;sys_int.c: 98: ANSELB3 = 0;
	bcf	(283/8),(283)&7	;volatile
	line	99
;sys_int.c: 99: TRISB3 = 0;
	bcf	(139/8),(139)&7	;volatile
	line	100
;sys_int.c: 100: break;
	goto	l3645
	line	101
;sys_int.c: 101: case 12:
	
l3631:	
	line	102
;sys_int.c: 102: ANSELB4 = 0;
	bcf	(284/8),(284)&7	;volatile
	line	103
;sys_int.c: 103: TRISB4 = 0;
	bcf	(140/8),(140)&7	;volatile
	line	104
;sys_int.c: 104: break;
	goto	l3645
	line	105
;sys_int.c: 105: case 13:
	
l3632:	
	line	106
;sys_int.c: 106: ANSELB5 = 0;
	bcf	(285/8),(285)&7	;volatile
	line	107
;sys_int.c: 107: TRISB5 = 0;
	bcf	(141/8),(141)&7	;volatile
	line	108
;sys_int.c: 108: break;
	goto	l3645
	line	109
;sys_int.c: 109: case 14:
	
l3633:	
	line	110
;sys_int.c: 110: ANSELB6 = 0;
	bcf	(286/8),(286)&7	;volatile
	line	111
;sys_int.c: 111: TRISB6 = 0;
	bcf	(142/8),(142)&7	;volatile
	line	112
;sys_int.c: 112: break;
	goto	l3645
	line	113
;sys_int.c: 113: case 15:
	
l3634:	
	line	114
;sys_int.c: 114: ANSELC0 = 0;
	bcf	(288/8),(288)&7	;volatile
	line	115
;sys_int.c: 115: TRISC0 = 0;
	bcf	(144/8),(144)&7	;volatile
	line	116
;sys_int.c: 116: break;
	goto	l3645
	line	117
;sys_int.c: 117: case 16:
	
l3635:	
	line	118
;sys_int.c: 118: ANSELC1 = 0;
	bcf	(289/8),(289)&7	;volatile
	line	119
;sys_int.c: 119: TRISC1 = 0;
	bcf	(145/8),(145)&7	;volatile
	line	120
;sys_int.c: 120: break;
	goto	l3645
	line	121
;sys_int.c: 121: case 17:
	
l3636:	
	line	122
;sys_int.c: 122: ANSELC2 = 0;
	bcf	(290/8),(290)&7	;volatile
	line	123
;sys_int.c: 123: TRISC2 = 0;
	bcf	(146/8),(146)&7	;volatile
	line	124
;sys_int.c: 124: break;
	goto	l3645
	line	125
;sys_int.c: 125: case 18:
	
l3637:	
	line	126
;sys_int.c: 126: ANSELC3 = 0;
	bcf	(291/8),(291)&7	;volatile
	line	127
;sys_int.c: 127: TRISC3 = 0;
	bcf	(147/8),(147)&7	;volatile
	line	128
;sys_int.c: 128: break;
	goto	l3645
	line	129
;sys_int.c: 129: case 19:
	
l3638:	
	line	130
;sys_int.c: 130: ANSELC4 = 0;
	bcf	(292/8),(292)&7	;volatile
	line	131
;sys_int.c: 131: TRISC4 = 0;
	bcf	(148/8),(148)&7	;volatile
	line	132
;sys_int.c: 132: break;
	goto	l3645
	line	133
;sys_int.c: 133: case 20:
	
l3639:	
	line	134
;sys_int.c: 134: ANSELC5 = 0;
	bcf	(293/8),(293)&7	;volatile
	line	135
;sys_int.c: 135: TRISC5 = 0;
	bcf	(149/8),(149)&7	;volatile
	line	136
;sys_int.c: 136: break;
	goto	l3645
	line	137
;sys_int.c: 137: case 21:
	
l3640:	
	line	138
;sys_int.c: 138: ANSELC6 = 0;
	bcf	(294/8),(294)&7	;volatile
	line	139
;sys_int.c: 139: TRISC6 = 0;
	bcf	(150/8),(150)&7	;volatile
	line	140
;sys_int.c: 140: break;
	goto	l3645
	line	141
;sys_int.c: 141: case 22:
	
l3641:	
	line	142
;sys_int.c: 142: ANSELC7 = 0;
	bcf	(295/8),(295)&7	;volatile
	line	143
;sys_int.c: 143: TRISC7 = 0;
	bcf	(151/8),(151)&7	;volatile
	line	144
;sys_int.c: 144: break;
	goto	l3645
	line	145
;sys_int.c: 145: case 23:
	
l3642:	
	line	146
# 146 "sys_int.c"
nop ;# 
	line	147
# 147 "sys_int.c"
nop ;# 
psect	text5
	line	148
;sys_int.c: 148: break;
	goto	l3645
	line	149
;sys_int.c: 149: case 24:
	
l3643:	
	line	150
# 150 "sys_int.c"
nop ;# 
	line	151
# 151 "sys_int.c"
nop ;# 
psect	text5
	line	152
;sys_int.c: 152: break;
	goto	l3645
	line	51
	
l5209:	
	movf	(Adc_Ch_Choose_Int@Adc_Ch),w
	; Switch size 1, requested type "space"
; Number of cases is 25, Range of values is 0 to 24
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           76    39 (average)
; direct_byte           83     8 (fixed)
; jumptable            260     6 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	l3618
	xorlw	1^0	; case 1
	skipnz
	goto	l3620
	xorlw	2^1	; case 2
	skipnz
	goto	l3621
	xorlw	3^2	; case 3
	skipnz
	goto	l3622
	xorlw	4^3	; case 4
	skipnz
	goto	l3623
	xorlw	5^4	; case 5
	skipnz
	goto	l3624
	xorlw	6^5	; case 6
	skipnz
	goto	l3625
	xorlw	7^6	; case 7
	skipnz
	goto	l3626
	xorlw	8^7	; case 8
	skipnz
	goto	l3627
	xorlw	9^8	; case 9
	skipnz
	goto	l3628
	xorlw	10^9	; case 10
	skipnz
	goto	l3629
	xorlw	11^10	; case 11
	skipnz
	goto	l3630
	xorlw	12^11	; case 12
	skipnz
	goto	l3631
	xorlw	13^12	; case 13
	skipnz
	goto	l3632
	xorlw	14^13	; case 14
	skipnz
	goto	l3633
	xorlw	15^14	; case 15
	skipnz
	goto	l3634
	xorlw	16^15	; case 16
	skipnz
	goto	l3635
	xorlw	17^16	; case 17
	skipnz
	goto	l3636
	xorlw	18^17	; case 18
	skipnz
	goto	l3637
	xorlw	19^18	; case 19
	skipnz
	goto	l3638
	xorlw	20^19	; case 20
	skipnz
	goto	l3639
	xorlw	21^20	; case 21
	skipnz
	goto	l3640
	xorlw	22^21	; case 22
	skipnz
	goto	l3641
	xorlw	23^22	; case 23
	skipnz
	goto	l3642
	xorlw	24^23	; case 24
	skipnz
	goto	l3643
	goto	l3645
	opt asmopt_pop

	line	156
	
l3645:	
	return
	opt stack 0
GLOBAL	__end_of_Adc_Ch_Choose_Int
	__end_of_Adc_Ch_Choose_Int:
	signat	_Adc_Ch_Choose_Int,4217
	global	___lwmod

;; *************** function ___lwmod *****************
;; Defined at:
;;		line 6 in file "E:\Program Files (x86)\HC-IDE\picc_compiler\sources\common\lwmod.c"
;; Parameters:    Size  Location     Type
;;  divisor         2    0[BANK0 ] unsigned int 
;;  dividend        2    2[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;  counter         1    4[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    0[BANK0 ] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       4       0       0       0
;;      Locals:         1       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         1       4       0       0       0
;;Total ram usage:        5 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text6,local,class=CODE,delta=2,merge=1,group=1
	file	"E:\Program Files (x86)\HC-IDE\picc_compiler\sources\common\lwmod.c"
	line	6
global __ptext6
__ptext6:	;psect for function ___lwmod
psect	text6
	file	"E:\Program Files (x86)\HC-IDE\picc_compiler\sources\common\lwmod.c"
	line	6
	global	__size_of___lwmod
	__size_of___lwmod	equ	__end_of___lwmod-___lwmod
	
___lwmod:	
;incstack = 0
	opt	stack 4
; Regs used in ___lwmod: [wreg+status,2+status,0]
	line	13
	
l5365:	
	movf	((___lwmod@divisor)),w
iorwf	((___lwmod@divisor+1)),w
	btfsc	status,2
	goto	u1901
	goto	u1900
u1901:
	goto	l5381
u1900:
	line	14
	
l5367:	
	clrf	(___lwmod@counter)
	incf	(___lwmod@counter),f
	line	15
	goto	l5371
	line	16
	
l5369:	
	clrc
	rlf	(___lwmod@divisor),f
	rlf	(___lwmod@divisor+1),f
	line	17
	incf	(___lwmod@counter),f
	line	15
	
l5371:	
	btfss	(___lwmod@divisor+1),(15)&7
	goto	u1911
	goto	u1910
u1911:
	goto	l5369
u1910:
	line	20
	
l5373:	
	movf	(___lwmod@divisor+1),w
	subwf	(___lwmod@dividend+1),w
	skipz
	goto	u1925
	movf	(___lwmod@divisor),w
	subwf	(___lwmod@dividend),w
u1925:
	skipc
	goto	u1921
	goto	u1920
u1921:
	goto	l5377
u1920:
	line	21
	
l5375:	
	movf	(___lwmod@divisor),w
	subwf	(___lwmod@dividend),f
	movf	(___lwmod@divisor+1),w
	skipc
	decf	(___lwmod@dividend+1),f
	subwf	(___lwmod@dividend+1),f
	line	22
	
l5377:	
	clrc
	rrf	(___lwmod@divisor+1),f
	rrf	(___lwmod@divisor),f
	line	23
	
l5379:	
	decfsz	(___lwmod@counter),f
	goto	u1931
	goto	u1930
u1931:
	goto	l5373
u1930:
	line	25
	
l5381:	
	movf	(___lwmod@dividend+1),w
	movwf	(?___lwmod+1)
	movf	(___lwmod@dividend),w
	movwf	(?___lwmod)
	line	26
	
l4076:	
	return
	opt stack 0
GLOBAL	__end_of___lwmod
	__end_of___lwmod:
	signat	___lwmod,8314
	global	___lwdiv

;; *************** function ___lwdiv *****************
;; Defined at:
;;		line 6 in file "E:\Program Files (x86)\HC-IDE\picc_compiler\sources\common\lwdiv.c"
;; Parameters:    Size  Location     Type
;;  divisor         2    4[BANK0 ] unsigned int 
;;  dividend        2    6[BANK0 ] unsigned int 
;; Auto vars:     Size  Location     Type
;;  quotient        2    1[BANK3 ] unsigned int 
;;  counter         1    0[BANK3 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    4[BANK0 ] unsigned int 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       4       0       0       0
;;      Locals:         0       0       0       3       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       4       0       3       0
;;Total ram usage:        7 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text7,local,class=CODE,delta=2,merge=1,group=1
	file	"E:\Program Files (x86)\HC-IDE\picc_compiler\sources\common\lwdiv.c"
	line	6
global __ptext7
__ptext7:	;psect for function ___lwdiv
psect	text7
	file	"E:\Program Files (x86)\HC-IDE\picc_compiler\sources\common\lwdiv.c"
	line	6
	global	__size_of___lwdiv
	__size_of___lwdiv	equ	__end_of___lwdiv-___lwdiv
	
___lwdiv:	
;incstack = 0
	opt	stack 4
; Regs used in ___lwdiv: [wreg+status,2+status,0]
	line	14
	
l5339:	
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	clrf	(___lwdiv@quotient)^0180h
	clrf	(___lwdiv@quotient+1)^0180h
	line	15
	
l5341:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	((___lwdiv@divisor)),w
iorwf	((___lwdiv@divisor+1)),w
	btfsc	status,2
	goto	u1861
	goto	u1860
u1861:
	goto	l5361
u1860:
	line	16
	
l5343:	
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	clrf	(___lwdiv@counter)^0180h
	incf	(___lwdiv@counter)^0180h,f
	line	17
	goto	l5347
	line	18
	
l5345:	
	clrc
	rlf	(___lwdiv@divisor),f
	rlf	(___lwdiv@divisor+1),f
	line	19
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	incf	(___lwdiv@counter)^0180h,f
	line	17
	
l5347:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(___lwdiv@divisor+1),(15)&7
	goto	u1871
	goto	u1870
u1871:
	goto	l5345
u1870:
	line	22
	
l5349:	
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	clrc
	rlf	(___lwdiv@quotient)^0180h,f
	rlf	(___lwdiv@quotient+1)^0180h,f
	line	23
	
l5351:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(___lwdiv@divisor+1),w
	subwf	(___lwdiv@dividend+1),w
	skipz
	goto	u1885
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),w
u1885:
	skipc
	goto	u1881
	goto	u1880
u1881:
	goto	l5357
u1880:
	line	24
	
l5353:	
	movf	(___lwdiv@divisor),w
	subwf	(___lwdiv@dividend),f
	movf	(___lwdiv@divisor+1),w
	skipc
	decf	(___lwdiv@dividend+1),f
	subwf	(___lwdiv@dividend+1),f
	line	25
	
l5355:	
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	bsf	(___lwdiv@quotient)^0180h+(0/8),(0)&7
	line	27
	
l5357:	
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	clrc
	rrf	(___lwdiv@divisor+1),f
	rrf	(___lwdiv@divisor),f
	line	28
	
l5359:	
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	decfsz	(___lwdiv@counter)^0180h,f
	goto	u1891
	goto	u1890
u1891:
	goto	l5349
u1890:
	line	30
	
l5361:	
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(___lwdiv@quotient+1)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(?___lwdiv+1)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(___lwdiv@quotient)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(?___lwdiv)
	line	31
	
l4066:	
	return
	opt stack 0
GLOBAL	__end_of___lwdiv
	__end_of___lwdiv:
	signat	___lwdiv,8314
	global	_Time1_Init

;; *************** function _Time1_Init *****************
;; Defined at:
;;		line 4 in file "main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text8,local,class=CODE,delta=2,merge=1,group=0
	file	"main.c"
	line	4
global __ptext8
__ptext8:	;psect for function _Time1_Init
psect	text8
	file	"main.c"
	line	4
	global	__size_of_Time1_Init
	__size_of_Time1_Init	equ	__end_of_Time1_Init-_Time1_Init
	
_Time1_Init:	
;incstack = 0
	opt	stack 4
; Regs used in _Time1_Init: [wreg+status,2]
	line	6
	
l4983:	
;main.c: 6: PR1CON = 0x00;
	clrf	(52)	;volatile
	line	7
	
l4985:	
;main.c: 7: T1CON = 0x11;
	movlw	low(011h)
	movwf	(49)	;volatile
	line	8
	
l4987:	
;main.c: 8: T1IF = 0;
	bcf	(350/8),(350)&7	;volatile
	line	9
	
l4989:	
;main.c: 9: T1IE = 1;
	bsf	(351/8),(351)&7	;volatile
	line	10
	
l4991:	
;main.c: 10: GIE = 1;
	bsf	(79/8),(79)&7	;volatile
	line	11
	
l2425:	
	return
	opt stack 0
GLOBAL	__end_of_Time1_Init
	__end_of_Time1_Init:
	signat	_Time1_Init,89
	global	_System_Int

;; *************** function _System_Int *****************
;; Defined at:
;;		line 3 in file "sys_int.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : B00/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    5
;; This function calls:
;;		_Adc_Offset1
;;		_Gpio_Int
;;		_Ram_Int
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text9,local,class=CODE,delta=2,merge=1,group=0
	file	"sys_int.c"
	line	3
global __ptext9
__ptext9:	;psect for function _System_Int
psect	text9
	file	"sys_int.c"
	line	3
	global	__size_of_System_Int
	__size_of_System_Int	equ	__end_of_System_Int-_System_Int
	
_System_Int:	
;incstack = 0
	opt	stack 2
; Regs used in _System_Int: [wreg+status,2+status,0+pclath+cstack]
	line	5
	
l5337:	
;sys_int.c: 5: Ram_Int();
	fcall	_Ram_Int
	line	7
;sys_int.c: 7: Gpio_Int();
	fcall	_Gpio_Int
	line	9
;sys_int.c: 9: Adc_Offset1();
	fcall	_Adc_Offset1
	line	14
	
l3611:	
	return
	opt stack 0
GLOBAL	__end_of_System_Int
	__end_of_System_Int:
	signat	_System_Int,89
	global	_Ram_Int

;; *************** function _Ram_Int *****************
;; Defined at:
;;		line 213 in file "sys_int.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : B00/0
;;		On exit  : B00/0
;;		Unchanged: 800/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_System_Int
;; This function uses a non-reentrant model
;;
psect	text10,local,class=CODE,delta=2,merge=1,group=0
	line	213
global __ptext10
__ptext10:	;psect for function _Ram_Int
psect	text10
	file	"sys_int.c"
	line	213
	global	__size_of_Ram_Int
	__size_of_Ram_Int	equ	__end_of_Ram_Int-_Ram_Int
	
_Ram_Int:	
;incstack = 0
	opt	stack 3
; Regs used in _Ram_Int: [wreg+status,2+status,0]
	line	215
	
l4703:	
;sys_int.c: 215: IRP = 0;
	bcf	(31/8),(31)&7	;volatile
	line	216
	
l4705:	
;sys_int.c: 216: FSR = 0x60;
	movlw	low(060h)
	movwf	(4)	;volatile
	line	218
	
l4707:	
;sys_int.c: 218: INDF = 0;
	clrf	(0)	;volatile
	line	219
	
l4709:	
;sys_int.c: 219: FSR++;
	incf	(4),f	;volatile
	line	220
	
l4711:	
;sys_int.c: 220: }while(FSR != 0x80);
		movlw	128
	xorwf	((4)),w	;volatile
	btfss	status,2
	goto	u881
	goto	u880
u881:
	goto	l4707
u880:
	line	222
	
l4713:	
;sys_int.c: 222: FSR = 0xD0;
	movlw	low(0D0h)
	movwf	(4)	;volatile
	line	224
	
l4715:	
;sys_int.c: 224: INDF = 0;
	clrf	(0)	;volatile
	line	225
	
l4717:	
;sys_int.c: 225: FSR++;
	incf	(4),f	;volatile
	line	226
	
l4719:	
;sys_int.c: 226: }while(FSR != 0xF0);
		movlw	240
	xorwf	((4)),w	;volatile
	btfss	status,2
	goto	u891
	goto	u890
u891:
	goto	l4715
u890:
	
l3670:	
	line	228
;sys_int.c: 228: IRP = 1;
	bsf	(31/8),(31)&7	;volatile
	line	229
	
l4721:	
;sys_int.c: 229: FSR = 0x10;
	movlw	low(010h)
	movwf	(4)	;volatile
	line	231
	
l4723:	
;sys_int.c: 231: INDF = 0;
	clrf	(0)	;volatile
	line	232
	
l4725:	
;sys_int.c: 232: FSR++;
	incf	(4),f	;volatile
	line	233
	
l4727:	
;sys_int.c: 233: }while(FSR != 0x70);
		movlw	112
	xorwf	((4)),w	;volatile
	btfss	status,2
	goto	u901
	goto	u900
u901:
	goto	l4723
u900:
	line	235
	
l4729:	
;sys_int.c: 235: FSR = 0x90;
	movlw	low(090h)
	movwf	(4)	;volatile
	line	237
	
l4731:	
;sys_int.c: 237: INDF = 0;
	clrf	(0)	;volatile
	line	238
	
l4733:	
;sys_int.c: 238: FSR++;
	incf	(4),f	;volatile
	line	239
	
l4735:	
;sys_int.c: 239: }while(FSR != 0xF0);
		movlw	240
	xorwf	((4)),w	;volatile
	btfss	status,2
	goto	u911
	goto	u910
u911:
	goto	l4731
u910:
	
l3674:	
	line	241
;sys_int.c: 241: IRP = 0;
	bcf	(31/8),(31)&7	;volatile
	line	242
	
l3675:	
	return
	opt stack 0
GLOBAL	__end_of_Ram_Int
	__end_of_Ram_Int:
	signat	_Ram_Int,89
	global	_Gpio_Int

;; *************** function _Gpio_Int *****************
;; Defined at:
;;		line 16 in file "sys_int.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2
;; Tracked objects:
;;		On entry : B00/0
;;		On exit  : B00/0
;;		Unchanged: 800/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_System_Int
;; This function uses a non-reentrant model
;;
psect	text11,local,class=CODE,delta=2,merge=1,group=0
	line	16
global __ptext11
__ptext11:	;psect for function _Gpio_Int
psect	text11
	file	"sys_int.c"
	line	16
	global	__size_of_Gpio_Int
	__size_of_Gpio_Int	equ	__end_of_Gpio_Int-_Gpio_Int
	
_Gpio_Int:	
;incstack = 0
	opt	stack 3
; Regs used in _Gpio_Int: [wreg+status,2]
	line	19
	
l4737:	
;sys_int.c: 19: ANSELA = 0xff;
	movlw	low(0FFh)
	movwf	(34)	;volatile
	line	20
;sys_int.c: 20: ANSELB = 0xff;
	movlw	low(0FFh)
	movwf	(35)	;volatile
	line	21
;sys_int.c: 21: ANSELC = 0xff;
	movlw	low(0FFh)
	movwf	(36)	;volatile
	line	24
	
l4739:	
;sys_int.c: 24: TRISA = 0x00;
	clrf	(16)	;volatile
	line	25
	
l4741:	
;sys_int.c: 25: TRISB = 0x00;
	clrf	(17)	;volatile
	line	26
	
l4743:	
;sys_int.c: 26: TRISC = 0x00;
	clrf	(18)	;volatile
	line	29
	
l4745:	
;sys_int.c: 29: PORTA = 0x00;
	clrf	(19)	;volatile
	line	30
	
l4747:	
;sys_int.c: 30: PORTB = 0x00;
	clrf	(20)	;volatile
	line	31
	
l4749:	
;sys_int.c: 31: PORTC = 0x00;
	clrf	(21)	;volatile
	line	34
	
l4751:	
;sys_int.c: 34: WPUA = 0x00;
	clrf	(22)	;volatile
	line	35
	
l4753:	
;sys_int.c: 35: WPUB = 0x00;
	clrf	(23)	;volatile
	line	36
	
l4755:	
;sys_int.c: 36: WPUC = 0x00;
	clrf	(24)	;volatile
	line	39
	
l4757:	
;sys_int.c: 39: WPDA = 0x00;
	clrf	(25)	;volatile
	line	40
	
l4759:	
;sys_int.c: 40: WPDB = 0x00;
	clrf	(26)	;volatile
	line	41
	
l4761:	
;sys_int.c: 41: WPDC = 0x00;
	clrf	(27)	;volatile
	line	44
	
l4763:	
;sys_int.c: 44: IOCA = 0x00;
	clrf	(28)	;volatile
	line	45
	
l4765:	
;sys_int.c: 45: IOCB = 0x00;
	clrf	(29)	;volatile
	line	46
	
l4767:	
;sys_int.c: 46: IOCC = 0x00;
	clrf	(30)	;volatile
	line	47
	
l3614:	
	return
	opt stack 0
GLOBAL	__end_of_Gpio_Int
	__end_of_Gpio_Int:
	signat	_Gpio_Int,89
	global	_Adc_Offset1

;; *************** function _Adc_Offset1 *****************
;; Defined at:
;;		line 293 in file "sys_int.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : B00/0
;;		On exit  : 300/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    4
;; This function calls:
;;		_Delay_Us
;;		_Get_Adc_Value
;; This function is called by:
;;		_System_Int
;; This function uses a non-reentrant model
;;
psect	text12,local,class=CODE,delta=2,merge=1,group=0
	line	293
global __ptext12
__ptext12:	;psect for function _Adc_Offset1
psect	text12
	file	"sys_int.c"
	line	293
	global	__size_of_Adc_Offset1
	__size_of_Adc_Offset1	equ	__end_of_Adc_Offset1-_Adc_Offset1
	
_Adc_Offset1:	
;incstack = 0
	opt	stack 2
; Regs used in _Adc_Offset1: [wreg+status,2+status,0+pclath+cstack]
	line	295
	
l5223:	
;sys_int.c: 295: ADC_TIM_FLAG = 1;
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	clrf	(_ADC_TIM_FLAG)^0180h
	incf	(_ADC_TIM_FLAG)^0180h,f
	clrf	(_ADC_TIM_FLAG+1)^0180h
	line	296
	
l5225:	
;sys_int.c: 296: ADCON0 = 0x60;
	movlw	low(060h)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(59)	;volatile
	line	297
	
l5227:	
;sys_int.c: 297: ADCON1 = 0x44;
	movlw	low(044h)
	movwf	(60)	;volatile
	line	298
	
l5229:	
;sys_int.c: 298: ADCJMD= 0x20;
	movlw	low(020h)
	movwf	(61)	;volatile
	line	299
	
l5231:	
;sys_int.c: 299: ADEN = 1;
	bsf	(472/8),(472)&7	;volatile
	line	300
	
l5233:	
;sys_int.c: 300: Delay_Us(200);
	movlw	0C8h
	movwf	(Delay_Us@t)
	clrf	(Delay_Us@t+1)
	fcall	_Delay_Us
	line	302
	
l5235:	
;sys_int.c: 302: Gui_AdcValue = Get_Adc_Value();
	fcall	_Get_Adc_Value
	movf	(1+(?_Get_Adc_Value)),w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(_Gui_AdcValue+1)	;volatile
	movf	(0+(?_Get_Adc_Value)),w
	movwf	(_Gui_AdcValue)	;volatile
	line	303
;sys_int.c: 303: if(Gui_AdcValue == 0)
	movf	((_Gui_AdcValue)),w	;volatile
iorwf	((_Gui_AdcValue+1)),w	;volatile
	btfss	status,2
	goto	u1641
	goto	u1640
u1641:
	goto	l5239
u1640:
	line	305
	
l5237:	
;sys_int.c: 304: {
;sys_int.c: 305: ADC_NEGATIVE_FLAG = 1;
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	clrf	(_ADC_NEGATIVE_FLAG)^0180h
	incf	(_ADC_NEGATIVE_FLAG)^0180h,f
	clrf	(_ADC_NEGATIVE_FLAG+1)^0180h
	line	306
;sys_int.c: 306: }
	goto	l5277
	line	309
	
l5239:	
;sys_int.c: 307: else
;sys_int.c: 308: {
;sys_int.c: 309: ADC_POSITIVE_FLAG = 1;
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	clrf	(_ADC_POSITIVE_FLAG)^0180h
	incf	(_ADC_POSITIVE_FLAG)^0180h,f
	clrf	(_ADC_POSITIVE_FLAG+1)^0180h
	goto	l5277
	line	314
	
l5241:	
;sys_int.c: 313: {
;sys_int.c: 314: if(ADC_NEGATIVE_FLAG == 1)
		decf	((_ADC_NEGATIVE_FLAG)^0180h),w
iorwf	((_ADC_NEGATIVE_FLAG+1)^0180h),w
	btfss	status,2
	goto	u1651
	goto	u1650
u1651:
	goto	l5261
u1650:
	line	316
	
l5243:	
;sys_int.c: 315: {
;sys_int.c: 316: ADCJMD = ADCJMD + 1;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(61),w	;volatile
	addlw	01h
	movwf	(61)	;volatile
	line	317
	
l5245:	
;sys_int.c: 317: number++;
	bsf	status, 5	;RP0=1, select bank1
	incf	(_number)^080h,f
	skipnz
	incf	(_number+1)^080h,f
	line	318
	
l5247:	
;sys_int.c: 318: Gui_AdcValue = Get_Adc_Value();
	fcall	_Get_Adc_Value
	movf	(1+(?_Get_Adc_Value)),w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(_Gui_AdcValue+1)	;volatile
	movf	(0+(?_Get_Adc_Value)),w
	movwf	(_Gui_AdcValue)	;volatile
	line	319
	
l5249:	
;sys_int.c: 319: if(Gui_AdcValue != 0)
	movf	((_Gui_AdcValue)),w	;volatile
iorwf	((_Gui_AdcValue+1)),w	;volatile
	btfsc	status,2
	goto	u1661
	goto	u1660
u1661:
	goto	l3695
u1660:
	line	321
	
l5251:	
;sys_int.c: 320: {
;sys_int.c: 321: ADCJMD = ADCJMD - 1;
	movf	(61),w	;volatile
	addlw	0FFh
	movwf	(61)	;volatile
	line	322
	
l5253:	
;sys_int.c: 322: ADC_NEGATIVE_FLAG= 0;
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	clrf	(_ADC_NEGATIVE_FLAG)^0180h
	clrf	(_ADC_NEGATIVE_FLAG+1)^0180h
	line	323
	
l5255:	
;sys_int.c: 323: ADC_TIM_FLAG = 0;
	clrf	(_ADC_TIM_FLAG)^0180h
	clrf	(_ADC_TIM_FLAG+1)^0180h
	line	324
	
l3695:	
	line	325
;sys_int.c: 324: }
;sys_int.c: 325: if((ADCJMD == 0x3F)||(number == 31))
		movlw	63
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	xorwf	((61)),w	;volatile
	btfsc	status,2
	goto	u1671
	goto	u1670
u1671:
	goto	l5259
u1670:
	
l5257:	
		movlw	31
	bsf	status, 5	;RP0=1, select bank1
	xorwf	((_number)^080h),w
iorwf	((_number+1)^080h),w
	btfss	status,2
	goto	u1681
	goto	u1680
u1681:
	goto	l5261
u1680:
	line	327
	
l5259:	
;sys_int.c: 326: {
;sys_int.c: 327: ADC_NEGATIVE_FLAG= 0;
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	clrf	(_ADC_NEGATIVE_FLAG)^0180h
	clrf	(_ADC_NEGATIVE_FLAG+1)^0180h
	line	328
;sys_int.c: 328: ADC_TIM_FLAG = 0;
	clrf	(_ADC_TIM_FLAG)^0180h
	clrf	(_ADC_TIM_FLAG+1)^0180h
	line	332
	
l5261:	
;sys_int.c: 329: }
;sys_int.c: 330: }
;sys_int.c: 332: if(ADC_POSITIVE_FLAG == 1)
	bsf	status, 6	;RP1=1, select bank3
		decf	((_ADC_POSITIVE_FLAG)^0180h),w
iorwf	((_ADC_POSITIVE_FLAG+1)^0180h),w
	btfss	status,2
	goto	u1691
	goto	u1690
u1691:
	goto	l5277
u1690:
	line	334
	
l5263:	
;sys_int.c: 333: {
;sys_int.c: 334: ADCJMD = ADCJMD - 1;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(61),w	;volatile
	addlw	0FFh
	movwf	(61)	;volatile
	line	335
	
l5265:	
;sys_int.c: 335: number++;
	bsf	status, 5	;RP0=1, select bank1
	incf	(_number)^080h,f
	skipnz
	incf	(_number+1)^080h,f
	line	336
	
l5267:	
;sys_int.c: 336: Gui_AdcValue = Get_Adc_Value();
	fcall	_Get_Adc_Value
	movf	(1+(?_Get_Adc_Value)),w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(_Gui_AdcValue+1)	;volatile
	movf	(0+(?_Get_Adc_Value)),w
	movwf	(_Gui_AdcValue)	;volatile
	line	337
	
l5269:	
;sys_int.c: 337: if((Gui_AdcValue == 0)||(ADCJMD == 0x00)||(number == 32))
	movf	((_Gui_AdcValue)),w	;volatile
iorwf	((_Gui_AdcValue+1)),w	;volatile
	btfsc	status,2
	goto	u1701
	goto	u1700
u1701:
	goto	l5275
u1700:
	
l5271:	
	movf	((61)),w	;volatile
	btfsc	status,2
	goto	u1711
	goto	u1710
u1711:
	goto	l5275
u1710:
	
l5273:	
		movlw	32
	bsf	status, 5	;RP0=1, select bank1
	xorwf	((_number)^080h),w
iorwf	((_number+1)^080h),w
	btfss	status,2
	goto	u1721
	goto	u1720
u1721:
	goto	l5277
u1720:
	line	339
	
l5275:	
;sys_int.c: 338: {
;sys_int.c: 339: ADC_POSITIVE_FLAG = 0;
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	clrf	(_ADC_POSITIVE_FLAG)^0180h
	clrf	(_ADC_POSITIVE_FLAG+1)^0180h
	line	340
;sys_int.c: 340: ADC_TIM_FLAG = 0;
	clrf	(_ADC_TIM_FLAG)^0180h
	clrf	(_ADC_TIM_FLAG+1)^0180h
	line	312
	
l5277:	
	bsf	status, 6	;RP1=1, select bank3
	movf	((_ADC_TIM_FLAG)^0180h),w
iorwf	((_ADC_TIM_FLAG+1)^0180h),w
	btfss	status,2
	goto	u1731
	goto	u1730
u1731:
	goto	l5241
u1730:
	line	345
	
l5279:	
;sys_int.c: 341: }
;sys_int.c: 343: }
;sys_int.c: 344: }
;sys_int.c: 345: if(ADCJMD <= 58)
	movlw	low(03Bh)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	subwf	(61),w	;volatile
	skipnc
	goto	u1741
	goto	u1740
u1741:
	goto	l5283
u1740:
	line	347
	
l5281:	
;sys_int.c: 346: {
;sys_int.c: 347: ADCJMD = ADCJMD + 5;
	movf	(61),w	;volatile
	addlw	05h
	movwf	(61)	;volatile
	line	348
;sys_int.c: 348: }
	goto	l3706
	line	351
	
l5283:	
;sys_int.c: 349: else
;sys_int.c: 350: {
;sys_int.c: 351: ADCJMD = 0x3F;
	movlw	low(03Fh)
	movwf	(61)	;volatile
	line	353
	
l3706:	
	return
	opt stack 0
GLOBAL	__end_of_Adc_Offset1
	__end_of_Adc_Offset1:
	signat	_Adc_Offset1,89
	global	_Get_Adc_Value

;; *************** function _Get_Adc_Value *****************
;; Defined at:
;;		line 170 in file "sys_int.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  result          2    7[BANK3 ] unsigned short 
;;  Data_Min        2    4[BANK3 ] unsigned short 
;;  Data_Max        2    2[BANK3 ] unsigned short 
;;  Data_Sum        2    0[BANK3 ] unsigned short 
;;  i               1    6[BANK3 ] unsigned char 
;; Return value:  Size  Location     Type
;;                  2    4[COMMON] unsigned short 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : 200/100
;;		On exit  : 300/300
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         2       0       0       0       0
;;      Locals:         0       0       0       9       0
;;      Temps:          0       2       0       0       0
;;      Totals:         2       2       0       9       0
;;Total ram usage:       13 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_adc_value_gat
;;		_Adc_Offset1
;; This function uses a non-reentrant model
;;
psect	text13,local,class=CODE,delta=2,merge=1,group=0
	line	170
global __ptext13
__ptext13:	;psect for function _Get_Adc_Value
psect	text13
	file	"sys_int.c"
	line	170
	global	__size_of_Get_Adc_Value
	__size_of_Get_Adc_Value	equ	__end_of_Get_Adc_Value-_Get_Adc_Value
	
_Get_Adc_Value:	
;incstack = 0
	opt	stack 3
; Regs used in _Get_Adc_Value: [wreg+status,2+status,0]
	line	175
	
l5171:	
	line	176
;sys_int.c: 176: Data_Max = 0;
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	clrf	(Get_Adc_Value@Data_Max)^0180h
	clrf	(Get_Adc_Value@Data_Max+1)^0180h
	line	177
	
l5173:	
;sys_int.c: 177: Data_Min = 4096;
	movlw	0
	movwf	(Get_Adc_Value@Data_Min)^0180h
	movlw	010h
	movwf	((Get_Adc_Value@Data_Min)^0180h)+1
	line	178
	
l5175:	
;sys_int.c: 178: Data_Sum = 0;
	clrf	(Get_Adc_Value@Data_Sum)^0180h
	clrf	(Get_Adc_Value@Data_Sum+1)^0180h
	line	180
	
l5177:	
;sys_int.c: 180: ADON = 1;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bsf	(473/8),(473)&7	;volatile
	line	181
;sys_int.c: 181: while(ADON);
	
l3651:	
	btfsc	(473/8),(473)&7	;volatile
	goto	u1571
	goto	u1570
u1571:
	goto	l3651
u1570:
	
l3653:	
	line	182
# 182 "sys_int.c"
nop ;# 
psect	text13
	line	184
;sys_int.c: 184: ADON = 1;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bsf	(473/8),(473)&7	;volatile
	line	185
;sys_int.c: 185: while(ADON);
	
l3654:	
	btfsc	(473/8),(473)&7	;volatile
	goto	u1581
	goto	u1580
u1581:
	goto	l3654
u1580:
	
l3656:	
	line	186
# 186 "sys_int.c"
nop ;# 
psect	text13
	line	188
	
l5179:	
;sys_int.c: 188: for(i = 0;i <= 5;i ++)
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	clrf	(Get_Adc_Value@i)^0180h
	line	189
	
l3657:	
	line	190
;sys_int.c: 189: {
;sys_int.c: 190: ADON = 1;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	bsf	(473/8),(473)&7	;volatile
	line	191
;sys_int.c: 191: while(ADON);
	
l3659:	
	btfsc	(473/8),(473)&7	;volatile
	goto	u1591
	goto	u1590
u1591:
	goto	l3659
u1590:
	
l3661:	
	line	192
# 192 "sys_int.c"
nop ;# 
psect	text13
	line	193
	
l5185:	
;sys_int.c: 193: result = ADRESH;
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	(58),w	;volatile
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(Get_Adc_Value@result)^0180h
	clrf	(Get_Adc_Value@result+1)^0180h
	line	194
;sys_int.c: 194: result = result << 8;
	movf	(Get_Adc_Value@result)^0180h,w
	movwf	(Get_Adc_Value@result+1)^0180h
	clrf	(Get_Adc_Value@result)^0180h
	line	195
;sys_int.c: 195: result = result | ADRESL;
	movf	(Get_Adc_Value@result)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	iorwf	(57),w	;volatile
	movwf	(??_Get_Adc_Value+0)+0
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(Get_Adc_Value@result+1)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	1+(??_Get_Adc_Value+0)+0
	movf	0+(??_Get_Adc_Value+0)+0,w
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(Get_Adc_Value@result)^0180h
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movf	1+(??_Get_Adc_Value+0)+0,w
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movwf	(Get_Adc_Value@result+1)^0180h
	line	196
	
l5187:	
;sys_int.c: 196: result = result >> 4;
	swapf	(Get_Adc_Value@result)^0180h,w
	andlw	0fh
	movwf	(Get_Adc_Value@result)^0180h
	swapf	(Get_Adc_Value@result+1)^0180h,w
	andlw	0f0h
	iorwf	(Get_Adc_Value@result)^0180h+0
	swapf	(Get_Adc_Value@result+1)^0180h,w
	andlw	0fh
	movwf	(Get_Adc_Value@result)^0180h+1
	line	198
	
l5189:	
;sys_int.c: 198: if(result > Data_Max)
	movf	(Get_Adc_Value@result+1)^0180h,w
	subwf	(Get_Adc_Value@Data_Max+1)^0180h,w
	skipz
	goto	u1605
	movf	(Get_Adc_Value@result)^0180h,w
	subwf	(Get_Adc_Value@Data_Max)^0180h,w
u1605:
	skipnc
	goto	u1601
	goto	u1600
u1601:
	goto	l3662
u1600:
	line	200
	
l5191:	
;sys_int.c: 199: {
;sys_int.c: 200: Data_Max = result;
	movf	(Get_Adc_Value@result+1)^0180h,w
	movwf	(Get_Adc_Value@Data_Max+1)^0180h
	movf	(Get_Adc_Value@result)^0180h,w
	movwf	(Get_Adc_Value@Data_Max)^0180h
	line	201
	
l3662:	
	line	202
;sys_int.c: 201: }
;sys_int.c: 202: if(result < Data_Min)
	movf	(Get_Adc_Value@Data_Min+1)^0180h,w
	subwf	(Get_Adc_Value@result+1)^0180h,w
	skipz
	goto	u1615
	movf	(Get_Adc_Value@Data_Min)^0180h,w
	subwf	(Get_Adc_Value@result)^0180h,w
u1615:
	skipnc
	goto	u1611
	goto	u1610
u1611:
	goto	l3663
u1610:
	line	204
	
l5193:	
;sys_int.c: 203: {
;sys_int.c: 204: Data_Min = result;
	movf	(Get_Adc_Value@result+1)^0180h,w
	movwf	(Get_Adc_Value@Data_Min+1)^0180h
	movf	(Get_Adc_Value@result)^0180h,w
	movwf	(Get_Adc_Value@Data_Min)^0180h
	line	205
	
l3663:	
	line	206
;sys_int.c: 205: }
;sys_int.c: 206: Data_Sum += result;
	movf	(Get_Adc_Value@result)^0180h,w
	addwf	(Get_Adc_Value@Data_Sum)^0180h,f
	skipnc
	incf	(Get_Adc_Value@Data_Sum+1)^0180h,f
	movf	(Get_Adc_Value@result+1)^0180h,w
	addwf	(Get_Adc_Value@Data_Sum+1)^0180h,f
	line	188
	
l5195:	
	incf	(Get_Adc_Value@i)^0180h,f
	
l5197:	
	movlw	low(06h)
	subwf	(Get_Adc_Value@i)^0180h,w
	skipc
	goto	u1621
	goto	u1620
u1621:
	goto	l3657
u1620:
	line	210
	
l5199:	
;sys_int.c: 208: }
;sys_int.c: 210: return((Data_Sum - Data_Max - Data_Min) >> 2);
	movf	(Get_Adc_Value@Data_Min)^0180h,w
	addwf	(Get_Adc_Value@Data_Max)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	(??_Get_Adc_Value+0)+0
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(Get_Adc_Value@Data_Min+1)^0180h,w
	skipnc
	incf	(Get_Adc_Value@Data_Min+1)^0180h,w
	addwf	(Get_Adc_Value@Data_Max+1)^0180h,w
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	movwf	1+(??_Get_Adc_Value+0)+0
	comf	(??_Get_Adc_Value+0)+0,f
	comf	(??_Get_Adc_Value+0)+1,f
	incf	(??_Get_Adc_Value+0)+0,f
	skipnz
	incf	(??_Get_Adc_Value+0)+1,f
	movf	0+(??_Get_Adc_Value+0)+0,w
	movwf	(?_Get_Adc_Value)
	movf	1+(??_Get_Adc_Value+0)+0,w
	movwf	(?_Get_Adc_Value+1)
	
l5201:	
	bsf	status, 5	;RP0=1, select bank3
	bsf	status, 6	;RP1=1, select bank3
	movf	(Get_Adc_Value@Data_Sum)^0180h,w
	addwf	(?_Get_Adc_Value),f
	skipnc
	incf	(?_Get_Adc_Value+1),f
	movf	(Get_Adc_Value@Data_Sum+1)^0180h,w
	addwf	(?_Get_Adc_Value+1),f
	clrc
	rrf	(?_Get_Adc_Value+1),f
	rrf	(?_Get_Adc_Value),f
	clrc
	rrf	(?_Get_Adc_Value+1),f
	rrf	(?_Get_Adc_Value),f
	line	211
	
l3664:	
	return
	opt stack 0
GLOBAL	__end_of_Get_Adc_Value
	__end_of_Get_Adc_Value:
	signat	_Get_Adc_Value,90
	global	_Delay_Us

;; *************** function _Delay_Us *****************
;; Defined at:
;;		line 244 in file "sys_int.c"
;; Parameters:    Size  Location     Type
;;  t               2    4[COMMON] unsigned int 
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, status,2, status,0
;; Tracked objects:
;;		On entry : B00/0
;;		On exit  : B00/0
;;		Unchanged: B00/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         2       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         2       0       0       0       0
;;Total ram usage:        2 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Adc_Offset1
;; This function uses a non-reentrant model
;;
psect	text14,local,class=CODE,delta=2,merge=1,group=0
	line	244
global __ptext14
__ptext14:	;psect for function _Delay_Us
psect	text14
	file	"sys_int.c"
	line	244
	global	__size_of_Delay_Us
	__size_of_Delay_Us	equ	__end_of_Delay_Us-_Delay_Us
	
_Delay_Us:	
;incstack = 0
	opt	stack 2
; Regs used in _Delay_Us: [wreg+status,2+status,0]
	line	246
	
l4675:	
;sys_int.c: 246: while(--t);
	
l4677:	
	movlw	01h
	subwf	(Delay_Us@t),f
	movlw	0
	skipc
	decf	(Delay_Us@t+1),f
	subwf	(Delay_Us@t+1),f
	movf	(((Delay_Us@t))),w
iorwf	(((Delay_Us@t+1))),w
	btfss	status,2
	goto	u851
	goto	u850
u851:
	goto	l4677
u850:
	line	247
	
l3681:	
	return
	opt stack 0
GLOBAL	__end_of_Delay_Us
	__end_of_Delay_Us:
	signat	_Delay_Us,4217
	global	_LED_Init_Show

;; *************** function _LED_Init_Show *****************
;; Defined at:
;;		line 14 in file "led.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/100
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    3
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_main
;; This function uses a non-reentrant model
;;
psect	text15,local,class=CODE,delta=2,merge=1,group=0
	file	"led.c"
	line	14
global __ptext15
__ptext15:	;psect for function _LED_Init_Show
psect	text15
	file	"led.c"
	line	14
	global	__size_of_LED_Init_Show
	__size_of_LED_Init_Show	equ	__end_of_LED_Init_Show-_LED_Init_Show
	
_LED_Init_Show:	
;incstack = 0
	opt	stack 4
; Regs used in _LED_Init_Show: [wreg]
	line	16
	
l4831:	
;led.c: 16: num1 = 8;
	movlw	low(08h)
	movwf	(_num1)
	line	17
;led.c: 17: num2 = 8;
	movlw	low(08h)
	movwf	(_num2)
	line	18
;led.c: 18: num3 = 8;
	movlw	low(08h)
	movwf	(_num3)
	line	19
;led.c: 19: num4 = 8;
	movlw	low(08h)
	movwf	(_num4)
	line	20
;led.c: 20: num5 = 8;
	movlw	low(08h)
	bsf	status, 5	;RP0=1, select bank1
	movwf	(_num5)^080h
	line	21
;led.c: 21: num6 = 8;
	movlw	low(08h)
	movwf	(_num6)^080h
	line	22
;led.c: 22: num7 = 8;
	movlw	low(08h)
	movwf	(_num7)^080h
	line	23
;led.c: 23: num8 = 8;
	movlw	low(08h)
	movwf	(_num8)^080h
	line	24
;led.c: 24: num9 = 8;
	movlw	low(08h)
	movwf	(_num9)^080h
	line	25
;led.c: 25: num10 = 8;
	movlw	low(08h)
	movwf	(_num10)^080h
	line	26
;led.c: 26: num11 = 8;
	movlw	low(08h)
	movwf	(_num11)^080h
	line	27
;led.c: 27: flag_led.byte = 0xff;
	movlw	low(0FFh)
	movwf	(_flag_led)
	line	28
	
l1118:	
	return
	opt stack 0
GLOBAL	__end_of_LED_Init_Show
	__end_of_LED_Init_Show:
	signat	_LED_Init_Show,89
	global	_Timer0_Isr

;; *************** function _Timer0_Isr *****************
;; Defined at:
;;		line 161 in file "main.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 0/0
;;		On exit  : 200/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          3       0       0       0       0
;;      Totals:         3       0       0       0       0
;;Total ram usage:        3 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    2
;; This function calls:
;;		_LEDSETSWHO
;;		_LED_Show
;; This function is called by:
;;		Interrupt level 1
;; This function uses a non-reentrant model
;;
psect	text16,local,class=CODE,delta=2,merge=1,group=0
	file	"main.c"
	line	161
global __ptext16
__ptext16:	;psect for function _Timer0_Isr
psect	text16
	file	"main.c"
	line	161
	global	__size_of_Timer0_Isr
	__size_of_Timer0_Isr	equ	__end_of_Timer0_Isr-_Timer0_Isr
	
_Timer0_Isr:	
;incstack = 0
	opt	stack 2
; Regs used in _Timer0_Isr: [wreg-fsr0h+status,2+status,0+pclath+cstack]
psect	intentry,class=CODE,delta=2
global __pintentry
__pintentry:
global interrupt_function
interrupt_function:
	global saved_w
	saved_w	set	btemp+0
	movwf	saved_w
	swapf	status,w
	movwf	(??_Timer0_Isr+0)
	movf	fsr0,w
	movwf	(??_Timer0_Isr+1)
	movf	pclath,w
	movwf	(??_Timer0_Isr+2)
	ljmp	_Timer0_Isr
psect	text16
	line	163
	
i1l5157:	
;main.c: 163: if(T1IF)
	bcf	status, 5	;RP0=0, select bank0
	bcf	status, 6	;RP1=0, select bank0
	btfss	(350/8),(350)&7	;volatile
	goto	u155_21
	goto	u155_20
u155_21:
	goto	i1l2492
u155_20:
	line	165
	
i1l5159:	
;main.c: 164: {
;main.c: 165: T1IF = 0;
	bcf	(350/8),(350)&7	;volatile
	line	166
	
i1l5161:	
;main.c: 166: T1H = (0xffff - 4246) / 0xff;
	movlw	low(0F0h)
	movwf	(51)	;volatile
	line	167
;main.c: 167: T1L = (0xffff - 4246) % 0xff;
	movlw	low(059h)
	movwf	(50)	;volatile
	line	168
	
i1l5163:	
;main.c: 168: LEDSETSWHO();
	fcall	_LEDSETSWHO
	line	169
	
i1l5165:	
;main.c: 169: if (flag.bits.bit2)
	btfss	(_flag),2
	goto	u156_21
	goto	u156_20
u156_21:
	goto	i1l2490
u156_20:
	line	171
	
i1l5167:	
;main.c: 170: {
;main.c: 171: LED_Show();
	fcall	_LED_Show
	line	172
;main.c: 172: }
	goto	i1l5169
	line	173
	
i1l2490:	
	line	175
;main.c: 173: else
;main.c: 174: {
;main.c: 175: {TRISC7 = 0;TRISC6 = 0;TRISC5 = 0;TRISC3 = 0;TRISC2 = 0;TRISB4 = 0;TRISA2 = 0;TRISA3 = 0;TRISB3 = 0;TRISB2 = 0;};
	bcf	status, 5	;RP0=0, select bank0
	bcf	(151/8),(151)&7	;volatile
	bcf	(150/8),(150)&7	;volatile
	bcf	(149/8),(149)&7	;volatile
	bcf	(147/8),(147)&7	;volatile
	bcf	(146/8),(146)&7	;volatile
	bcf	(140/8),(140)&7	;volatile
	bcf	(130/8),(130)&7	;volatile
	bcf	(131/8),(131)&7	;volatile
	bcf	(139/8),(139)&7	;volatile
	bcf	(138/8),(138)&7	;volatile
	line	177
	
i1l5169:	
;main.c: 176: }
;main.c: 177: SysCunt++;
	bsf	status, 5	;RP0=1, select bank1
	incf	(_SysCunt)^080h,f
	line	179
	
i1l2492:	
	movf	(??_Timer0_Isr+2),w
	movwf	pclath
	movf	(??_Timer0_Isr+1),w
	movwf	fsr0
	swapf	(??_Timer0_Isr+0)^0FFFFFF80h,w
	movwf	status
	swapf	saved_w,f
	swapf	saved_w,w
	retfie
	opt stack 0
GLOBAL	__end_of_Timer0_Isr
	__end_of_Timer0_Isr:
	signat	_Timer0_Isr,89
	global	_LED_Show

;; *************** function _LED_Show *****************
;; Defined at:
;;		line 32 in file "led.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0
;; Tracked objects:
;;		On entry : 300/100
;;		On exit  : B00/0
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_Timer0_Isr
;; This function uses a non-reentrant model
;;
psect	text17,local,class=CODE,delta=2,merge=1,group=0
	file	"led.c"
	line	32
global __ptext17
__ptext17:	;psect for function _LED_Show
psect	text17
	file	"led.c"
	line	32
	global	__size_of_LED_Show
	__size_of_LED_Show	equ	__end_of_LED_Show-_LED_Show
	
_LED_Show:	
;incstack = 0
	opt	stack 3
; Regs used in _LED_Show: [wreg-fsr0h+status,2+status,0]
	line	34
	
i1l4833:	
;led.c: 34: {TRISC7 = 0;TRISC6 = 0;TRISC5 = 0;TRISC3 = 0;TRISC2 = 0;TRISB4 = 0;TRISA2 = 0;TRISA3 = 0;TRISB3 = 0;TRISB2 = 0;};
	bcf	status, 5	;RP0=0, select bank0
	bcf	(151/8),(151)&7	;volatile
	bcf	(150/8),(150)&7	;volatile
	bcf	(149/8),(149)&7	;volatile
	bcf	(147/8),(147)&7	;volatile
	bcf	(146/8),(146)&7	;volatile
	bcf	(140/8),(140)&7	;volatile
	bcf	(130/8),(130)&7	;volatile
	bcf	(131/8),(131)&7	;volatile
	bcf	(139/8),(139)&7	;volatile
	bcf	(138/8),(138)&7	;volatile
	line	35
	
i1l4835:	
;led.c: 35: if (LED_Low == 0)
	movf	((_LED_Low)),w
	btfss	status,2
	goto	u103_21
	goto	u103_20
u103_21:
	goto	i1l4839
u103_20:
	line	37
	
i1l4837:	
;led.c: 36: {
;led.c: 37: TRISC7 = 1;
	bsf	(151/8),(151)&7	;volatile
	line	38
;led.c: 38: PORTC7 = 0;
	bcf	(175/8),(175)&7	;volatile
	line	39
;led.c: 39: }
	goto	i1l4875
	line	40
	
i1l4839:	
;led.c: 40: else if (LED_Low == 1)
		decf	((_LED_Low)),w
	btfss	status,2
	goto	u104_21
	goto	u104_20
u104_21:
	goto	i1l4843
u104_20:
	line	42
	
i1l4841:	
;led.c: 41: {
;led.c: 42: TRISC6 = 1;
	bsf	(150/8),(150)&7	;volatile
	line	43
;led.c: 43: PORTC6 = 0;
	bcf	(174/8),(174)&7	;volatile
	line	44
;led.c: 44: }
	goto	i1l4875
	line	45
	
i1l4843:	
;led.c: 45: else if (LED_Low == 2)
		movlw	2
	xorwf	((_LED_Low)),w
	btfss	status,2
	goto	u105_21
	goto	u105_20
u105_21:
	goto	i1l4847
u105_20:
	line	47
	
i1l4845:	
;led.c: 46: {
;led.c: 47: TRISC5 = 1;
	bsf	(149/8),(149)&7	;volatile
	line	48
;led.c: 48: PORTC5 = 0;
	bcf	(173/8),(173)&7	;volatile
	line	49
;led.c: 49: }
	goto	i1l4875
	line	50
	
i1l4847:	
;led.c: 50: else if (LED_Low == 3)
		movlw	3
	xorwf	((_LED_Low)),w
	btfss	status,2
	goto	u106_21
	goto	u106_20
u106_21:
	goto	i1l4851
u106_20:
	line	52
	
i1l4849:	
;led.c: 51: {
;led.c: 52: TRISC3 = 1;
	bsf	(147/8),(147)&7	;volatile
	line	53
;led.c: 53: PORTC3 = 0;
	bcf	(171/8),(171)&7	;volatile
	line	54
;led.c: 54: }
	goto	i1l4875
	line	55
	
i1l4851:	
;led.c: 55: else if (LED_Low == 4)
		movlw	4
	xorwf	((_LED_Low)),w
	btfss	status,2
	goto	u107_21
	goto	u107_20
u107_21:
	goto	i1l4855
u107_20:
	line	57
	
i1l4853:	
;led.c: 56: {
;led.c: 57: TRISC2 = 1;
	bsf	(146/8),(146)&7	;volatile
	line	58
;led.c: 58: PORTC2 = 0;
	bcf	(170/8),(170)&7	;volatile
	line	59
;led.c: 59: }
	goto	i1l4875
	line	60
	
i1l4855:	
;led.c: 60: else if (LED_Low == 5)
		movlw	5
	xorwf	((_LED_Low)),w
	btfss	status,2
	goto	u108_21
	goto	u108_20
u108_21:
	goto	i1l4859
u108_20:
	line	62
	
i1l4857:	
;led.c: 61: {
;led.c: 62: TRISB4 = 1;
	bsf	(140/8),(140)&7	;volatile
	line	63
;led.c: 63: PORTB4 = 0;
	bcf	(164/8),(164)&7	;volatile
	line	64
;led.c: 64: }
	goto	i1l4875
	line	65
	
i1l4859:	
;led.c: 65: else if (LED_Low == 6)
		movlw	6
	xorwf	((_LED_Low)),w
	btfss	status,2
	goto	u109_21
	goto	u109_20
u109_21:
	goto	i1l4863
u109_20:
	line	67
	
i1l4861:	
;led.c: 66: {
;led.c: 67: TRISA2 = 1;
	bsf	(130/8),(130)&7	;volatile
	line	68
;led.c: 68: PORTA2 = 0;
	bcf	(154/8),(154)&7	;volatile
	line	69
;led.c: 69: }
	goto	i1l4875
	line	70
	
i1l4863:	
;led.c: 70: else if (LED_Low == 7)
		movlw	7
	xorwf	((_LED_Low)),w
	btfss	status,2
	goto	u110_21
	goto	u110_20
u110_21:
	goto	i1l4867
u110_20:
	line	72
	
i1l4865:	
;led.c: 71: {
;led.c: 72: TRISA3 = 1;
	bsf	(131/8),(131)&7	;volatile
	line	73
;led.c: 73: PORTA3 = 0;
	bcf	(155/8),(155)&7	;volatile
	line	74
;led.c: 74: }
	goto	i1l4875
	line	75
	
i1l4867:	
;led.c: 75: else if (LED_Low == 8)
		movlw	8
	xorwf	((_LED_Low)),w
	btfss	status,2
	goto	u111_21
	goto	u111_20
u111_21:
	goto	i1l4871
u111_20:
	line	77
	
i1l4869:	
;led.c: 76: {
;led.c: 77: TRISB3 = 1;
	bsf	(139/8),(139)&7	;volatile
	line	78
;led.c: 78: PORTB3 = 0;
	bcf	(163/8),(163)&7	;volatile
	line	79
;led.c: 79: }
	goto	i1l4875
	line	80
	
i1l4871:	
;led.c: 80: else if (LED_Low == 9)
		movlw	9
	xorwf	((_LED_Low)),w
	btfss	status,2
	goto	u112_21
	goto	u112_20
u112_21:
	goto	i1l1134
u112_20:
	line	82
	
i1l4873:	
;led.c: 81: {
;led.c: 82: TRISB2 = 1;
	bsf	(138/8),(138)&7	;volatile
	line	83
;led.c: 83: PORTB2 = 0;
	bcf	(162/8),(162)&7	;volatile
	goto	i1l4875
	line	86
	
i1l1134:	
	
i1l4875:	
;led.c: 84: }
;led.c: 86: if (LED1_5[LED_Low] & 0x01)
	movf	(_LED_Low),w
	addlw	low(_LED1_5|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	btfss	indf,(0)&7
	goto	u113_21
	goto	u113_20
u113_21:
	goto	i1l4879
u113_20:
	line	88
	
i1l4877:	
;led.c: 87: {
;led.c: 88: TRISC7 = 1;
	bsf	(151/8),(151)&7	;volatile
	line	89
;led.c: 89: PORTC7 = 1;
	bsf	(175/8),(175)&7	;volatile
	line	91
	
i1l4879:	
;led.c: 90: }
;led.c: 91: if (LED1_5[LED_Low] & 0x02)
	movf	(_LED_Low),w
	addlw	low(_LED1_5|((0x0)<<8))&0ffh
	movwf	fsr0
	btfss	indf,(1)&7
	goto	u114_21
	goto	u114_20
u114_21:
	goto	i1l4883
u114_20:
	line	93
	
i1l4881:	
;led.c: 92: {
;led.c: 93: TRISC6 = 1;
	bsf	(150/8),(150)&7	;volatile
	line	94
;led.c: 94: PORTC6 = 1;
	bsf	(174/8),(174)&7	;volatile
	line	96
	
i1l4883:	
;led.c: 95: }
;led.c: 96: if (LED1_5[LED_Low] & 0x04)
	movf	(_LED_Low),w
	addlw	low(_LED1_5|((0x0)<<8))&0ffh
	movwf	fsr0
	btfss	indf,(2)&7
	goto	u115_21
	goto	u115_20
u115_21:
	goto	i1l4887
u115_20:
	line	98
	
i1l4885:	
;led.c: 97: {
;led.c: 98: TRISC5 = 1;
	bsf	(149/8),(149)&7	;volatile
	line	99
;led.c: 99: PORTC5 = 1;
	bsf	(173/8),(173)&7	;volatile
	line	101
	
i1l4887:	
;led.c: 100: }
;led.c: 101: if (LED1_5[LED_Low] & 0x08)
	movf	(_LED_Low),w
	addlw	low(_LED1_5|((0x0)<<8))&0ffh
	movwf	fsr0
	btfss	indf,(3)&7
	goto	u116_21
	goto	u116_20
u116_21:
	goto	i1l4891
u116_20:
	line	103
	
i1l4889:	
;led.c: 102: {
;led.c: 103: TRISC3 = 1;
	bsf	(147/8),(147)&7	;volatile
	line	104
;led.c: 104: PORTC3 = 1;
	bsf	(171/8),(171)&7	;volatile
	line	106
	
i1l4891:	
;led.c: 105: }
;led.c: 106: if (LED1_5[LED_Low] & 0x10)
	movf	(_LED_Low),w
	addlw	low(_LED1_5|((0x0)<<8))&0ffh
	movwf	fsr0
	btfss	indf,(4)&7
	goto	u117_21
	goto	u117_20
u117_21:
	goto	i1l4895
u117_20:
	line	108
	
i1l4893:	
;led.c: 107: {
;led.c: 108: TRISC2 = 1;
	bsf	(146/8),(146)&7	;volatile
	line	109
;led.c: 109: PORTC2 = 1;
	bsf	(170/8),(170)&7	;volatile
	line	111
	
i1l4895:	
;led.c: 110: }
;led.c: 111: if (LED6_10[LED_Low] & 0x01)
	movf	(_LED_Low),w
	addlw	low(_LED6_10|((0x0)<<8))&0ffh
	movwf	fsr0
	btfss	indf,(0)&7
	goto	u118_21
	goto	u118_20
u118_21:
	goto	i1l4899
u118_20:
	line	113
	
i1l4897:	
;led.c: 112: {
;led.c: 113: TRISB4 = 1;
	bsf	(140/8),(140)&7	;volatile
	line	114
;led.c: 114: PORTB4 = 1;
	bsf	(164/8),(164)&7	;volatile
	line	116
	
i1l4899:	
;led.c: 115: }
;led.c: 116: if (LED6_10[LED_Low] & 0x02)
	movf	(_LED_Low),w
	addlw	low(_LED6_10|((0x0)<<8))&0ffh
	movwf	fsr0
	btfss	indf,(1)&7
	goto	u119_21
	goto	u119_20
u119_21:
	goto	i1l4903
u119_20:
	line	118
	
i1l4901:	
;led.c: 117: {
;led.c: 118: TRISA2 = 1;
	bsf	(130/8),(130)&7	;volatile
	line	119
;led.c: 119: PORTA2 = 1;
	bsf	(154/8),(154)&7	;volatile
	line	121
	
i1l4903:	
;led.c: 120: }
;led.c: 121: if (LED6_10[LED_Low] & 0x04)
	movf	(_LED_Low),w
	addlw	low(_LED6_10|((0x0)<<8))&0ffh
	movwf	fsr0
	btfss	indf,(2)&7
	goto	u120_21
	goto	u120_20
u120_21:
	goto	i1l4907
u120_20:
	line	123
	
i1l4905:	
;led.c: 122: {
;led.c: 123: TRISA3 = 1;
	bsf	(131/8),(131)&7	;volatile
	line	124
;led.c: 124: PORTA3 = 1;
	bsf	(155/8),(155)&7	;volatile
	line	126
	
i1l4907:	
;led.c: 125: }
;led.c: 126: if (LED6_10[LED_Low] & 0x08)
	movf	(_LED_Low),w
	addlw	low(_LED6_10|((0x0)<<8))&0ffh
	movwf	fsr0
	btfss	indf,(3)&7
	goto	u121_21
	goto	u121_20
u121_21:
	goto	i1l4911
u121_20:
	line	128
	
i1l4909:	
;led.c: 127: {
;led.c: 128: TRISB3 = 1;
	bsf	(139/8),(139)&7	;volatile
	line	129
;led.c: 129: PORTB3 = 1;
	bsf	(163/8),(163)&7	;volatile
	line	131
	
i1l4911:	
;led.c: 130: }
;led.c: 131: if (LED6_10[LED_Low] & 0x10)
	movf	(_LED_Low),w
	addlw	low(_LED6_10|((0x0)<<8))&0ffh
	movwf	fsr0
	btfss	indf,(4)&7
	goto	u122_21
	goto	u122_20
u122_21:
	goto	i1l4915
u122_20:
	line	133
	
i1l4913:	
;led.c: 132: {
;led.c: 133: TRISB2 = 1;
	bsf	(138/8),(138)&7	;volatile
	line	134
;led.c: 134: PORTB2 = 1;
	bsf	(162/8),(162)&7	;volatile
	line	136
	
i1l4915:	
;led.c: 135: }
;led.c: 136: LED_Low++;
	incf	(_LED_Low),f
	line	137
	
i1l4917:	
;led.c: 137: if (LED_Low >= 10)
	movlw	low(0Ah)
	subwf	(_LED_Low),w
	skipc
	goto	u123_21
	goto	u123_20
u123_21:
	goto	i1l1151
u123_20:
	line	139
	
i1l4919:	
;led.c: 138: {
;led.c: 139: LED_Low = 0;
	clrf	(_LED_Low)
	line	141
	
i1l1151:	
	return
	opt stack 0
GLOBAL	__end_of_LED_Show
	__end_of_LED_Show:
	signat	_LED_Show,89
	global	_LEDSETSWHO

;; *************** function _LEDSETSWHO *****************
;; Defined at:
;;		line 147 in file "led.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;		None
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0, pclath, cstack
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : 300/100
;;		Unchanged: 0/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         0       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         0       0       0       0       0
;;Total ram usage:        0 bytes
;; Hardware stack levels used:    1
;; Hardware stack levels required when called:    1
;; This function calls:
;;		_LEDBufClear
;; This function is called by:
;;		_Timer0_Isr
;; This function uses a non-reentrant model
;;
psect	text18,local,class=CODE,delta=2,merge=1,group=0
	line	147
global __ptext18
__ptext18:	;psect for function _LEDSETSWHO
psect	text18
	file	"led.c"
	line	147
	global	__size_of_LEDSETSWHO
	__size_of_LEDSETSWHO	equ	__end_of_LEDSETSWHO-_LEDSETSWHO
	
_LEDSETSWHO:	
;incstack = 0
	opt	stack 2
; Regs used in _LEDSETSWHO: [wreg-fsr0h+status,2+status,0+pclath+cstack]
	line	149
	
i1l4921:	
;led.c: 149: LEDBufClear();
	fcall	_LEDBufClear
	line	150
;led.c: 150: switch (num1)
	goto	i1l4925
	line	152
;led.c: 151: {
;led.c: 152: case 8:
	
i1l1155:	
	line	153
;led.c: 153: LED1_5[5] |= 0x10;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+05h+(4/8),(4)&7
	line	154
;led.c: 154: case 0:
	
i1l1156:	
	line	155
;led.c: 155: LED1_5[5] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+05h+(1/8),(1)&7
	line	156
;led.c: 156: LED1_5[5] |= 0x04;
	bsf	0+(_LED1_5)^080h+05h+(2/8),(2)&7
	line	157
;led.c: 157: LED1_5[5] |= 0x08;
	bsf	0+(_LED1_5)^080h+05h+(3/8),(3)&7
	line	158
;led.c: 158: case 7:
	
i1l1157:	
	line	159
;led.c: 159: LED1_5[5] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+05h+(0/8),(0)&7
	line	160
;led.c: 160: case 1:
	
i1l1158:	
	line	161
;led.c: 161: LED1_5[0] |= 0x10;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(_LED1_5)^080h+(4/8),(4)&7
	line	162
;led.c: 162: LED1_5[2] |= 0x10;
	bsf	0+(_LED1_5)^080h+02h+(4/8),(4)&7
	line	163
;led.c: 163: break;
	goto	i1l4929
	line	164
;led.c: 164: case 2:
	
i1l1160:	
	line	165
;led.c: 165: LED1_5[5] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+05h+(0/8),(0)&7
	line	166
;led.c: 166: LED1_5[0] |= 0x10;
	bsf	(_LED1_5)^080h+(4/8),(4)&7
	line	167
;led.c: 167: LED1_5[5] |= 0x02;
	bsf	0+(_LED1_5)^080h+05h+(1/8),(1)&7
	line	168
;led.c: 168: LED1_5[5] |= 0x04;
	bsf	0+(_LED1_5)^080h+05h+(2/8),(2)&7
	line	169
;led.c: 169: LED1_5[5] |= 0x10;
	bsf	0+(_LED1_5)^080h+05h+(4/8),(4)&7
	line	170
;led.c: 170: break;
	goto	i1l4929
	line	171
;led.c: 171: case 6:
	
i1l1161:	
	line	172
;led.c: 172: LED1_5[5] |= 0x04;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+05h+(2/8),(2)&7
	line	173
;led.c: 173: case 5:
	
i1l1162:	
	line	174
;led.c: 174: LED1_5[5] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+05h+(0/8),(0)&7
	line	175
;led.c: 175: LED1_5[2] |= 0x10;
	bsf	0+(_LED1_5)^080h+02h+(4/8),(4)&7
	line	176
;led.c: 176: LED1_5[5] |= 0x02;
	bsf	0+(_LED1_5)^080h+05h+(1/8),(1)&7
	line	177
;led.c: 177: LED1_5[5] |= 0x10;
	bsf	0+(_LED1_5)^080h+05h+(4/8),(4)&7
	line	178
;led.c: 178: LED1_5[5] |= 0x08;
	bsf	0+(_LED1_5)^080h+05h+(3/8),(3)&7
	line	179
;led.c: 179: break;
	goto	i1l4929
	line	180
;led.c: 180: case 9:
	
i1l1163:	
	line	181
;led.c: 181: LED1_5[5] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+05h+(0/8),(0)&7
	line	182
;led.c: 182: LED1_5[5] |= 0x02;
	bsf	0+(_LED1_5)^080h+05h+(1/8),(1)&7
	line	183
;led.c: 183: case 4:
	
i1l1164:	
	line	184
;led.c: 184: LED1_5[0] |= 0x10;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(_LED1_5)^080h+(4/8),(4)&7
	line	185
;led.c: 185: LED1_5[2] |= 0x10;
	bsf	0+(_LED1_5)^080h+02h+(4/8),(4)&7
	line	186
;led.c: 186: LED1_5[5] |= 0x08;
	bsf	0+(_LED1_5)^080h+05h+(3/8),(3)&7
	line	187
;led.c: 187: LED1_5[5] |= 0x10;
	bsf	0+(_LED1_5)^080h+05h+(4/8),(4)&7
	line	188
;led.c: 188: break;
	goto	i1l4929
	line	189
;led.c: 189: case 3:
	
i1l1165:	
	line	190
;led.c: 190: LED1_5[5] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+05h+(0/8),(0)&7
	line	191
;led.c: 191: LED1_5[0] |= 0x10;
	bsf	(_LED1_5)^080h+(4/8),(4)&7
	line	192
;led.c: 192: LED1_5[2] |= 0x10;
	bsf	0+(_LED1_5)^080h+02h+(4/8),(4)&7
	line	193
;led.c: 193: LED1_5[5] |= 0x02;
	bsf	0+(_LED1_5)^080h+05h+(1/8),(1)&7
	line	194
;led.c: 194: LED1_5[5] |= 0x10;
	bsf	0+(_LED1_5)^080h+05h+(4/8),(4)&7
	line	195
;led.c: 195: break;
	goto	i1l4929
	line	196
;led.c: 196: case 10:
	
i1l1166:	
	line	197
;led.c: 197: LED1_5[5] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+05h+(1/8),(1)&7
	line	198
;led.c: 198: break;
	goto	i1l4929
	line	199
;led.c: 199: case 11:
	
i1l1167:	
	line	200
;led.c: 200: LED1_5[5] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+05h+(0/8),(0)&7
	line	201
;led.c: 201: break;
	goto	i1l4929
	line	150
	
i1l4925:	
	movf	(_num1),w
	; Switch size 1, requested type "space"
; Number of cases is 12, Range of values is 0 to 11
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           37    19 (average)
; direct_byte           44     8 (fixed)
; jumptable            260     6 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	i1l1156
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1158
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1160
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1165
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1164
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1162
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1161
	xorlw	7^6	; case 7
	skipnz
	goto	i1l1157
	xorlw	8^7	; case 8
	skipnz
	goto	i1l1155
	xorlw	9^8	; case 9
	skipnz
	goto	i1l1163
	xorlw	10^9	; case 10
	skipnz
	goto	i1l1166
	xorlw	11^10	; case 11
	skipnz
	goto	i1l1167
	goto	i1l4929
	opt asmopt_pop

	line	206
;led.c: 205: {
;led.c: 206: case 8:
	
i1l1169:	
	line	207
;led.c: 207: LED1_5[4] |= 0x08;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+04h+(3/8),(3)&7
	line	208
;led.c: 208: case 0:
	
i1l1170:	
	line	209
;led.c: 209: LED1_5[3] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+03h+(1/8),(1)&7
	line	210
;led.c: 210: LED1_5[4] |= 0x02;
	bsf	0+(_LED1_5)^080h+04h+(1/8),(1)&7
	line	211
;led.c: 211: LED1_5[4] |= 0x04;
	bsf	0+(_LED1_5)^080h+04h+(2/8),(2)&7
	line	212
;led.c: 212: case 7:
	
i1l1171:	
	line	213
;led.c: 213: LED1_5[1] |= 0x04;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+01h+(2/8),(2)&7
	line	214
;led.c: 214: case 1:
	
i1l1172:	
	line	215
;led.c: 215: LED1_5[2] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+02h+(1/8),(1)&7
	line	216
;led.c: 216: LED1_5[3] |= 0x04;
	bsf	0+(_LED1_5)^080h+03h+(2/8),(2)&7
	line	217
;led.c: 217: break;
	goto	i1l4933
	line	218
;led.c: 218: case 2:
	
i1l1174:	
	line	219
;led.c: 219: LED1_5[1] |= 0x04;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+01h+(2/8),(2)&7
	line	220
;led.c: 220: LED1_5[2] |= 0x02;
	bsf	0+(_LED1_5)^080h+02h+(1/8),(1)&7
	line	221
;led.c: 221: LED1_5[3] |= 0x02;
	bsf	0+(_LED1_5)^080h+03h+(1/8),(1)&7
	line	222
;led.c: 222: LED1_5[4] |= 0x02;
	bsf	0+(_LED1_5)^080h+04h+(1/8),(1)&7
	line	223
;led.c: 223: LED1_5[4] |= 0x08;
	bsf	0+(_LED1_5)^080h+04h+(3/8),(3)&7
	line	224
;led.c: 224: break;
	goto	i1l4933
	line	225
;led.c: 225: case 6:
	
i1l1175:	
	line	226
;led.c: 226: LED1_5[4] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+04h+(1/8),(1)&7
	line	227
;led.c: 227: case 5:
	
i1l1176:	
	line	228
;led.c: 228: LED1_5[1] |= 0x04;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+01h+(2/8),(2)&7
	line	229
;led.c: 229: LED1_5[3] |= 0x04;
	bsf	0+(_LED1_5)^080h+03h+(2/8),(2)&7
	line	230
;led.c: 230: LED1_5[3] |= 0x02;
	bsf	0+(_LED1_5)^080h+03h+(1/8),(1)&7
	line	231
;led.c: 231: LED1_5[4] |= 0x08;
	bsf	0+(_LED1_5)^080h+04h+(3/8),(3)&7
	line	232
;led.c: 232: LED1_5[4] |= 0x04;
	bsf	0+(_LED1_5)^080h+04h+(2/8),(2)&7
	line	233
;led.c: 233: break;
	goto	i1l4933
	line	234
;led.c: 234: case 9:
	
i1l1177:	
	line	235
;led.c: 235: LED1_5[1] |= 0x04;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+01h+(2/8),(2)&7
	line	236
;led.c: 236: LED1_5[3] |= 0x02;
	bsf	0+(_LED1_5)^080h+03h+(1/8),(1)&7
	line	237
;led.c: 237: case 4:
	
i1l1178:	
	line	238
;led.c: 238: LED1_5[2] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+02h+(1/8),(1)&7
	line	239
;led.c: 239: LED1_5[3] |= 0x04;
	bsf	0+(_LED1_5)^080h+03h+(2/8),(2)&7
	line	240
;led.c: 240: LED1_5[4] |= 0x04;
	bsf	0+(_LED1_5)^080h+04h+(2/8),(2)&7
	line	241
;led.c: 241: LED1_5[4] |= 0x08;
	bsf	0+(_LED1_5)^080h+04h+(3/8),(3)&7
	line	242
;led.c: 242: break;
	goto	i1l4933
	line	243
;led.c: 243: case 3:
	
i1l1179:	
	line	244
;led.c: 244: LED1_5[1] |= 0x04;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+01h+(2/8),(2)&7
	line	245
;led.c: 245: LED1_5[2] |= 0x02;
	bsf	0+(_LED1_5)^080h+02h+(1/8),(1)&7
	line	246
;led.c: 246: LED1_5[3] |= 0x04;
	bsf	0+(_LED1_5)^080h+03h+(2/8),(2)&7
	line	247
;led.c: 247: LED1_5[3] |= 0x02;
	bsf	0+(_LED1_5)^080h+03h+(1/8),(1)&7
	line	248
;led.c: 248: LED1_5[4] |= 0x08;
	bsf	0+(_LED1_5)^080h+04h+(3/8),(3)&7
	line	249
;led.c: 249: break;
	goto	i1l4933
	line	250
;led.c: 250: case 10:
	
i1l1180:	
	line	251
;led.c: 251: LED1_5[2] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+02h+(1/8),(1)&7
	line	252
;led.c: 252: LED1_5[3] |= 0x04;
	bsf	0+(_LED1_5)^080h+03h+(2/8),(2)&7
	line	253
;led.c: 253: LED1_5[3] |= 0x02;
	bsf	0+(_LED1_5)^080h+03h+(1/8),(1)&7
	line	254
;led.c: 254: LED1_5[4] |= 0x02;
	bsf	0+(_LED1_5)^080h+04h+(1/8),(1)&7
	line	255
;led.c: 255: LED1_5[4] |= 0x04;
	bsf	0+(_LED1_5)^080h+04h+(2/8),(2)&7
	line	256
;led.c: 256: break;
	goto	i1l4933
	line	257
;led.c: 257: case 11:
	
i1l1181:	
	line	258
;led.c: 258: LED1_5[1] |= 0x04;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+01h+(2/8),(2)&7
	line	259
;led.c: 259: LED1_5[2] |= 0x02;
	bsf	0+(_LED1_5)^080h+02h+(1/8),(1)&7
	line	260
;led.c: 260: LED1_5[3] |= 0x04;
	bsf	0+(_LED1_5)^080h+03h+(2/8),(2)&7
	line	261
;led.c: 261: LED1_5[4] |= 0x02;
	bsf	0+(_LED1_5)^080h+04h+(1/8),(1)&7
	line	262
;led.c: 262: LED1_5[4] |= 0x04;
	bsf	0+(_LED1_5)^080h+04h+(2/8),(2)&7
	line	263
;led.c: 263: break;
	goto	i1l4933
	line	204
	
i1l4929:	
	bcf	status, 5	;RP0=0, select bank0
	movf	(_num2),w
	; Switch size 1, requested type "space"
; Number of cases is 12, Range of values is 0 to 11
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           37    19 (average)
; direct_byte           44     8 (fixed)
; jumptable            260     6 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	i1l1170
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1172
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1174
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1179
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1178
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1176
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1175
	xorlw	7^6	; case 7
	skipnz
	goto	i1l1171
	xorlw	8^7	; case 8
	skipnz
	goto	i1l1169
	xorlw	9^8	; case 9
	skipnz
	goto	i1l1177
	xorlw	10^9	; case 10
	skipnz
	goto	i1l1180
	xorlw	11^10	; case 11
	skipnz
	goto	i1l1181
	goto	i1l4933
	opt asmopt_pop

	line	268
;led.c: 267: {
;led.c: 268: case 8:
	
i1l1183:	
	line	269
;led.c: 269: LED1_5[4] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+04h+(0/8),(0)&7
	line	270
;led.c: 270: case 0:
	
i1l1184:	
	line	271
;led.c: 271: LED1_5[2] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+02h+(0/8),(0)&7
	line	272
;led.c: 272: LED1_5[0] |= 0x08;
	bsf	(_LED1_5)^080h+(3/8),(3)&7
	line	273
;led.c: 273: LED1_5[3] |= 0x01;
	bsf	0+(_LED1_5)^080h+03h+(0/8),(0)&7
	line	274
;led.c: 274: case 7:
	
i1l1185:	
	line	275
;led.c: 275: LED1_5[0] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(_LED1_5)^080h+(1/8),(1)&7
	line	276
;led.c: 276: case 1:
	
i1l1186:	
	line	277
;led.c: 277: LED1_5[1] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+01h+(0/8),(0)&7
	line	278
;led.c: 278: LED1_5[0] |= 0x04;
	bsf	(_LED1_5)^080h+(2/8),(2)&7
	line	279
;led.c: 279: break;
	goto	i1l4937
	line	280
;led.c: 280: case 2:
	
i1l1188:	
	line	281
;led.c: 281: LED1_5[0] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(_LED1_5)^080h+(1/8),(1)&7
	line	282
;led.c: 282: LED1_5[1] |= 0x01;
	bsf	0+(_LED1_5)^080h+01h+(0/8),(0)&7
	line	283
;led.c: 283: LED1_5[2] |= 0x01;
	bsf	0+(_LED1_5)^080h+02h+(0/8),(0)&7
	line	284
;led.c: 284: LED1_5[0] |= 0x08;
	bsf	(_LED1_5)^080h+(3/8),(3)&7
	line	285
;led.c: 285: LED1_5[4] |= 0x01;
	bsf	0+(_LED1_5)^080h+04h+(0/8),(0)&7
	line	286
;led.c: 286: break;
	goto	i1l4937
	line	287
;led.c: 287: case 6:
	
i1l1189:	
	line	288
;led.c: 288: LED1_5[0] |= 0x08;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(_LED1_5)^080h+(3/8),(3)&7
	line	289
;led.c: 289: case 5:
	
i1l1190:	
	line	290
;led.c: 290: LED1_5[0] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(_LED1_5)^080h+(1/8),(1)&7
	line	291
;led.c: 291: LED1_5[0] |= 0x04;
	bsf	(_LED1_5)^080h+(2/8),(2)&7
	line	292
;led.c: 292: LED1_5[2] |= 0x01;
	bsf	0+(_LED1_5)^080h+02h+(0/8),(0)&7
	line	293
;led.c: 293: LED1_5[4] |= 0x01;
	bsf	0+(_LED1_5)^080h+04h+(0/8),(0)&7
	line	294
;led.c: 294: LED1_5[3] |= 0x01;
	bsf	0+(_LED1_5)^080h+03h+(0/8),(0)&7
	line	295
;led.c: 295: break;
	goto	i1l4937
	line	296
;led.c: 296: case 9:
	
i1l1191:	
	line	297
;led.c: 297: LED1_5[0] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(_LED1_5)^080h+(1/8),(1)&7
	line	298
;led.c: 298: LED1_5[2] |= 0x01;
	bsf	0+(_LED1_5)^080h+02h+(0/8),(0)&7
	line	299
;led.c: 299: case 4:
	
i1l1192:	
	line	300
;led.c: 300: LED1_5[1] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+01h+(0/8),(0)&7
	line	301
;led.c: 301: LED1_5[0] |= 0x04;
	bsf	(_LED1_5)^080h+(2/8),(2)&7
	line	302
;led.c: 302: LED1_5[3] |= 0x01;
	bsf	0+(_LED1_5)^080h+03h+(0/8),(0)&7
	line	303
;led.c: 303: LED1_5[4] |= 0x01;
	bsf	0+(_LED1_5)^080h+04h+(0/8),(0)&7
	line	304
;led.c: 304: break;
	goto	i1l4937
	line	305
;led.c: 305: case 3:
	
i1l1193:	
	line	306
;led.c: 306: LED1_5[0] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(_LED1_5)^080h+(1/8),(1)&7
	line	307
;led.c: 307: LED1_5[1] |= 0x01;
	bsf	0+(_LED1_5)^080h+01h+(0/8),(0)&7
	line	308
;led.c: 308: LED1_5[0] |= 0x04;
	bsf	(_LED1_5)^080h+(2/8),(2)&7
	line	309
;led.c: 309: LED1_5[2] |= 0x01;
	bsf	0+(_LED1_5)^080h+02h+(0/8),(0)&7
	line	310
;led.c: 310: LED1_5[4] |= 0x01;
	bsf	0+(_LED1_5)^080h+04h+(0/8),(0)&7
	line	311
;led.c: 311: break;
	goto	i1l4937
	line	312
;led.c: 312: case 10:
	
i1l1194:	
	line	313
;led.c: 313: LED1_5[2] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+02h+(0/8),(0)&7
	line	314
;led.c: 314: break;
	goto	i1l4937
	line	315
;led.c: 315: case 11:
	
i1l1195:	
	line	316
;led.c: 316: LED1_5[0] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(_LED1_5)^080h+(1/8),(1)&7
	line	317
;led.c: 317: break;
	goto	i1l4937
	line	266
	
i1l4933:	
	bcf	status, 5	;RP0=0, select bank0
	movf	(_num3),w
	; Switch size 1, requested type "space"
; Number of cases is 12, Range of values is 0 to 11
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           37    19 (average)
; direct_byte           44     8 (fixed)
; jumptable            260     6 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	i1l1184
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1186
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1188
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1193
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1192
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1190
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1189
	xorlw	7^6	; case 7
	skipnz
	goto	i1l1185
	xorlw	8^7	; case 8
	skipnz
	goto	i1l1183
	xorlw	9^8	; case 9
	skipnz
	goto	i1l1191
	xorlw	10^9	; case 10
	skipnz
	goto	i1l1194
	xorlw	11^10	; case 11
	skipnz
	goto	i1l1195
	goto	i1l4937
	opt asmopt_pop

	line	323
;led.c: 322: {
;led.c: 323: case 8:
	
i1l1197:	
	line	324
;led.c: 324: LED6_10[3] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED6_10)^080h+03h+(0/8),(0)&7
	line	325
;led.c: 325: case 0:
	
i1l1198:	
	line	326
;led.c: 326: LED6_10[0] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	(_LED6_10)^080h+(0/8),(0)&7
	line	327
;led.c: 327: LED1_5[6] |= 0x10;
	bsf	0+(_LED1_5)^080h+06h+(4/8),(4)&7
	line	328
;led.c: 328: LED6_10[6] |= 0x01;
	bsf	0+(_LED6_10)^080h+06h+(0/8),(0)&7
	line	329
;led.c: 329: case 7:
	
i1l1199:	
	line	330
;led.c: 330: LED1_5[6] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+06h+(0/8),(0)&7
	line	331
;led.c: 331: case 1:
	
i1l1200:	
	line	332
;led.c: 332: LED1_5[6] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+06h+(1/8),(1)&7
	line	333
;led.c: 333: LED1_5[6] |= 0x04;
	bsf	0+(_LED1_5)^080h+06h+(2/8),(2)&7
	line	334
;led.c: 334: break;
	goto	i1l4941
	line	335
;led.c: 335: case 2:
	
i1l1202:	
	line	336
;led.c: 336: LED1_5[6] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+06h+(0/8),(0)&7
	line	337
;led.c: 337: LED1_5[6] |= 0x02;
	bsf	0+(_LED1_5)^080h+06h+(1/8),(1)&7
	line	338
;led.c: 338: LED6_10[0] |= 0x01;
	bsf	(_LED6_10)^080h+(0/8),(0)&7
	line	339
;led.c: 339: LED1_5[6] |= 0x10;
	bsf	0+(_LED1_5)^080h+06h+(4/8),(4)&7
	line	340
;led.c: 340: LED6_10[3] |= 0x01;
	bsf	0+(_LED6_10)^080h+03h+(0/8),(0)&7
	line	341
;led.c: 341: break;
	goto	i1l4941
	line	342
;led.c: 342: case 6:
	
i1l1203:	
	line	343
;led.c: 343: LED1_5[6] |= 0x10;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+06h+(4/8),(4)&7
	line	344
;led.c: 344: case 5:
	
i1l1204:	
	line	345
;led.c: 345: LED1_5[6] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+06h+(0/8),(0)&7
	line	346
;led.c: 346: LED1_5[6] |= 0x04;
	bsf	0+(_LED1_5)^080h+06h+(2/8),(2)&7
	line	347
;led.c: 347: LED6_10[0] |= 0x01;
	bsf	(_LED6_10)^080h+(0/8),(0)&7
	line	348
;led.c: 348: LED6_10[3] |= 0x01;
	bsf	0+(_LED6_10)^080h+03h+(0/8),(0)&7
	line	349
;led.c: 349: LED6_10[6] |= 0x01;
	bsf	0+(_LED6_10)^080h+06h+(0/8),(0)&7
	line	350
;led.c: 350: break;
	goto	i1l4941
	line	351
;led.c: 351: case 9:
	
i1l1205:	
	line	352
;led.c: 352: LED1_5[6] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+06h+(0/8),(0)&7
	line	353
;led.c: 353: LED6_10[0] |= 0x01;
	bsf	(_LED6_10)^080h+(0/8),(0)&7
	line	354
;led.c: 354: case 4:
	
i1l1206:	
	line	355
;led.c: 355: LED1_5[6] |= 0x02;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+06h+(1/8),(1)&7
	line	356
;led.c: 356: LED1_5[6] |= 0x04;
	bsf	0+(_LED1_5)^080h+06h+(2/8),(2)&7
	line	357
;led.c: 357: LED6_10[6] |= 0x01;
	bsf	0+(_LED6_10)^080h+06h+(0/8),(0)&7
	line	358
;led.c: 358: LED6_10[3] |= 0x01;
	bsf	0+(_LED6_10)^080h+03h+(0/8),(0)&7
	line	359
;led.c: 359: break;
	goto	i1l4941
	line	360
;led.c: 360: case 3:
	
i1l1207:	
	line	361
;led.c: 361: LED1_5[6] |= 0x01;
	bsf	status, 5	;RP0=1, select bank1
	bsf	0+(_LED1_5)^080h+06h+(0/8),(0)&7
	line	362
;led.c: 362: LED1_5[6] |= 0x02;
	bsf	0+(_LED1_5)^080h+06h+(1/8),(1)&7
	line	363
;led.c: 363: LED1_5[6] |= 0x04;
	bsf	0+(_LED1_5)^080h+06h+(2/8),(2)&7
	line	364
;led.c: 364: LED6_10[0] |= 0x01;
	bsf	(_LED6_10)^080h+(0/8),(0)&7
	line	365
;led.c: 365: LED6_10[3] |= 0x01;
	bsf	0+(_LED6_10)^080h+03h+(0/8),(0)&7
	line	366
;led.c: 366: break;
	goto	i1l4941
	line	321
	
i1l4937:	
	bcf	status, 5	;RP0=0, select bank0
	movf	(_num4),w
	; Switch size 1, requested type "space"
; Number of cases is 10, Range of values is 0 to 9
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           31    16 (average)
; direct_byte           38     8 (fixed)
; jumptable            260     6 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	i1l1198
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1200
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1202
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1207
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1206
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1204
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1203
	xorlw	7^6	; case 7
	skipnz
	goto	i1l1199
	xorlw	8^7	; case 8
	skipnz
	goto	i1l1197
	xorlw	9^8	; case 9
	skipnz
	goto	i1l1205
	goto	i1l4941
	opt asmopt_pop

	line	371
;led.c: 370: {
;led.c: 371: case 8:
	
i1l1209:	
	line	372
;led.c: 372: LED6_10[6] |= 0x04;
	bsf	0+(_LED6_10)^080h+06h+(2/8),(2)&7
	line	373
;led.c: 373: case 0:
	
i1l1210:	
	line	374
;led.c: 374: LED6_10[3] |= 0x04;
	bsf	0+(_LED6_10)^080h+03h+(2/8),(2)&7
	line	375
;led.c: 375: LED6_10[4] |= 0x04;
	bsf	0+(_LED6_10)^080h+04h+(2/8),(2)&7
	line	376
;led.c: 376: LED6_10[5] |= 0x04;
	bsf	0+(_LED6_10)^080h+05h+(2/8),(2)&7
	line	377
;led.c: 377: case 7:
	
i1l1211:	
	line	378
;led.c: 378: LED6_10[0] |= 0x04;
	bsf	(_LED6_10)^080h+(2/8),(2)&7
	line	379
;led.c: 379: case 1:
	
i1l1212:	
	line	380
;led.c: 380: LED6_10[1] |= 0x04;
	bsf	0+(_LED6_10)^080h+01h+(2/8),(2)&7
	line	381
;led.c: 381: LED6_10[2] |= 0x04;
	bsf	0+(_LED6_10)^080h+02h+(2/8),(2)&7
	line	382
;led.c: 382: break;
	goto	i1l4945
	line	383
;led.c: 383: case 2:
	
i1l1214:	
	line	384
;led.c: 384: LED6_10[0] |= 0x04;
	bsf	(_LED6_10)^080h+(2/8),(2)&7
	line	385
;led.c: 385: LED6_10[1] |= 0x04;
	bsf	0+(_LED6_10)^080h+01h+(2/8),(2)&7
	line	386
;led.c: 386: LED6_10[3] |= 0x04;
	bsf	0+(_LED6_10)^080h+03h+(2/8),(2)&7
	line	387
;led.c: 387: LED6_10[4] |= 0x04;
	bsf	0+(_LED6_10)^080h+04h+(2/8),(2)&7
	line	388
;led.c: 388: LED6_10[6] |= 0x04;
	bsf	0+(_LED6_10)^080h+06h+(2/8),(2)&7
	line	389
;led.c: 389: break;
	goto	i1l4945
	line	390
;led.c: 390: case 6:
	
i1l1215:	
	line	391
;led.c: 391: LED6_10[4] |= 0x04;
	bsf	0+(_LED6_10)^080h+04h+(2/8),(2)&7
	line	392
;led.c: 392: case 5:
	
i1l1216:	
	line	393
;led.c: 393: LED6_10[0] |= 0x04;
	bsf	(_LED6_10)^080h+(2/8),(2)&7
	line	394
;led.c: 394: LED6_10[2] |= 0x04;
	bsf	0+(_LED6_10)^080h+02h+(2/8),(2)&7
	line	395
;led.c: 395: LED6_10[3] |= 0x04;
	bsf	0+(_LED6_10)^080h+03h+(2/8),(2)&7
	line	396
;led.c: 396: LED6_10[6] |= 0x04;
	bsf	0+(_LED6_10)^080h+06h+(2/8),(2)&7
	line	397
;led.c: 397: LED6_10[5] |= 0x04;
	bsf	0+(_LED6_10)^080h+05h+(2/8),(2)&7
	line	398
;led.c: 398: break;
	goto	i1l4945
	line	399
;led.c: 399: case 9:
	
i1l1217:	
	line	400
;led.c: 400: LED6_10[0] |= 0x04;
	bsf	(_LED6_10)^080h+(2/8),(2)&7
	line	401
;led.c: 401: LED6_10[3] |= 0x04;
	bsf	0+(_LED6_10)^080h+03h+(2/8),(2)&7
	line	402
;led.c: 402: case 4:
	
i1l1218:	
	line	403
;led.c: 403: LED6_10[1] |= 0x04;
	bsf	0+(_LED6_10)^080h+01h+(2/8),(2)&7
	line	404
;led.c: 404: LED6_10[2] |= 0x04;
	bsf	0+(_LED6_10)^080h+02h+(2/8),(2)&7
	line	405
;led.c: 405: LED6_10[5] |= 0x04;
	bsf	0+(_LED6_10)^080h+05h+(2/8),(2)&7
	line	406
;led.c: 406: LED6_10[6] |= 0x04;
	bsf	0+(_LED6_10)^080h+06h+(2/8),(2)&7
	line	407
;led.c: 407: break;
	goto	i1l4945
	line	408
;led.c: 408: case 3:
	
i1l1219:	
	line	409
;led.c: 409: LED6_10[0] |= 0x04;
	bsf	(_LED6_10)^080h+(2/8),(2)&7
	line	410
;led.c: 410: LED6_10[1] |= 0x04;
	bsf	0+(_LED6_10)^080h+01h+(2/8),(2)&7
	line	411
;led.c: 411: LED6_10[2] |= 0x04;
	bsf	0+(_LED6_10)^080h+02h+(2/8),(2)&7
	line	412
;led.c: 412: LED6_10[3] |= 0x04;
	bsf	0+(_LED6_10)^080h+03h+(2/8),(2)&7
	line	413
;led.c: 413: LED6_10[6] |= 0x04;
	bsf	0+(_LED6_10)^080h+06h+(2/8),(2)&7
	line	414
;led.c: 414: break;
	goto	i1l4945
	line	369
	
i1l4941:	
	bsf	status, 5	;RP0=1, select bank1
	movf	(_num5)^080h,w
	; Switch size 1, requested type "space"
; Number of cases is 10, Range of values is 0 to 9
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           31    16 (average)
; direct_byte           38     8 (fixed)
; jumptable            260     6 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	i1l1210
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1212
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1214
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1219
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1218
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1216
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1215
	xorlw	7^6	; case 7
	skipnz
	goto	i1l1211
	xorlw	8^7	; case 8
	skipnz
	goto	i1l1209
	xorlw	9^8	; case 9
	skipnz
	goto	i1l1217
	goto	i1l4945
	opt asmopt_pop

	line	419
;led.c: 418: {
;led.c: 419: case 8:
	
i1l1221:	
	line	420
;led.c: 420: LED6_10[7] |= 0x02;
	bsf	0+(_LED6_10)^080h+07h+(1/8),(1)&7
	line	421
;led.c: 421: case 0:
	
i1l1222:	
	line	422
;led.c: 422: LED1_5[7] |= 0x08;
	bsf	0+(_LED1_5)^080h+07h+(3/8),(3)&7
	line	423
;led.c: 423: LED1_5[7] |= 0x10;
	bsf	0+(_LED1_5)^080h+07h+(4/8),(4)&7
	line	424
;led.c: 424: LED6_10[7] |= 0x01;
	bsf	0+(_LED6_10)^080h+07h+(0/8),(0)&7
	line	425
;led.c: 425: case 7:
	
i1l1223:	
	line	426
;led.c: 426: LED1_5[7] |= 0x01;
	bsf	0+(_LED1_5)^080h+07h+(0/8),(0)&7
	line	427
;led.c: 427: case 1:
	
i1l1224:	
	line	428
;led.c: 428: LED1_5[7] |= 0x02;
	bsf	0+(_LED1_5)^080h+07h+(1/8),(1)&7
	line	429
;led.c: 429: LED1_5[7] |= 0x04;
	bsf	0+(_LED1_5)^080h+07h+(2/8),(2)&7
	line	430
;led.c: 430: break;
	goto	i1l4949
	line	431
;led.c: 431: case 2:
	
i1l1226:	
	line	432
;led.c: 432: LED1_5[7] |= 0x01;
	bsf	0+(_LED1_5)^080h+07h+(0/8),(0)&7
	line	433
;led.c: 433: LED1_5[7] |= 0x02;
	bsf	0+(_LED1_5)^080h+07h+(1/8),(1)&7
	line	434
;led.c: 434: LED1_5[7] |= 0x08;
	bsf	0+(_LED1_5)^080h+07h+(3/8),(3)&7
	line	435
;led.c: 435: LED1_5[7] |= 0x10;
	bsf	0+(_LED1_5)^080h+07h+(4/8),(4)&7
	line	436
;led.c: 436: LED6_10[7] |= 0x02;
	bsf	0+(_LED6_10)^080h+07h+(1/8),(1)&7
	line	437
;led.c: 437: break;
	goto	i1l4949
	line	438
;led.c: 438: case 6:
	
i1l1227:	
	line	439
;led.c: 439: LED1_5[7] |= 0x10;
	bsf	0+(_LED1_5)^080h+07h+(4/8),(4)&7
	line	440
;led.c: 440: case 5:
	
i1l1228:	
	line	441
;led.c: 441: LED1_5[7] |= 0x01;
	bsf	0+(_LED1_5)^080h+07h+(0/8),(0)&7
	line	442
;led.c: 442: LED1_5[7] |= 0x04;
	bsf	0+(_LED1_5)^080h+07h+(2/8),(2)&7
	line	443
;led.c: 443: LED1_5[7] |= 0x08;
	bsf	0+(_LED1_5)^080h+07h+(3/8),(3)&7
	line	444
;led.c: 444: LED6_10[7] |= 0x02;
	bsf	0+(_LED6_10)^080h+07h+(1/8),(1)&7
	line	445
;led.c: 445: LED6_10[7] |= 0x01;
	bsf	0+(_LED6_10)^080h+07h+(0/8),(0)&7
	line	446
;led.c: 446: break;
	goto	i1l4949
	line	447
;led.c: 447: case 9:
	
i1l1229:	
	line	448
;led.c: 448: LED1_5[7] |= 0x01;
	bsf	0+(_LED1_5)^080h+07h+(0/8),(0)&7
	line	449
;led.c: 449: LED1_5[7] |= 0x08;
	bsf	0+(_LED1_5)^080h+07h+(3/8),(3)&7
	line	450
;led.c: 450: case 4:
	
i1l1230:	
	line	451
;led.c: 451: LED1_5[7] |= 0x02;
	bsf	0+(_LED1_5)^080h+07h+(1/8),(1)&7
	line	452
;led.c: 452: LED1_5[7] |= 0x04;
	bsf	0+(_LED1_5)^080h+07h+(2/8),(2)&7
	line	453
;led.c: 453: LED6_10[7] |= 0x01;
	bsf	0+(_LED6_10)^080h+07h+(0/8),(0)&7
	line	454
;led.c: 454: LED6_10[7] |= 0x02;
	bsf	0+(_LED6_10)^080h+07h+(1/8),(1)&7
	line	455
;led.c: 455: break;
	goto	i1l4949
	line	456
;led.c: 456: case 3:
	
i1l1231:	
	line	457
;led.c: 457: LED1_5[7] |= 0x01;
	bsf	0+(_LED1_5)^080h+07h+(0/8),(0)&7
	line	458
;led.c: 458: LED1_5[7] |= 0x02;
	bsf	0+(_LED1_5)^080h+07h+(1/8),(1)&7
	line	459
;led.c: 459: LED1_5[7] |= 0x04;
	bsf	0+(_LED1_5)^080h+07h+(2/8),(2)&7
	line	460
;led.c: 460: LED1_5[7] |= 0x08;
	bsf	0+(_LED1_5)^080h+07h+(3/8),(3)&7
	line	461
;led.c: 461: LED6_10[7] |= 0x02;
	bsf	0+(_LED6_10)^080h+07h+(1/8),(1)&7
	line	462
;led.c: 462: break;
	goto	i1l4949
	line	417
	
i1l4945:	
	movf	(_num6)^080h,w
	; Switch size 1, requested type "space"
; Number of cases is 10, Range of values is 0 to 9
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           31    16 (average)
; direct_byte           38     8 (fixed)
; jumptable            260     6 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	i1l1222
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1224
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1226
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1231
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1230
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1228
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1227
	xorlw	7^6	; case 7
	skipnz
	goto	i1l1223
	xorlw	8^7	; case 8
	skipnz
	goto	i1l1221
	xorlw	9^8	; case 9
	skipnz
	goto	i1l1229
	goto	i1l4949
	opt asmopt_pop

	line	467
;led.c: 466: {
;led.c: 467: case 8:
	
i1l1233:	
	line	468
;led.c: 468: LED6_10[6] |= 0x08;
	bsf	0+(_LED6_10)^080h+06h+(3/8),(3)&7
	line	469
;led.c: 469: case 0:
	
i1l1234:	
	line	470
;led.c: 470: LED6_10[3] |= 0x08;
	bsf	0+(_LED6_10)^080h+03h+(3/8),(3)&7
	line	471
;led.c: 471: LED6_10[4] |= 0x08;
	bsf	0+(_LED6_10)^080h+04h+(3/8),(3)&7
	line	472
;led.c: 472: LED6_10[5] |= 0x08;
	bsf	0+(_LED6_10)^080h+05h+(3/8),(3)&7
	line	473
;led.c: 473: case 7:
	
i1l1235:	
	line	474
;led.c: 474: LED6_10[0] |= 0x08;
	bsf	(_LED6_10)^080h+(3/8),(3)&7
	line	475
;led.c: 475: case 1:
	
i1l1236:	
	line	476
;led.c: 476: LED6_10[1] |= 0x08;
	bsf	0+(_LED6_10)^080h+01h+(3/8),(3)&7
	line	477
;led.c: 477: LED6_10[2] |= 0x08;
	bsf	0+(_LED6_10)^080h+02h+(3/8),(3)&7
	line	478
;led.c: 478: break;
	goto	i1l4953
	line	479
;led.c: 479: case 2:
	
i1l1238:	
	line	480
;led.c: 480: LED6_10[0] |= 0x08;
	bsf	(_LED6_10)^080h+(3/8),(3)&7
	line	481
;led.c: 481: LED6_10[1] |= 0x08;
	bsf	0+(_LED6_10)^080h+01h+(3/8),(3)&7
	line	482
;led.c: 482: LED6_10[3] |= 0x08;
	bsf	0+(_LED6_10)^080h+03h+(3/8),(3)&7
	line	483
;led.c: 483: LED6_10[4] |= 0x08;
	bsf	0+(_LED6_10)^080h+04h+(3/8),(3)&7
	line	484
;led.c: 484: LED6_10[6] |= 0x08;
	bsf	0+(_LED6_10)^080h+06h+(3/8),(3)&7
	line	485
;led.c: 485: break;
	goto	i1l4953
	line	486
;led.c: 486: case 6:
	
i1l1239:	
	line	487
;led.c: 487: LED6_10[4] |= 0x08;
	bsf	0+(_LED6_10)^080h+04h+(3/8),(3)&7
	line	488
;led.c: 488: case 5:
	
i1l1240:	
	line	489
;led.c: 489: LED6_10[0] |= 0x08;
	bsf	(_LED6_10)^080h+(3/8),(3)&7
	line	490
;led.c: 490: LED6_10[2] |= 0x08;
	bsf	0+(_LED6_10)^080h+02h+(3/8),(3)&7
	line	491
;led.c: 491: LED6_10[3] |= 0x08;
	bsf	0+(_LED6_10)^080h+03h+(3/8),(3)&7
	line	492
;led.c: 492: LED6_10[6] |= 0x08;
	bsf	0+(_LED6_10)^080h+06h+(3/8),(3)&7
	line	493
;led.c: 493: LED6_10[5] |= 0x08;
	bsf	0+(_LED6_10)^080h+05h+(3/8),(3)&7
	line	494
;led.c: 494: break;
	goto	i1l4953
	line	495
;led.c: 495: case 9:
	
i1l1241:	
	line	496
;led.c: 496: LED6_10[0] |= 0x08;
	bsf	(_LED6_10)^080h+(3/8),(3)&7
	line	497
;led.c: 497: LED6_10[3] |= 0x08;
	bsf	0+(_LED6_10)^080h+03h+(3/8),(3)&7
	line	498
;led.c: 498: case 4:
	
i1l1242:	
	line	499
;led.c: 499: LED6_10[1] |= 0x08;
	bsf	0+(_LED6_10)^080h+01h+(3/8),(3)&7
	line	500
;led.c: 500: LED6_10[2] |= 0x08;
	bsf	0+(_LED6_10)^080h+02h+(3/8),(3)&7
	line	501
;led.c: 501: LED6_10[5] |= 0x08;
	bsf	0+(_LED6_10)^080h+05h+(3/8),(3)&7
	line	502
;led.c: 502: LED6_10[6] |= 0x08;
	bsf	0+(_LED6_10)^080h+06h+(3/8),(3)&7
	line	503
;led.c: 503: break;
	goto	i1l4953
	line	504
;led.c: 504: case 3:
	
i1l1243:	
	line	505
;led.c: 505: LED6_10[0] |= 0x08;
	bsf	(_LED6_10)^080h+(3/8),(3)&7
	line	506
;led.c: 506: LED6_10[1] |= 0x08;
	bsf	0+(_LED6_10)^080h+01h+(3/8),(3)&7
	line	507
;led.c: 507: LED6_10[2] |= 0x08;
	bsf	0+(_LED6_10)^080h+02h+(3/8),(3)&7
	line	508
;led.c: 508: LED6_10[3] |= 0x08;
	bsf	0+(_LED6_10)^080h+03h+(3/8),(3)&7
	line	509
;led.c: 509: LED6_10[6] |= 0x08;
	bsf	0+(_LED6_10)^080h+06h+(3/8),(3)&7
	line	510
;led.c: 510: break;
	goto	i1l4953
	line	465
	
i1l4949:	
	movf	(_num7)^080h,w
	; Switch size 1, requested type "space"
; Number of cases is 10, Range of values is 0 to 9
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           31    16 (average)
; direct_byte           38     8 (fixed)
; jumptable            260     6 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	i1l1234
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1236
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1238
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1243
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1242
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1240
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1239
	xorlw	7^6	; case 7
	skipnz
	goto	i1l1235
	xorlw	8^7	; case 8
	skipnz
	goto	i1l1233
	xorlw	9^8	; case 9
	skipnz
	goto	i1l1241
	goto	i1l4953
	opt asmopt_pop

	line	515
;led.c: 514: {
;led.c: 515: case 8:
	
i1l1245:	
	line	516
;led.c: 516: LED6_10[8] |= 0x02;
	bsf	0+(_LED6_10)^080h+08h+(1/8),(1)&7
	line	517
;led.c: 517: case 0:
	
i1l1246:	
	line	518
;led.c: 518: LED1_5[8] |= 0x08;
	bsf	0+(_LED1_5)^080h+08h+(3/8),(3)&7
	line	519
;led.c: 519: LED1_5[8] |= 0x10;
	bsf	0+(_LED1_5)^080h+08h+(4/8),(4)&7
	line	520
;led.c: 520: LED6_10[8] |= 0x01;
	bsf	0+(_LED6_10)^080h+08h+(0/8),(0)&7
	line	521
;led.c: 521: case 7:
	
i1l1247:	
	line	522
;led.c: 522: LED1_5[8] |= 0x01;
	bsf	0+(_LED1_5)^080h+08h+(0/8),(0)&7
	line	523
;led.c: 523: case 1:
	
i1l1248:	
	line	524
;led.c: 524: LED1_5[8] |= 0x02;
	bsf	0+(_LED1_5)^080h+08h+(1/8),(1)&7
	line	525
;led.c: 525: LED1_5[8] |= 0x04;
	bsf	0+(_LED1_5)^080h+08h+(2/8),(2)&7
	line	526
;led.c: 526: break;
	goto	i1l4957
	line	527
;led.c: 527: case 2:
	
i1l1250:	
	line	528
;led.c: 528: LED1_5[8] |= 0x01;
	bsf	0+(_LED1_5)^080h+08h+(0/8),(0)&7
	line	529
;led.c: 529: LED1_5[8] |= 0x02;
	bsf	0+(_LED1_5)^080h+08h+(1/8),(1)&7
	line	530
;led.c: 530: LED1_5[8] |= 0x08;
	bsf	0+(_LED1_5)^080h+08h+(3/8),(3)&7
	line	531
;led.c: 531: LED1_5[8] |= 0x10;
	bsf	0+(_LED1_5)^080h+08h+(4/8),(4)&7
	line	532
;led.c: 532: LED6_10[8] |= 0x02;
	bsf	0+(_LED6_10)^080h+08h+(1/8),(1)&7
	line	533
;led.c: 533: break;
	goto	i1l4957
	line	534
;led.c: 534: case 6:
	
i1l1251:	
	line	535
;led.c: 535: LED1_5[8] |= 0x10;
	bsf	0+(_LED1_5)^080h+08h+(4/8),(4)&7
	line	536
;led.c: 536: case 5:
	
i1l1252:	
	line	537
;led.c: 537: LED1_5[8] |= 0x01;
	bsf	0+(_LED1_5)^080h+08h+(0/8),(0)&7
	line	538
;led.c: 538: LED1_5[8] |= 0x04;
	bsf	0+(_LED1_5)^080h+08h+(2/8),(2)&7
	line	539
;led.c: 539: LED1_5[8] |= 0x08;
	bsf	0+(_LED1_5)^080h+08h+(3/8),(3)&7
	line	540
;led.c: 540: LED6_10[8] |= 0x02;
	bsf	0+(_LED6_10)^080h+08h+(1/8),(1)&7
	line	541
;led.c: 541: LED6_10[8] |= 0x01;
	bsf	0+(_LED6_10)^080h+08h+(0/8),(0)&7
	line	542
;led.c: 542: break;
	goto	i1l4957
	line	543
;led.c: 543: case 9:
	
i1l1253:	
	line	544
;led.c: 544: LED1_5[8] |= 0x01;
	bsf	0+(_LED1_5)^080h+08h+(0/8),(0)&7
	line	545
;led.c: 545: LED1_5[8] |= 0x08;
	bsf	0+(_LED1_5)^080h+08h+(3/8),(3)&7
	line	546
;led.c: 546: case 4:
	
i1l1254:	
	line	547
;led.c: 547: LED1_5[8] |= 0x02;
	bsf	0+(_LED1_5)^080h+08h+(1/8),(1)&7
	line	548
;led.c: 548: LED1_5[8] |= 0x04;
	bsf	0+(_LED1_5)^080h+08h+(2/8),(2)&7
	line	549
;led.c: 549: LED6_10[8] |= 0x01;
	bsf	0+(_LED6_10)^080h+08h+(0/8),(0)&7
	line	550
;led.c: 550: LED6_10[8] |= 0x02;
	bsf	0+(_LED6_10)^080h+08h+(1/8),(1)&7
	line	551
;led.c: 551: break;
	goto	i1l4957
	line	552
;led.c: 552: case 3:
	
i1l1255:	
	line	553
;led.c: 553: LED1_5[8] |= 0x01;
	bsf	0+(_LED1_5)^080h+08h+(0/8),(0)&7
	line	554
;led.c: 554: LED1_5[8] |= 0x02;
	bsf	0+(_LED1_5)^080h+08h+(1/8),(1)&7
	line	555
;led.c: 555: LED1_5[8] |= 0x04;
	bsf	0+(_LED1_5)^080h+08h+(2/8),(2)&7
	line	556
;led.c: 556: LED1_5[8] |= 0x08;
	bsf	0+(_LED1_5)^080h+08h+(3/8),(3)&7
	line	557
;led.c: 557: LED6_10[8] |= 0x02;
	bsf	0+(_LED6_10)^080h+08h+(1/8),(1)&7
	line	558
;led.c: 558: break;
	goto	i1l4957
	line	513
	
i1l4953:	
	movf	(_num8)^080h,w
	; Switch size 1, requested type "space"
; Number of cases is 10, Range of values is 0 to 9
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           31    16 (average)
; direct_byte           38     8 (fixed)
; jumptable            260     6 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	i1l1246
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1248
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1250
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1255
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1254
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1252
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1251
	xorlw	7^6	; case 7
	skipnz
	goto	i1l1247
	xorlw	8^7	; case 8
	skipnz
	goto	i1l1245
	xorlw	9^8	; case 9
	skipnz
	goto	i1l1253
	goto	i1l4957
	opt asmopt_pop

	line	563
;led.c: 562: {
;led.c: 563: case 8:
	
i1l1257:	
	line	564
;led.c: 564: LED1_5[6] |= 0x08;
	bsf	0+(_LED1_5)^080h+06h+(3/8),(3)&7
	line	565
;led.c: 565: case 0:
	
i1l1258:	
	line	566
;led.c: 566: LED6_10[3] |= 0x02;
	bsf	0+(_LED6_10)^080h+03h+(1/8),(1)&7
	line	567
;led.c: 567: LED6_10[4] |= 0x02;
	bsf	0+(_LED6_10)^080h+04h+(1/8),(1)&7
	line	568
;led.c: 568: LED6_10[5] |= 0x02;
	bsf	0+(_LED6_10)^080h+05h+(1/8),(1)&7
	line	569
;led.c: 569: case 7:
	
i1l1259:	
	line	570
;led.c: 570: LED6_10[4] |= 0x01;
	bsf	0+(_LED6_10)^080h+04h+(0/8),(0)&7
	line	571
;led.c: 571: case 1:
	
i1l1260:	
	line	572
;led.c: 572: LED6_10[1] |= 0x02;
	bsf	0+(_LED6_10)^080h+01h+(1/8),(1)&7
	line	573
;led.c: 573: LED6_10[2] |= 0x02;
	bsf	0+(_LED6_10)^080h+02h+(1/8),(1)&7
	line	574
;led.c: 574: break;
	goto	i1l4961
	line	575
;led.c: 575: case 2:
	
i1l1262:	
	line	576
;led.c: 576: LED6_10[4] |= 0x01;
	bsf	0+(_LED6_10)^080h+04h+(0/8),(0)&7
	line	577
;led.c: 577: LED6_10[1] |= 0x02;
	bsf	0+(_LED6_10)^080h+01h+(1/8),(1)&7
	line	578
;led.c: 578: LED6_10[3] |= 0x02;
	bsf	0+(_LED6_10)^080h+03h+(1/8),(1)&7
	line	579
;led.c: 579: LED6_10[4] |= 0x02;
	bsf	0+(_LED6_10)^080h+04h+(1/8),(1)&7
	line	580
;led.c: 580: LED1_5[6] |= 0x08;
	bsf	0+(_LED1_5)^080h+06h+(3/8),(3)&7
	line	581
;led.c: 581: break;
	goto	i1l4961
	line	582
;led.c: 582: case 6:
	
i1l1263:	
	line	583
;led.c: 583: LED6_10[4] |= 0x02;
	bsf	0+(_LED6_10)^080h+04h+(1/8),(1)&7
	line	584
;led.c: 584: case 5:
	
i1l1264:	
	line	585
;led.c: 585: LED6_10[4] |= 0x01;
	bsf	0+(_LED6_10)^080h+04h+(0/8),(0)&7
	line	586
;led.c: 586: LED6_10[2] |= 0x02;
	bsf	0+(_LED6_10)^080h+02h+(1/8),(1)&7
	line	587
;led.c: 587: LED6_10[3] |= 0x02;
	bsf	0+(_LED6_10)^080h+03h+(1/8),(1)&7
	line	588
;led.c: 588: LED1_5[6] |= 0x08;
	bsf	0+(_LED1_5)^080h+06h+(3/8),(3)&7
	line	589
;led.c: 589: LED6_10[5] |= 0x02;
	bsf	0+(_LED6_10)^080h+05h+(1/8),(1)&7
	line	590
;led.c: 590: break;
	goto	i1l4961
	line	591
;led.c: 591: case 9:
	
i1l1265:	
	line	592
;led.c: 592: LED6_10[4] |= 0x01;
	bsf	0+(_LED6_10)^080h+04h+(0/8),(0)&7
	line	593
;led.c: 593: LED6_10[3] |= 0x02;
	bsf	0+(_LED6_10)^080h+03h+(1/8),(1)&7
	line	594
;led.c: 594: case 4:
	
i1l1266:	
	line	595
;led.c: 595: LED6_10[1] |= 0x02;
	bsf	0+(_LED6_10)^080h+01h+(1/8),(1)&7
	line	596
;led.c: 596: LED6_10[2] |= 0x02;
	bsf	0+(_LED6_10)^080h+02h+(1/8),(1)&7
	line	597
;led.c: 597: LED6_10[5] |= 0x02;
	bsf	0+(_LED6_10)^080h+05h+(1/8),(1)&7
	line	598
;led.c: 598: LED1_5[6] |= 0x08;
	bsf	0+(_LED1_5)^080h+06h+(3/8),(3)&7
	line	599
;led.c: 599: break;
	goto	i1l4961
	line	600
;led.c: 600: case 3:
	
i1l1267:	
	line	601
;led.c: 601: LED6_10[4] |= 0x01;
	bsf	0+(_LED6_10)^080h+04h+(0/8),(0)&7
	line	602
;led.c: 602: LED6_10[1] |= 0x02;
	bsf	0+(_LED6_10)^080h+01h+(1/8),(1)&7
	line	603
;led.c: 603: LED6_10[2] |= 0x02;
	bsf	0+(_LED6_10)^080h+02h+(1/8),(1)&7
	line	604
;led.c: 604: LED6_10[3] |= 0x02;
	bsf	0+(_LED6_10)^080h+03h+(1/8),(1)&7
	line	605
;led.c: 605: LED1_5[6] |= 0x08;
	bsf	0+(_LED1_5)^080h+06h+(3/8),(3)&7
	line	606
;led.c: 606: break;
	goto	i1l4961
	line	561
	
i1l4957:	
	movf	(_num9)^080h,w
	; Switch size 1, requested type "space"
; Number of cases is 10, Range of values is 0 to 9
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           31    16 (average)
; direct_byte           38     8 (fixed)
; jumptable            260     6 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	i1l1258
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1260
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1262
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1267
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1266
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1264
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1263
	xorlw	7^6	; case 7
	skipnz
	goto	i1l1259
	xorlw	8^7	; case 8
	skipnz
	goto	i1l1257
	xorlw	9^8	; case 9
	skipnz
	goto	i1l1265
	goto	i1l4961
	opt asmopt_pop

	line	611
;led.c: 610: {
;led.c: 611: case 8:
	
i1l1269:	
	line	612
;led.c: 612: LED6_10[6] |= 0x10;
	bsf	0+(_LED6_10)^080h+06h+(4/8),(4)&7
	line	613
;led.c: 613: case 0:
	
i1l1270:	
	line	614
;led.c: 614: LED6_10[3] |= 0x10;
	bsf	0+(_LED6_10)^080h+03h+(4/8),(4)&7
	line	615
;led.c: 615: LED6_10[4] |= 0x10;
	bsf	0+(_LED6_10)^080h+04h+(4/8),(4)&7
	line	616
;led.c: 616: LED6_10[5] |= 0x10;
	bsf	0+(_LED6_10)^080h+05h+(4/8),(4)&7
	line	617
;led.c: 617: case 7:
	
i1l1271:	
	line	618
;led.c: 618: LED6_10[0] |= 0x10;
	bsf	(_LED6_10)^080h+(4/8),(4)&7
	line	619
;led.c: 619: case 1:
	
i1l1272:	
	line	620
;led.c: 620: LED6_10[1] |= 0x10;
	bsf	0+(_LED6_10)^080h+01h+(4/8),(4)&7
	line	621
;led.c: 621: LED6_10[2] |= 0x10;
	bsf	0+(_LED6_10)^080h+02h+(4/8),(4)&7
	line	622
;led.c: 622: break;
	goto	i1l4965
	line	623
;led.c: 623: case 2:
	
i1l1274:	
	line	624
;led.c: 624: LED6_10[0] |= 0x10;
	bsf	(_LED6_10)^080h+(4/8),(4)&7
	line	625
;led.c: 625: LED6_10[1] |= 0x10;
	bsf	0+(_LED6_10)^080h+01h+(4/8),(4)&7
	line	626
;led.c: 626: LED6_10[3] |= 0x10;
	bsf	0+(_LED6_10)^080h+03h+(4/8),(4)&7
	line	627
;led.c: 627: LED6_10[4] |= 0x10;
	bsf	0+(_LED6_10)^080h+04h+(4/8),(4)&7
	line	628
;led.c: 628: LED6_10[6] |= 0x10;
	bsf	0+(_LED6_10)^080h+06h+(4/8),(4)&7
	line	629
;led.c: 629: break;
	goto	i1l4965
	line	630
;led.c: 630: case 6:
	
i1l1275:	
	line	631
;led.c: 631: LED6_10[4] |= 0x10;
	bsf	0+(_LED6_10)^080h+04h+(4/8),(4)&7
	line	632
;led.c: 632: case 5:
	
i1l1276:	
	line	633
;led.c: 633: LED6_10[0] |= 0x10;
	bsf	(_LED6_10)^080h+(4/8),(4)&7
	line	634
;led.c: 634: LED6_10[2] |= 0x10;
	bsf	0+(_LED6_10)^080h+02h+(4/8),(4)&7
	line	635
;led.c: 635: LED6_10[3] |= 0x10;
	bsf	0+(_LED6_10)^080h+03h+(4/8),(4)&7
	line	636
;led.c: 636: LED6_10[6] |= 0x10;
	bsf	0+(_LED6_10)^080h+06h+(4/8),(4)&7
	line	637
;led.c: 637: LED6_10[5] |= 0x10;
	bsf	0+(_LED6_10)^080h+05h+(4/8),(4)&7
	line	638
;led.c: 638: break;
	goto	i1l4965
	line	639
;led.c: 639: case 9:
	
i1l1277:	
	line	640
;led.c: 640: LED6_10[0] |= 0x10;
	bsf	(_LED6_10)^080h+(4/8),(4)&7
	line	641
;led.c: 641: LED6_10[3] |= 0x10;
	bsf	0+(_LED6_10)^080h+03h+(4/8),(4)&7
	line	642
;led.c: 642: case 4:
	
i1l1278:	
	line	643
;led.c: 643: LED6_10[1] |= 0x10;
	bsf	0+(_LED6_10)^080h+01h+(4/8),(4)&7
	line	644
;led.c: 644: LED6_10[2] |= 0x10;
	bsf	0+(_LED6_10)^080h+02h+(4/8),(4)&7
	line	645
;led.c: 645: LED6_10[5] |= 0x10;
	bsf	0+(_LED6_10)^080h+05h+(4/8),(4)&7
	line	646
;led.c: 646: LED6_10[6] |= 0x10;
	bsf	0+(_LED6_10)^080h+06h+(4/8),(4)&7
	line	647
;led.c: 647: break;
	goto	i1l4965
	line	648
;led.c: 648: case 3:
	
i1l1279:	
	line	649
;led.c: 649: LED6_10[0] |= 0x10;
	bsf	(_LED6_10)^080h+(4/8),(4)&7
	line	650
;led.c: 650: LED6_10[1] |= 0x10;
	bsf	0+(_LED6_10)^080h+01h+(4/8),(4)&7
	line	651
;led.c: 651: LED6_10[2] |= 0x10;
	bsf	0+(_LED6_10)^080h+02h+(4/8),(4)&7
	line	652
;led.c: 652: LED6_10[3] |= 0x10;
	bsf	0+(_LED6_10)^080h+03h+(4/8),(4)&7
	line	653
;led.c: 653: LED6_10[6] |= 0x10;
	bsf	0+(_LED6_10)^080h+06h+(4/8),(4)&7
	line	654
;led.c: 654: break;
	goto	i1l4965
	line	609
	
i1l4961:	
	movf	(_num10)^080h,w
	; Switch size 1, requested type "space"
; Number of cases is 10, Range of values is 0 to 9
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           31    16 (average)
; direct_byte           38     8 (fixed)
; jumptable            260     6 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	i1l1270
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1272
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1274
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1279
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1278
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1276
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1275
	xorlw	7^6	; case 7
	skipnz
	goto	i1l1271
	xorlw	8^7	; case 8
	skipnz
	goto	i1l1269
	xorlw	9^8	; case 9
	skipnz
	goto	i1l1277
	goto	i1l4965
	opt asmopt_pop

	line	659
;led.c: 658: {
;led.c: 659: case 8:
	
i1l1281:	
	line	660
;led.c: 660: LED6_10[9] |= 0x02;
	bsf	0+(_LED6_10)^080h+09h+(1/8),(1)&7
	line	661
;led.c: 661: case 0:
	
i1l1282:	
	line	662
;led.c: 662: LED1_5[9] |= 0x08;
	bsf	0+(_LED1_5)^080h+09h+(3/8),(3)&7
	line	663
;led.c: 663: LED1_5[9] |= 0x10;
	bsf	0+(_LED1_5)^080h+09h+(4/8),(4)&7
	line	664
;led.c: 664: LED6_10[9] |= 0x01;
	bsf	0+(_LED6_10)^080h+09h+(0/8),(0)&7
	line	665
;led.c: 665: case 7:
	
i1l1283:	
	line	666
;led.c: 666: LED1_5[9] |= 0x01;
	bsf	0+(_LED1_5)^080h+09h+(0/8),(0)&7
	line	667
;led.c: 667: case 1:
	
i1l1284:	
	line	668
;led.c: 668: LED1_5[9] |= 0x02;
	bsf	0+(_LED1_5)^080h+09h+(1/8),(1)&7
	line	669
;led.c: 669: LED1_5[9] |= 0x04;
	bsf	0+(_LED1_5)^080h+09h+(2/8),(2)&7
	line	670
;led.c: 670: break;
	goto	i1l1285
	line	671
;led.c: 671: case 2:
	
i1l1286:	
	line	672
;led.c: 672: LED1_5[9] |= 0x01;
	bsf	0+(_LED1_5)^080h+09h+(0/8),(0)&7
	line	673
;led.c: 673: LED1_5[9] |= 0x02;
	bsf	0+(_LED1_5)^080h+09h+(1/8),(1)&7
	line	674
;led.c: 674: LED1_5[9] |= 0x08;
	bsf	0+(_LED1_5)^080h+09h+(3/8),(3)&7
	line	675
;led.c: 675: LED1_5[9] |= 0x10;
	bsf	0+(_LED1_5)^080h+09h+(4/8),(4)&7
	line	676
;led.c: 676: LED6_10[9] |= 0x02;
	bsf	0+(_LED6_10)^080h+09h+(1/8),(1)&7
	line	677
;led.c: 677: break;
	goto	i1l1285
	line	678
;led.c: 678: case 6:
	
i1l1287:	
	line	679
;led.c: 679: LED1_5[9] |= 0x10;
	bsf	0+(_LED1_5)^080h+09h+(4/8),(4)&7
	line	680
;led.c: 680: case 5:
	
i1l1288:	
	line	681
;led.c: 681: LED1_5[9] |= 0x01;
	bsf	0+(_LED1_5)^080h+09h+(0/8),(0)&7
	line	682
;led.c: 682: LED1_5[9] |= 0x04;
	bsf	0+(_LED1_5)^080h+09h+(2/8),(2)&7
	line	683
;led.c: 683: LED1_5[9] |= 0x08;
	bsf	0+(_LED1_5)^080h+09h+(3/8),(3)&7
	line	684
;led.c: 684: LED6_10[9] |= 0x02;
	bsf	0+(_LED6_10)^080h+09h+(1/8),(1)&7
	line	685
;led.c: 685: LED6_10[9] |= 0x01;
	bsf	0+(_LED6_10)^080h+09h+(0/8),(0)&7
	line	686
;led.c: 686: break;
	goto	i1l1285
	line	687
;led.c: 687: case 9:
	
i1l1289:	
	line	688
;led.c: 688: LED1_5[9] |= 0x01;
	bsf	0+(_LED1_5)^080h+09h+(0/8),(0)&7
	line	689
;led.c: 689: LED1_5[9] |= 0x08;
	bsf	0+(_LED1_5)^080h+09h+(3/8),(3)&7
	line	690
;led.c: 690: case 4:
	
i1l1290:	
	line	691
;led.c: 691: LED1_5[9] |= 0x02;
	bsf	0+(_LED1_5)^080h+09h+(1/8),(1)&7
	line	692
;led.c: 692: LED1_5[9] |= 0x04;
	bsf	0+(_LED1_5)^080h+09h+(2/8),(2)&7
	line	693
;led.c: 693: LED6_10[9] |= 0x01;
	bsf	0+(_LED6_10)^080h+09h+(0/8),(0)&7
	line	694
;led.c: 694: LED6_10[9] |= 0x02;
	bsf	0+(_LED6_10)^080h+09h+(1/8),(1)&7
	line	695
;led.c: 695: break;
	goto	i1l1285
	line	696
;led.c: 696: case 3:
	
i1l1291:	
	line	697
;led.c: 697: LED1_5[9] |= 0x01;
	bsf	0+(_LED1_5)^080h+09h+(0/8),(0)&7
	line	698
;led.c: 698: LED1_5[9] |= 0x02;
	bsf	0+(_LED1_5)^080h+09h+(1/8),(1)&7
	line	699
;led.c: 699: LED1_5[9] |= 0x04;
	bsf	0+(_LED1_5)^080h+09h+(2/8),(2)&7
	line	700
;led.c: 700: LED1_5[9] |= 0x08;
	bsf	0+(_LED1_5)^080h+09h+(3/8),(3)&7
	line	701
;led.c: 701: LED6_10[9] |= 0x02;
	bsf	0+(_LED6_10)^080h+09h+(1/8),(1)&7
	line	702
;led.c: 702: break;
	goto	i1l1285
	line	657
	
i1l4965:	
	movf	(_num11)^080h,w
	; Switch size 1, requested type "space"
; Number of cases is 10, Range of values is 0 to 9
; switch strategies available:
; Name         Instructions Cycles
; simple_byte           31    16 (average)
; direct_byte           38     8 (fixed)
; jumptable            260     6 (fixed)
;	Chosen strategy is simple_byte

	opt asmopt_push
	opt asmopt_off
	xorlw	0^0	; case 0
	skipnz
	goto	i1l1282
	xorlw	1^0	; case 1
	skipnz
	goto	i1l1284
	xorlw	2^1	; case 2
	skipnz
	goto	i1l1286
	xorlw	3^2	; case 3
	skipnz
	goto	i1l1291
	xorlw	4^3	; case 4
	skipnz
	goto	i1l1290
	xorlw	5^4	; case 5
	skipnz
	goto	i1l1288
	xorlw	6^5	; case 6
	skipnz
	goto	i1l1287
	xorlw	7^6	; case 7
	skipnz
	goto	i1l1283
	xorlw	8^7	; case 8
	skipnz
	goto	i1l1281
	xorlw	9^8	; case 9
	skipnz
	goto	i1l1289
	goto	i1l1285
	opt asmopt_pop

	line	703
	
i1l1285:	
	line	704
;led.c: 704: if (flag_led.bits.bit0)
	btfss	(_flag_led),0
	goto	u124_21
	goto	u124_20
u124_21:
	goto	i1l1292
u124_20:
	line	705
	
i1l4967:	
;led.c: 705: LED1_5[1] |= 0x10;
	bsf	0+(_LED1_5)^080h+01h+(4/8),(4)&7
	
i1l1292:	
	line	706
;led.c: 706: if (flag_led.bits.bit1)
	btfss	(_flag_led),1
	goto	u125_21
	goto	u125_20
u125_21:
	goto	i1l1293
u125_20:
	line	707
	
i1l4969:	
;led.c: 707: LED1_5[1] |= 0x08;
	bsf	0+(_LED1_5)^080h+01h+(3/8),(3)&7
	
i1l1293:	
	line	708
;led.c: 708: if (flag_led.bits.bit2)
	btfss	(_flag_led),2
	goto	u126_21
	goto	u126_20
u126_21:
	goto	i1l1294
u126_20:
	line	709
	
i1l4971:	
;led.c: 709: LED1_5[3] |= 0x10;
	bsf	0+(_LED1_5)^080h+03h+(4/8),(4)&7
	
i1l1294:	
	line	710
;led.c: 710: if (flag_led.bits.bit3)
	btfss	(_flag_led),3
	goto	u127_21
	goto	u127_20
u127_21:
	goto	i1l1295
u127_20:
	line	711
	
i1l4973:	
;led.c: 711: LED6_10[7] |= 0x08;
	bsf	0+(_LED6_10)^080h+07h+(3/8),(3)&7
	
i1l1295:	
	line	712
;led.c: 712: if (flag_led.bits.bit4)LED1_5[2] |= 0x08;
	btfss	(_flag_led),4
	goto	u128_21
	goto	u128_20
u128_21:
	goto	i1l1296
u128_20:
	
i1l4975:	
	bsf	0+(_LED1_5)^080h+02h+(3/8),(3)&7
	
i1l1296:	
	line	713
;led.c: 713: if (flag_led.bits.bit6)LED6_10[8] |= 0x04;
	btfss	(_flag_led),6
	goto	u129_21
	goto	u129_20
u129_21:
	goto	i1l1297
u129_20:
	
i1l4977:	
	bsf	0+(_LED6_10)^080h+08h+(2/8),(2)&7
	
i1l1297:	
	line	714
;led.c: 714: if (flag_led.bits.bit5)
	btfss	(_flag_led),5
	goto	u130_21
	goto	u130_20
u130_21:
	goto	i1l1298
u130_20:
	line	715
	
i1l4979:	
;led.c: 715: LED6_10[0] |= 0x02;
	bsf	(_LED6_10)^080h+(1/8),(1)&7
	
i1l1298:	
	line	716
;led.c: 716: if (flag_led.bits.bit7)LED6_10[8] |= 0x10;
	btfss	(_flag_led),7
	goto	u131_21
	goto	u131_20
u131_21:
	goto	i1l1299
u131_20:
	
i1l4981:	
	bsf	0+(_LED6_10)^080h+08h+(4/8),(4)&7
	
i1l1299:	
	line	717
;led.c: 717: LED6_10[9] |= 0x08;
	bsf	0+(_LED6_10)^080h+09h+(3/8),(3)&7
	line	718
;led.c: 718: LED6_10[9] |= 0x04;
	bsf	0+(_LED6_10)^080h+09h+(2/8),(2)&7
	line	719
;led.c: 719: LED6_10[7] |= 0x10;
	bsf	0+(_LED6_10)^080h+07h+(4/8),(4)&7
	line	720
	
i1l1300:	
	return
	opt stack 0
GLOBAL	__end_of_LEDSETSWHO
	__end_of_LEDSETSWHO:
	signat	_LEDSETSWHO,89
	global	_LEDBufClear

;; *************** function _LEDBufClear *****************
;; Defined at:
;;		line 3 in file "led.c"
;; Parameters:    Size  Location     Type
;;		None
;; Auto vars:     Size  Location     Type
;;  i               1    0[COMMON] unsigned char 
;; Return value:  Size  Location     Type
;;                  1    wreg      void 
;; Registers used:
;;		wreg, fsr0l, fsr0h, status,2, status,0
;; Tracked objects:
;;		On entry : 300/0
;;		On exit  : B00/0
;;		Unchanged: 300/0
;; Data sizes:     COMMON   BANK0   BANK1   BANK3   BANK2
;;      Params:         0       0       0       0       0
;;      Locals:         1       0       0       0       0
;;      Temps:          0       0       0       0       0
;;      Totals:         1       0       0       0       0
;;Total ram usage:        1 bytes
;; Hardware stack levels used:    1
;; This function calls:
;;		Nothing
;; This function is called by:
;;		_LEDSETSWHO
;; This function uses a non-reentrant model
;;
psect	text19,local,class=CODE,delta=2,merge=1,group=0
	line	3
global __ptext19
__ptext19:	;psect for function _LEDBufClear
psect	text19
	file	"led.c"
	line	3
	global	__size_of_LEDBufClear
	__size_of_LEDBufClear	equ	__end_of_LEDBufClear-_LEDBufClear
	
_LEDBufClear:	
;incstack = 0
	opt	stack 2
; Regs used in _LEDBufClear: [wreg-fsr0h+status,2+status,0]
	line	6
	
i1l4679:	
;led.c: 5: u8 i;
;led.c: 6: for (i = 0;i < 10;i++)
	clrf	(LEDBufClear@i)
	line	8
	
i1l4685:	
;led.c: 7: {
;led.c: 8: LED1_5[i] = 0x00;
	movf	(LEDBufClear@i),w
	addlw	low(_LED1_5|((0x0)<<8))&0ffh
	movwf	fsr0
	bcf	status, 7	;select IRP bank1
	clrf	indf
	line	9
;led.c: 9: LED6_10[i] = 0x00;
	movf	(LEDBufClear@i),w
	addlw	low(_LED6_10|((0x0)<<8))&0ffh
	movwf	fsr0
	clrf	indf
	line	6
	
i1l4687:	
	incf	(LEDBufClear@i),f
	
i1l4689:	
	movlw	low(0Ah)
	subwf	(LEDBufClear@i),w
	skipc
	goto	u86_21
	goto	u86_20
u86_21:
	goto	i1l4685
u86_20:
	line	11
	
i1l1115:	
	return
	opt stack 0
GLOBAL	__end_of_LEDBufClear
	__end_of_LEDBufClear:
	signat	_LEDBufClear,89
global	___latbits
___latbits	equ	2
	global	btemp
	btemp set 07Eh

	DABS	1,126,2	;btemp
	global	wtemp0
	wtemp0 set btemp+0
	end
