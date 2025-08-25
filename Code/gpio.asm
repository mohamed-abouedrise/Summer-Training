
_config_port:

;gpio.c,3 :: 		void config_port(gpio_port_t port, uint8_t value, uint8_t direction, uint8_t mask){
;gpio.c,4 :: 		if(!VALIDATE_PORT(port)) return;
	MOVLW      0
	SUBWF      FARG_config_port_port+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_config_port1
	MOVF       FARG_config_port_port+0, 0
	SUBLW      4
	BTFSC      STATUS+0, 0
	GOTO       L_config_port1
	CLRF       R0+0
	GOTO       L_config_port0
L_config_port1:
	MOVLW      1
	MOVWF      R0+0
L_config_port0:
	MOVF       R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_config_port2
	GOTO       L_end_config_port
L_config_port2:
;gpio.c,6 :: 		switch(port){
	GOTO       L_config_port3
;gpio.c,7 :: 		case GPIO_PORTA:
L_config_port5:
;gpio.c,8 :: 		TRISA = (TRISA & ~mask) | (direction & mask);
	COMF       FARG_config_port_mask+0, 0
	MOVWF      R2+0
	MOVF       R2+0, 0
	ANDWF      TRISA+0, 0
	MOVWF      R1+0
	MOVF       FARG_config_port_mask+0, 0
	ANDWF      FARG_config_port_direction+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	IORWF      R1+0, 0
	MOVWF      TRISA+0
;gpio.c,9 :: 		PORTA = (PORTA & ~mask) | (value & mask);
	MOVF       R2+0, 0
	ANDWF      PORTA+0, 0
	MOVWF      R1+0
	MOVF       FARG_config_port_mask+0, 0
	ANDWF      FARG_config_port_value+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	IORWF      R1+0, 0
	MOVWF      PORTA+0
;gpio.c,10 :: 		break;
	GOTO       L_config_port4
;gpio.c,11 :: 		case GPIO_PORTB:
L_config_port6:
;gpio.c,12 :: 		TRISB = (TRISB & ~mask) | (direction & mask);
	COMF       FARG_config_port_mask+0, 0
	MOVWF      R2+0
	MOVF       R2+0, 0
	ANDWF      TRISB+0, 0
	MOVWF      R1+0
	MOVF       FARG_config_port_mask+0, 0
	ANDWF      FARG_config_port_direction+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	IORWF      R1+0, 0
	MOVWF      TRISB+0
;gpio.c,13 :: 		PORTB = (PORTB & ~mask) | (value & mask);
	MOVF       R2+0, 0
	ANDWF      PORTB+0, 0
	MOVWF      R1+0
	MOVF       FARG_config_port_mask+0, 0
	ANDWF      FARG_config_port_value+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	IORWF      R1+0, 0
	MOVWF      PORTB+0
;gpio.c,14 :: 		break;
	GOTO       L_config_port4
;gpio.c,15 :: 		case GPIO_PORTC:
L_config_port7:
;gpio.c,16 :: 		TRISC = (TRISC & ~mask) | (direction & mask);
	COMF       FARG_config_port_mask+0, 0
	MOVWF      R2+0
	MOVF       R2+0, 0
	ANDWF      TRISC+0, 0
	MOVWF      R1+0
	MOVF       FARG_config_port_mask+0, 0
	ANDWF      FARG_config_port_direction+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	IORWF      R1+0, 0
	MOVWF      TRISC+0
;gpio.c,17 :: 		PORTC = (PORTC & ~mask) | (value & mask);
	MOVF       R2+0, 0
	ANDWF      PORTC+0, 0
	MOVWF      R1+0
	MOVF       FARG_config_port_mask+0, 0
	ANDWF      FARG_config_port_value+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	IORWF      R1+0, 0
	MOVWF      PORTC+0
;gpio.c,18 :: 		break;
	GOTO       L_config_port4
;gpio.c,19 :: 		case GPIO_PORTD:
L_config_port8:
;gpio.c,20 :: 		TRISD = (TRISD & ~mask) | (direction & mask);
	COMF       FARG_config_port_mask+0, 0
	MOVWF      R2+0
	MOVF       R2+0, 0
	ANDWF      TRISD+0, 0
	MOVWF      R1+0
	MOVF       FARG_config_port_mask+0, 0
	ANDWF      FARG_config_port_direction+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	IORWF      R1+0, 0
	MOVWF      TRISD+0
;gpio.c,21 :: 		PORTD = (PORTD & ~mask) | (value & mask);
	MOVF       R2+0, 0
	ANDWF      PORTD+0, 0
	MOVWF      R1+0
	MOVF       FARG_config_port_mask+0, 0
	ANDWF      FARG_config_port_value+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	IORWF      R1+0, 0
	MOVWF      PORTD+0
;gpio.c,22 :: 		break;
	GOTO       L_config_port4
;gpio.c,23 :: 		case GPIO_PORTE:
L_config_port9:
;gpio.c,24 :: 		TRISE = (TRISE & ~mask) | (direction & mask);
	COMF       FARG_config_port_mask+0, 0
	MOVWF      R2+0
	MOVF       R2+0, 0
	ANDWF      TRISE+0, 0
	MOVWF      R1+0
	MOVF       FARG_config_port_mask+0, 0
	ANDWF      FARG_config_port_direction+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	IORWF      R1+0, 0
	MOVWF      TRISE+0
;gpio.c,25 :: 		PORTE = (PORTE & ~mask) | (value & mask);
	MOVF       R2+0, 0
	ANDWF      PORTE+0, 0
	MOVWF      R1+0
	MOVF       FARG_config_port_mask+0, 0
	ANDWF      FARG_config_port_value+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	IORWF      R1+0, 0
	MOVWF      PORTE+0
;gpio.c,26 :: 		break;
	GOTO       L_config_port4
;gpio.c,27 :: 		}
L_config_port3:
	MOVF       FARG_config_port_port+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_config_port5
	MOVF       FARG_config_port_port+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_config_port6
	MOVF       FARG_config_port_port+0, 0
	XORLW      2
	BTFSC      STATUS+0, 2
	GOTO       L_config_port7
	MOVF       FARG_config_port_port+0, 0
	XORLW      3
	BTFSC      STATUS+0, 2
	GOTO       L_config_port8
	MOVF       FARG_config_port_port+0, 0
	XORLW      4
	BTFSC      STATUS+0, 2
	GOTO       L_config_port9
L_config_port4:
;gpio.c,28 :: 		}
L_end_config_port:
	RETURN
