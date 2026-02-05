; PROC
     
.DATA
       A     DW   100
       B     DW   200
       SUM   DW   2 dup(?)

;----------------------------   
.CODE  
 
    MAIN PROC FAR 
          MOV  AX , @data
          MOV  DS , AX        
          
          CALL  F            ;NEAR : IP       FAR : CS , IP
          
          MOV  AH,4CH
          INT  21h
    MAIN  ENDP
;----------------------------       
    F   PROC  
        SUB   BX , BX
        MOV   AX , A
        MOV   DX , B     
        ADD   AX , DX
        ADC   BX , 00
        MOV   SUM , AX
        MOV   SUM+2 , BX   
        RET
    F  ENDP
;----------------------------   
        END  MAIN  