* Title        : clock.X68
* Student Name : ANTHONY S
* Student ID   : Redacted
* Date         : 11-28-25
* Lab Section  : redacted  
* Description  : Clock 16ms auto ISR6
*-----------------------------------------------------------
* I have exclusive control over this submission via my password.
* By including this statement in this header, I certify that
* I have read and understood the University policy in academic
* integrity and I assert that this work is my own. I have
* not used any unapproved external resources including LLM
* models. Furthermore, I certify that is assignment was
* prepared by me specifically for this course.

HARDWARE    EQU     $E00000     ;base address of hardware devices
DIGIT1      EQU     0           ;offset of digit 1 from base

*
* Prologue: Display hardware window from software

            ORG    $8000
START:      MOVE.L  #32,D0           ;task number 32
            CLR.B   D1               ;parameter: display window
            TRAP    #15              ;system call
            
            
            
            MOVE.B #62,COUNTER
            
            CLR.W HOUR
            ;ADDQ.W #8,HOUR 
            ;ADDQ.W #8,HOUR 
            ;ADDQ.W #7,HOUR ; for testing to see if day loops over 
            CLR.W MIN
            CLR.W SEC
            MOVE.L #ISR6,$78
            
            

*
* Write 15 in binary to LEDs

            LEA      HARDWARE,A1               ;point to base
LOOP:
    BSR UPDATETIME
    BRA LOOP
    
    
  

UPDATETIME:
    LEA HARDWARE,A1
    LEA CONVERT,A2
    
    MOVE.W HOUR,D0 ;HOURS!!
    BSR SPLITDIG ; should split digits up such that, in the case of 24, 2 is in d1 and 4 is in d2. 
    
    MOVE.B (A2,D1),0(A1) ; write tens to digit 1 
    MOVE.B (A2,D2),2(A1) ; write ones to digit 2
    
    MOVE.B #%1000000,4(A1) ; set g in display
    
    MOVE.W MIN,D0 ; MINUTES!!
    BSR SPLITDIG ; should split digits up such that, in the case of 24, 2 is in d1 and 4 is in d2. 
    
    MOVE.B (A2,D1),6(A1) ; write tens to digit 1 
    MOVE.B (A2,D2),8(A1) ; write ones to digit 2
    
    MOVE.B #%1000000,10(A1) ; set g in display
    
    MOVE.W SEC,D0 ; SECONDS!!
    BSR SPLITDIG ; should split digits up such that, in the case of 24, 2 is in d1 and 4 is in d2. 
    
    MOVE.B (A2,D1),12(A1) ; write tens to digit 1 
    MOVE.B (A2,D2),14(A1) ; write ones to digit 2
    
    RTS
    
    
SPLITDIG:
    EXT.L D0 ; sign extend to clear upper word 
    DIVU #10,D0 ; divide by 10, store word result in low word and remainder in highword 
    MOVE.L D0,D1 ; store the quotient in d0 into d1 
    SWAP D0 ; move remainder to lower word 
    MOVE.W D0,D2 ; store the remainer in d0, since it has been swapped, into d2 
    ANDI.L #$FFFF,D1 
    RTS
    
ISR6:
    SUBQ.B #1,COUNTER
    TST.B COUNTER
    BNE ISRRTE
    
    MOVE.B #62,COUNTER 
    
    ADDQ.W #1,SEC ; add 1 to second scounter 
    CMPI.W #60,SEC 
    BNE ISRRTE
   
    CLR.W SEC ; if sec = 60, we make zero and then add 1 to minutes counter 
    ADDQ.W #1,MIN ; add 1 to minutes counter 
    CMPI.W #60,MIN ;see if min =60
    BNE ISRRTE
    
    CLR.W MIN ; if min = 60,  then we make zero 
    ADDQ.W #1,HOUR ; and then add 1 to hours counter 
    CMPI.W #24,HOUR 
    BNE ISRRTE
    
    CLR.W HOUR ; it has been a full day, 24 hours, so we make zero 
   
ISRRTE:
    RTE   


            SIMHALT

*
* 7-Segment LED patterns for digits 0-7 and 8,9
CONVERT     DC.B    $3F, $06, $5B, $4F, $66, $6D, $7D, $07, %1111111, %1101111

COUNTER DS.B 1
HOUR DS.W 1
MIN DS.W 1
SEC DS.W 1

            END     START








*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
