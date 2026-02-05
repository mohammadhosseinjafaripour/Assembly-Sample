; Concat   

; s1= ‘Hello ‘   ,  s2= ’world’   =>   dest= ‘Hello world’

; copy s1 to dest, then it will concatenate s2 to the end of dest. 

; DS:SI  -  s1            DS:BX  -  s2                   ES:DI  -  dest  
 
;------------------------------------------------------------------------------------

    ; Copy the first string to the dest
    mov     al, [si]
    mov     cl, al
   
    mov     ch, 0
    mov     ah, ch   
    
    add     al, [bx]        ;Compute the sum of the string’s lengths.
    adc     ah, 0        
 
    mov     es:[di], al     ;Save new string length.
    
    inc     di              ;Skip over length bytes.
    inc     si  
    
    rep     movsb           ;Copy s1 to dest .
    
    
    lea     si, 1[bx]       ;Point at s2 and skip the string length.
    cld
    rep     movsb