; REPEAT 

; Repeat(s,3,’*’)     s= ‘***’ 

; Cl- length 
; AL- character 

    cld
    
    mov     es:[di], cl         
    
    mov     ch, 0               
    
    inc     di                  
    
    rep     stosb
   


