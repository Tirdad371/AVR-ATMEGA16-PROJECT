
;CodeVisionAVR C Compiler V3.12 Advanced
;(C) Copyright 1998-2014 Pavel Haiduc, HP InfoTech s.r.l.
;http://www.hpinfotech.com

;Build configuration    : Debug
;Chip type              : ATmega16
;Program type           : Application
;Clock frequency        : 4.000000 MHz
;Memory model           : Small
;Optimize for           : Size
;(s)printf features     : float, width, precision
;(s)scanf features      : int, width
;External RAM size      : 0
;Data Stack size        : 256 byte(s)
;Heap size              : 0 byte(s)
;Promote 'char' to 'int': Yes
;'char' is unsigned     : Yes
;8 bit enums            : Yes
;Global 'const' stored in FLASH: No
;Enhanced function parameter passing: Yes
;Enhanced core instructions: On
;Automatic register allocation for global variables: On
;Smart register allocation: On

	#define _MODEL_SMALL_

	#pragma AVRPART ADMIN PART_NAME ATmega16
	#pragma AVRPART MEMORY PROG_FLASH 16384
	#pragma AVRPART MEMORY EEPROM 512
	#pragma AVRPART MEMORY INT_SRAM SIZE 1024
	#pragma AVRPART MEMORY INT_SRAM START_ADDR 0x60

	#define CALL_SUPPORTED 1

	.LISTMAC
	.EQU UDRE=0x5
	.EQU RXC=0x7
	.EQU USR=0xB
	.EQU UDR=0xC
	.EQU SPSR=0xE
	.EQU SPDR=0xF
	.EQU EERE=0x0
	.EQU EEWE=0x1
	.EQU EEMWE=0x2
	.EQU EECR=0x1C
	.EQU EEDR=0x1D
	.EQU EEARL=0x1E
	.EQU EEARH=0x1F
	.EQU WDTCR=0x21
	.EQU MCUCR=0x35
	.EQU GICR=0x3B
	.EQU SPL=0x3D
	.EQU SPH=0x3E
	.EQU SREG=0x3F

	.DEF R0X0=R0
	.DEF R0X1=R1
	.DEF R0X2=R2
	.DEF R0X3=R3
	.DEF R0X4=R4
	.DEF R0X5=R5
	.DEF R0X6=R6
	.DEF R0X7=R7
	.DEF R0X8=R8
	.DEF R0X9=R9
	.DEF R0XA=R10
	.DEF R0XB=R11
	.DEF R0XC=R12
	.DEF R0XD=R13
	.DEF R0XE=R14
	.DEF R0XF=R15
	.DEF R0X10=R16
	.DEF R0X11=R17
	.DEF R0X12=R18
	.DEF R0X13=R19
	.DEF R0X14=R20
	.DEF R0X15=R21
	.DEF R0X16=R22
	.DEF R0X17=R23
	.DEF R0X18=R24
	.DEF R0X19=R25
	.DEF R0X1A=R26
	.DEF R0X1B=R27
	.DEF R0X1C=R28
	.DEF R0X1D=R29
	.DEF R0X1E=R30
	.DEF R0X1F=R31

	.EQU __SRAM_START=0x0060
	.EQU __SRAM_END=0x045F
	.EQU __DSTACK_SIZE=0x0100
	.EQU __HEAP_SIZE=0x0000
	.EQU __CLEAR_SRAM_SIZE=__SRAM_END-__SRAM_START+1

	.MACRO __CPD1N
	CPI  R30,LOW(@0)
	LDI  R26,HIGH(@0)
	CPC  R31,R26
	LDI  R26,BYTE3(@0)
	CPC  R22,R26
	LDI  R26,BYTE4(@0)
	CPC  R23,R26
	.ENDM

	.MACRO __CPD2N
	CPI  R26,LOW(@0)
	LDI  R30,HIGH(@0)
	CPC  R27,R30
	LDI  R30,BYTE3(@0)
	CPC  R24,R30
	LDI  R30,BYTE4(@0)
	CPC  R25,R30
	.ENDM

	.MACRO __CPWRR
	CP   R@0,R@2
	CPC  R@1,R@3
	.ENDM

	.MACRO __CPWRN
	CPI  R@0,LOW(@2)
	LDI  R30,HIGH(@2)
	CPC  R@1,R30
	.ENDM

	.MACRO __ADDB1MN
	SUBI R30,LOW(-@0-(@1))
	.ENDM

	.MACRO __ADDB2MN
	SUBI R26,LOW(-@0-(@1))
	.ENDM

	.MACRO __ADDW1MN
	SUBI R30,LOW(-@0-(@1))
	SBCI R31,HIGH(-@0-(@1))
	.ENDM

	.MACRO __ADDW2MN
	SUBI R26,LOW(-@0-(@1))
	SBCI R27,HIGH(-@0-(@1))
	.ENDM

	.MACRO __ADDW1FN
	SUBI R30,LOW(-2*@0-(@1))
	SBCI R31,HIGH(-2*@0-(@1))
	.ENDM

	.MACRO __ADDD1FN
	SUBI R30,LOW(-2*@0-(@1))
	SBCI R31,HIGH(-2*@0-(@1))
	SBCI R22,BYTE3(-2*@0-(@1))
	.ENDM

	.MACRO __ADDD1N
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	SBCI R22,BYTE3(-@0)
	SBCI R23,BYTE4(-@0)
	.ENDM

	.MACRO __ADDD2N
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	SBCI R24,BYTE3(-@0)
	SBCI R25,BYTE4(-@0)
	.ENDM

	.MACRO __SUBD1N
	SUBI R30,LOW(@0)
	SBCI R31,HIGH(@0)
	SBCI R22,BYTE3(@0)
	SBCI R23,BYTE4(@0)
	.ENDM

	.MACRO __SUBD2N
	SUBI R26,LOW(@0)
	SBCI R27,HIGH(@0)
	SBCI R24,BYTE3(@0)
	SBCI R25,BYTE4(@0)
	.ENDM

	.MACRO __ANDBMNN
	LDS  R30,@0+(@1)
	ANDI R30,LOW(@2)
	STS  @0+(@1),R30
	.ENDM

	.MACRO __ANDWMNN
	LDS  R30,@0+(@1)
	ANDI R30,LOW(@2)
	STS  @0+(@1),R30
	LDS  R30,@0+(@1)+1
	ANDI R30,HIGH(@2)
	STS  @0+(@1)+1,R30
	.ENDM

	.MACRO __ANDD1N
	ANDI R30,LOW(@0)
	ANDI R31,HIGH(@0)
	ANDI R22,BYTE3(@0)
	ANDI R23,BYTE4(@0)
	.ENDM

	.MACRO __ANDD2N
	ANDI R26,LOW(@0)
	ANDI R27,HIGH(@0)
	ANDI R24,BYTE3(@0)
	ANDI R25,BYTE4(@0)
	.ENDM

	.MACRO __ORBMNN
	LDS  R30,@0+(@1)
	ORI  R30,LOW(@2)
	STS  @0+(@1),R30
	.ENDM

	.MACRO __ORWMNN
	LDS  R30,@0+(@1)
	ORI  R30,LOW(@2)
	STS  @0+(@1),R30
	LDS  R30,@0+(@1)+1
	ORI  R30,HIGH(@2)
	STS  @0+(@1)+1,R30
	.ENDM

	.MACRO __ORD1N
	ORI  R30,LOW(@0)
	ORI  R31,HIGH(@0)
	ORI  R22,BYTE3(@0)
	ORI  R23,BYTE4(@0)
	.ENDM

	.MACRO __ORD2N
	ORI  R26,LOW(@0)
	ORI  R27,HIGH(@0)
	ORI  R24,BYTE3(@0)
	ORI  R25,BYTE4(@0)
	.ENDM

	.MACRO __DELAY_USB
	LDI  R24,LOW(@0)
__DELAY_USB_LOOP:
	DEC  R24
	BRNE __DELAY_USB_LOOP
	.ENDM

	.MACRO __DELAY_USW
	LDI  R24,LOW(@0)
	LDI  R25,HIGH(@0)
__DELAY_USW_LOOP:
	SBIW R24,1
	BRNE __DELAY_USW_LOOP
	.ENDM

	.MACRO __GETD1S
	LDD  R30,Y+@0
	LDD  R31,Y+@0+1
	LDD  R22,Y+@0+2
	LDD  R23,Y+@0+3
	.ENDM

	.MACRO __GETD2S
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	LDD  R24,Y+@0+2
	LDD  R25,Y+@0+3
	.ENDM

	.MACRO __PUTD1S
	STD  Y+@0,R30
	STD  Y+@0+1,R31
	STD  Y+@0+2,R22
	STD  Y+@0+3,R23
	.ENDM

	.MACRO __PUTD2S
	STD  Y+@0,R26
	STD  Y+@0+1,R27
	STD  Y+@0+2,R24
	STD  Y+@0+3,R25
	.ENDM

	.MACRO __PUTDZ2
	STD  Z+@0,R26
	STD  Z+@0+1,R27
	STD  Z+@0+2,R24
	STD  Z+@0+3,R25
	.ENDM

	.MACRO __CLRD1S
	STD  Y+@0,R30
	STD  Y+@0+1,R30
	STD  Y+@0+2,R30
	STD  Y+@0+3,R30
	.ENDM

	.MACRO __POINTB1MN
	LDI  R30,LOW(@0+(@1))
	.ENDM

	.MACRO __POINTW1MN
	LDI  R30,LOW(@0+(@1))
	LDI  R31,HIGH(@0+(@1))
	.ENDM

	.MACRO __POINTD1M
	LDI  R30,LOW(@0)
	LDI  R31,HIGH(@0)
	LDI  R22,BYTE3(@0)
	LDI  R23,BYTE4(@0)
	.ENDM

	.MACRO __POINTW1FN
	LDI  R30,LOW(2*@0+(@1))
	LDI  R31,HIGH(2*@0+(@1))
	.ENDM

	.MACRO __POINTD1FN
	LDI  R30,LOW(2*@0+(@1))
	LDI  R31,HIGH(2*@0+(@1))
	LDI  R22,BYTE3(2*@0+(@1))
	LDI  R23,BYTE4(2*@0+(@1))
	.ENDM

	.MACRO __POINTB2MN
	LDI  R26,LOW(@0+(@1))
	.ENDM

	.MACRO __POINTW2MN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	.ENDM

	.MACRO __POINTW2FN
	LDI  R26,LOW(2*@0+(@1))
	LDI  R27,HIGH(2*@0+(@1))
	.ENDM

	.MACRO __POINTD2FN
	LDI  R26,LOW(2*@0+(@1))
	LDI  R27,HIGH(2*@0+(@1))
	LDI  R24,BYTE3(2*@0+(@1))
	LDI  R25,BYTE4(2*@0+(@1))
	.ENDM

	.MACRO __POINTBRM
	LDI  R@0,LOW(@1)
	.ENDM

	.MACRO __POINTWRM
	LDI  R@0,LOW(@2)
	LDI  R@1,HIGH(@2)
	.ENDM

	.MACRO __POINTBRMN
	LDI  R@0,LOW(@1+(@2))
	.ENDM

	.MACRO __POINTWRMN
	LDI  R@0,LOW(@2+(@3))
	LDI  R@1,HIGH(@2+(@3))
	.ENDM

	.MACRO __POINTWRFN
	LDI  R@0,LOW(@2*2+(@3))
	LDI  R@1,HIGH(@2*2+(@3))
	.ENDM

	.MACRO __GETD1N
	LDI  R30,LOW(@0)
	LDI  R31,HIGH(@0)
	LDI  R22,BYTE3(@0)
	LDI  R23,BYTE4(@0)
	.ENDM

	.MACRO __GETD2N
	LDI  R26,LOW(@0)
	LDI  R27,HIGH(@0)
	LDI  R24,BYTE3(@0)
	LDI  R25,BYTE4(@0)
	.ENDM

	.MACRO __GETB1MN
	LDS  R30,@0+(@1)
	.ENDM

	.MACRO __GETB1HMN
	LDS  R31,@0+(@1)
	.ENDM

	.MACRO __GETW1MN
	LDS  R30,@0+(@1)
	LDS  R31,@0+(@1)+1
	.ENDM

	.MACRO __GETD1MN
	LDS  R30,@0+(@1)
	LDS  R31,@0+(@1)+1
	LDS  R22,@0+(@1)+2
	LDS  R23,@0+(@1)+3
	.ENDM

	.MACRO __GETBRMN
	LDS  R@0,@1+(@2)
	.ENDM

	.MACRO __GETWRMN
	LDS  R@0,@2+(@3)
	LDS  R@1,@2+(@3)+1
	.ENDM

	.MACRO __GETWRZ
	LDD  R@0,Z+@2
	LDD  R@1,Z+@2+1
	.ENDM

	.MACRO __GETD2Z
	LDD  R26,Z+@0
	LDD  R27,Z+@0+1
	LDD  R24,Z+@0+2
	LDD  R25,Z+@0+3
	.ENDM

	.MACRO __GETB2MN
	LDS  R26,@0+(@1)
	.ENDM

	.MACRO __GETW2MN
	LDS  R26,@0+(@1)
	LDS  R27,@0+(@1)+1
	.ENDM

	.MACRO __GETD2MN
	LDS  R26,@0+(@1)
	LDS  R27,@0+(@1)+1
	LDS  R24,@0+(@1)+2
	LDS  R25,@0+(@1)+3
	.ENDM

	.MACRO __PUTB1MN
	STS  @0+(@1),R30
	.ENDM

	.MACRO __PUTW1MN
	STS  @0+(@1),R30
	STS  @0+(@1)+1,R31
	.ENDM

	.MACRO __PUTD1MN
	STS  @0+(@1),R30
	STS  @0+(@1)+1,R31
	STS  @0+(@1)+2,R22
	STS  @0+(@1)+3,R23
	.ENDM

	.MACRO __PUTB1EN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMWRB
	.ENDM

	.MACRO __PUTW1EN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMWRW
	.ENDM

	.MACRO __PUTD1EN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMWRD
	.ENDM

	.MACRO __PUTBR0MN
	STS  @0+(@1),R0
	.ENDM

	.MACRO __PUTBMRN
	STS  @0+(@1),R@2
	.ENDM

	.MACRO __PUTWMRN
	STS  @0+(@1),R@2
	STS  @0+(@1)+1,R@3
	.ENDM

	.MACRO __PUTBZR
	STD  Z+@1,R@0
	.ENDM

	.MACRO __PUTWZR
	STD  Z+@2,R@0
	STD  Z+@2+1,R@1
	.ENDM

	.MACRO __GETW1R
	MOV  R30,R@0
	MOV  R31,R@1
	.ENDM

	.MACRO __GETW2R
	MOV  R26,R@0
	MOV  R27,R@1
	.ENDM

	.MACRO __GETWRN
	LDI  R@0,LOW(@2)
	LDI  R@1,HIGH(@2)
	.ENDM

	.MACRO __PUTW1R
	MOV  R@0,R30
	MOV  R@1,R31
	.ENDM

	.MACRO __PUTW2R
	MOV  R@0,R26
	MOV  R@1,R27
	.ENDM

	.MACRO __ADDWRN
	SUBI R@0,LOW(-@2)
	SBCI R@1,HIGH(-@2)
	.ENDM

	.MACRO __ADDWRR
	ADD  R@0,R@2
	ADC  R@1,R@3
	.ENDM

	.MACRO __SUBWRN
	SUBI R@0,LOW(@2)
	SBCI R@1,HIGH(@2)
	.ENDM

	.MACRO __SUBWRR
	SUB  R@0,R@2
	SBC  R@1,R@3
	.ENDM

	.MACRO __ANDWRN
	ANDI R@0,LOW(@2)
	ANDI R@1,HIGH(@2)
	.ENDM

	.MACRO __ANDWRR
	AND  R@0,R@2
	AND  R@1,R@3
	.ENDM

	.MACRO __ORWRN
	ORI  R@0,LOW(@2)
	ORI  R@1,HIGH(@2)
	.ENDM

	.MACRO __ORWRR
	OR   R@0,R@2
	OR   R@1,R@3
	.ENDM

	.MACRO __EORWRR
	EOR  R@0,R@2
	EOR  R@1,R@3
	.ENDM

	.MACRO __GETWRS
	LDD  R@0,Y+@2
	LDD  R@1,Y+@2+1
	.ENDM

	.MACRO __PUTBSR
	STD  Y+@1,R@0
	.ENDM

	.MACRO __PUTWSR
	STD  Y+@2,R@0
	STD  Y+@2+1,R@1
	.ENDM

	.MACRO __MOVEWRR
	MOV  R@0,R@2
	MOV  R@1,R@3
	.ENDM

	.MACRO __INWR
	IN   R@0,@2
	IN   R@1,@2+1
	.ENDM

	.MACRO __OUTWR
	OUT  @2+1,R@1
	OUT  @2,R@0
	.ENDM

	.MACRO __CALL1MN
	LDS  R30,@0+(@1)
	LDS  R31,@0+(@1)+1
	ICALL
	.ENDM

	.MACRO __CALL1FN
	LDI  R30,LOW(2*@0+(@1))
	LDI  R31,HIGH(2*@0+(@1))
	CALL __GETW1PF
	ICALL
	.ENDM

	.MACRO __CALL2EN
	PUSH R26
	PUSH R27
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMRDW
	POP  R27
	POP  R26
	ICALL
	.ENDM

	.MACRO __CALL2EX
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	CALL __EEPROMRDD
	ICALL
	.ENDM

	.MACRO __GETW1STACK
	IN   R30,SPL
	IN   R31,SPH
	ADIW R30,@0+1
	LD   R0,Z+
	LD   R31,Z
	MOV  R30,R0
	.ENDM

	.MACRO __GETD1STACK
	IN   R30,SPL
	IN   R31,SPH
	ADIW R30,@0+1
	LD   R0,Z+
	LD   R1,Z+
	LD   R22,Z
	MOVW R30,R0
	.ENDM

	.MACRO __NBST
	BST  R@0,@1
	IN   R30,SREG
	LDI  R31,0x40
	EOR  R30,R31
	OUT  SREG,R30
	.ENDM


	.MACRO __PUTB1SN
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SN
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SN
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1SNS
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	ADIW R26,@1
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SNS
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	ADIW R26,@1
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SNS
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	ADIW R26,@1
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1PMN
	LDS  R26,@0
	LDS  R27,@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1PMN
	LDS  R26,@0
	LDS  R27,@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1PMN
	LDS  R26,@0
	LDS  R27,@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1PMNS
	LDS  R26,@0
	LDS  R27,@0+1
	ADIW R26,@1
	ST   X,R30
	.ENDM

	.MACRO __PUTW1PMNS
	LDS  R26,@0
	LDS  R27,@0+1
	ADIW R26,@1
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1PMNS
	LDS  R26,@0
	LDS  R27,@0+1
	ADIW R26,@1
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RN
	MOVW R26,R@0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RN
	MOVW R26,R@0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RN
	MOVW R26,R@0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RNS
	MOVW R26,R@0
	ADIW R26,@1
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RNS
	MOVW R26,R@0
	ADIW R26,@1
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RNS
	MOVW R26,R@0
	ADIW R26,@1
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RON
	MOV  R26,R@0
	MOV  R27,R@1
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RON
	MOV  R26,R@0
	MOV  R27,R@1
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RON
	MOV  R26,R@0
	MOV  R27,R@1
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RONS
	MOV  R26,R@0
	MOV  R27,R@1
	ADIW R26,@2
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RONS
	MOV  R26,R@0
	MOV  R27,R@1
	ADIW R26,@2
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RONS
	MOV  R26,R@0
	MOV  R27,R@1
	ADIW R26,@2
	CALL __PUTDP1
	.ENDM


	.MACRO __GETB1SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R30,Z
	.ENDM

	.MACRO __GETB1HSX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R31,Z
	.ENDM

	.MACRO __GETW1SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R0,Z+
	LD   R31,Z
	MOV  R30,R0
	.ENDM

	.MACRO __GETD1SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R0,Z+
	LD   R1,Z+
	LD   R22,Z+
	LD   R23,Z
	MOVW R30,R0
	.ENDM

	.MACRO __GETB2SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R26,X
	.ENDM

	.MACRO __GETW2SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	.ENDM

	.MACRO __GETD2SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R1,X+
	LD   R24,X+
	LD   R25,X
	MOVW R26,R0
	.ENDM

	.MACRO __GETBRSX
	MOVW R30,R28
	SUBI R30,LOW(-@1)
	SBCI R31,HIGH(-@1)
	LD   R@0,Z
	.ENDM

	.MACRO __GETWRSX
	MOVW R30,R28
	SUBI R30,LOW(-@2)
	SBCI R31,HIGH(-@2)
	LD   R@0,Z+
	LD   R@1,Z
	.ENDM

	.MACRO __GETBRSX2
	MOVW R26,R28
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	LD   R@0,X
	.ENDM

	.MACRO __GETWRSX2
	MOVW R26,R28
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	LD   R@0,X+
	LD   R@1,X
	.ENDM

	.MACRO __LSLW8SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R31,Z
	CLR  R30
	.ENDM

	.MACRO __PUTB1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X+,R31
	ST   X+,R22
	ST   X,R23
	.ENDM

	.MACRO __CLRW1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X,R30
	.ENDM

	.MACRO __CLRD1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X+,R30
	ST   X+,R30
	ST   X,R30
	.ENDM

	.MACRO __PUTB2SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	ST   Z,R26
	.ENDM

	.MACRO __PUTW2SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	ST   Z+,R26
	ST   Z,R27
	.ENDM

	.MACRO __PUTD2SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	ST   Z+,R26
	ST   Z+,R27
	ST   Z+,R24
	ST   Z,R25
	.ENDM

	.MACRO __PUTBSRX
	MOVW R30,R28
	SUBI R30,LOW(-@1)
	SBCI R31,HIGH(-@1)
	ST   Z,R@0
	.ENDM

	.MACRO __PUTWSRX
	MOVW R30,R28
	SUBI R30,LOW(-@2)
	SBCI R31,HIGH(-@2)
	ST   Z+,R@0
	ST   Z,R@1
	.ENDM

	.MACRO __PUTB1SNX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SNX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SNX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X+,R31
	ST   X+,R22
	ST   X,R23
	.ENDM

	.MACRO __MULBRR
	MULS R@0,R@1
	MOVW R30,R0
	.ENDM

	.MACRO __MULBRRU
	MUL  R@0,R@1
	MOVW R30,R0
	.ENDM

	.MACRO __MULBRR0
	MULS R@0,R@1
	.ENDM

	.MACRO __MULBRRU0
	MUL  R@0,R@1
	.ENDM

	.MACRO __MULBNWRU
	LDI  R26,@2
	MUL  R26,R@0
	MOVW R30,R0
	MUL  R26,R@1
	ADD  R31,R0
	.ENDM

