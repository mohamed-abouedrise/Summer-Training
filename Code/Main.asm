
_main:

;Main.c,17 :: 		void main(){
;Main.c,18 :: 		char leds[] = {0b00100001, 0b00100010, 0b00010100, 0b00001100};
	MOVLW      33
	MOVWF      main_leds_L0+0
	MOVLW      34
	MOVWF      main_leds_L0+1
	MOVLW      20
	MOVWF      main_leds_L0+2
	MOVLW      12
	MOVWF      main_leds_L0+3
	CLRF       main_a_L0+0
	CLRF       main_click_L0+0
;Main.c,21 :: 		config_port(GPIO_PORTC, 0x00, 0x00, 0xFF);
	MOVLW      2
	MOVWF      FARG_config_port_port+0
	CLRF       FARG_config_port_value+0
	CLRF       FARG_config_port_direction+0
	MOVLW      255
	MOVWF      FARG_config_port_mask+0
	CALL       _config_port+0
;Main.c,22 :: 		config_port(GPIO_PORTD, 0x00, 0x00, 0x3F);
	MOVLW      3
	MOVWF      FARG_config_port_port+0
	CLRF       FARG_config_port_value+0
	CLRF       FARG_config_port_direction+0
	MOVLW      63
	MOVWF      FARG_config_port_mask+0
	CALL       _config_port+0
;Main.c,23 :: 		config_port(GPIO_PORTB, 0x00, 0x03, 0x03);
	MOVLW      1
	MOVWF      FARG_config_port_port+0
	CLRF       FARG_config_port_value+0
	MOVLW      3
	MOVWF      FARG_config_port_direction+0
	MOVLW      3
	MOVWF      FARG_config_port_mask+0
	CALL       _config_port+0
;Main.c,24 :: 		GIE_bit = 1;
	BSF        GIE_bit+0, BitPos(GIE_bit+0)
;Main.c,25 :: 		INTE_bit = 1;
	BSF        INTE_bit+0, BitPos(INTE_bit+0)
;Main.c,26 :: 		while(1){
L_main0:
;Main.c,27 :: 		set_port_level(GPIO_PORTD, leds[phase]);
	MOVLW      3
	MOVWF      FARG_set_port_level_port+0
	MOVF       _phase+0, 0
	ADDLW      main_leds_L0+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      FARG_set_port_level_level+0
	CALL       _set_port_level+0
;Main.c,28 :: 		if(manual && phase != 1 && phase != 3){
	MOVF       _manual+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main4
	MOVF       _phase+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_main4
	MOVF       _phase+0, 0
	XORLW      3
	BTFSC      STATUS+0, 2
	GOTO       L_main4
L__main34:
;Main.c,29 :: 		tens = 9;
	MOVLW      9
	MOVWF      _tens+0
;Main.c,30 :: 		ones = 9;
	MOVLW      9
	MOVWF      _ones+0
;Main.c,31 :: 		tens2 = 9;
	MOVLW      9
	MOVWF      _tens2+0
;Main.c,32 :: 		ones2 = 9;
	MOVLW      9
	MOVWF      _ones2+0
;Main.c,33 :: 		seven_segment_rendering(tens, ones, tens2, ones2, 1);
	MOVLW      9
	MOVWF      FARG_seven_segment_rendering_tens+0
	MOVLW      9
	MOVWF      FARG_seven_segment_rendering_ones+0
	MOVLW      9
	MOVWF      FARG_seven_segment_rendering_tens2+0
	MOVLW      9
	MOVWF      FARG_seven_segment_rendering_ones2+0
	MOVLW      1
	MOVWF      FARG_seven_segment_rendering_count+0
	CALL       _seven_segment_rendering+0
;Main.c,34 :: 		if(get_pin_level(GPIO_PORTB, GPIO_PIN1)){
	MOVLW      1
	MOVWF      FARG_get_pin_level_port+0
	MOVLW      1
	MOVWF      FARG_get_pin_level_pin+0
	CALL       _get_pin_level+0
	MOVF       R0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main5
;Main.c,35 :: 		if(!click){
	MOVF       main_click_L0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main6
;Main.c,36 :: 		phase++;
	INCF       _phase+0, 1
;Main.c,37 :: 		phase %= 4;
	MOVLW      3
	ANDWF      _phase+0, 1
;Main.c,38 :: 		ones = 3;
	MOVLW      3
	MOVWF      _ones+0
;Main.c,39 :: 		tens = 0;
	CLRF       _tens+0
;Main.c,40 :: 		ones2 = 3;
	MOVLW      3
	MOVWF      _ones2+0
;Main.c,41 :: 		tens2 = 0;
	CLRF       _tens2+0
;Main.c,42 :: 		click = 1;
	MOVLW      1
	MOVWF      main_click_L0+0
;Main.c,43 :: 		}
L_main6:
;Main.c,44 :: 		}else{
	GOTO       L_main7
L_main5:
;Main.c,45 :: 		click = 0;
	CLRF       main_click_L0+0
;Main.c,46 :: 		}
L_main7:
;Main.c,47 :: 		}else{
	GOTO       L_main8
L_main4:
;Main.c,48 :: 		seven_segment_rendering(tens, ones, tens2, ones2, 250);
	MOVF       _tens+0, 0
	MOVWF      FARG_seven_segment_rendering_tens+0
	MOVF       _ones+0, 0
	MOVWF      FARG_seven_segment_rendering_ones+0
	MOVF       _tens2+0, 0
	MOVWF      FARG_seven_segment_rendering_tens2+0
	MOVF       _ones2+0, 0
	MOVWF      FARG_seven_segment_rendering_ones2+0
	MOVLW      250
	MOVWF      FARG_seven_segment_rendering_count+0
	CALL       _seven_segment_rendering+0
;Main.c,49 :: 		if(ones != 0)
	MOVF       _ones+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_main9
;Main.c,50 :: 		ones--;
	DECF       _ones+0, 1
	GOTO       L_main10
L_main9:
;Main.c,51 :: 		else if(tens != 0){
	MOVF       _tens+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_main11
;Main.c,52 :: 		tens--;
	DECF       _tens+0, 1
;Main.c,53 :: 		ones = 9;
	MOVLW      9
	MOVWF      _ones+0
;Main.c,54 :: 		}
L_main11:
L_main10:
;Main.c,55 :: 		if(tens == 0 && ones == 0){
	MOVF       _tens+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main14
	MOVF       _ones+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main14
L__main33:
;Main.c,56 :: 		phase++;
	INCF       _phase+0, 1
;Main.c,57 :: 		phase %= 4;
	MOVLW      3
	ANDWF      _phase+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	MOVWF      _phase+0
;Main.c,58 :: 		a = 1;
	MOVLW      1
	MOVWF      main_a_L0+0
;Main.c,59 :: 		tens = time_tens[phase];
	MOVF       R0+0, 0
	ADDLW      _time_tens+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      _tens+0
;Main.c,60 :: 		ones = time_ones[phase];
	MOVF       R0+0, 0
	ADDLW      _time_ones+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      _ones+0
;Main.c,61 :: 		}
L_main14:
;Main.c,62 :: 		if(ones2 != 0)
	MOVF       _ones2+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_main15
;Main.c,63 :: 		ones2--;
	DECF       _ones2+0, 1
	GOTO       L_main16
L_main15:
;Main.c,64 :: 		else if(tens2 != 0){
	MOVF       _tens2+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_main17
;Main.c,65 :: 		tens2--;
	DECF       _tens2+0, 1
;Main.c,66 :: 		ones2 = 9;
	MOVLW      9
	MOVWF      _ones2+0
;Main.c,67 :: 		}
L_main17:
L_main16:
;Main.c,68 :: 		if(tens2 == 0 && ones2 == 0){
	MOVF       _tens2+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main20
	MOVF       _ones2+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main20
L__main32:
;Main.c,69 :: 		if(a == 0){
	MOVF       main_a_L0+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main21
;Main.c,70 :: 		phase++;
	INCF       _phase+0, 1
;Main.c,71 :: 		set_pin_level(GPIO_PORTA, GPIO_PIN0, HIGH);
	CLRF       FARG_set_pin_level_port+0
	CLRF       FARG_set_pin_level_pin+0
	MOVLW      1
	MOVWF      FARG_set_pin_level_level+0
	CALL       _set_pin_level+0
;Main.c,72 :: 		phase %= 4;
	MOVLW      3
	ANDWF      _phase+0, 1
;Main.c,73 :: 		a = 1;
	MOVLW      1
	MOVWF      main_a_L0+0
;Main.c,74 :: 		}
L_main21:
;Main.c,75 :: 		tens2 = time_tens2[phase];
	MOVF       _phase+0, 0
	ADDLW      _time_tens2+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      _tens2+0
;Main.c,76 :: 		ones2 = time_ones2[phase];
	MOVF       _phase+0, 0
	ADDLW      _time_ones2+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      _ones2+0
;Main.c,77 :: 		}
L_main20:
;Main.c,78 :: 		a = 0;
	CLRF       main_a_L0+0
;Main.c,79 :: 		}
L_main8:
;Main.c,80 :: 		}
	GOTO       L_main0
;Main.c,81 :: 		}
L_end_main:
	GOTO       $+0
