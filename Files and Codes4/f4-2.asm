; INT  10H (FUNCTION 09)
        
    MOV  AH,09 
    
    MOV  BH,00  
    
    MOV  AL,41H  ;LETTER "A"  
    
    MOV  CX,5 
    
    MOV  BL,10101101B  ; 1110=YELLOW    , 100= RED
    
    INT  10H     


   

