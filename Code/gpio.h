#ifndef _GPIO_H_
#define _GPIO_H_

#include <stdint.h>

#define OUTPUT 0
#define INPUT 1

#define LOW 0
#define HIGH 1

#define VALIDATE_PORT(port) ((port) >= 0 || ((port) <=4))
#define VALIDATE_PIN(pin) ((pin) >= 0 || ((pin) <=7))
#define VALIDATE_LEVEL(level) (((level) == 0) || ((level) == 1))
#define VALIDATE_DIRECTION(direction) (((direction) == 0) || ((direction) == 1))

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

#endif