; while

; count=0 ;
; While (ch != 'a')
;  {
;    count++;
;    cin>>ch;
;  }
  
;----------------------------------------------

    MOV   DX, 0
w: 
    CMP   AL, 97
    JE    EXIT 
    
    INC   DX          
    
    ;READ 
    
    JMP   w 
    
 EXIT:
     ............