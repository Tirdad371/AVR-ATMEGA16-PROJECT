#include <alcd.h>
#include <mega16.h>
#include <delay.h>
#include <stdio.h>
#include <string.h>
#include <stdbool.h>
#include <stdlib.h>

#define R1 PORTC.0
#define R2 PORTC.1
#define R3 PORTC.2
#define R4 PORTC.3
#define C1 PINC.4
#define C2 PINC.5
#define C3 PINC.6
#define C4 PINC.7

#define ADC_Max 1024
#define ADC_Vref 5.00
#define ADC_Step (ADC_Vref/ADC_Max)

#define servo_pos_max 1000
#define servo_pos_min 500


unsigned char keypad_init(void);
void Timer2_init(void);                     //keypad initiation

void Timer1_init(void);
void ICR1_access(unsigned int input_data);
void OCR1A_access(unsigned int input_data);
void OCR1B_access(unsigned int input_data);
void TCNT1_access(unsigned int input_data); //for TimerCounter1 initiation

void ADC_init(void);
unsigned int ADC_conversion(void);          //for ADC initiation

void UART_init(void);                       //for UART initiation
void UART_write(unsigned char input_data);
unsigned char UART_read(void);


unsigned char number = 0;                   //for keypad initiation

unsigned char ss = 0;
unsigned char mm = 12;
unsigned char hh = 18;

unsigned int inactivity_counter = 0;        //Sleep mode timer
bool keeplooping = true;                    //Switch check loop
unsigned char reset_counter = 1;           //Reset timer

int x = 0;

unsigned char RX_data = 0;                  //UART_read result
bool RX_flag = false;
unsigned char RX_data_array[] = {0};
unsigned char RX_data_index = 0;

