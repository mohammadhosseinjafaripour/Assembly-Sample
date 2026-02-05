; ASCII  TO  PACKBCD   
 
  
;  KEY        ASCII       unpacked BCD
;---------------------------------------
;   9          39           0000 1001 
;   4          34           0000 0100 
 
 
; PACK BCD:  1001 0100


MOV    AX,WORD PTR A     ;AH=34 ,AL=39    AX=00110100 00111001
AND    AX,OFOFH          ;unpacked BCD    AX=00000100 00001001

XCHG   AH,AL             ; AH=00001001  , AL=00000100

MOV    CL,4
SHL    AH,CL             ;AH=10010000

OR     AL,AH             ; 00000100  OR
                         ; 10010000 
                         ;=10010100

MOV    B,AL              ; B=94H
                          
    







