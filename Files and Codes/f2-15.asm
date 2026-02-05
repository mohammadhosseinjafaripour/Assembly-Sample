;MUL  WORD *WORD
 
 .model  small
;----------------------------
.stack 32         

;----------------------------
.data
  N1  DW  12F4H   
  N2  DW  3E21H
  R   DW  2 DUP(?)
  
;----------------------------
.code  

MAIN:  
        MOV  AX,@data
        MOV  DS,AX
        
        MOV AX,00 
        
        MOV AX,N1  
        MUL  N2
        MOV R,AX
        MOV R+2,DX
       
       END   MAIN