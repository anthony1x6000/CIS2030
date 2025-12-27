*-----------------------------------------------------------
* Title      : Introduction to EASy68K
* Date       : Fall 2025
*-----------------------------------------------------------

    ORG    $1000
    
*   Start of instructions and data  

START:                        
    MOVE    var1,D0     ; load register D0 with 2
    MOVE    var2,D1     ; load register D1 with 4
    ADD     D1,D0       ; add 4 to 2 in register D0
    MOVE    D0,var3     ; store the result at location var3
    SIMHALT             ; halt simulator
*   End of instructions

    ORG $2000
var1    DC.W    2       ; value at location Var1 is 2
var2    DC.W    4       ; value at location Var2 is 4
var3    DS.W    1       ; declare var3
*   End of data
    END    
