*-----------------------------------------------------------
* Program    : The strange world of ASCII characters
* Date       : Fall 2025
*-----------------------------------------------------------
        ORG     $8000
START

*  stored as 8-bit bytes
C1      DC.B    'Cache'
C2      DC.B    $43, $61, $63, $68, $65
C3      DC.B    'C','a','c','h','e'
C4      DC.B    'Cac','he'


* stored as 16-bit words
C5      DC.W    'Cache'
C6      DC.W    $43, $61, $63, $68, $65
C7      DC.W    'C','a','c','h','e'
C8      DC.W    'Cac','he'


* stored as 32-bit longwords
C9      DC.L    'Cache'
C10     DC.L    $43, $61, $63, $68, $65
C11     DC.L    'C','a','c','h','e'
C12     DC.L    'Cac','he'
        
        END      START

