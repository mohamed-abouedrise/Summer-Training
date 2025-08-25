#line 1 "X:/Projects/summer training project/Main.c"
#line 1 "x:/projects/summer training project/gpio.h"
#line 1 "c:/users/mohamed/documents/mikroelektronika/mikroc pro for pic/include/stdint.h"




typedef signed char int8_t;
typedef signed int int16_t;
typedef signed long int int32_t;


typedef unsigned char uint8_t;
typedef unsigned int uint16_t;
typedef unsigned long int uint32_t;


typedef signed char int_least8_t;
typedef signed int int_least16_t;
typedef signed long int int_least32_t;


typedef unsigned char uint_least8_t;
typedef unsigned int uint_least16_t;
typedef unsigned long int uint_least32_t;



typedef signed char int_fast8_t;
typedef signed int int_fast16_t;
typedef signed long int int_fast32_t;


typedef unsigned char uint_fast8_t;
typedef unsigned int uint_fast16_t;
typedef unsigned long int uint_fast32_t;


typedef signed int intptr_t;
typedef unsigned int uintptr_t;


typedef signed long int intmax_t;
typedef unsigned long int uintmax_t;
#line 17 "x:/projects/summer training project/gpio.h"
typedef enum{
 GPIO_PORTA = 0,
 GPIO_PORTB,
 GPIO_PORTC,
 GPIO_PORTD,
 GPIO_PORTE
} gpio_port_t;

typedef enum{
 GPIO_PIN0 = 0,
 GPIO_PIN1,
 GPIO_PIN2,
 GPIO_PIN3,
 GPIO_PIN4,
 GPIO_PIN5,
 GPIO_PIN6,
 GPIO_PIN7
} gpio_pin_t;

void config_port(gpio_port_t port, uint8_t value, uint8_t direction, uint8_t mask);

void set_pin_direction(gpio_port_t port, gpio_pin_t pin, uint8_t direction);
void set_pin_level(gpio_port_t port, gpio_pin_t pin, uint8_t level);
void set_port_level(gpio_port_t port, uint8_t level);

uint8_t get_pin_level(gpio_port_t port, gpio_pin_t pin);
#line 4 "X:/Projects/summer training project/Main.c"
void interrupt();
void render_number(uint8_t number, uint8_t segment_number);
void seven_segment_rendering(uint8_t tens, uint8_t ones, uint8_t tens2, uint8_t ones2, uint8_t count);

char manual = 0;
char phase = 0;
char time_ones[] = {0, 3, 5, 0};
char time_tens[] = {2, 0, 1, 0};
char time_ones2[] = {3, 0, 2, 3};
char time_tens2[] = {2, 0, 1, 0};
char tens = 2, ones = 0;
char tens2 = 2, ones2 = 3;

void main(){
 char leds[] = {0b00100001, 0b00100010, 0b00010100, 0b00001100};
 char a = 0;
 char click = 0;
 config_port(GPIO_PORTC, 0x00, 0x00, 0xFF);
 config_port(GPIO_PORTD, 0x00, 0x00, 0x3F);
 config_port(GPIO_PORTB, 0x00, 0x03, 0x03);
 GIE_bit = 1;
 INTE_bit = 1;
 while(1){
 set_port_level(GPIO_PORTD, leds[phase]);
 if(manual && phase != 1 && phase != 3){
 tens = 9;
 ones = 9;
 tens2 = 9;
 ones2 = 9;
 seven_segment_rendering(tens, ones, tens2, ones2, 1);
 if(get_pin_level(GPIO_PORTB, GPIO_PIN1)){
 if(!click){
 phase++;
 phase %= 4;
 ones = 3;
 tens = 0;
 ones2 = 3;
 tens2 = 0;
 click = 1;
 }
 }else{
 click = 0;
 }
 }else{
 seven_segment_rendering(tens, ones, tens2, ones2, 250);
 if(ones != 0)
 ones--;
 else if(tens != 0){
 tens--;
 ones = 9;
 }
 if(tens == 0 && ones == 0){
 phase++;
 phase %= 4;
 a = 1;
 tens = time_tens[phase];
 ones = time_ones[phase];
 }
 if(ones2 != 0)
 ones2--;
 else if(tens2 != 0){
 tens2--;
 ones2 = 9;
 }
 if(tens2 == 0 && ones2 == 0){
 if(a == 0){
 phase++;
 set_pin_level(GPIO_PORTA, GPIO_PIN0,  1 );
 phase %= 4;
 a = 1;
 }
 tens2 = time_tens2[phase];
 ones2 = time_ones2[phase];
 }
 a = 0;
 }
 }
}

void interrupt(){
 if(INTF_bit){
 INTF_bit = 0;
 if(manual){
 manual = 0;
 ones = time_ones[phase];
 tens = time_tens[phase];
 ones2 = time_ones2[phase];
 tens2 = time_tens2[phase];
 }else{
 manual = 1;
 }
 }
}

void seven_segment_rendering(uint8_t tens, uint8_t ones, uint8_t tens2, uint8_t ones2, uint8_t count){
 char counter = 0;
 for(counter = count; counter > 0; counter--){
 render_number(tens, 1);
 Delay_ms( 1 );
 render_number(ones, 0);
 Delay_ms( 1 );
 render_number(tens2, 3);
 Delay_ms( 1 );
 render_number(ones2, 2);
 Delay_ms( 1 );
 }
}

void render_number(uint8_t number, uint8_t segment_number){
 set_port_level(GPIO_PORTC, number);
 set_pin_level(GPIO_PORTC, GPIO_PIN4 + segment_number,  1 );
}