; end of _config_port

_set_pin_direction:

;gpio.c,30 :: 		void set_pin_direction(gpio_port_t port, gpio_pin_t pin, uint8_t direction){
;gpio.c,31 :: 		if(!(VALIDATE_PORT(port)
	MOVLW      0
	SUBWF      FARG_set_pin_direction_port+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_set_pin_direction15
	MOVF       FARG_set_pin_direction_port+0, 0
	SUBLW      4
	BTFSC      STATUS+0, 0
	GOTO       L_set_pin_direction15
;gpio.c,32 :: 		|| VALIDATE_PIN(pin)
L__set_pin_direction88:
	MOVLW      0
	SUBWF      FARG_set_pin_direction_pin+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_set_pin_direction15
	MOVF       FARG_set_pin_direction_pin+0, 0
	SUBLW      7
	BTFSC      STATUS+0, 0
	GOTO       L_set_pin_direction15
L__set_pin_direction87:
;gpio.c,33 :: 		|| VALIDATE_DIRECTION(direction))) return;
	MOVF       FARG_set_pin_direction_direction+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_direction15
	MOVF       FARG_set_pin_direction_direction+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_direction15
L__set_pin_direction86:
	CLRF       R0+0
	GOTO       L_set_pin_direction14
L_set_pin_direction15:
	MOVLW      1
	MOVWF      R0+0
L_set_pin_direction14:
	MOVF       R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_set_pin_direction18
	GOTO       L_end_set_pin_direction
L_set_pin_direction18:
;gpio.c,35 :: 		switch(port){
	GOTO       L_set_pin_direction19
;gpio.c,36 :: 		case GPIO_PORTA:
L_set_pin_direction21:
;gpio.c,37 :: 		if(direction)
	MOVF       FARG_set_pin_direction_direction+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_direction22
;gpio.c,38 :: 		TRISA |= 1 << pin;
	MOVF       FARG_set_pin_direction_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_direction96:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_direction97
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_direction96
L__set_pin_direction97:
	MOVF       R0+0, 0
	IORWF      TRISA+0, 1
	GOTO       L_set_pin_direction23
L_set_pin_direction22:
;gpio.c,40 :: 		TRISA &= ~(1 << pin);
	MOVF       FARG_set_pin_direction_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_direction98:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_direction99
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_direction98
L__set_pin_direction99:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      TRISA+0, 1
L_set_pin_direction23:
;gpio.c,41 :: 		break;
	GOTO       L_set_pin_direction20
;gpio.c,42 :: 		case GPIO_PORTB:
L_set_pin_direction24:
;gpio.c,43 :: 		if(direction)
	MOVF       FARG_set_pin_direction_direction+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_direction25
;gpio.c,44 :: 		TRISB |= 1 << pin;
	MOVF       FARG_set_pin_direction_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_direction100:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_direction101
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_direction100
L__set_pin_direction101:
	MOVF       R0+0, 0
	IORWF      TRISB+0, 1
	GOTO       L_set_pin_direction26
L_set_pin_direction25:
;gpio.c,46 :: 		TRISB &= ~(1 << pin);
	MOVF       FARG_set_pin_direction_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_direction102:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_direction103
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_direction102
L__set_pin_direction103:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      TRISB+0, 1
L_set_pin_direction26:
;gpio.c,47 :: 		break;
	GOTO       L_set_pin_direction20
;gpio.c,48 :: 		case GPIO_PORTC:
L_set_pin_direction27:
;gpio.c,49 :: 		if(direction)
	MOVF       FARG_set_pin_direction_direction+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_direction28
;gpio.c,50 :: 		TRISC |= 1 << pin;
	MOVF       FARG_set_pin_direction_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_direction104:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_direction105
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_direction104
L__set_pin_direction105:
	MOVF       R0+0, 0
	IORWF      TRISC+0, 1
	GOTO       L_set_pin_direction29
L_set_pin_direction28:
;gpio.c,52 :: 		TRISC &= ~(1 << pin);
	MOVF       FARG_set_pin_direction_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_direction106:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_direction107
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_direction106
L__set_pin_direction107:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      TRISC+0, 1
L_set_pin_direction29:
;gpio.c,53 :: 		break;
	GOTO       L_set_pin_direction20
;gpio.c,54 :: 		case GPIO_PORTD:
L_set_pin_direction30:
;gpio.c,55 :: 		if(direction)
	MOVF       FARG_set_pin_direction_direction+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_direction31
;gpio.c,56 :: 		TRISD |= 1 << pin;
	MOVF       FARG_set_pin_direction_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_direction108:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_direction109
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_direction108
L__set_pin_direction109:
	MOVF       R0+0, 0
	IORWF      TRISD+0, 1
	GOTO       L_set_pin_direction32
L_set_pin_direction31:
;gpio.c,58 :: 		TRISD &= ~(1 << pin);
	MOVF       FARG_set_pin_direction_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_direction110:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_direction111
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_direction110
L__set_pin_direction111:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      TRISD+0, 1
L_set_pin_direction32:
;gpio.c,59 :: 		break;
	GOTO       L_set_pin_direction20
;gpio.c,60 :: 		case GPIO_PORTE:
L_set_pin_direction33:
;gpio.c,61 :: 		if(direction)
	MOVF       FARG_set_pin_direction_direction+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_direction34
;gpio.c,62 :: 		TRISE |= 1 << pin;
	MOVF       FARG_set_pin_direction_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_direction112:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_direction113
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_direction112
L__set_pin_direction113:
	MOVF       R0+0, 0
	IORWF      TRISE+0, 1
	GOTO       L_set_pin_direction35
L_set_pin_direction34:
;gpio.c,64 :: 		TRISE &= ~(1 << pin);
	MOVF       FARG_set_pin_direction_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_direction114:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_direction115
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_direction114
L__set_pin_direction115:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      TRISE+0, 1
L_set_pin_direction35:
;gpio.c,65 :: 		break;
	GOTO       L_set_pin_direction20
;gpio.c,66 :: 		}
L_set_pin_direction19:
	MOVF       FARG_set_pin_direction_port+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_direction21
	MOVF       FARG_set_pin_direction_port+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_direction24
	MOVF       FARG_set_pin_direction_port+0, 0
	XORLW      2
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_direction27
	MOVF       FARG_set_pin_direction_port+0, 0
	XORLW      3
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_direction30
	MOVF       FARG_set_pin_direction_port+0, 0
	XORLW      4
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_direction33
L_set_pin_direction20:
;gpio.c,67 :: 		}
L_end_set_pin_direction:
	RETURN