;NAME DEFINITIONS FOR GLOBAL VARIABLES ALLOCATED TO REGISTERS
	.DEF _number=R5
	.DEF _ss=R4
	.DEF _mm=R7
	.DEF _hh=R6
	.DEF _inactivity_counter=R8
	.DEF _inactivity_counter_msb=R9
	.DEF _keeplooping=R11
	.DEF _reset_counter=R10
	.DEF _x=R12
	.DEF _x_msb=R13

	.CSEG
	.ORG 0x00

;START OF CODE MARKER
__START_OF_CODE:

;INTERRUPT VECTORS
	JMP  __RESET
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  _Interrupt
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  _UART_RX_interrupt
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00

;GLOBAL REGISTER VARIABLES INITIALIZATION
__REG_VARS:
	.DB  0x0,0x0,0x12,0xC
	.DB  0x0,0x0,0x1,0x1
	.DB  0x0,0x0

_0x3:
	.DB  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	.DB  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	.DB  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	.DB  0x0,0x0,0x0,0x0
_0x0:
	.DB  0x57,0x45,0x4C,0x43,0x4F,0x4D,0x45,0x0
	.DB  0x4D,0x75,0x68,0x61,0x6D,0x6D,0x61,0x64
	.DB  0x20,0x4E,0x61,0x6A,0x61,0x66,0x69,0x0
	.DB  0x52,0x65,0x61,0x6C,0x20,0x54,0x69,0x6D
	.DB  0x65,0x20,0x43,0x6C,0x6F,0x63,0x6B,0x0
	.DB  0x54,0x69,0x6D,0x65,0x3D,0x20,0x25,0x30
	.DB  0x32,0x64,0x3A,0x25,0x30,0x32,0x64,0x0
	.DB  0x54,0x69,0x6D,0x65,0x3D,0x20,0x25,0x30
	.DB  0x32,0x64,0x20,0x25,0x30,0x32,0x64,0x0
	.DB  0x4D,0x6F,0x74,0x6F,0x72,0x20,0x52,0x6F
	.DB  0x74,0x61,0x74,0x69,0x6F,0x6E,0x0,0x3C
	.DB  0x4C,0x65,0x66,0x74,0x20,0x20,0x20,0x20
	.DB  0x20,0x52,0x69,0x67,0x68,0x74,0x3E,0x0
	.DB  0x4C,0x4D,0x33,0x35,0x0,0x54,0x65,0x6D
	.DB  0x70,0x65,0x72,0x61,0x74,0x75,0x72,0x65
	.DB  0x3A,0x0,0x20,0x20,0x20,0x20,0x54,0x3A
	.DB  0x20,0x25,0x34,0x2E,0x32,0x66,0x20,0x20
	.DB  0x20,0x0,0x20,0x20,0x20,0x20,0x20,0x49
	.DB  0x6E,0x70,0x75,0x74,0x3A,0x20,0x20,0x20
	.DB  0x20,0x20,0x0,0x20,0x20,0x20,0x31,0x20
	.DB  0x20,0x32,0x20,0x20,0x33,0x20,0x20,0x34
	.DB  0x20,0x20,0x20,0x0,0x20,0x20,0x42,0x75
	.DB  0x7A,0x7A,0x65,0x72,0x20,0x69,0x73,0x20
	.DB  0x4F,0x6E,0x20,0x20,0x0,0x20,0x20,0x42
	.DB  0x75,0x7A,0x7A,0x65,0x72,0x20,0x69,0x73
	.DB  0x20,0x4F,0x66,0x66,0x20,0x20,0x0,0x20
	.DB  0x20,0x20,0x20,0x20,0x45,0x72,0x72,0x6F
	.DB  0x72,0x20,0x20,0x20,0x20,0x20,0x0,0x20
	.DB  0x20,0x49,0x6E,0x76,0x61,0x6C,0x69,0x64
	.DB  0x20,0x49,0x6E,0x70,0x75,0x74,0x20,0x0
	.DB  0x20,0x20,0x20,0x20,0x20,0x20,0x4D,0x45
	.DB  0x4E,0x55,0x20,0x20,0x20,0x20,0x20,0x20
	.DB  0x0,0x20,0x31,0x29,0x20,0x20,0x32,0x29
	.DB  0x20,0x20,0x20,0x33,0x29,0x20,0x20,0x34
	.DB  0x29,0x0,0x4D,0x45,0x4E,0x55,0x0,0x30
	.DB  0x30,0x3A,0x25,0x32,0x64,0x0,0x30,0x30
	.DB  0x3A,0x30,0x25,0x64,0x0,0x52,0x65,0x73
	.DB  0x74,0x61,0x72,0x74,0x0,0x20,0x4D,0x75
	.DB  0x68,0x61,0x6D,0x6D,0x61,0x64,0x20,0x20
	.DB  0x20,0x20,0x20,0x20,0x20,0x0,0x4D,0x75
	.DB  0x68,0x61,0x6D,0x6D,0x61,0x64,0x20,0x20
	.DB  0x20,0x20,0x0
_0x2000003:
	.DB  0x80,0xC0
_0x2020000:
	.DB  0x2D,0x4E,0x41,0x4E,0x0
_0x2060060:
	.DB  0x1
_0x2060000:
	.DB  0x2D,0x4E,0x41,0x4E,0x0,0x49,0x4E,0x46
	.DB  0x0

__GLOBAL_INI_TBL:
	.DW  0x0A
	.DW  0x04
	.DW  __REG_VARS*2

	.DW  0x08
	.DW  _0x12
	.DW  _0x0*2

	.DW  0x10
	.DW  _0x12+8
	.DW  _0x0*2+8

	.DW  0x10
	.DW  _0x12+24
	.DW  _0x0*2+24

	.DW  0x0F
	.DW  _0x12+40
	.DW  _0x0*2+72

	.DW  0x11
	.DW  _0x12+55
	.DW  _0x0*2+87

	.DW  0x05
	.DW  _0x12+72
	.DW  _0x0*2+104

	.DW  0x0D
	.DW  _0x12+77
	.DW  _0x0*2+109

	.DW  0x11
	.DW  _0x12+90
	.DW  _0x0*2+138

	.DW  0x11
	.DW  _0x12+107
	.DW  _0x0*2+155

	.DW  0x11
	.DW  _0x12+124
	.DW  _0x0*2+172

	.DW  0x11
	.DW  _0x12+141
	.DW  _0x0*2+138

	.DW  0x11
	.DW  _0x12+158
	.DW  _0x0*2+155

	.DW  0x12
	.DW  _0x12+175
	.DW  _0x0*2+189

	.DW  0x11
	.DW  _0x12+193
	.DW  _0x0*2+138

	.DW  0x11
	.DW  _0x12+210
	.DW  _0x0*2+155

	.DW  0x11
	.DW  _0x12+227
	.DW  _0x0*2+138

	.DW  0x11
	.DW  _0x12+244
	.DW  _0x0*2+155

	.DW  0x10
	.DW  _0x12+261
	.DW  _0x0*2+207

	.DW  0x11
	.DW  _0x12+277
	.DW  _0x0*2+223

	.DW  0x11
	.DW  _0x12+294
	.DW  _0x0*2+138

	.DW  0x11
	.DW  _0x12+311
	.DW  _0x0*2+155

	.DW  0x11
	.DW  _0x12+328
	.DW  _0x0*2+240

	.DW  0x11
	.DW  _0x12+345
	.DW  _0x0*2+257

	.DW  0x05
	.DW  _0x12+362
	.DW  _0x0*2+274

	.DW  0x11
	.DW  _0x12+367
	.DW  _0x0*2+257

	.DW  0x08
	.DW  _0x12+384
	.DW  _0x0*2+293

	.DW  0x11
	.DW  _0x12+392
	.DW  _0x0*2+301

	.DW  0x0D
	.DW  _0x12+409
	.DW  _0x0*2+318

	.DW  0x02
	.DW  __base_y_G100
	.DW  _0x2000003*2

	.DW  0x01
	.DW  __seed_G103
	.DW  _0x2060060*2

_0xFFFFFFFF:
	.DW  0

#define __GLOBAL_INI_TBL_PRESENT 1

__RESET:
	CLI
	CLR  R30
	OUT  EECR,R30

;INTERRUPT VECTORS ARE PLACED
;AT THE START OF FLASH
	LDI  R31,1
	OUT  GICR,R31
	OUT  GICR,R30
	OUT  MCUCR,R30

;CLEAR R2-R14
	LDI  R24,(14-2)+1
	LDI  R26,2
	CLR  R27
__CLEAR_REG:
	ST   X+,R30
	DEC  R24
	BRNE __CLEAR_REG

;CLEAR SRAM
	LDI  R24,LOW(__CLEAR_SRAM_SIZE)
	LDI  R25,HIGH(__CLEAR_SRAM_SIZE)
	LDI  R26,__SRAM_START
__CLEAR_SRAM:
	ST   X+,R30
	SBIW R24,1
	BRNE __CLEAR_SRAM

;GLOBAL VARIABLES INITIALIZATION
	LDI  R30,LOW(__GLOBAL_INI_TBL*2)
	LDI  R31,HIGH(__GLOBAL_INI_TBL*2)
__GLOBAL_INI_NEXT:
	LPM  R24,Z+
	LPM  R25,Z+
	SBIW R24,0
	BREQ __GLOBAL_INI_END
	LPM  R26,Z+
	LPM  R27,Z+
	LPM  R0,Z+
	LPM  R1,Z+
	MOVW R22,R30
	MOVW R30,R0
__GLOBAL_INI_LOOP:
	LPM  R0,Z+
	ST   X+,R0
	SBIW R24,1
	BRNE __GLOBAL_INI_LOOP
	MOVW R30,R22
	RJMP __GLOBAL_INI_NEXT
__GLOBAL_INI_END:

;HARDWARE STACK POINTER INITIALIZATION
	LDI  R30,LOW(__SRAM_END-__HEAP_SIZE)
	OUT  SPL,R30
	LDI  R30,HIGH(__SRAM_END-__HEAP_SIZE)
	OUT  SPH,R30

;DATA STACK POINTER INITIALIZATION
	LDI  R28,LOW(__SRAM_START+__DSTACK_SIZE)
	LDI  R29,HIGH(__SRAM_START+__DSTACK_SIZE)

	JMP  _main

	.ESEG
	.ORG 0

	.DSEG
	.ORG 0x160

	.CSEG
;#include <alcd.h>
;#include <mega16.h>
	#ifndef __SLEEP_DEFINED__
	#define __SLEEP_DEFINED__
	.EQU __se_bit=0x40
	.EQU __sm_mask=0xB0
	.EQU __sm_powerdown=0x20
	.EQU __sm_powersave=0x30
	.EQU __sm_standby=0xA0
	.EQU __sm_ext_standby=0xB0
	.EQU __sm_adc_noise_red=0x10
	.SET power_ctrl_reg=mcucr
	#endif
