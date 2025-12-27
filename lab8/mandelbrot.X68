*-----------------------------------------------------------
* Title        : Mandelbrot.X68
* Student Name : ANTHONY S
* Student ID   : Redacted
* Date         : 11-03-25
* Lab Section  : 0203  
* Description  : Use this template to implement the iterate subroutine
*-----------------------------------------------------------
* I have exclusive control over this submission via my password.
* By including this statement in this header, I certify that
* I have read and understood the University policy in academic
* integrity and I assert that this work is my own. I have
* not used any unapproved external resources including LLM
* models. Furthermore, I certify that is assignment was
* prepared by me specifically for this course.

FP_mul  EQU $1088

    ORG     $1000
START
    INCBIN  'N4.BIN'

*   YOUR CODE HERE      *
    LINK A6, #-20 ;; allocate storage for 5 longs 
    MOVEM.L D0-A2/A1,-(A7) ; SAVE WORKING REGISTERS
    
    MOVE.L #0,-4(A6)
    MOVE.L #0,-8(A6) ; floats a and b = 0 
    
    MOVE.L #0,16(A6) ; *ITERATION = 0 
    
LOOP:
    MOVE.L 16(A6),D1
    CMP.L #100,D1 ; ITERATION < 100
    BGE LOOP_END ; IF BRANCH ON GREATER THAN ITERATION >= 100, LOOP END
    
    MOVE.L -4(A6),-(A7)
    MOVE.L -4(A6),-(A7) ; PUSH A 
    JSR FP_mul ; a*a, fp multiplies the two in the stack 
    ADDA.L #8,A7
    MOVE.L D0,-12(A6) ; store in 
    
    MOVE.L -8(A6),-(A7)
    MOVE.L -8(A6),-(A7) ; PUSH B
    JSR FP_mul ; floating point multiplication for the b*b
    ADDA.L #8,A7
    MOVE.L D0,-16(A6)
    
    MOVE.L -12(A6),D1
    ADD.L -16(A6),D1
    CMP.L #1024,D1
    BGE LOOP_END ; BRANCH ON GREATER THAN A*A+B*B >= 1024, LOOP END 

; CONDITIONALS DONE 

    MOVE.L -12(A6),D1 ; move aa to d1
    SUB.L -16(A6),D1 ; aa - bb 
    ADD.L 8(A6),D1 ;( AA - BB) + X
    
    MOVE.L -4(A6),-(A7)
    MOVE.L -8(A6),-(A7) ; MOVE A AND B INTO STACK TO BE FP MUL
    JSR FP_mul
    
    ASL.L #1,D0 ; SET DO TO (A*B)<<1
    ADD.L 12(A6),D0 ; ADD Y TO D0
    MOVE.L D0,-8(A6)
    
    MOVE.L -4(A6),-20(A6)
    ADDQ.L #1, 16(A6)
;    MOVE.L 16(A6),D0 CHECK THIS MAYBE ISSUE
    BRA LOOP
LOOP_END:
    MOVEM.L (A7)+, D0-A2/A1; UNDO THIS D0-A2/A1,-(A7)
    UNLK A6
    RTS
    
*   END OF YOUR CODE    *    
    END    START        ; last line of source












*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
