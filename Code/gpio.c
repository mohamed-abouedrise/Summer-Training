#include "gpio.h"

void config_port(gpio_port_t port, uint8_t value, uint8_t direction, uint8_t mask){
     if(!VALIDATE_PORT(port)) return;
     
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
     if(!(VALIDATE_PORT(port) 
         || VALIDATE_PIN(pin)
         || VALIDATE_DIRECTION(direction))) return;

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
     if(!(VALIDATE_PORT(port)
         || VALIDATE_PIN(pin)
         || VALIDATE_LEVEL(level))) return;
         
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
    if(!VALIDATE_PORT(port)) return;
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
    if(!(VALIDATE_PORT(port)
         || VALIDATE_PIN(pin))) return -1;
         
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