;#include <delay.h>
;#include <stdio.h>
;#include <string.h>
;#include <stdbool.h>
;#include <stdlib.h>
;
;#define R1 PORTC.0
;#define R2 PORTC.1
;#define R3 PORTC.2
;#define R4 PORTC.3
;#define C1 PINC.4
;#define C2 PINC.5
;#define C3 PINC.6
;#define C4 PINC.7
;
;#define ADC_Max 1024
;#define ADC_Vref 5.00
;#define ADC_Step (ADC_Vref/ADC_Max)
;
;#define servo_pos_max 1000
;#define servo_pos_min 500
;
;
;unsigned char keypad_init(void);
;void Timer2_init(void);                     //keypad initiation
;
;void Timer1_init(void);
;void ICR1_access(unsigned int input_data);
;void OCR1A_access(unsigned int input_data);
;void OCR1B_access(unsigned int input_data);
;void TCNT1_access(unsigned int input_data); //for TimerCounter1 initiation
;
;void ADC_init(void);
;unsigned int ADC_conversion(void);          //for ADC initiation
;
;void UART_init(void);                       //for UART initiation
;void UART_write(unsigned char input_data);
;unsigned char UART_read(void);
;
;
;unsigned char number = 0;                   //for keypad initiation
;
;unsigned char ss = 0;
;unsigned char mm = 12;
;unsigned char hh = 18;
;
;unsigned int inactivity_counter = 0;        //Sleep mode timer
;bool keeplooping = true;                    //Switch check loop
;unsigned char reset_counter = 1;           //Reset timer
;
;int x = 0;
;
;unsigned char RX_data = 0;                  //UART_read result
;bool RX_flag = false;
;unsigned char RX_data_array[] = {0};
;unsigned char RX_data_index = 0;
;
;void main(void)
; 0000 003D {

	.CSEG
_main:
; .FSTART _main
; 0000 003E     int adc_number = 0;
; 0000 003F     float input_voltage = 0;
; 0000 0040     float temp = 0;
; 0000 0041 
; 0000 0042     unsigned char lcd_array[20] = {0};
; 0000 0043     unsigned char keypad_number = 0;
; 0000 0044     //unsigned char last_keypad_number = 13;
; 0000 0045 
; 0000 0046     unsigned int servo_pos = servo_pos_min;
; 0000 0047     OCR1A_access(servo_pos_min);                //start servo
	SBIW R28,28
	LDI  R24,28
	LDI  R26,LOW(0)
	LDI  R27,HIGH(0)
	LDI  R30,LOW(_0x3*2)
	LDI  R31,HIGH(_0x3*2)
	CALL __INITLOCB
;	adc_number -> R16,R17
;	input_voltage -> Y+24
;	temp -> Y+20
;	lcd_array -> Y+0
;	keypad_number -> R19
;	servo_pos -> R20,R21
	__GETWRN 16,17,0
	LDI  R19,0
	__GETWRN 20,21,500
	LDI  R26,LOW(500)
	LDI  R27,HIGH(500)
	RCALL _OCR1A_access
; 0000 0048 
; 0000 0049     DDRC = 0x0F;
	LDI  R30,LOW(15)
	OUT  0x14,R30
; 0000 004A     PORTC = 0xFF;                            //for keypad initiation
	LDI  R30,LOW(255)
	OUT  0x15,R30
; 0000 004B 
; 0000 004C     DDRA.7 = 1;                             //for Buzzer
	SBI  0x1A,7
; 0000 004D 
; 0000 004E     DDRA.1 = 1;                             //for Backlight
	SBI  0x1A,1
; 0000 004F     PORTA.1 = 1;
	SBI  0x1B,1
; 0000 0050 
; 0000 0051     DDRA.3 = 0;                             //for Reset
	CBI  0x1A,3
; 0000 0052     DDRA.4 = 0;
	CBI  0x1A,4
; 0000 0053     PORTA.3 = 1;
	SBI  0x1B,3
; 0000 0054     PORTA.4 = 1;
	SBI  0x1B,4
; 0000 0055 
; 0000 0056     lcd_init(16);
	LDI  R26,LOW(16)
	CALL _lcd_init
; 0000 0057     lcd_clear();
	CALL _lcd_clear
; 0000 0058 
; 0000 0059     lcd_gotoxy(4,0);
	LDI  R30,LOW(4)
	CALL SUBOPT_0x0
; 0000 005A     lcd_puts("WELCOME");
	__POINTW2MN _0x12,0
	CALL _lcd_puts
; 0000 005B     lcd_gotoxy(1,1);
	LDI  R30,LOW(1)
	CALL SUBOPT_0x1
; 0000 005C     lcd_puts("Muhammad Najafi");
	__POINTW2MN _0x12,8
	CALL _lcd_puts
; 0000 005D 
; 0000 005E     delay_ms(1000);
	LDI  R26,LOW(1000)
	LDI  R27,HIGH(1000)
	CALL _delay_ms
; 0000 005F 
; 0000 0060     lcd_clear();
	CALL _lcd_clear
; 0000 0061 
; 0000 0062     Timer2_init();                          //TimerCounter2 initiation
	RCALL _Timer2_init
; 0000 0063     Timer1_init();                          //TimerCounter1 initiation
	RCALL _Timer1_init
; 0000 0064 
; 0000 0065     ADC_init();                             //ADC initiaion
	RCALL _ADC_init
; 0000 0066 
; 0000 0067     UART_init();                            //UART initiation
	RCALL _UART_init
; 0000 0068 
; 0000 0069 
; 0000 006A     #asm("SEI")
	SEI
; 0000 006B 
; 0000 006C while (1)
_0x13:
; 0000 006D     {
; 0000 006E 
; 0000 006F             while(keeplooping == true)
_0x16:
	LDI  R30,LOW(1)
	CP   R30,R11
	BREQ PC+2
	RJMP _0x18
; 0000 0070             {
; 0000 0071                 keypad_number = keypad_init();
	RCALL _keypad_init
	MOV  R19,R30
; 0000 0072                 PORTA.1 = 1;
	SBI  0x1B,1
; 0000 0073                 switch(keypad_number)
	LDI  R31,0
; 0000 0074                 {
; 0000 0075                     case 1:
	CPI  R30,LOW(0x1)
	LDI  R26,HIGH(0x1)
	CPC  R31,R26
	BRNE _0x1E
; 0000 0076                         lcd_clear();
	CALL SUBOPT_0x2
; 0000 0077                         lcd_gotoxy(0,0);
; 0000 0078                         lcd_puts("Real Time Clock");
	__POINTW2MN _0x12,24
	CALL _lcd_puts
; 0000 0079 
; 0000 007A                         while(keypad_number != 13)
_0x1F:
	CPI  R19,13
	BREQ _0x21
; 0000 007B                         {
; 0000 007C                             inactivity_counter = 0;
	CLR  R8
	CLR  R9
; 0000 007D                             if ((ss % 2) == 0)
	CALL SUBOPT_0x3
	SBIW R30,0
	BRNE _0x22
; 0000 007E                             {
; 0000 007F                                 sprintf(lcd_array, "Time= %02d:%02d" , hh, mm);
	CALL SUBOPT_0x4
	__POINTW1FN _0x0,40
	RJMP _0xE9
; 0000 0080                                 lcd_gotoxy(2,1);
; 0000 0081                                 lcd_puts(lcd_array);
; 0000 0082                             }
; 0000 0083                             else
_0x22:
; 0000 0084                             {
; 0000 0085                                 sprintf(lcd_array , "Time= %02d %02d" , hh, mm);
	CALL SUBOPT_0x4
	__POINTW1FN _0x0,56
_0xE9:
	ST   -Y,R31
	ST   -Y,R30
	CALL SUBOPT_0x5
; 0000 0086                                 lcd_gotoxy(2,1);
	CALL SUBOPT_0x1
; 0000 0087                                 lcd_puts(lcd_array);
	CALL SUBOPT_0x6
; 0000 0088                             }
; 0000 0089 
; 0000 008A                             keypad_number = keypad_init();
	RCALL _keypad_init
	MOV  R19,R30
; 0000 008B                         }
	RJMP _0x1F
_0x21:
; 0000 008C 
; 0000 008D                     break;
	RJMP _0x1D
; 0000 008E 
; 0000 008F                     case 2:
_0x1E:
	CPI  R30,LOW(0x2)
	LDI  R26,HIGH(0x2)
	CPC  R31,R26
	BRNE _0x24
; 0000 0090                         lcd_clear();
	CALL _lcd_clear
; 0000 0091                         lcd_gotoxy(1,0);
	LDI  R30,LOW(1)
	CALL SUBOPT_0x0
; 0000 0092                         lcd_puts("Motor Rotation");
	__POINTW2MN _0x12,40
	CALL SUBOPT_0x7
; 0000 0093                         lcd_gotoxy(0,1);
; 0000 0094                         lcd_puts("<Left     Right>");
	__POINTW2MN _0x12,55
	CALL _lcd_puts
; 0000 0095 
; 0000 0096                         while(keypad_number != 13)
_0x25:
	CPI  R19,13
	BREQ _0x27
; 0000 0097                         {
; 0000 0098 
; 0000 0099                             inactivity_counter = 0;
	CLR  R8
	CLR  R9
; 0000 009A 
; 0000 009B 
; 0000 009C                             R1 = 1; R2 = 1; R3 = 1; R4 = 0;
	CALL SUBOPT_0x8
; 0000 009D                             delay_ms(1);
; 0000 009E                             if(C1 == 0)
	SBIC 0x13,4
	RJMP _0x30
; 0000 009F                             {
; 0000 00A0                                 keypad_number = 13;     //13 is back button
	LDI  R19,LOW(13)
; 0000 00A1                                 break;
	RJMP _0x27
; 0000 00A2                             }
; 0000 00A3                             else if(C4 == 0)
_0x30:
	SBIC 0x13,7
	RJMP _0x32
; 0000 00A4                             {
; 0000 00A5                                 delay_ms(10);
	LDI  R26,LOW(10)
	LDI  R27,0
	CALL _delay_ms
; 0000 00A6                                 if(servo_pos < servo_pos_max)
	__CPWRN 20,21,1000
	BRSH _0x33
; 0000 00A7                                 {
; 0000 00A8                                     servo_pos++;
	__ADDWRN 20,21,1
; 0000 00A9                                     OCR1A_access(servo_pos);
	MOVW R26,R20
	RCALL _OCR1A_access
; 0000 00AA                                 }
; 0000 00AB 
; 0000 00AC                             }
_0x33:
; 0000 00AD 
; 0000 00AE                             R1 = 1; R2 = 1; R3 = 0; R4 = 1;
_0x32:
	CALL SUBOPT_0x9
; 0000 00AF                             delay_ms(1);
; 0000 00B0                             if(C4 == 0)
	SBIC 0x13,7
	RJMP _0x3C
; 0000 00B1                             {
; 0000 00B2                                 delay_ms(10);
	LDI  R26,LOW(10)
	LDI  R27,0
	CALL _delay_ms
; 0000 00B3                                 if(servo_pos > servo_pos_min)
	__CPWRN 20,21,501
	BRLO _0x3D
; 0000 00B4                                 {
; 0000 00B5                                     servo_pos--;
	__SUBWRN 20,21,1
; 0000 00B6                                     OCR1A_access(servo_pos);
	MOVW R26,R20
	RCALL _OCR1A_access
; 0000 00B7                                 }
; 0000 00B8 
; 0000 00B9                             }
_0x3D:
; 0000 00BA 
; 0000 00BB                         }
_0x3C:
	RJMP _0x25
_0x27:
; 0000 00BC 
; 0000 00BD                     break;
	RJMP _0x1D
; 0000 00BE 
; 0000 00BF                     case 3:
_0x24:
	CPI  R30,LOW(0x3)
	LDI  R26,HIGH(0x3)
	CPC  R31,R26
	BREQ PC+2
	RJMP _0x3E
; 0000 00C0                         lcd_clear();
	CALL _lcd_clear
; 0000 00C1                         lcd_gotoxy(6,0);
	LDI  R30,LOW(6)
	CALL SUBOPT_0x0
; 0000 00C2                         lcd_puts("LM35");
	__POINTW2MN _0x12,72
	CALL SUBOPT_0x7
; 0000 00C3                         lcd_gotoxy(0,1);
; 0000 00C4                         lcd_puts("Temperature:");
	__POINTW2MN _0x12,77
	CALL _lcd_puts
; 0000 00C5 
; 0000 00C6                         while(keypad_number != 13)
_0x3F:
	CPI  R19,13
	BREQ _0x41
; 0000 00C7                         {
; 0000 00C8                             inactivity_counter = 0;
	CLR  R8
	CLR  R9
; 0000 00C9                             keypad_number = keypad_init();
	RCALL _keypad_init
	MOV  R19,R30
; 0000 00CA 
; 0000 00CB                             adc_number = ADC_conversion();
	RCALL _ADC_conversion
	MOVW R16,R30
; 0000 00CC 
; 0000 00CD                             input_voltage = adc_number * ADC_Step;               //Vin -> float number
	CALL SUBOPT_0xA
	__GETD2N 0x3BA00000
	CALL __MULF12
	__PUTD1S 24
; 0000 00CE                             temp = input_voltage * 100;
	__GETD2S 24
	__GETD1N 0x42C80000
	CALL __MULF12
	__PUTD1S 20
; 0000 00CF 
; 0000 00D0                             sprintf(lcd_array , "    T: %4.2f   " , temp);
	CALL SUBOPT_0x4
	__POINTW1FN _0x0,122
	ST   -Y,R31
	ST   -Y,R30
	__GETD1S 24
	CALL SUBOPT_0xB
; 0000 00D1                             lcd_gotoxy(0,1);
	LDI  R30,LOW(0)
	CALL SUBOPT_0x1
; 0000 00D2                             lcd_puts(lcd_array);
	CALL SUBOPT_0x6
; 0000 00D3 
; 0000 00D4                         }
	RJMP _0x3F
_0x41:
; 0000 00D5                     break;
	RJMP _0x1D
; 0000 00D6 
; 0000 00D7                     case 4:
_0x3E:
	CPI  R30,LOW(0x4)
	LDI  R26,HIGH(0x4)
	CPC  R31,R26
	BREQ PC+2
	RJMP _0x42
; 0000 00D8                         lcd_clear();
	CALL SUBOPT_0x2
; 0000 00D9                         lcd_gotoxy(0,0);
; 0000 00DA                         lcd_puts("     Input:     ");
	__POINTW2MN _0x12,90
	CALL SUBOPT_0x7
; 0000 00DB                         lcd_gotoxy(0,1);
; 0000 00DC                         lcd_puts("   1  2  3  4   ");
	__POINTW2MN _0x12,107
	CALL _lcd_puts
; 0000 00DD 
; 0000 00DE                         while(keypad_number != 13)
_0x43:
	CPI  R19,13
	BRNE PC+2
	RJMP _0x45
; 0000 00DF                         {
; 0000 00E0 
; 0000 00E1                             unsigned long result = atol(RX_data_array);
; 0000 00E2 
; 0000 00E3                             inactivity_counter = 0;
	SBIW R28,4
;	input_voltage -> Y+28
;	temp -> Y+24
;	lcd_array -> Y+4
;	result -> Y+0
	LDI  R26,LOW(_RX_data_array)
	LDI  R27,HIGH(_RX_data_array)
	CALL _atol
	CALL __PUTD1S0
	CLR  R8
	CLR  R9
; 0000 00E4                             keypad_number = keypad_init();
	RCALL _keypad_init
	MOV  R19,R30
; 0000 00E5 
; 0000 00E6 
; 0000 00E7 
; 0000 00E8                             if(RX_flag == true)
	LDS  R26,_RX_flag
	CPI  R26,LOW(0x1)
	BREQ PC+2
	RJMP _0x46
; 0000 00E9                             {
; 0000 00EA                                 RX_flag = false;
	LDI  R30,LOW(0)
	STS  _RX_flag,R30
; 0000 00EB 
; 0000 00EC                                 if(result == 1)
	CALL SUBOPT_0xC
	CALL SUBOPT_0xD
	BRNE _0x47
; 0000 00ED                                 {
; 0000 00EE                                     //Buzzer On
; 0000 00EF                                     PORTA.7 = 1;
	SBI  0x1B,7
; 0000 00F0                                     lcd_clear();
	CALL SUBOPT_0x2
; 0000 00F1                                     lcd_gotoxy(0,0);
; 0000 00F2                                     lcd_puts("  Buzzer is On  ");
	__POINTW2MN _0x12,124
	CALL SUBOPT_0xE
; 0000 00F3                                     delay_ms(500);
; 0000 00F4                                     lcd_gotoxy(0,0);
; 0000 00F5                                     lcd_puts("     Input:     ");
	__POINTW2MN _0x12,141
	CALL SUBOPT_0x7
; 0000 00F6                                     lcd_gotoxy(0,1);
; 0000 00F7                                     lcd_puts("   1  2  3  4   ");
	__POINTW2MN _0x12,158
	CALL _lcd_puts
; 0000 00F8                                 }
; 0000 00F9                                 else if(result == 2)
	RJMP _0x4A
_0x47:
	CALL SUBOPT_0xC
	__CPD2N 0x2
	BRNE _0x4B
; 0000 00FA                                 {
; 0000 00FB                                     //Buzzer Off
; 0000 00FC                                     PORTA.7 = 0;
	CBI  0x1B,7
; 0000 00FD                                     lcd_clear();
	CALL SUBOPT_0x2
; 0000 00FE                                     lcd_gotoxy(0,0);
; 0000 00FF                                     lcd_puts("  Buzzer is Off  ");
	__POINTW2MN _0x12,175
	CALL SUBOPT_0xE
; 0000 0100                                     delay_ms(500);
; 0000 0101                                     lcd_gotoxy(0,0);
; 0000 0102                                     lcd_puts("     Input:     ");
	__POINTW2MN _0x12,193
	CALL SUBOPT_0x7
; 0000 0103                                     lcd_gotoxy(0,1);
; 0000 0104                                     lcd_puts("   1  2  3  4   ");
	__POINTW2MN _0x12,210
	CALL _lcd_puts
; 0000 0105                                 }
; 0000 0106                                 else if(result == 3)
	RJMP _0x4E
_0x4B:
	CALL SUBOPT_0xC
	__CPD2N 0x3
	BRNE _0x4F
; 0000 0107                                 {
; 0000 0108                                     //LCD Backlight Off
; 0000 0109                                     //lcd_clear();
; 0000 010A                                     PORTA.1 = 0;
	CBI  0x1B,1
; 0000 010B                                 }
; 0000 010C                                 else if(result == 4)
	RJMP _0x52
_0x4F:
	CALL SUBOPT_0xC
	__CPD2N 0x4
	BRNE _0x53
; 0000 010D                                 {
; 0000 010E                                     //LCD Backlight On
; 0000 010F                                     lcd_gotoxy(0,0);
	LDI  R30,LOW(0)
	CALL SUBOPT_0x0
; 0000 0110                                     lcd_puts("     Input:     ");
	__POINTW2MN _0x12,227
	CALL SUBOPT_0x7
; 0000 0111                                     lcd_gotoxy(0,1);
; 0000 0112                                     lcd_puts("   1  2  3  4   ");
	__POINTW2MN _0x12,244
	CALL _lcd_puts
; 0000 0113                                     PORTA.1 = 1;
	SBI  0x1B,1
; 0000 0114                                 }
; 0000 0115                                 else
	RJMP _0x56
_0x53:
; 0000 0116                                 {
; 0000 0117                                     //Error
; 0000 0118                                     lcd_clear();
	CALL SUBOPT_0x2
; 0000 0119                                     lcd_gotoxy(0,0);
; 0000 011A                                     lcd_puts("     Error     ");
	__POINTW2MN _0x12,261
	CALL SUBOPT_0x7
; 0000 011B                                     lcd_gotoxy(0,1);
; 0000 011C                                     lcd_puts("  Invalid Input ");
	__POINTW2MN _0x12,277
	CALL SUBOPT_0xE
; 0000 011D                                     delay_ms(500);
; 0000 011E                                     lcd_gotoxy(0,0);
; 0000 011F                                     lcd_puts("     Input:     ");
	__POINTW2MN _0x12,294
	CALL SUBOPT_0x7
; 0000 0120                                     lcd_gotoxy(0,1);
; 0000 0121                                     lcd_puts("   1  2  3  4   ");
	__POINTW2MN _0x12,311
	CALL _lcd_puts
; 0000 0122 
; 0000 0123                                     result = 0;
	LDI  R30,LOW(0)
	CALL __CLRD1S0
; 0000 0124                                 }
_0x56:
_0x52:
_0x4E:
_0x4A:
; 0000 0125 
; 0000 0126                             }
; 0000 0127                         }
_0x46:
	ADIW R28,4
	RJMP _0x43
_0x45:
; 0000 0128                     break;
	RJMP _0x1D
; 0000 0129 
; 0000 012A                     case 10:
_0x42:
	CPI  R30,LOW(0xA)
	LDI  R26,HIGH(0xA)
	CPC  R31,R26
	BRNE _0x57
; 0000 012B                     keypad_number = 13;
	LDI  R19,LOW(13)
; 0000 012C 
; 0000 012D 
; 0000 012E                     case 13:
	RJMP _0x58
_0x57:
	CPI  R30,LOW(0xD)
	LDI  R26,HIGH(0xD)
	CPC  R31,R26
	BRNE _0x59
_0x58:
; 0000 012F                         lcd_gotoxy(0,0);
	LDI  R30,LOW(0)
	CALL SUBOPT_0x0
; 0000 0130                         lcd_puts("      MENU      ");
	__POINTW2MN _0x12,328
	CALL SUBOPT_0x7
; 0000 0131                         lcd_gotoxy(0,1);
; 0000 0132                         lcd_puts(" 1)  2)   3)  4)");
	__POINTW2MN _0x12,345
	CALL _lcd_puts
; 0000 0133 
; 0000 0134                         //keypad_number = keypad_init();
; 0000 0135 
; 0000 0136                     break;
	RJMP _0x1D
; 0000 0137 
; 0000 0138                     case 0:
_0x59:
	SBIW R30,0
	BRNE _0x5B
; 0000 0139                         lcd_gotoxy(6,0);
	LDI  R30,LOW(6)
	CALL SUBOPT_0x0
; 0000 013A                         lcd_puts("MENU");
	__POINTW2MN _0x12,362
	CALL SUBOPT_0x7
; 0000 013B                         lcd_gotoxy(0,1);
; 0000 013C                         lcd_puts(" 1)  2)   3)  4)");
	__POINTW2MN _0x12,367
	CALL _lcd_puts
; 0000 013D                     break;
; 0000 013E 
; 0000 013F                     default:
_0x5B:
; 0000 0140                     break;
; 0000 0141 
; 0000 0142                 }
_0x1D:
; 0000 0143 
; 0000 0144 
; 0000 0145                 if(PINA.3 == 0 && PINA.4 == 0)
	SBIC 0x19,3
	RJMP _0x5D
	SBIS 0x19,4
	RJMP _0x5E
_0x5D:
	RJMP _0x5C
_0x5E:
; 0000 0146                 {
; 0000 0147                     reset_counter = 5;
	LDI  R30,LOW(5)
	MOV  R10,R30
; 0000 0148                     lcd_clear();
	CALL _lcd_clear
; 0000 0149                     while(reset_counter >= 0)
_0x5F:
	LDI  R30,LOW(0)
	CP   R10,R30
	BRLO _0x61
; 0000 014A                     {
; 0000 014B                         if(reset_counter >= 10)
	LDI  R30,LOW(10)
	CP   R10,R30
	BRLO _0x62
; 0000 014C                         {
; 0000 014D                             sprintf(lcd_array, "00:%2d" , reset_counter);
	CALL SUBOPT_0x4
	__POINTW1FN _0x0,279
	RJMP _0xEA
; 0000 014E                             lcd_gotoxy(5,0);
; 0000 014F                             lcd_puts(lcd_array);
; 0000 0150                         }
; 0000 0151                         else if(reset_counter < 10)
_0x62:
	LDI  R30,LOW(10)
	CP   R10,R30
	BRSH _0x64
; 0000 0152                         {
; 0000 0153                             sprintf(lcd_array, "00:0%d" , reset_counter);
	CALL SUBOPT_0x4
	__POINTW1FN _0x0,286
_0xEA:
	ST   -Y,R31
	ST   -Y,R30
	CALL SUBOPT_0xF
; 0000 0154                             lcd_gotoxy(5,0);
	LDI  R30,LOW(5)
	CALL SUBOPT_0x0
; 0000 0155                             lcd_puts(lcd_array);
	CALL SUBOPT_0x6
; 0000 0156                         }
; 0000 0157 
; 0000 0158                         if(reset_counter == 0)
_0x64:
	TST  R10
	BRNE _0x65
; 0000 0159                         {
; 0000 015A                             sprintf(lcd_array, "00:0%d" , reset_counter);
	CALL SUBOPT_0x4
	__POINTW1FN _0x0,286
	ST   -Y,R31
	ST   -Y,R30
	CALL SUBOPT_0xF
; 0000 015B                             lcd_gotoxy(5,0);
	LDI  R30,LOW(5)
	CALL SUBOPT_0x0
; 0000 015C                             lcd_puts(lcd_array);
	CALL SUBOPT_0x6
; 0000 015D                             lcd_gotoxy(5,1);
	LDI  R30,LOW(5)
	CALL SUBOPT_0x1
; 0000 015E                             lcd_puts("Restart");
	__POINTW2MN _0x12,384
	CALL _lcd_puts
; 0000 015F                             PORTA.7 = 1;
	SBI  0x1B,7
; 0000 0160                             delay_ms(1500);
	LDI  R26,LOW(1500)
	LDI  R27,HIGH(1500)
	CALL _delay_ms
; 0000 0161                             PORTA.7 = 0;
	CBI  0x1B,7
; 0000 0162                             //#asm("jmp 0x0000")
; 0000 0163 
; 0000 0164                             DDRA.0 = 1;
	SBI  0x1A,0
; 0000 0165                             PORTA.0 = 0;
	CBI  0x1B,0
; 0000 0166                         }
; 0000 0167                     }
_0x65:
	RJMP _0x5F
_0x61:
; 0000 0168 
; 0000 0169                 }
; 0000 016A 
; 0000 016B 
; 0000 016C                 if(inactivity_counter >= 10)
_0x5C:
	LDI  R30,LOW(10)
	LDI  R31,HIGH(10)
	CP   R8,R30
	CPC  R9,R31
	BRLO _0x6E
; 0000 016D                 {
; 0000 016E                     keeplooping = false;
	CLR  R11
; 0000 016F                     break;
	RJMP _0x18
; 0000 0170                 }
; 0000 0171             }
_0x6E:
	RJMP _0x16
_0x18:
; 0000 0172 
; 0000 0173             //original while codes
; 0000 0174 
; 0000 0175             keypad_number = keypad_init();
	RCALL _keypad_init
	MOV  R19,R30
; 0000 0176 
; 0000 0177             //----------------------------Sleep Mode----------------------------------
; 0000 0178 
; 0000 0179             if ((ss % 2) == 0)
	CALL SUBOPT_0x3
; 0000 017A             {
; 0000 017B             sprintf(lcd_array, "Time= %02d:%02d" , hh, mm);
; 0000 017C             lcd_gotoxy(2,0);
; 0000 017D             lcd_puts(lcd_array);
; 0000 017E             }
; 0000 017F             else
; 0000 0180             {
; 0000 0181             sprintf(lcd_array , "Time= %02d:%02d" , hh, mm);
_0xEB:
	MOVW R30,R28
	ST   -Y,R31
	ST   -Y,R30
	__POINTW1FN _0x0,40
	ST   -Y,R31
	ST   -Y,R30
	CALL SUBOPT_0x5
; 0000 0182             lcd_gotoxy(2,0);
	CALL SUBOPT_0x0
; 0000 0183             lcd_puts(lcd_array);
	CALL SUBOPT_0x6
; 0000 0184             }
; 0000 0185 
; 0000 0186             for(x ; x <= 7 ; x++)
	MOVW R30,R12
_0x72:
	LDI  R30,LOW(7)
	LDI  R31,HIGH(7)
	CP   R30,R12
	CPC  R31,R13
	BRLT _0x73
; 0000 0187             {
; 0000 0188             keypad_number = keypad_init();
	CALL SUBOPT_0x10
; 0000 0189             lcd_gotoxy(x,1);
; 0000 018A             lcd_puts(" Muhammad       ");
	__POINTW2MN _0x12,392
	CALL SUBOPT_0x11
; 0000 018B             delay_ms(100);
; 0000 018C             }
	MOVW R30,R12
	ADIW R30,1
	MOVW R12,R30
	RJMP _0x72
_0x73:
; 0000 018D 
; 0000 018E             for(x ; x >= 0 ; x--)
	MOVW R30,R12
_0x75:
	CLR  R0
	CP   R12,R0
	CPC  R13,R0
	BRLT _0x76
; 0000 018F             {
; 0000 0190             keypad_number = keypad_init();
	CALL SUBOPT_0x10
; 0000 0191             lcd_gotoxy(x,1);
; 0000 0192             lcd_puts("Muhammad    ");
	__POINTW2MN _0x12,409
	CALL SUBOPT_0x11
; 0000 0193             delay_ms(100);
; 0000 0194             }
	MOVW R30,R12
	SBIW R30,1
	MOVW R12,R30
	RJMP _0x75
_0x76:
; 0000 0195             //-----------------------------------------------------------------
; 0000 0196             keypad_number = keypad_init();
	RCALL _keypad_init
	MOV  R19,R30
; 0000 0197 
; 0000 0198             if(keypad_number == 10)
	CPI  R19,10
	BRNE _0x77
; 0000 0199             {
; 0000 019A                 inactivity_counter = 0;
	CLR  R8
	CLR  R9
; 0000 019B                 keeplooping = true;
	LDI  R30,LOW(1)
	MOV  R11,R30
; 0000 019C                 keypad_number = 13;
	LDI  R19,LOW(13)
; 0000 019D             }
; 0000 019E 
; 0000 019F 
; 0000 01A0     }
_0x77:
	RJMP _0x13
; 0000 01A1 }
_0x78:
	RJMP _0x78
