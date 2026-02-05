 ;IDIV
 
.DATA
   A    DB    +2 , -4 , +7 , +16       ; SUM=21     AVE= 21/4 =5     REMAINDER=1
   AVE  DW    ?
   R    DW    ?   
 
.CODE  

MAIN:  
     MOV  AX,@data
     MOV  DS,AX
      
     MOV  CX , 4   
     
     SUB  BX , BX
     
     MOV  SI , OFFSET A

L:
     MOV  AL , [SI]
     CBW
    
     ADD  BX , AX    ; BX= BX+AX
    
     INC  SI
     LOOP L
     
     
     MOV  AL , 4
     CBW        
     MOV  CX , AX
     
     MOV  AX , BX
     CWD
    
     IDIV CX     ; AX/CX=AX  , REM=DX
    
     MOV  AVE , AX
     MOV  R   , DX     
   
   
     
     MOV AH,4CH
     INT 21H
     
     END MAIN
  