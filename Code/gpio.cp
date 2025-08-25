#line 1 "X:/Projects/summer training project/gpio.c"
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
#line 3 "X:/Projects/summer training project/gpio.c"
void config_port(gpio_port_t port, uint8_t value, uint8_t direction, uint8_t mask){
 if(! ((port) >= 0 || ((port) <=4)) ) return;

 switch(port){
 case GPIO_PORTA:
 TRISA = (TRISA & ~mask) | (direction & mask);
 PORTA = (PORTA & ~mask) | (value & mask);
 break;
 case GPIO_PORTB:
 TRISB = (TRISB & ~mask) | (direction & mask);
 PORTB = (PORTB & ~mask) | (value & mask);
 break;
 case GPIO_PORTC:
 TRISC = (TRISC & ~mask) | (direction & mask);
 PORTC = (PORTC & ~mask) | (value & mask);
 break;
 case GPIO_PORTD:
 TRISD = (TRISD & ~mask) | (direction & mask);
 PORTD = (PORTD & ~mask) | (value & mask);
 break;
 case GPIO_PORTE:
 TRISE = (TRISE & ~mask) | (direction & mask);
 PORTE = (PORTE & ~mask) | (value & mask);
 break;
 }
}

void set_pin_direction(gpio_port_t port, gpio_pin_t pin, uint8_t direction){
 if(!( ((port) >= 0 || ((port) <=4)) 
 ||  ((pin) >= 0 || ((pin) <=7)) 
 ||  (((direction) == 0) || ((direction) == 1)) )) return;

 switch(port){
 case GPIO_PORTA:
 if(direction)
 TRISA |= 1 << pin;
 else
 TRISA &= ~(1 << pin);
 break;
 case GPIO_PORTB:
 if(direction)
 TRISB |= 1 << pin;
 else
 TRISB &= ~(1 << pin);
 break;
 case GPIO_PORTC:
 if(direction)
 TRISC |= 1 << pin;
 else
 TRISC &= ~(1 << pin);
 break;
 case GPIO_PORTD:
 if(direction)
 TRISD |= 1 << pin;
 else
 TRISD &= ~(1 << pin);
 break;
 case GPIO_PORTE:
 if(direction)
 TRISE |= 1 << pin;
 else
 TRISE &= ~(1 << pin);
 break;
 }
}

void set_pin_level(gpio_port_t port, gpio_pin_t pin, uint8_t level){
 if(!( ((port) >= 0 || ((port) <=4)) 
 ||  ((pin) >= 0 || ((pin) <=7)) 
 ||  (((level) == 0) || ((level) == 1)) )) return;

 switch(port){
 case GPIO_PORTA:
 if(level)
 PORTA |= 1 << pin;
 else
 PORTA &= ~(1 << pin);
 break;
 case GPIO_PORTB:
 if(level)
 PORTB |= 1 << pin;
 else
 PORTB &= ~(1 << pin);
 break;
 case GPIO_PORTC:
 if(level)
 PORTC |= 1 << pin;
 else
 PORTC &= ~(1 << pin);
 break;
 case GPIO_PORTD:
 if(level)
 PORTD |= 1 << pin;
 else
 PORTD &= ~(1 << pin);
 break;
 case GPIO_PORTE:
 if(level)
 PORTE |= 1 << pin;
 else
 PORTE &= ~(1 << pin);
 break;
 }
}

void set_port_level(gpio_port_t port, uint8_t level){
 if(! ((port) >= 0 || ((port) <=4)) ) return;
 switch(port){
 case GPIO_PORTA:
 PORTA = level;
 break;
 case GPIO_PORTB:
 PORTB = level;
 break;
 case GPIO_PORTC:
 PORTC = level;
 break;
 case GPIO_PORTD:
 PORTD = level;
 break;
 case GPIO_PORTE:
 PORTE = level;
 break;
 }
}

uint8_t get_pin_level(gpio_port_t port, gpio_pin_t pin){
 if(!( ((port) >= 0 || ((port) <=4)) 
 ||  ((pin) >= 0 || ((pin) <=7)) )) return -1;

 switch(port){
 case GPIO_PORTA:
 return ((PORTA >> pin) & 1);
 break;
 case GPIO_PORTB:
 return ((PORTB >> pin) & 1);
 break;
 case GPIO_PORTC:
 return ((PORTC >> pin) & 1);
 break;
 case GPIO_PORTD:
 return ((PORTD >> pin) & 1);
 break;
 case GPIO_PORTE:
 return ((PORTE >> pin) & 1);
 break;
 }
}