; .FEND

	.DSEG
_0x12:
	.BYTE 0x1A6
;
;//--------------------------------------Keypad Initiation-------------------------------------------------
;unsigned char keypad_init(void)
; 0000 01A5 {

	.CSEG
_keypad_init:
; .FSTART _keypad_init
; 0000 01A6 
; 0000 01A7     R1 = 0; R2 = 1; R3 = 1; R4 = 1;
	CBI  0x15,0
	SBI  0x15,1
	CALL SUBOPT_0x12
; 0000 01A8     delay_ms(1);
; 0000 01A9     if(C1 == 0){while(C1 == 0){/*do nothing*/}number = 7;}
	SBIC 0x13,4
	RJMP _0x81
_0x82:
	SBIS 0x13,4
	RJMP _0x82
	LDI  R30,LOW(7)
	MOV  R5,R30
; 0000 01AA     if(C2 == 0){while(C2 == 0){/*do nothing*/}number = 8;}
_0x81:
	SBIC 0x13,5
	RJMP _0x85
_0x86:
	SBIS 0x13,5
	RJMP _0x86
	LDI  R30,LOW(8)
	MOV  R5,R30
; 0000 01AB     if(C3 == 0){while(C3 == 0){/*do nothing*/}number = 9;}
_0x85:
	SBIC 0x13,6
	RJMP _0x89
_0x8A:
	SBIS 0x13,6
	RJMP _0x8A
	LDI  R30,LOW(9)
	MOV  R5,R30
; 0000 01AC     if(C4 == 0){while(C4 == 0){/*do nothing*/}number = 10;}         //10 is set button
_0x89:
	SBIC 0x13,7
	RJMP _0x8D
_0x8E:
	SBIS 0x13,7
	RJMP _0x8E
	LDI  R30,LOW(10)
	MOV  R5,R30
; 0000 01AD 
; 0000 01AE 
; 0000 01AF 
; 0000 01B0     R1 = 1; R2 = 0; R3 = 1; R4 = 1;
_0x8D:
	SBI  0x15,0
	CBI  0x15,1
	CALL SUBOPT_0x12
; 0000 01B1     delay_ms(1);
; 0000 01B2     if(C1 == 0){while(C1 == 0){/*do nothing*/}number = 4;}
	SBIC 0x13,4
	RJMP _0x99
_0x9A:
	SBIS 0x13,4
	RJMP _0x9A
	LDI  R30,LOW(4)
	MOV  R5,R30
; 0000 01B3     if(C2 == 0){while(C2 == 0){/*do nothing*/}number = 5;}
_0x99:
	SBIC 0x13,5
	RJMP _0x9D
_0x9E:
	SBIS 0x13,5
	RJMP _0x9E
	LDI  R30,LOW(5)
	MOV  R5,R30
; 0000 01B4     if(C3 == 0){while(C3 == 0){/*do nothing*/}number = 6;}
_0x9D:
	SBIC 0x13,6
	RJMP _0xA1
_0xA2:
	SBIS 0x13,6
	RJMP _0xA2
	LDI  R30,LOW(6)
	MOV  R5,R30
; 0000 01B5     if(C4 == 0){while(C4 == 0){/*do nothing*/}number = 11;}         // 11 is ENT button
_0xA1:
	SBIC 0x13,7
	RJMP _0xA5
_0xA6:
	SBIS 0x13,7
	RJMP _0xA6
	LDI  R30,LOW(11)
	MOV  R5,R30
; 0000 01B6 
; 0000 01B7 
; 0000 01B8     R1 = 1; R2 = 1; R3 = 0; R4 = 1;
_0xA5:
	CALL SUBOPT_0x9
; 0000 01B9     delay_ms(1);
; 0000 01BA     if(C1 == 0){while(C1 == 0){/*do nothing*/}number = 1;}
	SBIC 0x13,4
	RJMP _0xB1
_0xB2:
	SBIS 0x13,4
	RJMP _0xB2
	LDI  R30,LOW(1)
	MOV  R5,R30
; 0000 01BB     if(C2 == 0){while(C2 == 0){/*do nothing*/}number = 2;}
_0xB1:
	SBIC 0x13,5
	RJMP _0xB5
_0xB6:
	SBIS 0x13,5
	RJMP _0xB6
	LDI  R30,LOW(2)
	MOV  R5,R30
; 0000 01BC     if(C3 == 0){while(C3 == 0){/*do nothing*/}number = 3;}
_0xB5:
	SBIC 0x13,6
	RJMP _0xB9
_0xBA:
	SBIS 0x13,6
	RJMP _0xBA
	LDI  R30,LOW(3)
	MOV  R5,R30
; 0000 01BD     if(C4 == 0){while(C4 == 0){/*do nothing*/}number = 12;}         //12 is DOWN button
_0xB9:
	SBIC 0x13,7
	RJMP _0xBD
_0xBE:
	SBIS 0x13,7
	RJMP _0xBE
	LDI  R30,LOW(12)
	MOV  R5,R30
; 0000 01BE 
; 0000 01BF 
; 0000 01C0     R1 = 1; R2 = 1; R3 = 1; R4 = 0;
_0xBD:
	CALL SUBOPT_0x8
; 0000 01C1     delay_ms(1);
; 0000 01C2     if(C1 == 0){while(C1 == 0){/*do nothing*/}number = 13;}         //13 is back button
	SBIC 0x13,4
	RJMP _0xC9
_0xCA:
	SBIS 0x13,4
	RJMP _0xCA
	LDI  R30,LOW(13)
	MOV  R5,R30
; 0000 01C3     if(C2 == 0){while(C2 == 0){/*do nothing*/}number = 0;}
_0xC9:
	SBIC 0x13,5
	RJMP _0xCD
_0xCE:
	SBIS 0x13,5
	RJMP _0xCE
	CLR  R5
; 0000 01C4     if(C3 == 0){while(C3 == 0){/*do nothing*/}number = 14;}         //14 is next button
_0xCD:
	SBIC 0x13,6
	RJMP _0xD1
_0xD2:
	SBIS 0x13,6
	RJMP _0xD2
	LDI  R30,LOW(14)
	MOV  R5,R30
; 0000 01C5     if(C4 == 0){while(C4 == 0){/*do nothing*/}number = 15;}         //15 is UP button
_0xD1:
	SBIC 0x13,7
	RJMP _0xD5
_0xD6:
	SBIS 0x13,7
	RJMP _0xD6
	LDI  R30,LOW(15)
	MOV  R5,R30
; 0000 01C6 
; 0000 01C7 
; 0000 01C8     return number;
_0xD5:
	MOV  R30,R5
	RET
; 0000 01C9 
; 0000 01CA }
; .FEND
;//--------------------------------------TimerCounter2-----------------------------------------------------
;void Timer2_init(void)
; 0000 01CD {
_Timer2_init:
; .FSTART _Timer2_init
; 0000 01CE     TCCR2 |= (1 << CS22) | (0 << CS21) | (1 << CS20);        //to have the prescaler as 1:128
	IN   R30,0x25
	ORI  R30,LOW(0x5)
	OUT  0x25,R30
; 0000 01CF                                                             //we leave COM bit as 0 as we do not have output
; 0000 01D0     TCCR2 |= (0 << WGM21) | (0 << WGM20);                   //normal mode
	IN   R30,0x25
	OUT  0x25,R30
; 0000 01D1 
; 0000 01D2 
; 0000 01D3     TCNT2 = 0;          //Ftimer2 -> 32.768 KHz / 128 = 0.256KHz
	LDI  R30,LOW(0)
	OUT  0x24,R30
; 0000 01D4                         //Ttimer2 -> 1 / 0.256 KHz = 3.90625 ms
; 0000 01D5                         //Tovf2 -> 256 * 3.90625 ms = 1000 ms
; 0000 01D6 
; 0000 01D7 
; 0000 01D8     TIMSK = (1 << TOIE2); //to enable interrupt at overflow.
	LDI  R30,LOW(64)
	OUT  0x39,R30
; 0000 01D9 
; 0000 01DA     ASSR = (1 << AS2);    //to enable second oscillator
	LDI  R30,LOW(8)
	OUT  0x22,R30
; 0000 01DB }
	RET
; .FEND
;interrupt[TIM2_OVF] void Interrupt(void)            //TimerCounter2 Intterupt for Real Time part
; 0000 01DD {
_Interrupt:
; .FSTART _Interrupt
	ST   -Y,R30
	ST   -Y,R31
	IN   R30,SREG
	ST   -Y,R30
; 0000 01DE         ss++;
	INC  R4
; 0000 01DF         if (ss >= 60)
	LDI  R30,LOW(60)
	CP   R4,R30
	BRLO _0xD9
; 0000 01E0         {
; 0000 01E1             ss = 0;
	CLR  R4
; 0000 01E2             mm++;
	INC  R7
; 0000 01E3         }
; 0000 01E4         else if (mm >= 60)
	RJMP _0xDA
_0xD9:
	LDI  R30,LOW(60)
	CP   R7,R30
	BRLO _0xDB
; 0000 01E5         {
; 0000 01E6             mm = 0;
	CLR  R7
; 0000 01E7             hh++;
	INC  R6
; 0000 01E8         }
; 0000 01E9         else if (hh >= 24)
	RJMP _0xDC
_0xDB:
	LDI  R30,LOW(24)
	CP   R6,R30
	BRLO _0xDD
; 0000 01EA         {
; 0000 01EB             hh = 0;
	CLR  R6
; 0000 01EC         }
; 0000 01ED         //each 1 msecond interrupt occurs
; 0000 01EE 
; 0000 01EF         inactivity_counter++;
_0xDD:
_0xDC:
_0xDA:
	MOVW R30,R8
	ADIW R30,1
	MOVW R8,R30
; 0000 01F0 
; 0000 01F1         reset_counter--;
	DEC  R10
; 0000 01F2 
; 0000 01F3 }
	LD   R30,Y+
	OUT  SREG,R30
	LD   R31,Y+
	LD   R30,Y+
	RETI
; .FEND
;//--------------------------------------Motor Direction---------------------------------------------------
;void Timer1_init(void)
; 0000 01F6 {
_Timer1_init:
; .FSTART _Timer1_init
; 0000 01F7     DDRD |= (1 << DDD4) | (1 << DDD5);                  //the pins of OC1B OC1A
	IN   R30,0x11
	ORI  R30,LOW(0x30)
	OUT  0x11,R30
; 0000 01F8 
; 0000 01F9     TCCR1A |= (1 << WGM11) | (0 << WGM10);            //waveform generation mode 14
	IN   R30,0x2F
	ORI  R30,2
	OUT  0x2F,R30
; 0000 01FA     TCCR1B |= (1 << WGM13) | (1 << WGM12);
	IN   R30,0x2E
	ORI  R30,LOW(0x18)
	OUT  0x2E,R30
; 0000 01FB 
; 0000 01FC     TCCR1A |= (1 << COM1A1) | (1 << COM1B1) | (0 << COM1A0) | (0 << COM1B0);    //clear on compare match set at bottom
	IN   R30,0x2F
	ORI  R30,LOW(0xA0)
	OUT  0x2F,R30
; 0000 01FD 
; 0000 01FE     TCCR1B |= (0 << CS12) | (1 << CS11) | (0 << CS10);                          //PS 1:8
	IN   R30,0x2E
	ORI  R30,2
	OUT  0x2E,R30
; 0000 01FF 
; 0000 0200     ICR1_access(10000);                                     //50Hz frequency
	LDI  R26,LOW(10000)
	LDI  R27,HIGH(10000)
	RCALL _ICR1_access
; 0000 0201 
; 0000 0202     OCR1A_access(servo_pos_min);
	LDI  R26,LOW(500)
	LDI  R27,HIGH(500)
	RCALL _OCR1A_access
; 0000 0203     OCR1B_access(servo_pos_min);
	LDI  R26,LOW(500)
	LDI  R27,HIGH(500)
	RCALL _OCR1B_access
; 0000 0204     TCNT1_access(0);
	LDI  R26,LOW(0)
	LDI  R27,0
	RCALL _TCNT1_access
; 0000 0205 }
	RET
