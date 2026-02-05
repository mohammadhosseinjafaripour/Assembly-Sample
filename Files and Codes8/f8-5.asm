;programming (32 bit) for 386 , 486 

;sum of two 16-bit numbers with the help of 32-bit registers

.MODEL  SMALL
.386
.STACK 100H
.DATA
   A      DD  12345,24351
   SUM    DD  ?
   COUNT  EQU  2
      
.CODE
MAIN:
      MOV  AX,@DATA
      MOV  DS,AX
      
      MOV  CX, COUNT
      MOV  SI,OFFSET  A
   L:      
      SUB  EAX,EAX
      ADD  EAX,DWORD PTR [SI]   ;type casting
      ADD  SI,4
      DEC  CX
      JNZ  L  
      
      MOV  SUM,EAX
      
      MOV AH,4CH
      INT 21H
      
      END MAIN