; end of _set_pin_direction

_set_pin_level:

;gpio.c,69 :: 		void set_pin_level(gpio_port_t port, gpio_pin_t pin, uint8_t level){
;gpio.c,70 :: 		if(!(VALIDATE_PORT(port)
	MOVLW      0
	SUBWF      FARG_set_pin_level_port+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_set_pin_level41
	MOVF       FARG_set_pin_level_port+0, 0
	SUBLW      4
	BTFSC      STATUS+0, 0
	GOTO       L_set_pin_level41
;gpio.c,71 :: 		|| VALIDATE_PIN(pin)
L__set_pin_level91:
	MOVLW      0
	SUBWF      FARG_set_pin_level_pin+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_set_pin_level41
	MOVF       FARG_set_pin_level_pin+0, 0
	SUBLW      7
	BTFSC      STATUS+0, 0
	GOTO       L_set_pin_level41
L__set_pin_level90:
;gpio.c,72 :: 		|| VALIDATE_LEVEL(level))) return;
	MOVF       FARG_set_pin_level_level+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_level41
	MOVF       FARG_set_pin_level_level+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_level41
L__set_pin_level89:
	CLRF       R0+0
	GOTO       L_set_pin_level40
L_set_pin_level41:
	MOVLW      1
	MOVWF      R0+0
L_set_pin_level40:
	MOVF       R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_set_pin_level44
	GOTO       L_end_set_pin_level
L_set_pin_level44:
;gpio.c,74 :: 		switch(port){
	GOTO       L_set_pin_level45
;gpio.c,75 :: 		case GPIO_PORTA:
L_set_pin_level47:
;gpio.c,76 :: 		if(level)
	MOVF       FARG_set_pin_level_level+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_level48
;gpio.c,77 :: 		PORTA |= 1 << pin;
	MOVF       FARG_set_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_level117:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_level118
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_level117
L__set_pin_level118:
	MOVF       R0+0, 0
	IORWF      PORTA+0, 1
	GOTO       L_set_pin_level49
L_set_pin_level48:
;gpio.c,79 :: 		PORTA &= ~(1 << pin);
	MOVF       FARG_set_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_level119:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_level120
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_level119
L__set_pin_level120:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      PORTA+0, 1
L_set_pin_level49:
;gpio.c,80 :: 		break;
	GOTO       L_set_pin_level46
;gpio.c,81 :: 		case GPIO_PORTB:
L_set_pin_level50:
;gpio.c,82 :: 		if(level)
	MOVF       FARG_set_pin_level_level+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_level51
;gpio.c,83 :: 		PORTB |= 1 << pin;
	MOVF       FARG_set_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_level121:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_level122
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_level121
L__set_pin_level122:
	MOVF       R0+0, 0
	IORWF      PORTB+0, 1
	GOTO       L_set_pin_level52
L_set_pin_level51:
;gpio.c,85 :: 		PORTB &= ~(1 << pin);
	MOVF       FARG_set_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_level123:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_level124
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_level123
L__set_pin_level124:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      PORTB+0, 1
L_set_pin_level52:
;gpio.c,86 :: 		break;
	GOTO       L_set_pin_level46
;gpio.c,87 :: 		case GPIO_PORTC:
L_set_pin_level53:
;gpio.c,88 :: 		if(level)
	MOVF       FARG_set_pin_level_level+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_level54
;gpio.c,89 :: 		PORTC |= 1 << pin;
	MOVF       FARG_set_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_level125:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_level126
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_level125
L__set_pin_level126:
	MOVF       R0+0, 0
	IORWF      PORTC+0, 1
	GOTO       L_set_pin_level55
L_set_pin_level54:
;gpio.c,91 :: 		PORTC &= ~(1 << pin);
	MOVF       FARG_set_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_level127:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_level128
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_level127
L__set_pin_level128:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      PORTC+0, 1
L_set_pin_level55:
;gpio.c,92 :: 		break;
	GOTO       L_set_pin_level46
;gpio.c,93 :: 		case GPIO_PORTD:
L_set_pin_level56:
;gpio.c,94 :: 		if(level)
	MOVF       FARG_set_pin_level_level+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_level57
;gpio.c,95 :: 		PORTD |= 1 << pin;
	MOVF       FARG_set_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_level129:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_level130
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_level129
L__set_pin_level130:
	MOVF       R0+0, 0
	IORWF      PORTD+0, 1
	GOTO       L_set_pin_level58
L_set_pin_level57:
;gpio.c,97 :: 		PORTD &= ~(1 << pin);
	MOVF       FARG_set_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_level131:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_level132
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_level131
L__set_pin_level132:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      PORTD+0, 1
L_set_pin_level58:
;gpio.c,98 :: 		break;
	GOTO       L_set_pin_level46
;gpio.c,99 :: 		case GPIO_PORTE:
L_set_pin_level59:
;gpio.c,100 :: 		if(level)
	MOVF       FARG_set_pin_level_level+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_level60
;gpio.c,101 :: 		PORTE |= 1 << pin;
	MOVF       FARG_set_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_level133:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_level134
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_level133
L__set_pin_level134:
	MOVF       R0+0, 0
	IORWF      PORTE+0, 1
	GOTO       L_set_pin_level61
L_set_pin_level60:
;gpio.c,103 :: 		PORTE &= ~(1 << pin);
	MOVF       FARG_set_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__set_pin_level135:
	BTFSC      STATUS+0, 2
	GOTO       L__set_pin_level136
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__set_pin_level135
L__set_pin_level136:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      PORTE+0, 1
L_set_pin_level61:
;gpio.c,104 :: 		break;
	GOTO       L_set_pin_level46
;gpio.c,105 :: 		}
L_set_pin_level45:
	MOVF       FARG_set_pin_level_port+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_level47
	MOVF       FARG_set_pin_level_port+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_level50
	MOVF       FARG_set_pin_level_port+0, 0
	XORLW      2
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_level53
	MOVF       FARG_set_pin_level_port+0, 0
	XORLW      3
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_level56
	MOVF       FARG_set_pin_level_port+0, 0
	XORLW      4
	BTFSC      STATUS+0, 2
	GOTO       L_set_pin_level59
L_set_pin_level46:
;gpio.c,106 :: 		}
L_end_set_pin_level:
	RETURN