; .FEND
;
;void ICR1_access(unsigned int input_data)
; 0000 0208 {
_ICR1_access:
; .FSTART _ICR1_access
; 0000 0209     unsigned char interrupt_status = 0;
; 0000 020A     interrupt_status = SREG;            //to store the mode of SREG
	CALL SUBOPT_0x13
;	input_data -> Y+1
;	interrupt_status -> R17
; 0000 020B 
; 0000 020C     #asm("CLI")                         //disable global interrupt
	CLI
; 0000 020D 
; 0000 020E     ICR1H = (unsigned char) (input_data >> 8);  //most 8 significant bits will be stored in ICR1H
	LDD  R30,Y+2
	ANDI R31,HIGH(0x0)
	OUT  0x27,R30
; 0000 020F     ICR1L = (unsigned char) input_data;         //least 8 significant bits will be stored in ICR1L
	LDD  R30,Y+1
	OUT  0x26,R30
; 0000 0210 
; 0000 0211 
; 0000 0212     SREG = interrupt_status;
	OUT  0x3F,R17
; 0000 0213 
; 0000 0214 
; 0000 0215 }
	JMP  _0x20C0007
; .FEND
;
;void OCR1A_access(unsigned int input_data)
; 0000 0218 {
_OCR1A_access:
; .FSTART _OCR1A_access
; 0000 0219     unsigned char interrupt_status = 0;
; 0000 021A     interrupt_status = SREG;            //to store the mode of SREG
	CALL SUBOPT_0x13
;	input_data -> Y+1
;	interrupt_status -> R17
; 0000 021B 
; 0000 021C     #asm("CLI")                         //disable global interrupt
	CLI
; 0000 021D 
; 0000 021E     OCR1A = input_data;                 //16 bit access available
	LDD  R30,Y+1
	LDD  R31,Y+1+1
	OUT  0x2A+1,R31
	OUT  0x2A,R30
; 0000 021F 
; 0000 0220 
; 0000 0221     SREG = interrupt_status;
	OUT  0x3F,R17
; 0000 0222 
; 0000 0223 
; 0000 0224 }
	JMP  _0x20C0007
; .FEND
;
;void OCR1B_access(unsigned int input_data)
; 0000 0227 {
_OCR1B_access:
; .FSTART _OCR1B_access
; 0000 0228     unsigned char interrupt_status = 0;
; 0000 0229     interrupt_status = SREG;            //to store the mode of SREG
	CALL SUBOPT_0x13
;	input_data -> Y+1
;	interrupt_status -> R17
; 0000 022A 
; 0000 022B     #asm("CLI")                         //disable global interrupt
	CLI
; 0000 022C 
; 0000 022D     OCR1B = input_data;
	LDD  R30,Y+1
	LDD  R31,Y+1+1
	OUT  0x28+1,R31
	OUT  0x28,R30
; 0000 022E 
; 0000 022F 
; 0000 0230     SREG = interrupt_status;
	OUT  0x3F,R17
; 0000 0231 
; 0000 0232 
; 0000 0233 }
	RJMP _0x20C0007
; .FEND
;
;void TCNT1_access(unsigned int input_data)
; 0000 0236 {
_TCNT1_access:
; .FSTART _TCNT1_access
; 0000 0237     unsigned char interrupt_status = 0;
; 0000 0238     interrupt_status = SREG;            //to store the mode of SREG
	CALL SUBOPT_0x13
;	input_data -> Y+1
;	interrupt_status -> R17
; 0000 0239 
; 0000 023A     #asm("CLI")                         //disable global interrupt
	CLI
; 0000 023B 
; 0000 023C     TCNT1 = input_data;
	LDD  R30,Y+1
	LDD  R31,Y+1+1
	OUT  0x2C+1,R31
	OUT  0x2C,R30
; 0000 023D 
; 0000 023E 
; 0000 023F     SREG = interrupt_status;
	OUT  0x3F,R17
; 0000 0240 
; 0000 0241 }
	RJMP _0x20C0007
; .FEND
;//--------------------------------------LM35--------------------------------------------------------------
;void ADC_init(void)
; 0000 0244 {
_ADC_init:
; .FSTART _ADC_init
; 0000 0245     ADMUX |= (0 << MUX0) | (1 << MUX1) | (1 << MUX2) | (0 << MUX3);         //single Ended Input ADC6
	IN   R30,0x7
	ORI  R30,LOW(0x6)
	OUT  0x7,R30
; 0000 0246     ADMUX |= (1 << REFS0) | (0 << REFS1);               //Reference voltage is supplied with AVCC
	SBI  0x7,6
; 0000 0247 
; 0000 0248     ADCSRA |= (0 << ADPS0) | (1 << ADPS1) | (1 << ADPS2);           //prescaler of 64 -> 4000/64 (50KHz-200KHz)
	IN   R30,0x6
	ORI  R30,LOW(0x6)
	OUT  0x6,R30
; 0000 0249 
; 0000 024A     ADCSRA |= (1 << ADEN);              //ADC Enable
	SBI  0x6,7
; 0000 024B }
	RET
; .FEND
;
;unsigned int ADC_conversion(void)
; 0000 024E {
_ADC_conversion:
; .FSTART _ADC_conversion
; 0000 024F     unsigned int adc_result;
; 0000 0250     unsigned char sreg_status;         //because 16bit access is necessary
; 0000 0251 
; 0000 0252     ADCSRA |= (1 << ADSC);              //start conversion
	CALL __SAVELOCR4
;	adc_result -> R16,R17
;	sreg_status -> R19
	SBI  0x6,6
; 0000 0253 
; 0000 0254     while((ADCSRA & (1 << ADIF)) == 0)
_0xDE:
	SBIS 0x6,4
; 0000 0255     {
; 0000 0256         //Do nothing
; 0000 0257     }
	RJMP _0xDE
; 0000 0258 
; 0000 0259     ADCSRA |= (1 << ADIF);              //clear the flag of conversion
	SBI  0x6,4
; 0000 025A 
; 0000 025B     sreg_status = SREG;
	IN   R19,63
; 0000 025C     #asm("CLI")
	CLI
; 0000 025D 
; 0000 025E     adc_result = ADCW;
	__INWR 16,17,4
; 0000 025F 
; 0000 0260     SREG = sreg_status;
	OUT  0x3F,R19
; 0000 0261 
; 0000 0262     return adc_result;
	MOVW R30,R16
	CALL __LOADLOCR4
	ADIW R28,4
	RET
; 0000 0263 }
; .FEND
;//--------------------------------------UART--------------------------------------------------------------
;void UART_init(void)
; 0000 0266 {
_UART_init:
; .FSTART _UART_init
; 0000 0267     UCSRA = 0x00;
	LDI  R30,LOW(0)
	OUT  0xB,R30
; 0000 0268 
; 0000 0269     UCSRB |= (0 << UCSZ2);                  //UCSZ2:0 is defined to have 8bit frame size
	IN   R30,0xA
	OUT  0xA,R30
; 0000 026A     UCSRB |= (1 << TXEN) | (1 << RXEN);     //Transmitter and Receiver enabled
	IN   R30,0xA
	ORI  R30,LOW(0x18)
	OUT  0xA,R30
; 0000 026B     UCSRB |= (1 << RXCIE);                   //Enable interrupt of Receiving data
	SBI  0xA,7
; 0000 026C 
; 0000 026D     UCSRC |= (1 << UCSZ0) | (1 << UCSZ1);
	IN   R30,0x20
	ORI  R30,LOW(0x6)
	OUT  0x20,R30
; 0000 026E     UCSRC |= (1 << USBS);                   //to set stop bit as 1 bit
	IN   R30,0x20
	ORI  R30,8
	OUT  0x20,R30
; 0000 026F     UCSRC |= (0 << UMSEL);                  //Asynchronous mode
	IN   R30,0x20
	OUT  0x20,R30
; 0000 0270 
; 0000 0271     UBRRH = 0;
	LDI  R30,LOW(0)
	OUT  0x20,R30
; 0000 0272     UBRRL = 25;                             //because we want the baud rate to be 9600 (Baud rate = Fosc / 16*(UBRR+1))
	LDI  R30,LOW(25)
	OUT  0x9,R30
; 0000 0273 }
	RET
; .FEND
;
;void UART_write(unsigned char input_data)
; 0000 0276 {
; 0000 0277     UDR = input_data;
;	input_data -> Y+0
; 0000 0278 
; 0000 0279     while((UCSRA & (1 << TXC)) == 0)
; 0000 027A     {
; 0000 027B         //Do nothing till the Transmission is completed
; 0000 027C     }
; 0000 027D 
; 0000 027E     UCSRA |= (1 << TXC);        //Clear by writing a 1 to its bit location (it can be cleared when an interrupt occurs)
; 0000 027F }
;
;unsigned char UART_read(void)
; 0000 0282 {
; 0000 0283     while((UCSRA & (1 << RXC)) == 0)
; 0000 0284     {
; 0000 0285         //Do nothing till the Receive is completed
; 0000 0286     }
; 0000 0287 
; 0000 0288     return UDR;
; 0000 0289 }
;
;interrupt[12] void UART_RX_interrupt(void)
; 0000 028C {
_UART_RX_interrupt:
; .FSTART _UART_RX_interrupt
	ST   -Y,R26
	ST   -Y,R30
	ST   -Y,R31
	IN   R30,SREG
	ST   -Y,R30
; 0000 028D     RX_data = UDR;
	IN   R30,0xC
	STS  _RX_data,R30
; 0000 028E 
; 0000 028F     if(RX_data != '\r')
	LDS  R26,_RX_data
	CPI  R26,LOW(0xD)
	BREQ _0xE7
; 0000 0290     {
; 0000 0291         RX_data_array[RX_data_index] = RX_data;
	LDS  R30,_RX_data_index
	LDI  R31,0
	SUBI R30,LOW(-_RX_data_array)
	SBCI R31,HIGH(-_RX_data_array)
	STD  Z+0,R26
; 0000 0292         RX_data_index++;
	LDS  R30,_RX_data_index
	SUBI R30,-LOW(1)
	STS  _RX_data_index,R30
; 0000 0293     }
; 0000 0294     else
	RJMP _0xE8
_0xE7:
; 0000 0295     {
; 0000 0296         RX_data_array[RX_data_index] = '\0';
	LDS  R30,_RX_data_index
	LDI  R31,0
	SUBI R30,LOW(-_RX_data_array)
	SBCI R31,HIGH(-_RX_data_array)
	LDI  R26,LOW(0)
	STD  Z+0,R26
; 0000 0297         RX_data_index = 0;
	LDI  R30,LOW(0)
	STS  _RX_data_index,R30
; 0000 0298         RX_flag = true;
	LDI  R30,LOW(1)
	STS  _RX_flag,R30
; 0000 0299     }
_0xE8:
; 0000 029A }
	LD   R30,Y+
	OUT  SREG,R30
	LD   R31,Y+
	LD   R30,Y+
	LD   R26,Y+
	RETI
; .FEND
;
	#ifndef __SLEEP_DEFINED__
	#define __SLEEP_DEFINED__
	.EQU __se_bit=0x40
	.EQU __sm_mask=0xB0
	.EQU __sm_powerdown=0x20
	.EQU __sm_powersave=0x30
	.EQU __sm_standby=0xA0
	.EQU __sm_ext_standby=0xB0
	.EQU __sm_adc_noise_red=0x10
	.SET power_ctrl_reg=mcucr
	#endif

	.DSEG

	.CSEG
__lcd_write_nibble_G100:
; .FSTART __lcd_write_nibble_G100
	ST   -Y,R26
	IN   R30,0x18
	ANDI R30,LOW(0xF)
	MOV  R26,R30
	LD   R30,Y
	ANDI R30,LOW(0xF0)
	OR   R30,R26
	OUT  0x18,R30
	__DELAY_USB 7
	SBI  0x18,2
	__DELAY_USB 7
	CBI  0x18,2
	__DELAY_USB 7
	RJMP _0x20C0006
; .FEND
__lcd_write_data:
; .FSTART __lcd_write_data
	ST   -Y,R26
	LD   R26,Y
	RCALL __lcd_write_nibble_G100
    ld    r30,y
    swap  r30
    st    y,r30
	LD   R26,Y
	RCALL __lcd_write_nibble_G100
	__DELAY_USB 67
	RJMP _0x20C0006
; .FEND
_lcd_gotoxy:
; .FSTART _lcd_gotoxy
	ST   -Y,R26
	LD   R30,Y
	LDI  R31,0
	SUBI R30,LOW(-__base_y_G100)
	SBCI R31,HIGH(-__base_y_G100)
	LD   R30,Z
	LDD  R26,Y+1
	ADD  R26,R30
	RCALL __lcd_write_data
	LDD  R30,Y+1
	STS  __lcd_x,R30
	LD   R30,Y
	STS  __lcd_y,R30
	ADIW R28,2
	RET
; .FEND
_lcd_clear:
; .FSTART _lcd_clear
	LDI  R26,LOW(2)
	CALL SUBOPT_0x14
	LDI  R26,LOW(12)
	RCALL __lcd_write_data
	LDI  R26,LOW(1)
	CALL SUBOPT_0x14
	LDI  R30,LOW(0)
	STS  __lcd_y,R30
	STS  __lcd_x,R30
	RET
; .FEND
_lcd_putchar:
; .FSTART _lcd_putchar
	ST   -Y,R26
	LD   R26,Y
	CPI  R26,LOW(0xA)
	BREQ _0x2000005
	LDS  R30,__lcd_maxx
	LDS  R26,__lcd_x
	CP   R26,R30
	BRLO _0x2000004
_0x2000005:
	LDI  R30,LOW(0)
	ST   -Y,R30
	LDS  R26,__lcd_y
	SUBI R26,-LOW(1)
	STS  __lcd_y,R26
	RCALL _lcd_gotoxy
	LD   R26,Y
	CPI  R26,LOW(0xA)
	BRNE _0x2000007
	RJMP _0x20C0006
_0x2000007:
_0x2000004:
	LDS  R30,__lcd_x
	SUBI R30,-LOW(1)
	STS  __lcd_x,R30
	SBI  0x18,0
	LD   R26,Y
	RCALL __lcd_write_data
	CBI  0x18,0
	RJMP _0x20C0006
; .FEND
_lcd_puts:
; .FSTART _lcd_puts
	ST   -Y,R27
	ST   -Y,R26
	ST   -Y,R17
_0x2000008:
	LDD  R26,Y+1
	LDD  R27,Y+1+1
	LD   R30,X+
	STD  Y+1,R26
	STD  Y+1+1,R27
	MOV  R17,R30
	CPI  R30,0
	BREQ _0x200000A
	MOV  R26,R17
	RCALL _lcd_putchar
	RJMP _0x2000008
_0x200000A:
_0x20C0007:
	LDD  R17,Y+0
	ADIW R28,3
	RET
; .FEND
_lcd_init:
; .FSTART _lcd_init
	ST   -Y,R26
	IN   R30,0x17
	ORI  R30,LOW(0xF0)
	OUT  0x17,R30
	SBI  0x17,2
	SBI  0x17,0
	SBI  0x17,1
	CBI  0x18,2
	CBI  0x18,0
	CBI  0x18,1
	LD   R30,Y
	STS  __lcd_maxx,R30
	SUBI R30,-LOW(128)
	__PUTB1MN __base_y_G100,2
	LD   R30,Y
	SUBI R30,-LOW(192)
	__PUTB1MN __base_y_G100,3
	LDI  R26,LOW(20)
	LDI  R27,0
	CALL _delay_ms
	CALL SUBOPT_0x15
	CALL SUBOPT_0x15
	CALL SUBOPT_0x15
	LDI  R26,LOW(32)
	RCALL __lcd_write_nibble_G100
	__DELAY_USB 133
	LDI  R26,LOW(40)
	RCALL __lcd_write_data
	LDI  R26,LOW(4)
	RCALL __lcd_write_data
	LDI  R26,LOW(133)
	RCALL __lcd_write_data
	LDI  R26,LOW(6)
	RCALL __lcd_write_data
	RCALL _lcd_clear
_0x20C0006:
	ADIW R28,1
	RET
; .FEND
	#ifndef __SLEEP_DEFINED__
	#define __SLEEP_DEFINED__
	.EQU __se_bit=0x40
	.EQU __sm_mask=0xB0
	.EQU __sm_powerdown=0x20
	.EQU __sm_powersave=0x30
	.EQU __sm_standby=0xA0
	.EQU __sm_ext_standby=0xB0
	.EQU __sm_adc_noise_red=0x10
	.SET power_ctrl_reg=mcucr
	#endif

	.CSEG
_put_buff_G101:
; .FSTART _put_buff_G101
	ST   -Y,R27
	ST   -Y,R26
	ST   -Y,R17
	ST   -Y,R16
	LDD  R26,Y+2
	LDD  R27,Y+2+1
	ADIW R26,2
	CALL __GETW1P
	SBIW R30,0
	BREQ _0x2020010
	LDD  R26,Y+2
	LDD  R27,Y+2+1
	ADIW R26,4
	CALL __GETW1P
	MOVW R16,R30
	SBIW R30,0
	BREQ _0x2020012
	__CPWRN 16,17,2
	BRLO _0x2020013
	MOVW R30,R16
	SBIW R30,1
	MOVW R16,R30
	__PUTW1SNS 2,4
_0x2020012:
	LDD  R26,Y+2
	LDD  R27,Y+2+1
	ADIW R26,2
	CALL SUBOPT_0x16
	SBIW R30,1
	LDD  R26,Y+4
	STD  Z+0,R26
_0x2020013:
	LDD  R26,Y+2
	LDD  R27,Y+2+1
	CALL __GETW1P
	TST  R31
	BRMI _0x2020014
	CALL SUBOPT_0x16
_0x2020014:
	RJMP _0x2020015
_0x2020010:
	LDD  R26,Y+2
	LDD  R27,Y+2+1
	LDI  R30,LOW(65535)
	LDI  R31,HIGH(65535)
	ST   X+,R30
	ST   X,R31
_0x2020015:
	LDD  R17,Y+1
	LDD  R16,Y+0
	ADIW R28,5
	RET
; .FEND
__ftoe_G101:
; .FSTART __ftoe_G101
	CALL SUBOPT_0x17
	LDI  R30,LOW(128)
	STD  Y+2,R30
	LDI  R30,LOW(63)
	STD  Y+3,R30
	CALL __SAVELOCR4
	LDD  R30,Y+14
	LDD  R31,Y+14+1
	CPI  R30,LOW(0xFFFF)
	LDI  R26,HIGH(0xFFFF)
	CPC  R31,R26
	BRNE _0x2020019
	LDD  R30,Y+8
	LDD  R31,Y+8+1
	ST   -Y,R31
	ST   -Y,R30
	__POINTW2FN _0x2020000,0
	CALL _strcpyf
	RJMP _0x20C0005
_0x2020019:
	CPI  R30,LOW(0x7FFF)
	LDI  R26,HIGH(0x7FFF)
	CPC  R31,R26
	BRNE _0x2020018
	LDD  R30,Y+8
	LDD  R31,Y+8+1
	ST   -Y,R31
	ST   -Y,R30
	__POINTW2FN _0x2020000,1
	CALL _strcpyf
	RJMP _0x20C0005
_0x2020018:
	LDD  R26,Y+11
	CPI  R26,LOW(0x7)
	BRLO _0x202001B
	LDI  R30,LOW(6)
	STD  Y+11,R30
