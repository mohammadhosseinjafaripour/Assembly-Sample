; MOVSB

.DATA
      A   DB   'ABCD' 
      B   DB   4 DUP(?)
 
.CODE  

MAIN:  
     MOV  AX , @data
     MOV  DS , AX        
     MOV  ES , AX
     
     CLD  ;DF=0
     
     MOV  SI , OFFSET A
     
     MOV  DI , OFFSET B
     
     MOV  CX , 4
     
     REP  MOVSB
      
    
    
    
    
    
    
    
    
     END  MAIN