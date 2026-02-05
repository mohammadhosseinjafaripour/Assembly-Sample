; PROC
     
.DATA
      S   DB  'HELLO','$'

;----------------------------   
.CODE  
    MAIN  PROC FAR 
          MOV  AX , @data
          MOV  DS , AX        
          
          CALL  CURSOR 
          
          CALL  DISPLAY
          
          MOV   AH , 4CH
          INT   21h
    MAIN  ENDP
;----------------------------       
    CURSOR   PROC  
        MOV  AH , 02
        MOV  BH , 00
        MOV  DH , 5
        MOV  DL , 10
        INT  10H
        RET
    CURSOR  ENDP
;----------------------------   
   DISPLAY   PROC  
     MOV   AH , 09
     MOV   DX , OFFSET S
     INT   21H
     RET                     
   DISPLAY  ENDP

;----------------------------   
        END  MAIN  