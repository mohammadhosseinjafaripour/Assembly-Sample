
.model  small
;----------------------------
.stack 32         

;----------------------------
.data
    n       DB   6DH , 0BFH ,53H, 4AH
    
    sum     DW   ?
    
    count   EQU  4
;----------------------------
.code  

MAIN:  
       MOV  AX,@data
       MOV  DS,AX
       
       mov  CX,count
       
       mov  SI , offset n 
       
       mov  AX,00
       
  BACK:
       add  AL,[SI]  
       adc  AH,00   
       inc  SI
       dec  CX     
       jnz  BACK     ; CX=0 :  ZF=1
       
       mov  sum,AX
       
       END   MAIN


  ; JZ(JE)  JS   JC   JO    JA    JB    JGE  JG  JL
  ; JNZ     JNS  JNC  JNO   JNA   JNB






