; SCASB

.DATA
      N   DB   'FAXSHID' ,'$' 


.CODE  

MAIN:  
     MOV  AX , @data
     MOV  DS , AX        
     MOV  ES , AX
     
     CLD  
     
     MOV    DI , OFFSET N
     
     MOV    CX , 7
     
     MOV    AL , 'X'
     
     REPNE  SCASB      
     
     JNE   L  
     
     DEC   DI
     
     MOV   BYTE PTR[DI] , 'R'
        
 L:   
     MOV  DX , OFFSET N
     MOV  AH , 09
     INT  21H     
     
     END  MAIN