_0x202001B:
	LDD  R17,Y+11
_0x202001C:
	MOV  R30,R17
	SUBI R17,1
	CPI  R30,0
	BREQ _0x202001E
	CALL SUBOPT_0x18
	RJMP _0x202001C
_0x202001E:
	__GETD1S 12
	CALL __CPD10
	BRNE _0x202001F
	LDI  R19,LOW(0)
	CALL SUBOPT_0x18
	RJMP _0x2020020
_0x202001F:
	LDD  R19,Y+11
	CALL SUBOPT_0x19
	BREQ PC+2
	BRCC PC+2
	RJMP _0x2020021
	CALL SUBOPT_0x18
_0x2020022:
	CALL SUBOPT_0x19
	BRLO _0x2020024
	CALL SUBOPT_0x1A
	CALL SUBOPT_0x1B
	RJMP _0x2020022
_0x2020024:
	RJMP _0x2020025
_0x2020021:
_0x2020026:
	CALL SUBOPT_0x19
	BRSH _0x2020028
	CALL SUBOPT_0x1A
	CALL SUBOPT_0x1C
	CALL SUBOPT_0x1D
	SUBI R19,LOW(1)
	RJMP _0x2020026
_0x2020028:
	CALL SUBOPT_0x18
_0x2020025:
	__GETD1S 12
	CALL SUBOPT_0x1E
	CALL SUBOPT_0x1D
	CALL SUBOPT_0x19
	BRLO _0x2020029
	CALL SUBOPT_0x1A
	CALL SUBOPT_0x1B
_0x2020029:
_0x2020020:
	LDI  R17,LOW(0)
_0x202002A:
	LDD  R30,Y+11
	CP   R30,R17
	BRLO _0x202002C
	__GETD2S 4
	CALL SUBOPT_0x1F
	CALL SUBOPT_0x1E
	MOVW R26,R30
	MOVW R24,R22
	CALL _floor
	__PUTD1S 4
	CALL SUBOPT_0x1A
	CALL __DIVF21
	CALL __CFD1U
	MOV  R16,R30
	CALL SUBOPT_0x20
	CALL SUBOPT_0x21
	CLR  R31
	CLR  R22
	CLR  R23
	CALL __CDF1
	__GETD2S 4
	CALL __MULF12
	CALL SUBOPT_0x1A
	CALL SUBOPT_0x22
	CALL SUBOPT_0x1D
	MOV  R30,R17
	SUBI R17,-1
	CPI  R30,0
	BRNE _0x202002A
	CALL SUBOPT_0x20
	LDI  R30,LOW(46)
	ST   X,R30
	RJMP _0x202002A
_0x202002C:
	CALL SUBOPT_0x23
	SBIW R30,1
	LDD  R26,Y+10
	STD  Z+0,R26
	CPI  R19,0
	BRGE _0x202002E
	NEG  R19
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	LDI  R30,LOW(45)
	RJMP _0x2020113
_0x202002E:
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	LDI  R30,LOW(43)
_0x2020113:
	ST   X,R30
	CALL SUBOPT_0x23
	CALL SUBOPT_0x23
	SBIW R30,1
	MOVW R22,R30
	MOV  R26,R19
	LDI  R30,LOW(10)
	CALL __DIVB21
	SUBI R30,-LOW(48)
	MOVW R26,R22
	ST   X,R30
	CALL SUBOPT_0x23
	SBIW R30,1
	MOVW R22,R30
	MOV  R26,R19
	LDI  R30,LOW(10)
	CALL __MODB21
	SUBI R30,-LOW(48)
	MOVW R26,R22
	ST   X,R30
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	LDI  R30,LOW(0)
	ST   X,R30
_0x20C0005:
	CALL __LOADLOCR4
	ADIW R28,16
	RET
; .FEND
__print_G101:
; .FSTART __print_G101
	ST   -Y,R27
	ST   -Y,R26
	SBIW R28,63
	SBIW R28,17
	CALL __SAVELOCR6
	LDI  R17,0
	__GETW1SX 88
	STD  Y+8,R30
	STD  Y+8+1,R31
	__GETW1SX 86
	STD  Y+6,R30
	STD  Y+6+1,R31
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	LDI  R30,LOW(0)
	LDI  R31,HIGH(0)
	ST   X+,R30
	ST   X,R31
_0x2020030:
	MOVW R26,R28
	SUBI R26,LOW(-(92))
	SBCI R27,HIGH(-(92))
	CALL SUBOPT_0x16
	SBIW R30,1
	LPM  R30,Z
	MOV  R18,R30
	CPI  R30,0
	BRNE PC+2
	RJMP _0x2020032
	MOV  R30,R17
	CPI  R30,0
	BRNE _0x2020036
	CPI  R18,37
	BRNE _0x2020037
	LDI  R17,LOW(1)
	RJMP _0x2020038
_0x2020037:
	CALL SUBOPT_0x24
_0x2020038:
	RJMP _0x2020035
_0x2020036:
	CPI  R30,LOW(0x1)
	BRNE _0x2020039
	CPI  R18,37
	BRNE _0x202003A
	CALL SUBOPT_0x24
	RJMP _0x2020114
_0x202003A:
	LDI  R17,LOW(2)
	LDI  R30,LOW(0)
	STD  Y+21,R30
	LDI  R16,LOW(0)
	CPI  R18,45
	BRNE _0x202003B
	LDI  R16,LOW(1)
	RJMP _0x2020035
_0x202003B:
	CPI  R18,43
	BRNE _0x202003C
	LDI  R30,LOW(43)
	STD  Y+21,R30
	RJMP _0x2020035
_0x202003C:
	CPI  R18,32
	BRNE _0x202003D
	LDI  R30,LOW(32)
	STD  Y+21,R30
	RJMP _0x2020035
_0x202003D:
	RJMP _0x202003E
_0x2020039:
	CPI  R30,LOW(0x2)
	BRNE _0x202003F
_0x202003E:
	LDI  R21,LOW(0)
	LDI  R17,LOW(3)
	CPI  R18,48
	BRNE _0x2020040
	ORI  R16,LOW(128)
	RJMP _0x2020035
_0x2020040:
	RJMP _0x2020041
_0x202003F:
	CPI  R30,LOW(0x3)
	BRNE _0x2020042
_0x2020041:
	CPI  R18,48
	BRLO _0x2020044
	CPI  R18,58
	BRLO _0x2020045
_0x2020044:
	RJMP _0x2020043
_0x2020045:
	LDI  R26,LOW(10)
	MUL  R21,R26
	MOV  R21,R0
	MOV  R30,R18
	SUBI R30,LOW(48)
	ADD  R21,R30
	RJMP _0x2020035
_0x2020043:
	LDI  R20,LOW(0)
	CPI  R18,46
	BRNE _0x2020046
	LDI  R17,LOW(4)
	RJMP _0x2020035
_0x2020046:
	RJMP _0x2020047
_0x2020042:
	CPI  R30,LOW(0x4)
	BRNE _0x2020049
	CPI  R18,48
	BRLO _0x202004B
	CPI  R18,58
	BRLO _0x202004C
_0x202004B:
	RJMP _0x202004A
_0x202004C:
	ORI  R16,LOW(32)
	LDI  R26,LOW(10)
	MUL  R20,R26
	MOV  R20,R0
	MOV  R30,R18
	SUBI R30,LOW(48)
	ADD  R20,R30
	RJMP _0x2020035
_0x202004A:
_0x2020047:
	CPI  R18,108
	BRNE _0x202004D
	ORI  R16,LOW(2)
	LDI  R17,LOW(5)
	RJMP _0x2020035
_0x202004D:
	RJMP _0x202004E
_0x2020049:
	CPI  R30,LOW(0x5)
	BREQ PC+2
	RJMP _0x2020035
_0x202004E:
	MOV  R30,R18
	CPI  R30,LOW(0x63)
	BRNE _0x2020053
	CALL SUBOPT_0x25
	CALL SUBOPT_0x26
	CALL SUBOPT_0x25
	LDD  R26,Z+4
	ST   -Y,R26
	CALL SUBOPT_0x27
	RJMP _0x2020054
_0x2020053:
	CPI  R30,LOW(0x45)
	BREQ _0x2020057
	CPI  R30,LOW(0x65)
	BRNE _0x2020058
_0x2020057:
	RJMP _0x2020059
_0x2020058:
	CPI  R30,LOW(0x66)
	BREQ PC+2
	RJMP _0x202005A
_0x2020059:
	MOVW R30,R28
	ADIW R30,22
	STD  Y+14,R30
	STD  Y+14+1,R31
	CALL SUBOPT_0x28
	CALL __GETD1P
	CALL SUBOPT_0x29
	CALL SUBOPT_0x2A
	LDD  R26,Y+13
	TST  R26
	BRMI _0x202005B
	LDD  R26,Y+21
	CPI  R26,LOW(0x2B)
	BREQ _0x202005D
	CPI  R26,LOW(0x20)
	BREQ _0x202005F
	RJMP _0x2020060
_0x202005B:
	CALL SUBOPT_0x2B
	CALL __ANEGF1
	CALL SUBOPT_0x29
	LDI  R30,LOW(45)
	STD  Y+21,R30
_0x202005D:
	SBRS R16,7
	RJMP _0x2020061
	LDD  R30,Y+21
	ST   -Y,R30
	CALL SUBOPT_0x27
	RJMP _0x2020062
_0x2020061:
_0x202005F:
	LDD  R30,Y+14
	LDD  R31,Y+14+1
	ADIW R30,1
	STD  Y+14,R30
	STD  Y+14+1,R31
	SBIW R30,1
	LDD  R26,Y+21
	STD  Z+0,R26
_0x2020062:
_0x2020060:
	SBRS R16,5
	LDI  R20,LOW(6)
	CPI  R18,102
	BRNE _0x2020064
	CALL SUBOPT_0x2B
	CALL __PUTPARD1
	ST   -Y,R20
	LDD  R26,Y+19
	LDD  R27,Y+19+1
	CALL _ftoa
	RJMP _0x2020065
_0x2020064:
	CALL SUBOPT_0x2B
	CALL __PUTPARD1
	ST   -Y,R20
	ST   -Y,R18
	LDD  R26,Y+20
	LDD  R27,Y+20+1
	RCALL __ftoe_G101
_0x2020065:
	MOVW R30,R28
	ADIW R30,22
	CALL SUBOPT_0x2C
	RJMP _0x2020066
_0x202005A:
	CPI  R30,LOW(0x73)
	BRNE _0x2020068
	CALL SUBOPT_0x2A
	CALL SUBOPT_0x2D
	CALL SUBOPT_0x2C
	RJMP _0x2020069
_0x2020068:
	CPI  R30,LOW(0x70)
	BRNE _0x202006B
	CALL SUBOPT_0x2A
	CALL SUBOPT_0x2D
	STD  Y+14,R30
	STD  Y+14+1,R31
	LDD  R26,Y+14
	LDD  R27,Y+14+1
	CALL _strlenf
	MOV  R17,R30
	ORI  R16,LOW(8)
_0x2020069:
	ANDI R16,LOW(127)
	CPI  R20,0
	BREQ _0x202006D
	CP   R20,R17
	BRLO _0x202006E
_0x202006D:
	RJMP _0x202006C
_0x202006E:
	MOV  R17,R20
_0x202006C:
_0x2020066:
	LDI  R20,LOW(0)
	LDI  R30,LOW(0)
	STD  Y+20,R30
	LDI  R19,LOW(0)
	RJMP _0x202006F
_0x202006B:
	CPI  R30,LOW(0x64)
	BREQ _0x2020072
	CPI  R30,LOW(0x69)
	BRNE _0x2020073
_0x2020072:
	ORI  R16,LOW(4)
	RJMP _0x2020074
_0x2020073:
	CPI  R30,LOW(0x75)
	BRNE _0x2020075
_0x2020074:
	LDI  R30,LOW(10)
	STD  Y+20,R30
	SBRS R16,1
	RJMP _0x2020076
	__GETD1N 0x3B9ACA00
	CALL SUBOPT_0x2E
	LDI  R17,LOW(10)
	RJMP _0x2020077
_0x2020076:
	__GETD1N 0x2710
	CALL SUBOPT_0x2E
	LDI  R17,LOW(5)
	RJMP _0x2020077
_0x2020075:
	CPI  R30,LOW(0x58)
	BRNE _0x2020079
	ORI  R16,LOW(8)
	RJMP _0x202007A
_0x2020079:
	CPI  R30,LOW(0x78)
	BREQ PC+2
	RJMP _0x20200B8
_0x202007A:
	LDI  R30,LOW(16)
	STD  Y+20,R30
	SBRS R16,1
	RJMP _0x202007C
	__GETD1N 0x10000000
	CALL SUBOPT_0x2E
	LDI  R17,LOW(8)
	RJMP _0x2020077
_0x202007C:
	__GETD1N 0x1000
	CALL SUBOPT_0x2E
	LDI  R17,LOW(4)
_0x2020077:
	CPI  R20,0
	BREQ _0x202007D
	ANDI R16,LOW(127)
	RJMP _0x202007E
_0x202007D:
	LDI  R20,LOW(1)
_0x202007E:
	SBRS R16,1
	RJMP _0x202007F
	CALL SUBOPT_0x2A
	CALL SUBOPT_0x28
	ADIW R26,4
	CALL __GETD1P
	RJMP _0x2020115
_0x202007F:
	SBRS R16,2
	RJMP _0x2020081
	CALL SUBOPT_0x2A
	CALL SUBOPT_0x2D
	CALL __CWD1
	RJMP _0x2020115
_0x2020081:
	CALL SUBOPT_0x2A
	CALL SUBOPT_0x2D
	CLR  R22
	CLR  R23
_0x2020115:
	__PUTD1S 10
	SBRS R16,2
	RJMP _0x2020083
	LDD  R26,Y+13
	TST  R26
	BRPL _0x2020084
	CALL SUBOPT_0x2B
	CALL __ANEGD1
	CALL SUBOPT_0x29
	LDI  R30,LOW(45)
	STD  Y+21,R30
_0x2020084:
	LDD  R30,Y+21
	CPI  R30,0
	BREQ _0x2020085
	SUBI R17,-LOW(1)
	SUBI R20,-LOW(1)
	RJMP _0x2020086
_0x2020085:
	ANDI R16,LOW(251)
_0x2020086:
_0x2020083:
	MOV  R19,R20
_0x202006F:
	SBRC R16,0
	RJMP _0x2020087
_0x2020088:
	CP   R17,R21
	BRSH _0x202008B
	CP   R19,R21
	BRLO _0x202008C
_0x202008B:
	RJMP _0x202008A
_0x202008C:
	SBRS R16,7
	RJMP _0x202008D
	SBRS R16,2
	RJMP _0x202008E
	ANDI R16,LOW(251)
	LDD  R18,Y+21
	SUBI R17,LOW(1)
	RJMP _0x202008F
_0x202008E:
	LDI  R18,LOW(48)
_0x202008F:
	RJMP _0x2020090
_0x202008D:
	LDI  R18,LOW(32)
_0x2020090:
	CALL SUBOPT_0x24
	SUBI R21,LOW(1)
	RJMP _0x2020088
_0x202008A:
_0x2020087:
_0x2020091:
	CP   R17,R20
	BRSH _0x2020093
	ORI  R16,LOW(16)
	SBRS R16,2
	RJMP _0x2020094
	CALL SUBOPT_0x2F
	BREQ _0x2020095
	SUBI R21,LOW(1)
_0x2020095:
	SUBI R17,LOW(1)
	SUBI R20,LOW(1)
_0x2020094:
	LDI  R30,LOW(48)
	ST   -Y,R30
	CALL SUBOPT_0x27
	CPI  R21,0
	BREQ _0x2020096
	SUBI R21,LOW(1)
_0x2020096:
	SUBI R20,LOW(1)
	RJMP _0x2020091
_0x2020093:
	MOV  R19,R17
	LDD  R30,Y+20
	CPI  R30,0
	BRNE _0x2020097
_0x2020098:
	CPI  R19,0
	BREQ _0x202009A
	SBRS R16,3
	RJMP _0x202009B
	LDD  R30,Y+14
	LDD  R31,Y+14+1
	LPM  R18,Z+
	STD  Y+14,R30
	STD  Y+14+1,R31
	RJMP _0x202009C
_0x202009B:
	LDD  R26,Y+14
	LDD  R27,Y+14+1
	LD   R18,X+
	STD  Y+14,R26
	STD  Y+14+1,R27
_0x202009C:
	CALL SUBOPT_0x24
	CPI  R21,0
	BREQ _0x202009D
	SUBI R21,LOW(1)
_0x202009D:
	SUBI R19,LOW(1)
	RJMP _0x2020098
_0x202009A:
	RJMP _0x202009E
_0x2020097:
_0x20200A0:
	CALL SUBOPT_0x30
	CALL __DIVD21U
	MOV  R18,R30
	CPI  R18,10
	BRLO _0x20200A2
	SBRS R16,3
	RJMP _0x20200A3
	SUBI R18,-LOW(55)
	RJMP _0x20200A4
_0x20200A3:
	SUBI R18,-LOW(87)
_0x20200A4:
	RJMP _0x20200A5
_0x20200A2:
	SUBI R18,-LOW(48)
_0x20200A5:
	SBRC R16,4
	RJMP _0x20200A7
	CPI  R18,49
	BRSH _0x20200A9
	__GETD2S 16
	CALL SUBOPT_0xD
	BRNE _0x20200A8
_0x20200A9:
	RJMP _0x20200AB
_0x20200A8:
	CP   R20,R19
	BRSH _0x2020116
	CP   R21,R19
	BRLO _0x20200AE
	SBRS R16,0
	RJMP _0x20200AF
_0x20200AE:
	RJMP _0x20200AD
_0x20200AF:
	LDI  R18,LOW(32)
	SBRS R16,7
	RJMP _0x20200B0
_0x2020116:
	LDI  R18,LOW(48)
_0x20200AB:
	ORI  R16,LOW(16)
	SBRS R16,2
	RJMP _0x20200B1
	CALL SUBOPT_0x2F
	BREQ _0x20200B2
	SUBI R21,LOW(1)
_0x20200B2:
_0x20200B1:
_0x20200B0:
_0x20200A7:
	CALL SUBOPT_0x24
	CPI  R21,0
	BREQ _0x20200B3
	SUBI R21,LOW(1)
_0x20200B3:
_0x20200AD:
	SUBI R19,LOW(1)
	CALL SUBOPT_0x30
	CALL __MODD21U
	CALL SUBOPT_0x29
	LDD  R30,Y+20
	__GETD2S 16
	CLR  R31
	CLR  R22
	CLR  R23
	CALL __DIVD21U
	CALL SUBOPT_0x2E
	__GETD1S 16
	CALL __CPD10
	BREQ _0x20200A1
	RJMP _0x20200A0
_0x20200A1:
_0x202009E:
	SBRS R16,0
	RJMP _0x20200B4
