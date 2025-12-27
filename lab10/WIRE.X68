*-----------------------------------------------------------
* Title        : wire.X68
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
    MOVE.B BUTTONS,D0
    NOT.B D0
    MOVE.B D0,LED 
    
    BRA START 
    
    SIMHALT            

    END    START







*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
