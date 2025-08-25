#line 1 "D:/Mohamed/summer training project/summer training.c"
void main(){
 char tens1 = 2, tens2 = 2, ones1 = 0, ones2 = 0, timer = 0;
 TRISC = 0;
 TRISD = 0;
 while(1){
 for(timer = 250; timer > 0; timer--){
 PORTD = ~2;
 PORTC = ones1;
 Delay_ms(1);
 PORTD = ~1;
 PORTC = tens1;
 Delay_ms(1);
 PORTD = ~8;
 PORTC = ones2;
 Delay_ms(1);
 PORTD = ~4;
 PORTC = tens2;
 Delay_ms(1);
 }
 if(ones1 == 0){
 tens1--;
 ones1 = 9;
 }else
 ones1--;
 if(ones2 == 0){
 tens2--;
 ones2 = 9;
 }else
 ones2--;
 }
}
