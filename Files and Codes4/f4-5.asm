   ; INT 10H (0CH)
   ;---------------------------
   ;SET MODE
   MOV  AH,00
   MOV  AL,13H
   INT  10H
   ;---------------------------
   
   
   MOV  DX,5   ;ROW
   MOV  CX,10  ;COLUMN 
   
L:
   MOV  AH,0CH
   MOV  AL,02  ; PIXELS=GREEN
   INT  10H
  
   INC  CX
   CMP  CX,40
   JNZ  L
  
    



   

