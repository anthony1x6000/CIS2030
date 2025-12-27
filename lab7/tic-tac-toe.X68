*-----------------------------------------------------------
* Title        : tic-tac-toe
* Student Name : Anthony S    
* Student ID   :Redacted
* Date         : 10-26-25 
* Lab Section  : redacted
* Description  : tic tac toe
*-----------------------------------------------------------
* I have exclusive control over this submission via my password.
* By including this statement in this header, I certify that
* I have read and understood the University policy in academic
* integrity and I assert that this work is my own. I have
* not used any unapproved external resources including LLM
* models. Furthermore, I certify that is assignment was
* prepared by me specifically for this course.
    
            ORG    $1000
_MAIN:                  

 /* some code redacted that was not written by me, probably code written by professor or TA */ 

is_esc: 
    SIMHALT
       
get_move: 
    jsr read_char
  
    cmpi.b #$1B,D1
    beq is_esc ; simhalt branch

    cmpi.b #$39,D1
    * bhi get_move ; if d1 > $39, restart loop
    
    cmpi.b #$31,D1
    * blo get_move ; if d1 < $31, restart loop 
    
    * atp should be valid entry within range
    
    sub.b #$30,D1 ; conv to decimal 

    lea $0009FFF,A0
    lea (a0,d1),A0 ; load a0 with displacement of d1, e.g. + 5 a0

    add.b #$30,D1 ; conv to ascii 

    cmp.b (A0),D1 ; see if ascii value in a0 is equal to uset input in d01
    bne get_move ; branch if not equal d1 == (a0), then restart again

   * should be valid entry now

    sub.b #$30,d1 ; conv to decimal 


    rts ; jump back 
    
line: 
    rts




*~Font name~Courier New~
*~Font size~14~
*~Tab type~1~
*~Tab size~4~
