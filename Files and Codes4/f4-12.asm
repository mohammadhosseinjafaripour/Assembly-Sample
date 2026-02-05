; MOUSE (INT 33H) (AX=0,1,2)

.CODE  

 
MAIN:  
  
  ; INITIALIZE MOUSE
    MOV  AX,0
    INT  33H   
 
  ; MOUSE CURSOR VISIBLE
    MOV  AX,1
    INT  33H  
     
        
  ; WAIT FOR KEY PREES 
     MOV  AH,01    
     INT  21H
                      
                      
  ; MOUSE CURSOR InVISIBLE
     MOV  AX,2
     INT  33H   
     

     END  MAIN  
