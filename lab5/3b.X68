*-----------------------------------------------------------
* Title        : 3b.X68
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
START:      LEA     ARRAY,A0 ; set A0 to start of array 
	    LEA     ARRAY+16,A1 ; set a1 to end of array 
	    CLR.L   D0 ; clear d0 
	    ADD.L   (A0),D0 ; add the first long in a0 to d0, store in d0
	    ADDA #4,A0 ; increment a0 by 4 bytes
   	    ADD.L   (A0),D0 ; add the long stored 4 bytes into the array into d0, this should be the second long 
   	    ADDA #4,A0 ; repeat above
   	    ADD.L   (A0),D0
    	    ADDA #4,A0
   	    ADD.L   (A0),D0

	    
	    
	    MOVE.L  D0,(A1) ; move the final value in d0 into a1, which is the end of the array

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
