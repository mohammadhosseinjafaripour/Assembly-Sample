; CMPSB

.DATA
      A   DB   'ABCD'  
      
      B   DB   'ABMD' 
      
      S1  DB   'EQUAL','$' 
      
      S2  DB   'NOT EQUAL','$'
      
.CODE  

MAIN:  
     MOV  AX , @data
     MOV  DS , AX        
     MOV  ES , AX
     
     CLD  
     
     MOV   SI , OFFSET A
     
     MOV   DI , OFFSET B
     
     MOV   CX , 4
     
     REPE  CMPSB
     
     JE   L1    ; IF ZF=1 GOTO L1
     
     MOV  DX , OFFSET S2
     
     JMP  L2
     
L1:
     MOV  DX , OFFSET S1  
     
     
L2:
     MOV  AH,9
     INT  21H     
         
      
    
    
    
    
    
    
    
    
     END  MAIN