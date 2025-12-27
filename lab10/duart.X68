*-----------------------------------------------------------
* Title        : duart.X68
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

printASCII  EQU     $2D0E
DUART       EQU     $A001
MR1A        EQU     0*2 
MR2A        EQU     1*2
SRA         EQU     2*2
CSRA        EQU     3*2
CRA         EQU     4*2
RBA         EQU     5*2

B4800 EQU $99 ; create label for baud rate page 429

    ORG $2000
INITIALIZE
    INCBIN 'duart_h.BIN'
    ORG     $4000
START:                   ;first instruction of program
    BSR     INITIALIZE
*   YOUR CODE HERE
    MOVEA.L #DUART,A0   ;Initialize pointer to DUART base 
    
    ; figure B page 202 of text
    MOVE.B #%00000010, MR1A(A0) ; 10 = 7 bits , 00 specify parity, even parity ; io part 2
    MOVE.B #%00000111,MR2A(A0) ; 1 stop bits    
    MOVE.B #B4800,CSRA(A0) ; set baud rate to 4800
    MOVE.B #$05,CRA(A0) ; tx/rx enabled, page 429 IO.LST
    
POLL: 
   
    MOVE.B SRA(A0),D0 ; move status register A into D0 
    ANDI.B #%00000001,D0 ; check RxRDY , see if receiver ready 
    BEQ POLL
    
    MOVE.B RBA(A0),D0 ; move what is in receive buffer A into D0 

    
    CMPI.B #0,D0 ; check null terminated
    BEQ ENDPOLL ; is null terminated (0), end loop 
 
    JSR printASCII 

    BRA POLL ; if not null terminated, jump to poll and loop again 
    
ENDPOLL

    
   
*   END OF YOUR CODE
    SIMHALT

    END    START        ;last line of source



























*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
