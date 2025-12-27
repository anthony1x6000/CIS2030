*-----------------------------------------------------------
* Title        : polling.X68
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
    ORG    $1000
START:                  ; first instruction of program

* Put program code here





    LEA LED,A0 ; load address stored in LED to A0
    MOVE.B #0,(A0) ; move 0 into the contents of a0, to make the leds turn off 



    
POLL:
    LEA BUTTON,A1 ; load button address into a1
    MOVE.B (A1),D0 ; move the contents of a1 into do 
    AND.B #%10000000,D0 ; and operation to set all to zero except the start 
    CMP.B #%00000000,D0 ; check if button was set to 1, if it was 1, then the above and operation would set it to 10000000, otherwise it would be 00000000 
    BNE POLL
    
    MOVE.B SWITCH,D1 ; move switch addr into d1, which moves the contents of switch into d1
    MOVE.B D1,(A0) ; move d1 into a0 contents
    BRA POLL   

    SIMHALT             ; halt simulator
    * Put variables and constants here

LED         EQU $E00010         ;address of LEDs
SWITCH      EQU     $E00012     ;address of toggle switches
BUTTON EQU $E00014

    END    START        ; last line of source


*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
