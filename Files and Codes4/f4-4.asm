   ; INT 10H (06)
   ;---------------------------
   
    MOV  AH,09
    MOV  BH,00
    MOV  AL,42H  
    MOV  CX,10
    MOV  BL,10001010B  
    INT  10H   
    ;--------------------------
    MOV  AH,06
    MOV  AL,00
    MOV  BH,07 
    
    MOV  CH,00
    MOV  CL,03 
    
    MOV  DH,24
    MOV  DL,79 
    
    INT  10H  
  
    



   

