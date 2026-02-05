; SCASB

.DATA
      S     DB   'FARSHID'  
       
      S1    DB   'FOUND','$' 
      
      S2    DB   'NOT FOUND','$'
      
.CODE  

MAIN:  
     MOV  AX , @data
     MOV  DS , AX        
     MOV  ES , AX
     
     CLD  
     
     MOV    DI , OFFSET S
     
     MOV    CX , 7
     
     MOV    AL , 'X'
     
     REPNE  SCASB      
     
     JE   L1    
     
     MOV  DX , OFFSET S2
     
     JMP  L2
     
L1:
     MOV  DX , OFFSET S1  
     
     
L2:
     MOV  AH,9
     INT  21H     
     
     END  MAIN