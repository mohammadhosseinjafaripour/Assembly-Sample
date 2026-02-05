; INT 21H (02)
;---------------------------
      MOV AH,07 
      
      INT 21H
      
      MOV  AH,02
      
      MOV  DL,AL
      
      INT  21H
   


   

