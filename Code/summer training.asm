
_main:

;summer training.c,1 :: 		void main(){
;summer training.c,2 :: 		char tens1 = 2, tens2 = 2, ones1 = 0, ones2 = 0, timer = 0;
	MOVLW      2
	MOVWF      main_tens1_L0+0
	MOVLW      2
	MOVWF      main_tens2_L0+0
	CLRF       main_ones1_L0+0
	CLRF       main_ones2_L0+0
	CLRF       main_timer_L0+0
;summer training.c,3 :: 		TRISC = 0;
	CLRF       TRISC+0
;summer training.c,4 :: 		TRISD = 0;
	CLRF       TRISD+0
;summer training.c,5 :: 		while(1){
L_main0:
;summer training.c,6 :: 		for(timer = 250; timer > 0; timer--){
	MOVLW      250
	MOVWF      main_timer_L0+0
L_main2:
	MOVF       main_timer_L0+0, 0
	SUBLW      0
	BTFSC      STATUS+0, 0
	GOTO       L_main3
;summer training.c,7 :: 		PORTD = ~2;
	MOVLW      253
	MOVWF      PORTD+0
;summer training.c,8 :: 		PORTC = ones1;
	MOVF       main_ones1_L0+0, 0
	MOVWF      PORTC+0
;summer training.c,9 :: 		Delay_ms(1);
	MOVLW      3
	MOVWF      R12+0
	MOVLW      151
	MOVWF      R13+0
L_main5:
	DECFSZ     R13+0, 1
	GOTO       L_main5
	DECFSZ     R12+0, 1
	GOTO       L_main5
	NOP
	NOP
;summer training.c,10 :: 		PORTD = ~1;
	MOVLW      254
	MOVWF      PORTD+0
;summer training.c,11 :: 		PORTC = tens1;
	MOVF       main_tens1_L0+0, 0
	MOVWF      PORTC+0
;summer training.c,12 :: 		Delay_ms(1);
	MOVLW      3
	MOVWF      R12+0
	MOVLW      151
	MOVWF      R13+0
L_main6:
	DECFSZ     R13+0, 1
	GOTO       L_main6
	DECFSZ     R12+0, 1
	GOTO       L_main6
	NOP
	NOP
;summer training.c,13 :: 		PORTD = ~8;
	MOVLW      247
	MOVWF      PORTD+0
;summer training.c,14 :: 		PORTC = ones2;
	MOVF       main_ones2_L0+0, 0
	MOVWF      PORTC+0
;summer training.c,15 :: 		Delay_ms(1);
	MOVLW      3
	MOVWF      R12+0
	MOVLW      151
	MOVWF      R13+0
L_main7:
	DECFSZ     R13+0, 1
	GOTO       L_main7
	DECFSZ     R12+0, 1
	GOTO       L_main7
	NOP
	NOP
;summer training.c,16 :: 		PORTD = ~4;
	MOVLW      251
	MOVWF      PORTD+0
;summer training.c,17 :: 		PORTC = tens2;
	MOVF       main_tens2_L0+0, 0
	MOVWF      PORTC+0
;summer training.c,18 :: 		Delay_ms(1);
	MOVLW      3
	MOVWF      R12+0
	MOVLW      151
	MOVWF      R13+0
L_main8:
	DECFSZ     R13+0, 1
	GOTO       L_main8
	DECFSZ     R12+0, 1
	GOTO       L_main8
	NOP
	NOP
;summer training.c,6 :: 		for(timer = 250; timer > 0; timer--){
	DECF       main_timer_L0+0, 1
;summer training.c,19 :: 		}
	GOTO       L_main2
L_main3:
;summer training.c,20 :: 		if(ones1 == 0){
	MOVF       main_ones1_L0+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main9
;summer training.c,21 :: 		tens1--;
	DECF       main_tens1_L0+0, 1
;summer training.c,22 :: 		ones1 = 9;
	MOVLW      9
	MOVWF      main_ones1_L0+0
;summer training.c,23 :: 		}else
	GOTO       L_main10
L_main9:
;summer training.c,24 :: 		ones1--;
	DECF       main_ones1_L0+0, 1
L_main10:
;summer training.c,25 :: 		if(ones2 == 0){
	MOVF       main_ones2_L0+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main11
;summer training.c,26 :: 		tens2--;
	DECF       main_tens2_L0+0, 1
;summer training.c,27 :: 		ones2 = 9;
	MOVLW      9
	MOVWF      main_ones2_L0+0
;summer training.c,28 :: 		}else
	GOTO       L_main12
L_main11:
;summer training.c,29 :: 		ones2--;
	DECF       main_ones2_L0+0, 1
L_main12:
;summer training.c,30 :: 		}
	GOTO       L_main0
;summer training.c,31 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
