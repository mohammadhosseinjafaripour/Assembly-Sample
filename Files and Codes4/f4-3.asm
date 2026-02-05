   
   ; INT 10H(02)
   ;---------------------------
          
    MOV  AH,02H

    MOV  BH,00   
    MOV  DH,7
    MOV  DL,20

    INT  10H
    ;---------------------------
                   
    MOV  AH,09

    MOV  BH,00
    MOV  AL,42H  ;LETTER "B"
    MOV  CX,3
    MOV  BL,10011111B  

    INT  10H   



   

