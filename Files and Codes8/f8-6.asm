;programming (32 bit) for 386 , 486 
;we are going to add two numbers.

.MODEL  SMALL
.386
.STACK 100H 
;-------------------------------
.DATA
   A   DQ  123456789ABC H
   B   DQ  3F4DC8EF9231 H
   C   DQ  ?
;-------------------------------
.CODE
MAIN:
      MOV  AX,@DATA
      MOV  DS,AX
     
      CLC
      
      MOV SI,OFFSET A
      MOV DI,OFFSET B
      MOV BX,OFFSET C  
      
      MOV CX,2
    L:
      MOV EAX,DWORD PTR[SI]
      ADC EAX,DWORD PTR[DI]
      MOV DWORD PTR [BX],EAX  
      
      PUSHF
     
      ADD SI,4
      ADD DI,4
      ADD BX,4
      
      POPF
      LOOP L
                
      MOV AH,4CH
      INT 21H 
END MAIN

;--------------------------------------------------
.MODEL  SMALL
.386
.STACK 100H
.DATA
   A   DQ  123456789ABC H
   B   DQ  3F4DC8EF9231 H
   C   DQ  ?
      
.CODE
MAIN:
      MOV  AX,@DATA
      MOV  DS,AX

      MOV  EAX,DWORD PTR A
      ADD  EAX,DWORD PTR B
      
      MOV  EBX,DWORD PTR A+4
      ADC  EBX,DWORD PTR B+4
      
      MOV  DWORD PTR C,EAX  
      
      MOV  DWORD PTR C+4,EBX
     
      MOV AH,4CH
      INT 21H
      
      END MAIN