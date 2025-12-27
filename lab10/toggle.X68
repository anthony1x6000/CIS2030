*-----------------------------------------------------------
* Title        : toggle.X68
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
TOGGLE      EQU     $E00012     ;address of toggle switches
LED EQU $E00010


    
    ORG    $1000

START:       
    LEA TOGGLE,A0 ; load address of toggle switches into a0 
    MOVE.B (A0),LED ; move the contents of a0 into the address in LED 

    
    BRA START 
    
    SIMHALT            

    END    START






*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
