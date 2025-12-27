*-----------------------------------------------------------
* Title        : CPU-State.X68
* Student Name : ANTHONY S
* Student ID   : Redacted
* Date         : 11-15-25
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

    MEMORY ROM 0,1023 ; allocate vector table into ROM 

ADDR EQU     $88 ; trap 2. trap #n (4(32 + n)) in base 16 is 0x88
        ORG     ADDR
        DC.L    HANDLER
        
    ORG    $1000

START:                  ; first instruction of program

* Put program code here
    ANDI    #$DFFF,SR ; clear supervisor bit by masking $1101 in the upper word of the SR , so should be in user mode
;    ORI     #$2000,SR ; set supervisor bit 
    TRAP #2

    SIMHALT             ; halt simulator

HANDLER:
    MOVE.W (A7),D0 ; move the old SR which is stored at 4(A7) / the upper word of 0xFE into d0
;    Move.L #$FFFFFFFF,D0

    LEA LED,A0 ;load the eff address of LED variable into A0
    MOVE.B #2,(A0) ; set the second LED on


    BTST #13,D0 ; test bit 13 in d0 to see if it is zero 
    BNE SUPERVISOR ;if tested bit zero, Z is set 

USER:
    MOVE.B #0,(A0) ; all leds off 
    RTE

SUPERVISOR:
    MOVE.B #1,(A0) ; led on 
    RTE


* Put variables and constants here
LED EQU $E00010
    END    START        ; last line of source




*~Font name~Courier New~
*~Font size~14~
*~Tab type~1~
*~Tab size~4~