void main(void)
{
    int adc_number = 0;
    float input_voltage = 0;
    float temp = 0;

    unsigned char lcd_array[20] = {0};
    unsigned char keypad_number = 0;
    //unsigned char last_keypad_number = 13;

    unsigned int servo_pos = servo_pos_min;
    OCR1A_access(servo_pos_min);                //start servo

    DDRC = 0x0F;
    PORTC = 0xFF;                            //for keypad initiation

    DDRA.7 = 1;                             //for Buzzer

    DDRA.1 = 1;                             //for Backlight
    PORTA.1 = 1;

    DDRA.3 = 0;                             //for Reset
    DDRA.4 = 0;
    PORTA.3 = 1;
    PORTA.4 = 1;

    lcd_init(16);
    lcd_clear();

    lcd_gotoxy(4,0);
    lcd_puts("WELCOME");
    lcd_gotoxy(1,1);
    lcd_puts("Muhammad Najafi");

    delay_ms(1000);

    lcd_clear();

    Timer2_init();                          //TimerCounter2 initiation
    Timer1_init();                          //TimerCounter1 initiation

    ADC_init();                             //ADC initiaion

    UART_init();                            //UART initiation


    #asm("SEI")

while (1)
    {

            while(keeplooping == true)
            {
                keypad_number = keypad_init();
                PORTA.1 = 1;
                switch(keypad_number)
                {
                    case 1:
                        lcd_clear();
                        lcd_gotoxy(0,0);
                        lcd_puts("Real Time Clock");

                        while(keypad_number != 13)
                        {
                            inactivity_counter = 0;
                            if ((ss % 2) == 0)
                            {
                                sprintf(lcd_array, "Time= %02d:%02d" , hh, mm);
                                lcd_gotoxy(2,1);
                                lcd_puts(lcd_array);
                            }
                            else
                            {
                                sprintf(lcd_array , "Time= %02d %02d" , hh, mm);
                                lcd_gotoxy(2,1);
                                lcd_puts(lcd_array);
                            }

                            keypad_number = keypad_init();
                        }

                    break;

                    case 2:
                        lcd_clear();
                        lcd_gotoxy(1,0);
                        lcd_puts("Motor Rotation");
                        lcd_gotoxy(0,1);
                        lcd_puts("<Left     Right>");

                        while(keypad_number != 13)
                        {

                            inactivity_counter = 0;


                            R1 = 1; R2 = 1; R3 = 1; R4 = 0;
                            delay_ms(1);
                            if(C1 == 0)
                            {
                                keypad_number = 13;     //13 is back button
                                break;
                            }
                            else if(C4 == 0)
                            {
                                delay_ms(10);
                                if(servo_pos < servo_pos_max)
                                {
                                    servo_pos++;
                                    OCR1A_access(servo_pos);
                                }

                            }

                            R1 = 1; R2 = 1; R3 = 0; R4 = 1;
                            delay_ms(1);
                            if(C4 == 0)
                            {
                                delay_ms(10);
                                if(servo_pos > servo_pos_min)
                                {
                                    servo_pos--;
                                    OCR1A_access(servo_pos);
                                }

                            }

                        }

                    break;

                    case 3:
                        lcd_clear();
                        lcd_gotoxy(6,0);
                        lcd_puts("LM35");
                        lcd_gotoxy(0,1);
                        lcd_puts("Temperature:");

                        while(keypad_number != 13)
                        {
                            inactivity_counter = 0;
                            keypad_number = keypad_init();

                            adc_number = ADC_conversion();

                            input_voltage = adc_number * ADC_Step;               //Vin -> float number
                            temp = input_voltage * 100;

                            sprintf(lcd_array , "    T: %4.2f   " , temp);
                            lcd_gotoxy(0,1);
                            lcd_puts(lcd_array);

                        }
                    break;

                    case 4:
                        lcd_clear();
                        lcd_gotoxy(0,0);
                        lcd_puts("     Input:     ");
                        lcd_gotoxy(0,1);
                        lcd_puts("   1  2  3  4   ");

                        while(keypad_number != 13)
                        {

                            unsigned long result = atol(RX_data_array);

                            inactivity_counter = 0;
                            keypad_number = keypad_init();



                            if(RX_flag == true)
                            {
                                RX_flag = false;

                                if(result == 1)
                                {
                                    //Buzzer On
                                    PORTA.7 = 1;
                                    lcd_clear();
                                    lcd_gotoxy(0,0);
                                    lcd_puts("  Buzzer is On  ");
                                    delay_ms(500);
                                    lcd_gotoxy(0,0);
                                    lcd_puts("     Input:     ");
                                    lcd_gotoxy(0,1);
                                    lcd_puts("   1  2  3  4   ");
                                }
                                else if(result == 2)
                                {
                                    //Buzzer Off
                                    PORTA.7 = 0;
                                    lcd_clear();
                                    lcd_gotoxy(0,0);
                                    lcd_puts("  Buzzer is Off  ");
                                    delay_ms(500);
                                    lcd_gotoxy(0,0);
                                    lcd_puts("     Input:     ");
                                    lcd_gotoxy(0,1);
                                    lcd_puts("   1  2  3  4   ");
                                }
                                else if(result == 3)
                                {
                                    //LCD Backlight Off
                                    //lcd_clear();
                                    PORTA.1 = 0;
                                }
                                else if(result == 4)
                                {
                                    //LCD Backlight On
                                    lcd_gotoxy(0,0);
                                    lcd_puts("     Input:     ");
                                    lcd_gotoxy(0,1);
                                    lcd_puts("   1  2  3  4   ");
                                    PORTA.1 = 1;
                                }
                                else
                                {
                                    //Error
                                    lcd_clear();
                                    lcd_gotoxy(0,0);
                                    lcd_puts("     Error     ");
                                    lcd_gotoxy(0,1);
                                    lcd_puts("  Invalid Input ");
                                    delay_ms(500);
                                    lcd_gotoxy(0,0);
                                    lcd_puts("     Input:     ");
                                    lcd_gotoxy(0,1);
                                    lcd_puts("   1  2  3  4   ");

                                    result = 0;
                                }

                            }
                        }
                    break;

                    case 10:
                    keypad_number = 13;


                    case 13:
                        lcd_gotoxy(0,0);
                        lcd_puts("      MENU      ");
                        lcd_gotoxy(0,1);
                        lcd_puts(" 1)  2)   3)  4)");

                        //keypad_number = keypad_init();

                    break;

                    case 0:
                        lcd_gotoxy(6,0);
                        lcd_puts("MENU");
                        lcd_gotoxy(0,1);
                        lcd_puts(" 1)  2)   3)  4)");
                    break;

                    default:
                    break;

                }


                if(PINA.3 == 0 && PINA.4 == 0)
                {
                    reset_counter = 5;
                    lcd_clear();
                    while(reset_counter >= 0)
                    {
                        if(reset_counter >= 10)
                        {
                            sprintf(lcd_array, "00:%2d" , reset_counter);
                            lcd_gotoxy(5,0);
                            lcd_puts(lcd_array);
                        }
                        else if(reset_counter < 10)
                        {
                            sprintf(lcd_array, "00:0%d" , reset_counter);
                            lcd_gotoxy(5,0);
                            lcd_puts(lcd_array);
                        }

                        if(reset_counter == 0)
                        {
                            sprintf(lcd_array, "00:0%d" , reset_counter);
                            lcd_gotoxy(5,0);
                            lcd_puts(lcd_array);
                            lcd_gotoxy(5,1);
                            lcd_puts("Restart");
                            PORTA.7 = 1;
                            delay_ms(1500);
                            PORTA.7 = 0;
                            //#asm("jmp 0x0000")        //Reset Microcontroller
                            DDRA.0 = 1;
                            PORTA.0 = 0;
                        }
                    }

                }


                if(inactivity_counter >= 10)
                {
                    keeplooping = false;
                    break;
                }
            }

            //original while codes

            keypad_number = keypad_init();

            //----------------------------Sleep Mode----------------------------------

            if ((ss % 2) == 0)
            {
            sprintf(lcd_array, "Time= %02d:%02d" , hh, mm);
            lcd_gotoxy(2,0);
            lcd_puts(lcd_array);
            }
            else
            {
            sprintf(lcd_array , "Time= %02d:%02d" , hh, mm);
            lcd_gotoxy(2,0);
            lcd_puts(lcd_array);
            }

            for(x ; x <= 7 ; x++)
            {
            keypad_number = keypad_init();
            lcd_gotoxy(x,1);
            lcd_puts(" Muhammad       ");
            delay_ms(100);
            }

            for(x ; x >= 0 ; x--)
            {
            keypad_number = keypad_init();
            lcd_gotoxy(x,1);
            lcd_puts("Muhammad    ");
            delay_ms(100);
            }
            //-----------------------------------------------------------------
            keypad_number = keypad_init();

            if(keypad_number == 10)
            {
                inactivity_counter = 0;
                keeplooping = true;
                keypad_number = 13;
            }


    }
}

