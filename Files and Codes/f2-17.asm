;AND  

; X   Y     AND      
; 0   0      0     
; 0   1      0     
; 1   0      0     
; 1   1      1     
 
 
MOV   BL , 11110100B
AND   BL , 01100001B 
          ;01100000  
          
 C=0 
 O=0 
 
 S=0
 Z=0
 P=1         
          
AND  AH,AH  ; ZF=1          
JZ  ...
          





