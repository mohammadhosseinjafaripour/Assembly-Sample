 ;CBW
 
.DATA
     A  DB  +80
     B  DB  +90
     C  DW  ?

.CODE  
      SUB   AH , AH   ; AH=0
      MOV   AL , A    ; 50 H 
      MOV   BL , B    ; 5A H 
      ADD   AL , BL   ; AA H 
      
      JNO  L
      
      MOV  AL,B
      CBW
      
      MOV  BX,AX
      
      MOV  AL,A
      CBW
   
      ADD  AX,BX
   
   L:
      MOV  C,AX
  