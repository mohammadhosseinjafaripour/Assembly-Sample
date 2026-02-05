;  PACKBCD  TO  ASCII     
 
;   PACKBCD             unpacked BCD                             ASCII
;-----------------------------------------------------------------------------
;   94H              09H       &   04H                      39H       &   34H
; 1001 0100          0000 1001 &   0000 0100               011 1001   &   011 0100
 
 

    B    DB  94H
    A    DW  ?  
    
    MOV    AL,B
    MOV    AH,AL      ; AH=94 , AL=94 
    
    AND    AX,0F00FH 
    
    MOV    CL,4
    SHR    AH,CL
    
    OR     AX,3030H
    
    XCHG   AH,AL
    MOV    A,AX
    

                          
    







