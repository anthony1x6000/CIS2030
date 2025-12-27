*-----------------------------------------------------------
* Title        : 2-Question.X68
* Student Name : Anthony S    
* Student ID   :Redacted
* Date         : 09-29-25
* Lab Section  : redacted
* Description  : Use this template to implement Question 2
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

* Write your program instructions below
                        
            MOVE.W _SID,D0 ; Move student id into d0
            DIVU #10,D0 ; divide d0 by 10
            MOVE.W D0,D1 ; store the quotient in d0 into d1
            SWAP D0 ; swap d0
            MOVE.W D0,D2 ; store the remainder in d0, since it has been swapped, into d2
            ADD.B D2,D3 ; add the remainder into running sum in d3
            
            SWAP.W D0 ; swap d0 so the quotient is in lower word 
            ANDI.L #$0000FFFF, D0 ; clear the remainder from upper word in d0
            
            DIVU #10,D0 ; repeat steps above 
            MOVE.W D0,D1
            SWAP D0
            MOVE.W D0,D2
            ADD.B D2,D3
            
            SWAP.W D0
            ANDI.L #$0000FFFF, D0
            
            DIVU #10,D0
            MOVE.W D0,D1
            SWAP D0
            MOVE.W D0,D2
            ADD.B D2,D3
            
            SWAP.W D0
            ANDI.L #$0000FFFF, D0
            
            DIVU #10,D0
            MOVE.W D0,D1
            SWAP D0
            MOVE.W D0,D2
            ADD.B D2,D3
          
            MOVE.B D3,_SUM ; move running sum into _SUM 
            
            SIMHALT                     ;halt simulator


* Create _SID and _SUM (at the correct address) below
            ORG $8000
_SID    DC.W    0000
_SUM    DC.B 0
      
            END START                   ;last line of source







*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
