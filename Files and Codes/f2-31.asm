  ;Search '8' 
   
    a  DB  11,3,8,7,26
      
      
    XOR     SI, SI
    MOV     CX, 5  
    
  n:
    INC     SI
    CMP     a[SI-1], 8
    Loopne  n