; PIC12F675 Configuration Bit Settings

; Assembly source line config statements

; CONFIG
  CONFIG  FOSC = INTRCIO        ; Oscillator Selection bits (INTOSC oscillator: I/O function on GP4/OSC2/CLKOUT pin, I/O function on GP5/OSC1/CLKIN)
  CONFIG  WDTE = OFF            ; Watchdog Timer Enable bit (WDT disabled)
  CONFIG  PWRTE = ON            ; Power-Up Timer Enable bit (PWRT enabled)
  CONFIG  MCLRE = OFF           ; GP3/MCLR pin function select (GP3/MCLR pin function is digital I/O, MCLR internally tied to VDD)
  CONFIG  BOREN = OFF           ; Brown-out Detect Enable bit (BOD disabled)
  CONFIG  CP = OFF              ; Code Protection bit (Program Memory code protection is disabled)
  CONFIG  CPD = OFF             ; Data Code Protection bit (Data memory code protection is disabled)

// config statements should precede project file includes.
#include <xc.inc>


  

PSECT resetVect, class=CODE, delta=2
resetVect:
  PAGESEL main
  goto main

DELAY0 equ 0x20
DELAY1 equ 0x21
DELAY2 equ 0x22
DELAY3 equ 0x23

movlf	MACRO arg1,arg2
  movlw ((arg2 >> 0) AND 0xff)
  movwf arg1+0
  
  movlw ((arg2 >> 8) AND 0xff)
  movwf arg1+1
 
  movlw ((arg2 >> 16) AND 0xff)
  movwf arg1+2

  movlw ((arg2 >> 24) AND 0xff)
  movwf arg1+3
ENDM
 

 

  
PSECT code
main:
    bcf   STATUS, 5       ; Acesso ao bank0
    clrf  GPIO            ; Limpa todos os bits do GPIO
    movlw 07h
    movwf CMCON           ; Desabilita comparador
    bsf   STATUS, 5       ; Acesso ao bank1
    clrf  ANSEL           ; Digital I/O
    movlw 3eh             ; Configura GP0 para output e o restante para input
    movwf TRISIO
    bcf   STATUS, 5       ; Retorna ao bank0
    

    
loop:
    bcf  GPIO, 0          ; Limpa o bit 0 do reg. GPIO
    
    movlf 0x20,333333
    call  delay
    
    bsf  GPIO, 0          ; Carrega1 no bit 0 do reg. GPIO
    
    movlf 0x20,333333
    call  delay

    goto loop

delay:
    incf DELAY0, F
    incf DELAY1, F
    incf DELAY2, F
    incf DELAY3, F
    
delayLoop:    
    decfsz DELAY0
    goto delayLoop
    
    decfsz DELAY1
    goto delayLoop
    
    decfsz DELAY2
    goto delayLoop
    
    decfsz DELAY3
    goto delayLoop
    
    return
    
END resetVect