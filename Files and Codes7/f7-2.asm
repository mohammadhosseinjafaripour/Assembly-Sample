; MACRO
     
.DATA
      R1  DW   2  DUP(0)
      R2  DW   2  DUP(0)


 ZARB  MACRO  A , B , C            ; C=A*B   
  LOCAL L                    
     MOV  BX , A
     MOV  CX , B  
     
     SUB  AX , AX
     MOV  DX , AX  
     
  L:     
     ADD  AX , BX
     ADC  DX , 00
     LOOP   L
     
     MOV  C,AX
     MOV  C+2,DX
 ENDM    
 
 
.CODE  
 
MAIN:  
      MOV  AX , @data
      MOV  DS , AX        
     
      ZARB   5,4,R1       ; R1=20
     
      ZARB   200,50,R2    ; R2=10000
     

     END  MAIN  
