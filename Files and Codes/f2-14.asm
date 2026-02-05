; MUL  BYTE *BYTE
 
 .model  small
;----------------------------
.stack 32         

;----------------------------
.data
  N1  DB  1FH   
  N2  DB  3AH
  R   DW  ?
  
;----------------------------
.code  

MAIN:  
        MOV  AX,@data
        MOV  DS,AX
        
        MOV AX,00 
        
        MOV AL,N1 
        MOV BL,N2 
        MUL BL     
        
        MOV R,AX
        
        
        
       END   MAIN