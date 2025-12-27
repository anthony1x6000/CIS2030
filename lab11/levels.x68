*-----------------------------------------------------------
* Title        : levels.X68
* Student Name : ANTHONY S
* Student ID   : Redacted
* Date         : 11-25-25
* Lab Section  : redacted  
* Description  : 
*-----------------------------------------------------------
* I have exclusive control over this submission via my password.
* By including this statement in this header, I certify that
* I have read and understood the University policy in academic
* integrity and I assert that this work is my own. I have
* not used any unapproved external resources including LLM
* models. Furthermore, I certify that is assignment was
* prepared by me specifically for this course.

DELAY EQU $1000000

    ORG $8000

START:

    MOVE.L #ISR1,$64   
    MOVE.L #ISR2,$68   
    MOVE.L #ISR3,$6C   
    MOVE.L #ISR4,$70    
    MOVE.L #ISR5,$74    
    MOVE.L #ISR6,$78    
    MOVE.L #ISR7,$7C    ;end table 1 
    

     
MAIN: 
    NOP
    BRA MAIN

ISR1:
    ORI.W #$0700,SR ; mask all interrupts 
    MOVEM.L A1/D0-D1,-(A7) ; save registers 
    ANDI.W #$F9FF,SR ; mask level 1 only 

    LEA MSG1START,A1
    MOVE.B #13,D0 ; task 13 - display 
    TRAP #15
    MOVE.L #DELAY,D1
LOOP1:
    NOP ; apply NOP operation for delay 
    SUBQ.L #1,D1 ; decrement delay count 
    BNE LOOP1 ; if delay didnt hit zero yet, loop again 
    LEA MSG1END,A1 ; if delay is zero, print end message 
    MOVE.B #13,D0 
    TRAP #15 
    ORI.W #$0700,SR ; mask all interrupts again 
    MOVEM.L (A7)+,A1/D0-D1 ; restore registers 
    RTE
    
ISR2:
    ORI.W #$0700,SR ; mask all interrupts 
    MOVEM.L A1/D0-D1,-(A7) ; save registers 
    ANDI.W #$FAFF,SR ; mask level 2 only 

    LEA MSG2START,A1
    MOVE.B #13,D0 ; task 13 - display 
    TRAP #15
    MOVE.L #DELAY,D1
LOOP2:
    NOP
    SUBQ.L #1,D1
    BNE LOOP2
    LEA MSG2END,A1
    MOVE.B #13,D0
    TRAP #15
    ORI.W #$0700,SR ; mask all interrupts again 
    MOVEM.L (A7)+,A1/D0-D1
    RTE
    
ISR3:
    ORI.W #$0700,SR ; mask all interrupts 
    MOVEM.L A1/D0-D1,-(A7) ; save registers 
    ANDI.W #$FBFF,SR 

    LEA MSG3START,A1
    MOVE.B #13,D0 ; task 13 - display 
    TRAP #15
    MOVE.L #DELAY,D1
LOOP3:
    NOP
    SUBQ.L #1,D1
    BNE LOOP3
    LEA MSG3END,A1
    MOVE.B #13,D0
    TRAP #15
    ORI.W #$0700,SR ; mask all interrupts again 
    MOVEM.L (A7)+,A1/D0-D1
    RTE

ISR4:
    ORI.W #$0700,SR ; mask all interrupts 
    MOVEM.L A1/D0-D1,-(A7) ; save registers 
    ANDI.W #$FCFF,SR 

    LEA MSG4START,A1
    MOVE.B #13,D0 ; task 13 - display 
    TRAP #15
    MOVE.L #DELAY,D1
LOOP4:
    NOP
    SUBQ.L #1,D1
    BNE LOOP4
    LEA MSG4END,A1
    MOVE.B #13,D0
    TRAP #15
    ORI.W #$0700,SR ; mask all interrupts again 
    MOVEM.L (A7)+,A1/D0-D1
    RTE

ISR5:
    ORI.W #$0700,SR ; mask all interrupts 
    MOVEM.L A1/D0-D1,-(A7) ; save registers 
    ANDI.W #$FDFF,SR 

    LEA MSG5START,A1
    MOVE.B #13,D0 ; task 13 - display 
    TRAP #15
    MOVE.L #DELAY,D1
LOOP5:
    NOP
    SUBQ.L #1,D1
    BNE LOOP5
    LEA MSG5END,A1
    MOVE.B #13,D0
    TRAP #15
    ORI.W #$0700,SR ; mask all interrupts again 
    MOVEM.L (A7)+,A1/D0-D1
    RTE

ISR6:
    ORI.W #$0700,SR ; mask all interrupts 
    MOVEM.L A1/D0-D1,-(A7) ; save registers 
    ANDI.W #$FEFF,SR 

    LEA MSG6START,A1
    MOVE.B #13,D0 ; task 13 - display 
    TRAP #15
    MOVE.L #DELAY,D1
LOOP6:
    NOP
    SUBQ.L #1,D1
    BNE LOOP6
    LEA MSG6END,A1
    MOVE.B #13,D0
    TRAP #15
    ORI.W #$0700,SR ; mask all interrupts again 
    MOVEM.L (A7)+,A1/D0-D1
    RTE

ISR7:
    ORI.W #$0700,SR 
    MOVEM.L A1/D0-D1,-(A7) ; save registers 
    ANDI.W #$FFFF,SR

    LEA MSG7START,A1
    MOVE.B #13,D0 ; task 13 - display 
    TRAP #15
    MOVE.L #DELAY,D1
LOOP7:
    NOP
    SUBQ.L #1,D1
    BNE LOOP7
    LEA MSG7END,A1
    MOVE.B #13,D0
    TRAP #15
    ORI.W #$0700,SR ; mask all interrupts again 
    MOVEM.L (A7)+,A1/D0-D1
    RTE
    
    
* Put program code here

    SIMHALT             ; halt simulator


MSG1START:  DC.B   'IRQ1 - Starts',0
MSG1END:  DC.B   'IRQ1 - Ends',0
MSG2START:  DC.B   9,'IRQ2 - Starts',0
MSG2END:  DC.B   9,'IRQ2 - Ends',0
MSG3START:  DC.B   9,9,'IRQ3 - Starts',0
MSG3END:  DC.B   9,9,'IRQ3 - Ends',0
MSG4START:  DC.B   9,9,9,'IRQ4 - Starts',0
MSG4END:  DC.B   9,9,9,'IRQ4 - Ends',0
MSG5START:  DC.B   9,9,9,9,'IRQ5 - Starts',0
MSG5END:  DC.B   9,9,9,9,'IRQ5 - Ends',0
MSG6START:  DC.B   9,9,9,9,9,'IRQ6 - Starts',0
MSG6END:  DC.B   9,9,9,9,9,'IRQ6 - Ends',0
MSG7START:  DC.B   9,9,9,9,9,9,'IRQ7 - Starts',0
MSG7END:  DC.B   9,9,9,9,9,9,'IRQ7 - Ends',0

* Put variables and constants here

    END    START        ; last line of source







*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