; end of _set_pin_level

_set_port_level:

;gpio.c,108 :: 		void set_port_level(gpio_port_t port, uint8_t level){
;gpio.c,109 :: 		if(!VALIDATE_PORT(port)) return;
	MOVLW      0
	SUBWF      FARG_set_port_level_port+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_set_port_level63
	MOVF       FARG_set_port_level_port+0, 0
	SUBLW      4
	BTFSC      STATUS+0, 0
	GOTO       L_set_port_level63
	CLRF       R0+0
	GOTO       L_set_port_level62
L_set_port_level63:
	MOVLW      1
	MOVWF      R0+0
L_set_port_level62:
	MOVF       R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_set_port_level64
	GOTO       L_end_set_port_level
L_set_port_level64:
;gpio.c,110 :: 		switch(port){
	GOTO       L_set_port_level65
;gpio.c,111 :: 		case GPIO_PORTA:
L_set_port_level67:
;gpio.c,112 :: 		PORTA = level;
	MOVF       FARG_set_port_level_level+0, 0
	MOVWF      PORTA+0
;gpio.c,113 :: 		break;
	GOTO       L_set_port_level66
;gpio.c,114 :: 		case GPIO_PORTB:
L_set_port_level68:
;gpio.c,115 :: 		PORTB = level;
	MOVF       FARG_set_port_level_level+0, 0
	MOVWF      PORTB+0
;gpio.c,116 :: 		break;
	GOTO       L_set_port_level66
;gpio.c,117 :: 		case GPIO_PORTC:
L_set_port_level69:
;gpio.c,118 :: 		PORTC = level;
	MOVF       FARG_set_port_level_level+0, 0
	MOVWF      PORTC+0
;gpio.c,119 :: 		break;
	GOTO       L_set_port_level66
;gpio.c,120 :: 		case GPIO_PORTD:
L_set_port_level70:
;gpio.c,121 :: 		PORTD = level;
	MOVF       FARG_set_port_level_level+0, 0
	MOVWF      PORTD+0
;gpio.c,122 :: 		break;
	GOTO       L_set_port_level66
;gpio.c,123 :: 		case GPIO_PORTE:
L_set_port_level71:
;gpio.c,124 :: 		PORTE = level;
	MOVF       FARG_set_port_level_level+0, 0
	MOVWF      PORTE+0
;gpio.c,125 :: 		break;
	GOTO       L_set_port_level66
;gpio.c,126 :: 		}
L_set_port_level65:
	MOVF       FARG_set_port_level_port+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_set_port_level67
	MOVF       FARG_set_port_level_port+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_set_port_level68
	MOVF       FARG_set_port_level_port+0, 0
	XORLW      2
	BTFSC      STATUS+0, 2
	GOTO       L_set_port_level69
	MOVF       FARG_set_port_level_port+0, 0
	XORLW      3
	BTFSC      STATUS+0, 2
	GOTO       L_set_port_level70
	MOVF       FARG_set_port_level_port+0, 0
	XORLW      4
	BTFSC      STATUS+0, 2
	GOTO       L_set_port_level71
L_set_port_level66:
;gpio.c,127 :: 		}
L_end_set_port_level:
	RETURN
