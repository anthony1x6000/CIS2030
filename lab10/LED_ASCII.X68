*-----------------------------------------------------------
* Title        : LED_ASCII.X68
* Student Name : ANTHONY S
* Student ID   : Redacted
* Date         : 11-17-25
* Lab Section  : 0203  
* Description  : 
*-----------------------------------------------------------
* I have exclusive control over this submission via my password.
* By including this statement in this header, I certify that
* I have read and understood the University policy in academic
* integrity and I assert that this work is my own. I have
* not used any unapproved external resources including LLM
* models. Furthermore, I certify that is assignment was
* prepared by me specifically for this course.

HARDWARE    EQU $E00000     ;base address of the hardware devices
LED         EQU $E00010         ;address of LEDs

    ORG    $1000
START:    
    MOVE    #5,D0          ;task 5

    TRAP    #15             ;system call
    
    CMP.B #'q',D1
    BEQ EXIT
    
    MOVE.B D1,LED
    BRA START 
    
    LEA     HARDWARE,A1     ;load hardware address
;    MOVE.B  #$0F,LED(A1)    ;turn on LEDs            
EXIT: 
    SIMHALT             
    END    START       







*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
