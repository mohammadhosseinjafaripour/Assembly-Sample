; MACRO
     
.DATA
      S1   DB   'HELLO' ,'$'  
      S2   DB   'WORLD' ,'$' 


 PRINT  MACRO  MSG
     MOV  DX , OFFSET MSG
     MOV  AH , 09
     INT  21H     
     
 ENDM
 
 CURSOR  MACRO  ROW,COL
     MOV  AH,02
     MOV  BH,00
     MOV  DH,ROW
     MOV  DL,COL
     INT  10H
 ENDM    
 
.CODE  
 
MAIN:  
     MOV  AX , @data
     MOV  DS , AX        
     MOV  ES , AX  
     
     CURSOR 2,5
     
     PRINT S1

     CURSOR 6,10
     
     PRINT S2
     
     END  MAIN  
     
   