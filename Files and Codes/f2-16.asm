;DIV   BYTE/BYTE
 
 .model  small
;----------------------------
.stack 32         

;----------------------------
.data
  N1  DB  23   
  N2  DB  5
  
;----------------------------
.code  

MAIN:  
        MOV  AX,@data
        MOV  DS,AX
        
        MOV  AL,N1 
        
        SUB  AH,AH
         
        DIV  N2     ;AL=4   ,AH=3
        
        
  
       END   MAIN
 
       
; DIV  WORD / WORD       
MOV  AX,20034
SUB  DX,DX
MOV  BX,200
DIV  BX
AX
DX

; DIV  WORD / BYTE    