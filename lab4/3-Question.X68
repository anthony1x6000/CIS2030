*-----------------------------------------------------------
* Title        : 3-Question.X68
* Student Name : Anthony S    
* Student ID   :Redacted
* Date         : 09-29-25
* Lab Section  : redacted
* Description  : Use this template to implement Question 3
*-----------------------------------------------------------
* I have exclusive control over this submission via my password.
* By including this statement in this header, I certify that
* I have read and understood the University policy in academic
* integrity and I assert that this work is my own. I have
* not used any unapproved external resources including LLM
* models. Furthermore, I certify that is assignment was
* prepared by me specifically for this course.



            ORG    $1000
START:                                 

*** Place your code below

            MOVE.B _PATTERN,D0 ; move the step 0 binary into D0

            MOVE.B D0,D1 ; move d0 into d1 for manipulation 
            ASL.B #1,D1 ; arithmetic shift left by one bit (#!1) performed on d1, stored in lower byte of d1. 
            MOVE.B D1,_LEDS ; move d1 to memory _LEDS
            
            MOVE.B D0,D1 
            LSL.B #1,D1 ; logical shift left by one bit position performed on d1. Not the same as ASL, as lost bits are replaced with zero. 
            MOVE.B D1,_LEDS

            MOVE.B D0,D1
            ASR.B #2,D1 ; arithmetic shift ritht by two (#2) bit positions performed on d1
            MOVE.B D1,_LEDS

            MOVE.B D0,D1
            LSR.B #2,D1 ; logical shift right on by two (#2) bit position performed on d1
            MOVE.B D1,_LEDS
                        
            MOVE.B D0,D1
            NOT.B D1 ; Not operation on the lower byte of D1 
            MOVE.B D1,_LEDS
                        
            MOVE.B D0,D1
            AND.B #$F0,D1 ; 0xF0 AND 0xC1 ( value in D1) performed, stored in the lower byte of d1
            MOVE.B D1,_LEDS
                        
            MOVE.B D0,D1
            OR.B #$55,D1 ; 0x55 AND 0xC1 performed, stored in the lower byte of d1. 
            MOVE.B D1,_LEDS
            

             MOVE.B D0,D1
             EOR.B #$AA,D1 ; Exclusive or: 0xAA EOR 0xC1 performed, stored in lower byte of D1 
             MOVE.B D1,_LEDS
             

             MOVE.B D0,D1
             NEG.B D1 ; NEG d1, stored in lower byte of D1. 2s compliment operation. 
             MOVE.B D1,_LEDS

             SIMHALT                     ;halt simulator


**** Define binary pattern and create symbol for address of LED array 

_PATTERN    DC.B    $C1                 ;binary 11000001
_LEDS       EQU     $E00010             ;memory address of LED array
            
            END START                   ;last line of source








*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