_0x20200B5:
	CPI  R21,0
	BREQ _0x20200B7
	SUBI R21,LOW(1)
	LDI  R30,LOW(32)
	ST   -Y,R30
	CALL SUBOPT_0x27
	RJMP _0x20200B5
_0x20200B7:
_0x20200B4:
_0x20200B8:
_0x2020054:
_0x2020114:
	LDI  R17,LOW(0)
_0x2020035:
	RJMP _0x2020030
_0x2020032:
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	CALL __GETW1P
	CALL __LOADLOCR6
	ADIW R28,63
	ADIW R28,31
	RET
; .FEND
_sprintf:
; .FSTART _sprintf
	PUSH R15
	MOV  R15,R24
	SBIW R28,6
	CALL __SAVELOCR4
	CALL SUBOPT_0x31
	SBIW R30,0
	BRNE _0x20200B9
	LDI  R30,LOW(65535)
	LDI  R31,HIGH(65535)
	RJMP _0x20C0004
_0x20200B9:
	MOVW R26,R28
	ADIW R26,6
	CALL __ADDW2R15
	MOVW R16,R26
	CALL SUBOPT_0x31
	STD  Y+6,R30
	STD  Y+6+1,R31
	LDI  R30,LOW(0)
	STD  Y+8,R30
	STD  Y+8+1,R30
	MOVW R26,R28
	ADIW R26,10
	CALL __ADDW2R15
	CALL __GETW1P
	ST   -Y,R31
	ST   -Y,R30
	ST   -Y,R17
	ST   -Y,R16
	LDI  R30,LOW(_put_buff_G101)
	LDI  R31,HIGH(_put_buff_G101)
	ST   -Y,R31
	ST   -Y,R30
	MOVW R26,R28
	ADIW R26,10
	RCALL __print_G101
	MOVW R18,R30
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	LDI  R30,LOW(0)
	ST   X,R30
	MOVW R30,R18
_0x20C0004:
	CALL __LOADLOCR4
	ADIW R28,10
	POP  R15
	RET
; .FEND

	.CSEG
_strcpyf:
; .FSTART _strcpyf
	ST   -Y,R27
	ST   -Y,R26
    ld   r30,y+
    ld   r31,y+
    ld   r26,y+
    ld   r27,y+
    movw r24,r26
strcpyf0:
	lpm  r0,z+
    st   x+,r0
    tst  r0
    brne strcpyf0
    movw r30,r24
    ret
; .FEND
_strlen:
; .FSTART _strlen
	ST   -Y,R27
	ST   -Y,R26
    ld   r26,y+
    ld   r27,y+
    clr  r30
    clr  r31
strlen0:
    ld   r22,x+
    tst  r22
    breq strlen1
    adiw r30,1
    rjmp strlen0
strlen1:
    ret
; .FEND
_strlenf:
; .FSTART _strlenf
	ST   -Y,R27
	ST   -Y,R26
    clr  r26
    clr  r27
    ld   r30,y+
    ld   r31,y+
strlenf0:
	lpm  r0,z+
    tst  r0
    breq strlenf1
    adiw r26,1
    rjmp strlenf0
strlenf1:
    movw r30,r26
    ret
; .FEND

	.CSEG
_atol:
; .FSTART _atol
	ST   -Y,R27
	ST   -Y,R26
    ldd  r27,y+1
    ld   r26,y
__atol0:
    ld   r30,x
    push r26
	MOV  R26,R30
	CALL _isspace
    pop  r26
    tst  r30
    breq __atol1
    adiw r26,1
    rjmp __atol0
__atol1:
    clt
    ld   r30,x
    cpi  r30,'-'
    brne __atol2
    set
    rjmp __atol3
__atol2:
    cpi  r30,'+'
    brne __atol4
__atol3:
    adiw r26,1
__atol4:
    clr  r0
    clr  r1
    clr  r24
    clr  r25
__atol5:
    ld   r30,x
    push r26
	MOV  R26,R30
	CALL _isdigit
    pop  r26
    tst  r30
    breq __atol6
    movw r30,r0
    movw r22,r24
    rcall __atol8
    rcall __atol8
    add  r0,r30
    adc  r1,r31
    adc  r24,r22
    adc  r25,r23
    rcall __atol8
    ld   r30,x+
    clr  r31
    subi r30,'0'
    add  r0,r30
    adc  r1,r31
    adc  r24,r31
    adc  r25,r31
    rjmp __atol5
__atol6:
    movw r30,r0
    movw r22,r24
    brtc __atol7
    com  r30
    com  r31
    com  r22
    com  r23
    clr  r24
    adiw r30,1
    adc  r22,r24
    adc  r23,r24
__atol7:
    adiw r28,2
    ret

__atol8:
    lsl  r0
    rol  r1
    rol  r24
    rol  r25
    ret
; .FEND
_ftoa:
; .FSTART _ftoa
	CALL SUBOPT_0x17
	LDI  R30,LOW(0)
	STD  Y+2,R30
	LDI  R30,LOW(63)
	STD  Y+3,R30
	ST   -Y,R17
	ST   -Y,R16
	LDD  R30,Y+11
	LDD  R31,Y+11+1
	CPI  R30,LOW(0xFFFF)
	LDI  R26,HIGH(0xFFFF)
	CPC  R31,R26
	BRNE _0x206000D
	CALL SUBOPT_0x32
	__POINTW2FN _0x2060000,0
	CALL _strcpyf
	RJMP _0x20C0003
_0x206000D:
	CPI  R30,LOW(0x7FFF)
	LDI  R26,HIGH(0x7FFF)
	CPC  R31,R26
	BRNE _0x206000C
	CALL SUBOPT_0x32
	__POINTW2FN _0x2060000,1
	CALL _strcpyf
	RJMP _0x20C0003
_0x206000C:
	LDD  R26,Y+12
	TST  R26
	BRPL _0x206000F
	__GETD1S 9
	CALL __ANEGF1
	CALL SUBOPT_0x33
	CALL SUBOPT_0x34
	LDI  R30,LOW(45)
	ST   X,R30
_0x206000F:
	LDD  R26,Y+8
	CPI  R26,LOW(0x7)
	BRLO _0x2060010
	LDI  R30,LOW(6)
	STD  Y+8,R30
_0x2060010:
	LDD  R17,Y+8
_0x2060011:
	MOV  R30,R17
	SUBI R17,1
	CPI  R30,0
	BREQ _0x2060013
	CALL SUBOPT_0x35
	CALL SUBOPT_0x1F
	CALL SUBOPT_0x36
	RJMP _0x2060011
_0x2060013:
	CALL SUBOPT_0x37
	CALL __ADDF12
	CALL SUBOPT_0x33
	LDI  R17,LOW(0)
	__GETD1N 0x3F800000
	CALL SUBOPT_0x36
_0x2060014:
	CALL SUBOPT_0x37
	CALL __CMPF12
	BRLO _0x2060016
	CALL SUBOPT_0x35
	CALL SUBOPT_0x1C
	CALL SUBOPT_0x36
	SUBI R17,-LOW(1)
	CPI  R17,39
	BRLO _0x2060017
	CALL SUBOPT_0x32
	__POINTW2FN _0x2060000,5
	CALL _strcpyf
	RJMP _0x20C0003
_0x2060017:
	RJMP _0x2060014
_0x2060016:
	CPI  R17,0
	BRNE _0x2060018
	CALL SUBOPT_0x34
	LDI  R30,LOW(48)
	ST   X,R30
	RJMP _0x2060019
_0x2060018:
_0x206001A:
	MOV  R30,R17
	SUBI R17,1
	CPI  R30,0
	BREQ _0x206001C
	CALL SUBOPT_0x35
	CALL SUBOPT_0x1F
	CALL SUBOPT_0x1E
	MOVW R26,R30
	MOVW R24,R22
	CALL _floor
	CALL SUBOPT_0x36
	CALL SUBOPT_0x37
	CALL __DIVF21
	CALL __CFD1U
	MOV  R16,R30
	CALL SUBOPT_0x34
	CALL SUBOPT_0x21
	LDI  R31,0
	CALL SUBOPT_0x35
	CALL SUBOPT_0xA
	CALL __MULF12
	CALL SUBOPT_0x38
	CALL SUBOPT_0x22
	CALL SUBOPT_0x33
	RJMP _0x206001A
_0x206001C:
_0x2060019:
	LDD  R30,Y+8
	CPI  R30,0
	BREQ _0x20C0002
	CALL SUBOPT_0x34
	LDI  R30,LOW(46)
	ST   X,R30
_0x206001E:
	LDD  R30,Y+8
	SUBI R30,LOW(1)
	STD  Y+8,R30
	SUBI R30,-LOW(1)
	BREQ _0x2060020
	CALL SUBOPT_0x38
	CALL SUBOPT_0x1C
	CALL SUBOPT_0x33
	__GETD1S 9
	CALL __CFD1U
	MOV  R16,R30
	CALL SUBOPT_0x34
	CALL SUBOPT_0x21
	LDI  R31,0
	CALL SUBOPT_0x38
	CALL SUBOPT_0xA
	CALL SUBOPT_0x22
	CALL SUBOPT_0x33
	RJMP _0x206001E
_0x2060020:
_0x20C0002:
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	LDI  R30,LOW(0)
	ST   X,R30
_0x20C0003:
	LDD  R17,Y+1
	LDD  R16,Y+0
	ADIW R28,13
	RET
; .FEND

	.DSEG

	.CSEG

	.CSEG
_isdigit:
; .FSTART _isdigit
	ST   -Y,R26
    ldi  r30,1
    ld   r31,y+
    cpi  r31,'0'
    brlo isdigit0
    cpi  r31,'9'+1
    brlo isdigit1
isdigit0:
    clr  r30
isdigit1:
    ret
; .FEND
_isspace:
; .FSTART _isspace
	ST   -Y,R26
    ldi  r30,1
    ld   r31,y+
    cpi  r31,' '
    breq isspace1
    cpi  r31,9
    brlo isspace0
    cpi  r31,13+1
    brlo isspace1
isspace0:
    clr  r30
isspace1:
    ret
; .FEND

	.CSEG
_ftrunc:
; .FSTART _ftrunc
	CALL __PUTPARD2
   ldd  r23,y+3
   ldd  r22,y+2
   ldd  r31,y+1
   ld   r30,y
   bst  r23,7
   lsl  r23
   sbrc r22,7
   sbr  r23,1
   mov  r25,r23
   subi r25,0x7e
   breq __ftrunc0
   brcs __ftrunc0
   cpi  r25,24
   brsh __ftrunc1
   clr  r26
   clr  r27
   clr  r24
__ftrunc2:
   sec
   ror  r24
   ror  r27
   ror  r26
   dec  r25
   brne __ftrunc2
   and  r30,r26
   and  r31,r27
   and  r22,r24
   rjmp __ftrunc1
__ftrunc0:
   clt
   clr  r23
   clr  r30
   clr  r31
   clr  r22
__ftrunc1:
   cbr  r22,0x80
   lsr  r23
   brcc __ftrunc3
   sbr  r22,0x80
__ftrunc3:
   bld  r23,7
   ld   r26,y+
   ld   r27,y+
   ld   r24,y+
   ld   r25,y+
   cp   r30,r26
   cpc  r31,r27
   cpc  r22,r24
   cpc  r23,r25
   bst  r25,7
   ret
; .FEND
_floor:
; .FSTART _floor
	CALL __PUTPARD2
	RCALL SUBOPT_0xC
	CALL _ftrunc
	CALL __PUTD1S0
    brne __floor1
__floor0:
	CALL __GETD1S0
	RJMP _0x20C0001
__floor1:
    brtc __floor0
	CALL __GETD1S0
	__GETD2N 0x3F800000
	CALL __SUBF12
_0x20C0001:
	ADIW R28,4
	RET
; .FEND

	.DSEG
_RX_data:
	.BYTE 0x1
_RX_flag:
	.BYTE 0x1
_RX_data_array:
	.BYTE 0x1
_RX_data_index:
	.BYTE 0x1
__base_y_G100:
	.BYTE 0x4
__lcd_x:
	.BYTE 0x1
__lcd_y:
	.BYTE 0x1
__lcd_maxx:
	.BYTE 0x1
__seed_G103:
	.BYTE 0x4

	.CSEG
;OPTIMIZER ADDED SUBROUTINE, CALLED 17 TIMES, CODE SIZE REDUCTION:29 WORDS
SUBOPT_0x0:
	ST   -Y,R30
	LDI  R26,LOW(0)
	JMP  _lcd_gotoxy

;OPTIMIZER ADDED SUBROUTINE, CALLED 14 TIMES, CODE SIZE REDUCTION:23 WORDS
SUBOPT_0x1:
	ST   -Y,R30
	LDI  R26,LOW(1)
	JMP  _lcd_gotoxy

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:9 WORDS
SUBOPT_0x2:
	CALL _lcd_clear
	LDI  R30,LOW(0)
	RJMP SUBOPT_0x0

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x3:
	MOV  R26,R4
	CLR  R27
	LDI  R30,LOW(2)
	LDI  R31,HIGH(2)
	CALL __MODW21
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 6 TIMES, CODE SIZE REDUCTION:7 WORDS
SUBOPT_0x4:
	MOVW R30,R28
	ST   -Y,R31
	ST   -Y,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:12 WORDS
SUBOPT_0x5:
	MOV  R30,R6
	CLR  R31
	CLR  R22
	CLR  R23
	CALL __PUTPARD1
	MOV  R30,R7
	CLR  R31
	CLR  R22
	CLR  R23
	CALL __PUTPARD1
	LDI  R24,8
	CALL _sprintf
	ADIW R28,12
	LDI  R30,LOW(2)
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x6:
	MOVW R26,R28
	JMP  _lcd_puts

;OPTIMIZER ADDED SUBROUTINE, CALLED 10 TIMES, CODE SIZE REDUCTION:24 WORDS
SUBOPT_0x7:
	CALL _lcd_puts
	LDI  R30,LOW(0)
	RJMP SUBOPT_0x1

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x8:
	SBI  0x15,0
	SBI  0x15,1
	SBI  0x15,2
	CBI  0x15,3
	LDI  R26,LOW(1)
	LDI  R27,0
	JMP  _delay_ms

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x9:
	SBI  0x15,0
	SBI  0x15,1
	CBI  0x15,2
	SBI  0x15,3
	LDI  R26,LOW(1)
	LDI  R27,0
	JMP  _delay_ms

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0xA:
	CALL __CWD1
	CALL __CDF1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0xB:
	CALL __PUTPARD1
	LDI  R24,4
	CALL _sprintf
	ADIW R28,8
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0xC:
	CALL __GETD2S0
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:2 WORDS
SUBOPT_0xD:
	__CPD2N 0x1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:11 WORDS
SUBOPT_0xE:
	CALL _lcd_puts
	LDI  R26,LOW(500)
	LDI  R27,HIGH(500)
	CALL _delay_ms
	LDI  R30,LOW(0)
	RJMP SUBOPT_0x0

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0xF:
	MOV  R30,R10
	CLR  R31
	CLR  R22
	CLR  R23
	RJMP SUBOPT_0xB

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:2 WORDS
SUBOPT_0x10:
	CALL _keypad_init
	MOV  R19,R30
	ST   -Y,R12
	LDI  R26,LOW(1)
	JMP  _lcd_gotoxy

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x11:
	CALL _lcd_puts
	LDI  R26,LOW(100)
	LDI  R27,0
	JMP  _delay_ms

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x12:
	SBI  0x15,2
	SBI  0x15,3
	LDI  R26,LOW(1)
	LDI  R27,0
	JMP  _delay_ms

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:6 WORDS
SUBOPT_0x13:
	ST   -Y,R27
	ST   -Y,R26
	ST   -Y,R17
	LDI  R17,0
	IN   R17,63
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x14:
	CALL __lcd_write_data
	LDI  R26,LOW(3)
	LDI  R27,0
	JMP  _delay_ms

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x15:
	LDI  R26,LOW(48)
	CALL __lcd_write_nibble_G100
	__DELAY_USB 133
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x16:
	LD   R30,X+
	LD   R31,X+
	ADIW R30,1
	ST   -X,R31
	ST   -X,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:2 WORDS
SUBOPT_0x17:
	ST   -Y,R27
	ST   -Y,R26
	SBIW R28,4
	LDI  R30,LOW(0)
	ST   Y,R30
	STD  Y+1,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:33 WORDS
SUBOPT_0x18:
	__GETD2S 4
	__GETD1N 0x41200000
	CALL __MULF12
	__PUTD1S 4
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:21 WORDS
SUBOPT_0x19:
	__GETD1S 4
	__GETD2S 12
	CALL __CMPF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x1A:
	__GETD2S 12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:6 WORDS
SUBOPT_0x1B:
	__GETD1N 0x3DCCCCCD
	CALL __MULF12
	__PUTD1S 12
	SUBI R19,-LOW(1)
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x1C:
	__GETD1N 0x41200000
	CALL __MULF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x1D:
	__PUTD1S 12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x1E:
	__GETD2N 0x3F000000
	CALL __ADDF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x1F:
	__GETD1N 0x3DCCCCCD
	CALL __MULF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x20:
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	ADIW R26,1
	STD  Y+8,R26
	STD  Y+8+1,R27
	SBIW R26,1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x21:
	MOV  R30,R16
	SUBI R30,-LOW(48)
	ST   X,R30
	MOV  R30,R16
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x22:
	CALL __SWAPD12
	CALL __SUBF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:6 WORDS
SUBOPT_0x23:
	LDD  R30,Y+8
	LDD  R31,Y+8+1
	ADIW R30,1
	STD  Y+8,R30
	STD  Y+8+1,R31
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:13 WORDS
SUBOPT_0x24:
	ST   -Y,R18
	LDD  R26,Y+7
	LDD  R27,Y+7+1
	LDD  R30,Y+9
	LDD  R31,Y+9+1
	ICALL
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 8 TIMES, CODE SIZE REDUCTION:25 WORDS
SUBOPT_0x25:
	__GETW1SX 90
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 7 TIMES, CODE SIZE REDUCTION:21 WORDS
SUBOPT_0x26:
	SBIW R30,4
	__PUTW1SX 90
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:6 WORDS
SUBOPT_0x27:
	LDD  R26,Y+7
	LDD  R27,Y+7+1
	LDD  R30,Y+9
	LDD  R31,Y+9+1
	ICALL
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 6 TIMES, CODE SIZE REDUCTION:17 WORDS
SUBOPT_0x28:
	__GETW2SX 90
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x29:
	__PUTD1S 10
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 6 TIMES, CODE SIZE REDUCTION:7 WORDS
SUBOPT_0x2A:
	RCALL SUBOPT_0x25
	RJMP SUBOPT_0x26

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x2B:
	__GETD1S 10
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:2 WORDS
SUBOPT_0x2C:
	STD  Y+14,R30
	STD  Y+14+1,R31
	LDD  R26,Y+14
	LDD  R27,Y+14+1
	CALL _strlen
	MOV  R17,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:6 WORDS
