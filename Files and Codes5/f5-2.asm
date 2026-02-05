 ; OVERFOLW   OF=1
 ; 80 + 90= 170
 
.DATA
     A  DB  +80
     B  DB  +90

.CODE                     
  MOV   AL, A    ; 50 H = 0101 0000
  MOV   BL ,B    ; 5A H = 0101 1010
  ADD   AL, BL   ; AA H = 1010 1010