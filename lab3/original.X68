*-----------------------------------------------------------
* Title      : Original program for questions 1-6
* Date       : Fall 2025
*-----------------------------------------------------------
        ORG     $8000
START:                      ; instructions start here

        MOVE.L  Var1,D0     ; load first 32-bit value from memory
        MOVE.L  Var2,D1     ; load second 32-bit value from memory
        SUB.L   D0,D1       ; compute difference
        MOVE.L  D1,Var3     ; store result

        SIMHALT             ; halt simulator
    
* Put variables and constants here
    
Var1    DC.L    $12345678   ; Var2 contains 0x12345678
Var2    DC.L    $9ABCDEF0   ; Var1 contains 0x9ABCDEF0
Var3    DS.L    1           ; reserve one longword
        
        END     START        ; last line of source