; end of _set_port_level

_get_pin_level:

;gpio.c,129 :: 		uint8_t get_pin_level(gpio_port_t port, gpio_pin_t pin){
;gpio.c,130 :: 		if(!(VALIDATE_PORT(port)
	MOVLW      0
	SUBWF      FARG_get_pin_level_port+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_get_pin_level77
	MOVF       FARG_get_pin_level_port+0, 0
	SUBLW      4
	BTFSC      STATUS+0, 0
	GOTO       L_get_pin_level77
;gpio.c,131 :: 		|| VALIDATE_PIN(pin))) return -1;
L__get_pin_level93:
	MOVLW      0
	SUBWF      FARG_get_pin_level_pin+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_get_pin_level77
	MOVF       FARG_get_pin_level_pin+0, 0
	SUBLW      7
	BTFSC      STATUS+0, 0
	GOTO       L_get_pin_level77
L__get_pin_level92:
	CLRF       R0+0
	GOTO       L_get_pin_level76
L_get_pin_level77:
	MOVLW      1
	MOVWF      R0+0
L_get_pin_level76:
	MOVF       R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_get_pin_level78
	MOVLW      255
	MOVWF      R0+0
	GOTO       L_end_get_pin_level
L_get_pin_level78:
;gpio.c,133 :: 		switch(port){
	GOTO       L_get_pin_level79
;gpio.c,134 :: 		case GPIO_PORTA:
L_get_pin_level81:
;gpio.c,135 :: 		return ((PORTA >> pin) & 1);
	MOVF       FARG_get_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVF       PORTA+0, 0
	MOVWF      R0+0
	MOVF       R1+0, 0
L__get_pin_level139:
	BTFSC      STATUS+0, 2
	GOTO       L__get_pin_level140
	RRF        R0+0, 1
	BCF        R0+0, 7
	ADDLW      255
	GOTO       L__get_pin_level139
L__get_pin_level140:
	MOVLW      1
	ANDWF      R0+0, 1
	GOTO       L_end_get_pin_level
;gpio.c,137 :: 		case GPIO_PORTB:
L_get_pin_level82:
;gpio.c,138 :: 		return ((PORTB >> pin) & 1);
	MOVF       FARG_get_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVF       PORTB+0, 0
	MOVWF      R0+0
	MOVF       R1+0, 0
L__get_pin_level141:
	BTFSC      STATUS+0, 2
	GOTO       L__get_pin_level142
	RRF        R0+0, 1
	BCF        R0+0, 7
	ADDLW      255
	GOTO       L__get_pin_level141
L__get_pin_level142:
	MOVLW      1
	ANDWF      R0+0, 1
	GOTO       L_end_get_pin_level
;gpio.c,140 :: 		case GPIO_PORTC:
L_get_pin_level83:
;gpio.c,141 :: 		return ((PORTC >> pin) & 1);
	MOVF       FARG_get_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVF       PORTC+0, 0
	MOVWF      R0+0
	MOVF       R1+0, 0
L__get_pin_level143:
	BTFSC      STATUS+0, 2
	GOTO       L__get_pin_level144
	RRF        R0+0, 1
	BCF        R0+0, 7
	ADDLW      255
	GOTO       L__get_pin_level143
L__get_pin_level144:
	MOVLW      1
	ANDWF      R0+0, 1
	GOTO       L_end_get_pin_level
;gpio.c,143 :: 		case GPIO_PORTD:
L_get_pin_level84:
;gpio.c,144 :: 		return ((PORTD >> pin) & 1);
	MOVF       FARG_get_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVF       PORTD+0, 0
	MOVWF      R0+0
	MOVF       R1+0, 0
L__get_pin_level145:
	BTFSC      STATUS+0, 2
	GOTO       L__get_pin_level146
	RRF        R0+0, 1
	BCF        R0+0, 7
	ADDLW      255
	GOTO       L__get_pin_level145
L__get_pin_level146:
	MOVLW      1
	ANDWF      R0+0, 1
	GOTO       L_end_get_pin_level
;gpio.c,146 :: 		case GPIO_PORTE:
L_get_pin_level85:
;gpio.c,147 :: 		return ((PORTE >> pin) & 1);
	MOVF       FARG_get_pin_level_pin+0, 0
	MOVWF      R1+0
	MOVF       PORTE+0, 0
	MOVWF      R0+0
	MOVF       R1+0, 0
L__get_pin_level147:
	BTFSC      STATUS+0, 2
	GOTO       L__get_pin_level148
	RRF        R0+0, 1
	BCF        R0+0, 7
	ADDLW      255
	GOTO       L__get_pin_level147
L__get_pin_level148:
	MOVLW      1
	ANDWF      R0+0, 1
	GOTO       L_end_get_pin_level
;gpio.c,149 :: 		}
L_get_pin_level79:
	MOVF       FARG_get_pin_level_port+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_get_pin_level81
	MOVF       FARG_get_pin_level_port+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_get_pin_level82
	MOVF       FARG_get_pin_level_port+0, 0
	XORLW      2
	BTFSC      STATUS+0, 2
	GOTO       L_get_pin_level83
	MOVF       FARG_get_pin_level_port+0, 0
	XORLW      3
	BTFSC      STATUS+0, 2
	GOTO       L_get_pin_level84
	MOVF       FARG_get_pin_level_port+0, 0
	XORLW      4
	BTFSC      STATUS+0, 2
	GOTO       L_get_pin_level85
;gpio.c,150 :: 		}
L_end_get_pin_level:
	RETURN
; end of _get_pin_level
