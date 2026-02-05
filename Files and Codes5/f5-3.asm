 ;NO  OVERFOLW   
 ; 80 + 90= 170
 
.DATA
     A  DW  +80
     B  DW  +90

.CODE                     
  MOV   AX , A    ; 0050 H 
  MOV   BX , B    ; 005A H 
  ADD   AX , BX   ; 00AA H 