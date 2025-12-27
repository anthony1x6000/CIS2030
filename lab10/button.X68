*-----------------------------------------------------------
* Title        : button.X68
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


HARDWARE    EQU     $E00000 ;base address of hardware
BUTTONS      EQU     $E00014     ;address of toggle switches
LED EQU $E00010


    
    ORG    $1000

START:       
    LEA BUTTONS,A0 ; set a0 to address stored in buttons 
    MOVE.B (A0),D0 ; move contents of a0 into d0 
    NOT.B D0 ; not operation on d0, as d0 will always be FF to start, so led will always be on, dont want the leds to always be on 
    MOVE.B D0,LED ; move contents of d0 into the address of LED 
    
    BRA START ; unconditional jump to start again 
    
    SIMHALT            

    END    START







*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
