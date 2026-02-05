; INT  16H  (0 , 1)

.CODE  

 
MAIN:  
  
   L:
     MOV  AH,02                          
     MOV  DL,07
     INT  21H
     
     MOV  AH,01
     INT  16H 
     JZ   L
     
     MOV  AH,0
     INT  16H 
     
     CMP  AL,'Q'
     JE   EXIT
     
     JMP  L

EXIT:
     MOV  AH,4CH
     INT  21H
         
  
     END  MAIN  
