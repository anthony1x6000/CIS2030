*-----------------------------------------------------------
* Title        : 1-Question.X68
* Student Name : Anthony S    
* Student ID   :Redacted
* Date         : 09-29-25
* Lab Section  : redacted
* Description  : Use this template to implement Question 1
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

* Place your program instructions below
                        
            MOVE.B _SID,D0
            SUB.B #$30,D0

            MOVE.B _SID+1,D1
            SUB.B #$30,D1

            MOVE.B _SID+2,D2
            SUB.B #$30,D2
            
            MOVE.B _SID+3,D3
            SUB.B #$30,D3
            
            MOVE.B _SID+4,D4
            SUB.B #$30,D4
            
            MOVE.B _SID+5,D5
            SUB.B #$30,D5
            
            MOVE.B _SID+6,D6
            SUB.B #$30,D6
            
            
          
             ADD.B   D1, D0
             ADD.B   D2, D0
             ADD.B   D3, D0
             ADD.B   D4, D0
             ADD.B   D5, D0
             ADD.B   D6, D0
             
            MOVE.B D0,_SUM
                
            SIMHALT                     ;halt simulator


* Update SID and create _SUM below (at the correct memory location)

_SID        DC.B    '1234567'           ;replace with your student ID
_SUM DC.W 0
            
            END START                   ;last line of source