; end of _main

_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0

;Main.c,83 :: 		void interrupt(){
;Main.c,84 :: 		if(INTF_bit){
	BTFSS      INTF_bit+0, BitPos(INTF_bit+0)
	GOTO       L_interrupt22
;Main.c,85 :: 		INTF_bit = 0;
	BCF        INTF_bit+0, BitPos(INTF_bit+0)
;Main.c,86 :: 		if(manual){
	MOVF       _manual+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_interrupt23
;Main.c,87 :: 		manual = 0;
	CLRF       _manual+0
;Main.c,88 :: 		ones = time_ones[phase];
	MOVF       _phase+0, 0
	ADDLW      _time_ones+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      _ones+0
;Main.c,89 :: 		tens = time_tens[phase];
	MOVF       _phase+0, 0
	ADDLW      _time_tens+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      _tens+0
;Main.c,90 :: 		ones2 = time_ones2[phase];
	MOVF       _phase+0, 0
	ADDLW      _time_ones2+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      _ones2+0
;Main.c,91 :: 		tens2 = time_tens2[phase];
	MOVF       _phase+0, 0
	ADDLW      _time_tens2+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      _tens2+0
;Main.c,92 :: 		}else{
	GOTO       L_interrupt24
L_interrupt23:
;Main.c,93 :: 		manual = 1;
	MOVLW      1
	MOVWF      _manual+0
;Main.c,94 :: 		}
L_interrupt24:
;Main.c,95 :: 		}
L_interrupt22:
;Main.c,96 :: 		}
L_end_interrupt:
L__interrupt37:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_seven_segment_rendering:

