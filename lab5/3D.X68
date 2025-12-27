*-----------------------------------------------------------
* Title        : 3d.X68
* Student Name : Anthony S    
* Student ID   :Redacted
* Date         : 10-06-25
* Lab Section  : redacted
* Description  : Use this template to implement Question 3a-e
*-----------------------------------------------------------
* I have exclusive control over this submission via my password.
* By including this statement in this header, I certify that
* I have read and understood the University policy in academic
* integrity and I assert that this work is my own. I have
* not used any unapproved external resources including LLM
* models. Furthermore, I certify that is assignment was
* prepared by me specifically for this course.

CODE        EQU    $8000        
DATA	    EQU	   $9000
     
            ORG     CODE                
START:      
	    LEA     ARRAY+16,A1 ; A1 POINTER TO END OF ARRAY
	    CLR.L   D0
                ADD.L -(A1),D0 ; DECREMENT BY 4 BYTES (LONG), STORE IN D0
                ADD.L -(A1),D0 ; REPEAT 
                ADD.L -(A1),D0
                ADD.L -(A1),D0
                	    LEA     ARRAY+16,A1 ; SET A1 AS POINTER TO END OF ARRAY, AGAIN 
                	    MOVE.L D0,(A1) ; MOVE D0 INTO A1, MOVING SUM INTO END OF ARRAY 

            SIMHALT                  


* Initialize memory
        ORG     DATA
ARRAY	DC.L	1,2,3,4
	DS.L    1

        END    START        










*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~8~
