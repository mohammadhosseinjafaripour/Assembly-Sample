
;  AAA

  SUB  AH,AH      ;AH=0
  
  MOV  AL,'4'     ; AL=34
  
  MOV  BL,'8'     ; BL=38
  
  ADD  AL,BL      ; AL=6C
  
  AAA             ; AH=1 , AL=2
  
  OR  AX,3030H    ; AX=3132