//--------------------------------------Keypad Initiation-------------------------------------------------
unsigned char keypad_init(void)
{

    R1 = 0; R2 = 1; R3 = 1; R4 = 1;
    delay_ms(1);
    if(C1 == 0){while(C1 == 0){/*do nothing*/}number = 7;}
    if(C2 == 0){while(C2 == 0){/*do nothing*/}number = 8;}
    if(C3 == 0){while(C3 == 0){/*do nothing*/}number = 9;}
    if(C4 == 0){while(C4 == 0){/*do nothing*/}number = 10;}         //10 is set button



    R1 = 1; R2 = 0; R3 = 1; R4 = 1;
    delay_ms(1);
    if(C1 == 0){while(C1 == 0){/*do nothing*/}number = 4;}
    if(C2 == 0){while(C2 == 0){/*do nothing*/}number = 5;}
    if(C3 == 0){while(C3 == 0){/*do nothing*/}number = 6;}
    if(C4 == 0){while(C4 == 0){/*do nothing*/}number = 11;}         // 11 is ENT button


    R1 = 1; R2 = 1; R3 = 0; R4 = 1;
    delay_ms(1);
    if(C1 == 0){while(C1 == 0){/*do nothing*/}number = 1;}
    if(C2 == 0){while(C2 == 0){/*do nothing*/}number = 2;}
    if(C3 == 0){while(C3 == 0){/*do nothing*/}number = 3;}
    if(C4 == 0){while(C4 == 0){/*do nothing*/}number = 12;}         //12 is DOWN button


    R1 = 1; R2 = 1; R3 = 1; R4 = 0;
    delay_ms(1);
    if(C1 == 0){while(C1 == 0){/*do nothing*/}number = 13;}         //13 is back button
    if(C2 == 0){while(C2 == 0){/*do nothing*/}number = 0;}
    if(C3 == 0){while(C3 == 0){/*do nothing*/}number = 14;}         //14 is next button
    if(C4 == 0){while(C4 == 0){/*do nothing*/}number = 15;}         //15 is UP button


    return number;

}
//--------------------------------------TimerCounter2-----------------------------------------------------
void Timer2_init(void)
{
    TCCR2 |= (1 << CS22) | (0 << CS21) | (1 << CS20);        //to have the prescaler as 1:128
                                                            //we leave COM bit as 0 as we do not have output
    TCCR2 |= (0 << WGM21) | (0 << WGM20);                   //normal mode


    TCNT2 = 0;          //Ftimer2 -> 32.768 KHz / 128 = 0.256KHz
                        //Ttimer2 -> 1 / 0.256 KHz = 3.90625 ms
                        //Tovf2 -> 256 * 3.90625 ms = 1000 ms


    TIMSK = (1 << TOIE2); //to enable interrupt at overflow.

    ASSR = (1 << AS2);    //to enable second oscillator
}
interrupt[TIM2_OVF] void Interrupt(void)            //TimerCounter2 Intterupt for Real Time part
{
        ss++;
        if (ss >= 60)
        {
            ss = 0;
            mm++;
        }
        else if (mm >= 60)
        {
            mm = 0;
            hh++;
        }
        else if (hh >= 24)
        {
            hh = 0;
        }
        //each 1 msecond interrupt occurs

        inactivity_counter++;

        reset_counter--;

}
//--------------------------------------Motor Direction---------------------------------------------------
void Timer1_init(void)
{
    DDRD |= (1 << DDD4) | (1 << DDD5);                  //the pins of OC1B OC1A

    TCCR1A |= (1 << WGM11) | (0 << WGM10);            //waveform generation mode 14
    TCCR1B |= (1 << WGM13) | (1 << WGM12);

    TCCR1A |= (1 << COM1A1) | (1 << COM1B1) | (0 << COM1A0) | (0 << COM1B0);    //clear on compare match set at bottom

    TCCR1B |= (0 << CS12) | (1 << CS11) | (0 << CS10);                          //PS 1:8

    ICR1_access(10000);                                     //50Hz frequency

    OCR1A_access(servo_pos_min);
    OCR1B_access(servo_pos_min);
    TCNT1_access(0);
}

