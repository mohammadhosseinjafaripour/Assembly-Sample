   ; INT 10H (0CH)
   ;---------------------------
   ;SET MODE
   MOV  AH,00
   MOV  AL,13H
   INT  10H
   ;---------------------------
   
   
   MOV  DX,30   ;ROW
   MOV  CX,50   ;COLUMN 
   
L:
   MOV  AH,0CH
   MOV  AL,05  
   INT  10H
  
   INC  DX
   CMP  DX,100
   JNZ  L
  
    



   

