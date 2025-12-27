*-----------------------------------------------------------
* Title        : 3c.X68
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
START:      MOVEA.L     #ARRAY,A0 ; move the start of array into a0

        ADD.L (A0)+,D0 ; add 4 bytes into the array, this is given by the size L, which is a long, which is 4 bytes
        ADD.L (A0)+,D0 ; repeat 
        ADD.L (A0)+,D0
        ADD.L (A0)+,D0
        MOVE.L D0,(A0)+ ; move the final summed values into another 4 bytes of the array, which should be the end of the array. 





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