SUBOPT_0x2D:
	RCALL SUBOPT_0x28
	ADIW R26,4
	CALL __GETW1P
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x2E:
	__PUTD1S 16
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:12 WORDS
SUBOPT_0x2F:
	ANDI R16,LOW(251)
	LDD  R30,Y+21
	ST   -Y,R30
	__GETW2SX 87
	__GETW1SX 89
	ICALL
	CPI  R21,0
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x30:
	__GETD1S 16
	__GETD2S 10
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x31:
	MOVW R26,R28
	ADIW R26,12
	CALL __ADDW2R15
	CALL __GETW1P
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x32:
	LDD  R30,Y+6
	LDD  R31,Y+6+1
	ST   -Y,R31
	ST   -Y,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x33:
	__PUTD1S 9
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:13 WORDS
SUBOPT_0x34:
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	ADIW R26,1
	STD  Y+6,R26
	STD  Y+6+1,R27
	SBIW R26,1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x35:
	__GETD2S 2
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x36:
	__PUTD1S 2
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:9 WORDS
SUBOPT_0x37:
	__GETD1S 2
	__GETD2S 9
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x38:
	__GETD2S 9
	RET


	.CSEG
_delay_ms:
	adiw r26,0
	breq __delay_ms1
__delay_ms0:
	__DELAY_USW 0x3E8
	wdr
	sbiw r26,1
	brne __delay_ms0
__delay_ms1:
	ret

__ANEGF1:
	SBIW R30,0
	SBCI R22,0
	SBCI R23,0
	BREQ __ANEGF10
	SUBI R23,0x80
__ANEGF10:
	RET

__ROUND_REPACK:
	TST  R21
	BRPL __REPACK
	CPI  R21,0x80
	BRNE __ROUND_REPACK0
	SBRS R30,0
	RJMP __REPACK
__ROUND_REPACK0:
	ADIW R30,1
	ADC  R22,R25
	ADC  R23,R25
	BRVS __REPACK1

__REPACK:
	LDI  R21,0x80
	EOR  R21,R23
	BRNE __REPACK0
	PUSH R21
	RJMP __ZERORES
__REPACK0:
	CPI  R21,0xFF
	BREQ __REPACK1
	LSL  R22
	LSL  R0
	ROR  R21
	ROR  R22
	MOV  R23,R21
	RET
__REPACK1:
	PUSH R21
	TST  R0
	BRMI __REPACK2
	RJMP __MAXRES
__REPACK2:
	RJMP __MINRES

__UNPACK:
	LDI  R21,0x80
	MOV  R1,R25
	AND  R1,R21
	LSL  R24
	ROL  R25
	EOR  R25,R21
	LSL  R21
	ROR  R24

__UNPACK1:
	LDI  R21,0x80
	MOV  R0,R23
	AND  R0,R21
	LSL  R22
	ROL  R23
	EOR  R23,R21
	LSL  R21
	ROR  R22
	RET

__CFD1U:
	SET
	RJMP __CFD1U0
__CFD1:
	CLT
__CFD1U0:
	PUSH R21
	RCALL __UNPACK1
	CPI  R23,0x80
	BRLO __CFD10
	CPI  R23,0xFF
	BRCC __CFD10
	RJMP __ZERORES
__CFD10:
	LDI  R21,22
	SUB  R21,R23
	BRPL __CFD11
	NEG  R21
	CPI  R21,8
	BRTC __CFD19
	CPI  R21,9
__CFD19:
	BRLO __CFD17
	SER  R30
	SER  R31
	SER  R22
	LDI  R23,0x7F
	BLD  R23,7
	RJMP __CFD15
__CFD17:
	CLR  R23
	TST  R21
	BREQ __CFD15
__CFD18:
	LSL  R30
	ROL  R31
	ROL  R22
	ROL  R23
	DEC  R21
	BRNE __CFD18
	RJMP __CFD15
__CFD11:
	CLR  R23
__CFD12:
	CPI  R21,8
	BRLO __CFD13
	MOV  R30,R31
	MOV  R31,R22
	MOV  R22,R23
	SUBI R21,8
	RJMP __CFD12
__CFD13:
	TST  R21
	BREQ __CFD15
__CFD14:
	LSR  R23
	ROR  R22
	ROR  R31
	ROR  R30
	DEC  R21
	BRNE __CFD14
__CFD15:
	TST  R0
	BRPL __CFD16
	RCALL __ANEGD1
__CFD16:
	POP  R21
	RET

__CDF1U:
	SET
	RJMP __CDF1U0
__CDF1:
	CLT
__CDF1U0:
	SBIW R30,0
	SBCI R22,0
	SBCI R23,0
	BREQ __CDF10
	CLR  R0
	BRTS __CDF11
	TST  R23
	BRPL __CDF11
	COM  R0
	RCALL __ANEGD1
__CDF11:
	MOV  R1,R23
	LDI  R23,30
	TST  R1
__CDF12:
	BRMI __CDF13
	DEC  R23
	LSL  R30
	ROL  R31
	ROL  R22
	ROL  R1
	RJMP __CDF12
__CDF13:
	MOV  R30,R31
	MOV  R31,R22
	MOV  R22,R1
	PUSH R21
	RCALL __REPACK
	POP  R21
__CDF10:
	RET

__SWAPACC:
	PUSH R20
	MOVW R20,R30
	MOVW R30,R26
	MOVW R26,R20
	MOVW R20,R22
	MOVW R22,R24
	MOVW R24,R20
	MOV  R20,R0
	MOV  R0,R1
	MOV  R1,R20
	POP  R20
	RET

__UADD12:
	ADD  R30,R26
	ADC  R31,R27
	ADC  R22,R24
	RET

__NEGMAN1:
	COM  R30
	COM  R31
	COM  R22
	SUBI R30,-1
	SBCI R31,-1
	SBCI R22,-1
	RET

__SUBF12:
	PUSH R21
	RCALL __UNPACK
	CPI  R25,0x80
	BREQ __ADDF129
	LDI  R21,0x80
	EOR  R1,R21

	RJMP __ADDF120

__ADDF12:
	PUSH R21
	RCALL __UNPACK
	CPI  R25,0x80
	BREQ __ADDF129

__ADDF120:
	CPI  R23,0x80
	BREQ __ADDF128
__ADDF121:
	MOV  R21,R23
	SUB  R21,R25
	BRVS __ADDF1211
	BRPL __ADDF122
	RCALL __SWAPACC
	RJMP __ADDF121
__ADDF122:
	CPI  R21,24
	BRLO __ADDF123
	CLR  R26
	CLR  R27
	CLR  R24
__ADDF123:
	CPI  R21,8
	BRLO __ADDF124
	MOV  R26,R27
	MOV  R27,R24
	CLR  R24
	SUBI R21,8
	RJMP __ADDF123
__ADDF124:
	TST  R21
	BREQ __ADDF126
__ADDF125:
	LSR  R24
	ROR  R27
	ROR  R26
	DEC  R21
	BRNE __ADDF125
__ADDF126:
	MOV  R21,R0
	EOR  R21,R1
	BRMI __ADDF127
	RCALL __UADD12
	BRCC __ADDF129
	ROR  R22
	ROR  R31
	ROR  R30
	INC  R23
	BRVC __ADDF129
	RJMP __MAXRES
__ADDF128:
	RCALL __SWAPACC
__ADDF129:
	RCALL __REPACK
	POP  R21
	RET
__ADDF1211:
	BRCC __ADDF128
	RJMP __ADDF129
__ADDF127:
	SUB  R30,R26
	SBC  R31,R27
	SBC  R22,R24
	BREQ __ZERORES
	BRCC __ADDF1210
	COM  R0
	RCALL __NEGMAN1
__ADDF1210:
	TST  R22
	BRMI __ADDF129
	LSL  R30
	ROL  R31
	ROL  R22
	DEC  R23
	BRVC __ADDF1210

__ZERORES:
	CLR  R30
	CLR  R31
	CLR  R22
	CLR  R23
	POP  R21
	RET

__MINRES:
	SER  R30
	SER  R31
	LDI  R22,0x7F
	SER  R23
	POP  R21
	RET

__MAXRES:
	SER  R30
	SER  R31
	LDI  R22,0x7F
	LDI  R23,0x7F
	POP  R21
	RET

__MULF12:
	PUSH R21
	RCALL __UNPACK
	CPI  R23,0x80
	BREQ __ZERORES
	CPI  R25,0x80
	BREQ __ZERORES
	EOR  R0,R1
	SEC
	ADC  R23,R25
	BRVC __MULF124
	BRLT __ZERORES
__MULF125:
	TST  R0
	BRMI __MINRES
	RJMP __MAXRES
__MULF124:
	PUSH R0
	PUSH R17
	PUSH R18
	PUSH R19
	PUSH R20
	CLR  R17
	CLR  R18
	CLR  R25
	MUL  R22,R24
	MOVW R20,R0
	MUL  R24,R31
	MOV  R19,R0
	ADD  R20,R1
	ADC  R21,R25
	MUL  R22,R27
	ADD  R19,R0
	ADC  R20,R1
	ADC  R21,R25
	MUL  R24,R30
	RCALL __MULF126
	MUL  R27,R31
	RCALL __MULF126
	MUL  R22,R26
	RCALL __MULF126
	MUL  R27,R30
	RCALL __MULF127
	MUL  R26,R31
	RCALL __MULF127
	MUL  R26,R30
	ADD  R17,R1
	ADC  R18,R25
	ADC  R19,R25
	ADC  R20,R25
	ADC  R21,R25
	MOV  R30,R19
	MOV  R31,R20
	MOV  R22,R21
	MOV  R21,R18
	POP  R20
	POP  R19
	POP  R18
	POP  R17
	POP  R0
	TST  R22
	BRMI __MULF122
	LSL  R21
	ROL  R30
	ROL  R31
	ROL  R22
	RJMP __MULF123
__MULF122:
	INC  R23
	BRVS __MULF125
__MULF123:
	RCALL __ROUND_REPACK
	POP  R21
	RET

__MULF127:
	ADD  R17,R0
	ADC  R18,R1
	ADC  R19,R25
	RJMP __MULF128
__MULF126:
	ADD  R18,R0
	ADC  R19,R1
__MULF128:
	ADC  R20,R25
	ADC  R21,R25
	RET

__DIVF21:
	PUSH R21
	RCALL __UNPACK
	CPI  R23,0x80
	BRNE __DIVF210
	TST  R1
__DIVF211:
	BRPL __DIVF219
	RJMP __MINRES
__DIVF219:
	RJMP __MAXRES
__DIVF210:
	CPI  R25,0x80
	BRNE __DIVF218
__DIVF217:
	RJMP __ZERORES
__DIVF218:
	EOR  R0,R1
	SEC
	SBC  R25,R23
	BRVC __DIVF216
	BRLT __DIVF217
	TST  R0
	RJMP __DIVF211
__DIVF216:
	MOV  R23,R25
	PUSH R17
	PUSH R18
	PUSH R19
	PUSH R20
	CLR  R1
	CLR  R17
	CLR  R18
	CLR  R19
	CLR  R20
	CLR  R21
	LDI  R25,32
__DIVF212:
	CP   R26,R30
	CPC  R27,R31
	CPC  R24,R22
	CPC  R20,R17
	BRLO __DIVF213
	SUB  R26,R30
	SBC  R27,R31
	SBC  R24,R22
	SBC  R20,R17
	SEC
	RJMP __DIVF214
__DIVF213:
	CLC
__DIVF214:
	ROL  R21
	ROL  R18
	ROL  R19
	ROL  R1
	ROL  R26
	ROL  R27
	ROL  R24
	ROL  R20
	DEC  R25
	BRNE __DIVF212
	MOVW R30,R18
	MOV  R22,R1
	POP  R20
	POP  R19
	POP  R18
	POP  R17
	TST  R22
	BRMI __DIVF215
	LSL  R21
	ROL  R30
	ROL  R31
	ROL  R22
	DEC  R23
	BRVS __DIVF217
__DIVF215:
	RCALL __ROUND_REPACK
	POP  R21
	RET

__CMPF12:
	TST  R25
	BRMI __CMPF120
	TST  R23
	BRMI __CMPF121
	CP   R25,R23
	BRLO __CMPF122
	BRNE __CMPF121
	CP   R26,R30
	CPC  R27,R31
	CPC  R24,R22
	BRLO __CMPF122
	BREQ __CMPF123
__CMPF121:
	CLZ
	CLC
	RET
__CMPF122:
	CLZ
	SEC
	RET
__CMPF123:
	SEZ
	CLC
	RET
__CMPF120:
	TST  R23
	BRPL __CMPF122
	CP   R25,R23
	BRLO __CMPF121
	BRNE __CMPF122
	CP   R30,R26
	CPC  R31,R27
	CPC  R22,R24
	BRLO __CMPF122
	BREQ __CMPF123
	RJMP __CMPF121

__ADDW2R15:
	CLR  R0
	ADD  R26,R15
	ADC  R27,R0
	RET

__ANEGW1:
	NEG  R31
	NEG  R30
	SBCI R31,0
	RET

__ANEGD1:
	COM  R31
	COM  R22
	COM  R23
	NEG  R30
	SBCI R31,-1
	SBCI R22,-1
	SBCI R23,-1
	RET

__CBD1:
	MOV  R31,R30
	ADD  R31,R31
	SBC  R31,R31
	MOV  R22,R31
	MOV  R23,R31
	RET

__CWD1:
	MOV  R22,R31
	ADD  R22,R22
	SBC  R22,R22
	MOV  R23,R22
	RET

__DIVB21U:
	CLR  R0
	LDI  R25,8
__DIVB21U1:
	LSL  R26
	ROL  R0
	SUB  R0,R30
	BRCC __DIVB21U2
	ADD  R0,R30
	RJMP __DIVB21U3
__DIVB21U2:
	SBR  R26,1
__DIVB21U3:
	DEC  R25
	BRNE __DIVB21U1
	MOV  R30,R26
	MOV  R26,R0
	RET

__DIVB21:
	RCALL __CHKSIGNB
	RCALL __DIVB21U
	BRTC __DIVB211
	NEG  R30
__DIVB211:
	RET

__DIVW21U:
	CLR  R0
	CLR  R1
	LDI  R25,16
__DIVW21U1:
	LSL  R26
	ROL  R27
	ROL  R0
	ROL  R1
	SUB  R0,R30
	SBC  R1,R31
	BRCC __DIVW21U2
	ADD  R0,R30
	ADC  R1,R31
	RJMP __DIVW21U3
__DIVW21U2:
	SBR  R26,1
__DIVW21U3:
	DEC  R25
	BRNE __DIVW21U1
	MOVW R30,R26
	MOVW R26,R0
	RET

__DIVD21U:
	PUSH R19
	PUSH R20
	PUSH R21
	CLR  R0
	CLR  R1
	CLR  R20
	CLR  R21
	LDI  R19,32
__DIVD21U1:
	LSL  R26
	ROL  R27
	ROL  R24
	ROL  R25
	ROL  R0
	ROL  R1
	ROL  R20
	ROL  R21
	SUB  R0,R30
	SBC  R1,R31
	SBC  R20,R22
	SBC  R21,R23
	BRCC __DIVD21U2
	ADD  R0,R30
	ADC  R1,R31
	ADC  R20,R22
	ADC  R21,R23
	RJMP __DIVD21U3
__DIVD21U2:
	SBR  R26,1
__DIVD21U3:
	DEC  R19
	BRNE __DIVD21U1
	MOVW R30,R26
	MOVW R22,R24
	MOVW R26,R0
	MOVW R24,R20
	POP  R21
	POP  R20
	POP  R19
	RET

__MODB21:
	CLT
	SBRS R26,7
	RJMP __MODB211
	NEG  R26
	SET
__MODB211:
	SBRC R30,7
	NEG  R30
	RCALL __DIVB21U
	MOV  R30,R26
	BRTC __MODB212
	NEG  R30
__MODB212:
	RET

__MODW21:
	CLT
	SBRS R27,7
	RJMP __MODW211
	COM  R26
	COM  R27
	ADIW R26,1
	SET
__MODW211:
	SBRC R31,7
	RCALL __ANEGW1
	RCALL __DIVW21U
	MOVW R30,R26
	BRTC __MODW212
	RCALL __ANEGW1
__MODW212:
	RET

__MODD21U:
	RCALL __DIVD21U
	MOVW R30,R26
	MOVW R22,R24
	RET

__CHKSIGNB:
	CLT
	SBRS R30,7
	RJMP __CHKSB1
	NEG  R30
	SET
__CHKSB1:
	SBRS R26,7
	RJMP __CHKSB2
	NEG  R26
	BLD  R0,0
	INC  R0
	BST  R0,0
__CHKSB2:
	RET

__GETW1P:
	LD   R30,X+
	LD   R31,X
	SBIW R26,1
	RET

__GETD1P:
	LD   R30,X+
	LD   R31,X+
	LD   R22,X+
	LD   R23,X
	SBIW R26,3
	RET

__GETD1S0:
	LD   R30,Y
	LDD  R31,Y+1
	LDD  R22,Y+2
	LDD  R23,Y+3
	RET

__GETD2S0:
	LD   R26,Y
	LDD  R27,Y+1
	LDD  R24,Y+2
	LDD  R25,Y+3
	RET

__PUTD1S0:
	ST   Y,R30
	STD  Y+1,R31
	STD  Y+2,R22
	STD  Y+3,R23
	RET

__CLRD1S0:
	ST   Y,R30
	STD  Y+1,R30
	STD  Y+2,R30
	STD  Y+3,R30
	RET

__PUTPARD1:
	ST   -Y,R23
	ST   -Y,R22
	ST   -Y,R31
	ST   -Y,R30
	RET

__PUTPARD2:
	ST   -Y,R25
	ST   -Y,R24
	ST   -Y,R27
	ST   -Y,R26
	RET

__SWAPD12:
	MOV  R1,R24
	MOV  R24,R22
	MOV  R22,R1
	MOV  R1,R25
	MOV  R25,R23
	MOV  R23,R1

__SWAPW12:
	MOV  R1,R27
	MOV  R27,R31
	MOV  R31,R1

__SWAPB12:
	MOV  R1,R26
	MOV  R26,R30
	MOV  R30,R1
	RET

__CPD10:
	SBIW R30,0
	SBCI R22,0
	SBCI R23,0
	RET

__SAVELOCR6:
	ST   -Y,R21
__SAVELOCR5:
	ST   -Y,R20
__SAVELOCR4:
	ST   -Y,R19
__SAVELOCR3:
	ST   -Y,R18
__SAVELOCR2:
	ST   -Y,R17
	ST   -Y,R16
	RET

__LOADLOCR6:
	LDD  R21,Y+5
__LOADLOCR5:
	LDD  R20,Y+4
__LOADLOCR4:
	LDD  R19,Y+3
__LOADLOCR3:
	LDD  R18,Y+2
__LOADLOCR2:
	LDD  R17,Y+1
	LD   R16,Y
	RET

__INITLOCB:
__INITLOCW:
	ADD  R26,R28
	ADC  R27,R29
__INITLOC0:
	LPM  R0,Z+
	ST   X+,R0
	DEC  R24
	BRNE __INITLOC0
	RET

;END OF CODE MARKER
__END_OF_CODE:
