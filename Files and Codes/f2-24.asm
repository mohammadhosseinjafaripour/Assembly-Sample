;CMP 

.model small
;----------------------------
.stack 32
;----------------------------
.data
    A  DB  5,18,12
    MAX  DB  ?
;----------------------------
.code
MAIN:  
       MOV  AX,@data
       MOV  DS,AX
       
       MOV CX,3
       MOV  BX,OFFSET  A
       SUB  AL,AL
AGAIN:
      CMP  AL,[BX]
      JA  NEXT
      MOV  AL,[BX]
NEXT:
      INC  BX
      LOOP  AGAIN
      MOV  MAX,AL       

      END   MAIN