;Main.c,98 :: 		void seven_segment_rendering(uint8_t tens, uint8_t ones, uint8_t tens2, uint8_t ones2, uint8_t count){
;Main.c,99 :: 		char counter = 0;
	CLRF       seven_segment_rendering_counter_L0+0
;Main.c,100 :: 		for(counter = count; counter > 0; counter--){
	MOVF       FARG_seven_segment_rendering_count+0, 0
	MOVWF      seven_segment_rendering_counter_L0+0
L_seven_segment_rendering25:
	MOVF       seven_segment_rendering_counter_L0+0, 0
	SUBLW      0
	BTFSC      STATUS+0, 0
	GOTO       L_seven_segment_rendering26
;Main.c,101 :: 		render_number(tens, 1);
	MOVF       FARG_seven_segment_rendering_tens+0, 0
	MOVWF      FARG_render_number_number+0
	MOVLW      1
	MOVWF      FARG_render_number_segment_number+0
	CALL       _render_number+0
;Main.c,102 :: 		Delay_ms(delay);
	MOVLW      3
	MOVWF      R12+0
	MOVLW      151
	MOVWF      R13+0
L_seven_segment_rendering28:
	DECFSZ     R13+0, 1
	GOTO       L_seven_segment_rendering28
	DECFSZ     R12+0, 1
	GOTO       L_seven_segment_rendering28
	NOP
	NOP
;Main.c,103 :: 		render_number(ones, 0);
	MOVF       FARG_seven_segment_rendering_ones+0, 0
	MOVWF      FARG_render_number_number+0
	CLRF       FARG_render_number_segment_number+0
	CALL       _render_number+0
;Main.c,104 :: 		Delay_ms(delay);
	MOVLW      3
	MOVWF      R12+0
	MOVLW      151
	MOVWF      R13+0
L_seven_segment_rendering29:
	DECFSZ     R13+0, 1
	GOTO       L_seven_segment_rendering29
	DECFSZ     R12+0, 1
	GOTO       L_seven_segment_rendering29
	NOP
	NOP
;Main.c,105 :: 		render_number(tens2, 3);
	MOVF       FARG_seven_segment_rendering_tens2+0, 0
	MOVWF      FARG_render_number_number+0
	MOVLW      3
	MOVWF      FARG_render_number_segment_number+0
	CALL       _render_number+0
;Main.c,106 :: 		Delay_ms(delay);
	MOVLW      3
	MOVWF      R12+0
	MOVLW      151
	MOVWF      R13+0
L_seven_segment_rendering30:
	DECFSZ     R13+0, 1
	GOTO       L_seven_segment_rendering30
	DECFSZ     R12+0, 1
	GOTO       L_seven_segment_rendering30
	NOP
	NOP
;Main.c,107 :: 		render_number(ones2, 2);
	MOVF       FARG_seven_segment_rendering_ones2+0, 0
	MOVWF      FARG_render_number_number+0
	MOVLW      2
	MOVWF      FARG_render_number_segment_number+0
	CALL       _render_number+0
;Main.c,108 :: 		Delay_ms(delay);
	MOVLW      3
	MOVWF      R12+0
	MOVLW      151
	MOVWF      R13+0
L_seven_segment_rendering31:
	DECFSZ     R13+0, 1
	GOTO       L_seven_segment_rendering31
	DECFSZ     R12+0, 1
	GOTO       L_seven_segment_rendering31
	NOP
	NOP
;Main.c,100 :: 		for(counter = count; counter > 0; counter--){
	DECF       seven_segment_rendering_counter_L0+0, 1
;Main.c,109 :: 		}
	GOTO       L_seven_segment_rendering25
L_seven_segment_rendering26:
;Main.c,110 :: 		}
L_end_seven_segment_rendering:
	RETURN
; end of _seven_segment_rendering

_render_number:

;Main.c,112 :: 		void render_number(uint8_t number, uint8_t segment_number){
;Main.c,113 :: 		set_port_level(GPIO_PORTC, number);
	MOVLW      2
	MOVWF      FARG_set_port_level_port+0
	MOVF       FARG_render_number_number+0, 0
	MOVWF      FARG_set_port_level_level+0
	CALL       _set_port_level+0
;Main.c,114 :: 		set_pin_level(GPIO_PORTC, GPIO_PIN4 + segment_number, HIGH);
	MOVLW      2
	MOVWF      FARG_set_pin_level_port+0
	MOVF       FARG_render_number_segment_number+0, 0
	ADDLW      4
	MOVWF      FARG_set_pin_level_pin+0
	MOVLW      1
	MOVWF      FARG_set_pin_level_level+0
	CALL       _set_pin_level+0
;Main.c,115 :: 		}
L_end_render_number:
	RETURN
; end of _render_number