void ICR1_access(unsigned int input_data)
{
    unsigned char interrupt_status = 0;
    interrupt_status = SREG;            //to store the mode of SREG

    #asm("CLI")                         //disable global interrupt

    ICR1H = (unsigned char) (input_data >> 8);  //most 8 significant bits will be stored in ICR1H
    ICR1L = (unsigned char) input_data;         //least 8 significant bits will be stored in ICR1L


    SREG = interrupt_status;


}

void OCR1A_access(unsigned int input_data)
{
    unsigned char interrupt_status = 0;
    interrupt_status = SREG;            //to store the mode of SREG

    #asm("CLI")                         //disable global interrupt

    OCR1A = input_data;                 //16 bit access available


    SREG = interrupt_status;


}

void OCR1B_access(unsigned int input_data)
{
    unsigned char interrupt_status = 0;
    interrupt_status = SREG;            //to store the mode of SREG

    #asm("CLI")                         //disable global interrupt

    OCR1B = input_data;


    SREG = interrupt_status;


}

void TCNT1_access(unsigned int input_data)
{
    unsigned char interrupt_status = 0;
    interrupt_status = SREG;            //to store the mode of SREG

    #asm("CLI")                         //disable global interrupt

    TCNT1 = input_data;


    SREG = interrupt_status;

}
//--------------------------------------LM35--------------------------------------------------------------
void ADC_init(void)
{
    ADMUX |= (0 << MUX0) | (1 << MUX1) | (1 << MUX2) | (0 << MUX3);         //single Ended Input ADC6
    ADMUX |= (1 << REFS0) | (0 << REFS1);               //Reference voltage is supplied with AVCC

    ADCSRA |= (0 << ADPS0) | (1 << ADPS1) | (1 << ADPS2);           //prescaler of 64 -> 4000/64 (50KHz-200KHz)

    ADCSRA |= (1 << ADEN);              //ADC Enable
}

unsigned int ADC_conversion(void)
{
    unsigned int adc_result;
    unsigned char sreg_status;         //because 16bit access is necessary

    ADCSRA |= (1 << ADSC);              //start conversion

    while((ADCSRA & (1 << ADIF)) == 0)
    {
        //Do nothing
    }

    ADCSRA |= (1 << ADIF);              //clear the flag of conversion

    sreg_status = SREG;
    #asm("CLI")

    adc_result = ADCW;

    SREG = sreg_status;

    return adc_result;
}
//--------------------------------------UART--------------------------------------------------------------
void UART_init(void)
{
    UCSRA = 0x00;

    UCSRB |= (0 << UCSZ2);                  //UCSZ2:0 is defined to have 8bit frame size
    UCSRB |= (1 << TXEN) | (1 << RXEN);     //Transmitter and Receiver enabled
    UCSRB |= (1 << RXCIE);                   //Enable interrupt of Receiving data

    UCSRC |= (1 << UCSZ0) | (1 << UCSZ1);
    UCSRC |= (1 << USBS);                   //to set stop bit as 1 bit
    UCSRC |= (0 << UMSEL);                  //Asynchronous mode

    UBRRH = 0;
    UBRRL = 25;                             //because we want the baud rate to be 9600 (Baud rate = Fosc / 16*(UBRR+1))
}

void UART_write(unsigned char input_data)
{
    UDR = input_data;

    while((UCSRA & (1 << TXC)) == 0)
    {
        //Do nothing till the Transmission is completed
    }

    UCSRA |= (1 << TXC);        //Clear by writing a 1 to its bit location (it can be cleared when an interrupt occurs)
}

unsigned char UART_read(void)
{
    while((UCSRA & (1 << RXC)) == 0)
    {
        //Do nothing till the Receive is completed
    }

    return UDR;
}

interrupt[12] void UART_RX_interrupt(void)
{
    RX_data = UDR;

    if(RX_data != '\r')
    {
        RX_data_array[RX_data_index] = RX_data;
        RX_data_index++;
    }
    else
    {
        RX_data_array[RX_data_index] = '\0';
        RX_data_index = 0;
        RX_flag = true;
    }
}

