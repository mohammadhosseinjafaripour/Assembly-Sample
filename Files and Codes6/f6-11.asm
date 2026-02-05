; index 
; computes the offset of one string within another.

; ES:DI    test   : world 
     
; DS:SI    source : Hello world    
     
; ax=7    
;-----------------------------------------------------------------------------------------------------------
    cld
    mov     al, es:[di]     ;length of the test string.
    cmp     al, [si]        
    ja      L         
    
    ; Compute the index of the last character we need to compare the test string against in the source string.
    mov     al, es:[di]     ;Length of test string.
    mov     cl, al          
    mov     ch, 0           
    
    sub     al, [si]        ;Length of source string.
    mov     bl, al          ;# of times to repeat loop.
    
    inc     di              ;Skip over length byte.
    
    xor     ax, ax          
    
 k: 
    inc     ax              
    inc     si              ;Move on to the next char in source.
    
    push    si              ;Save string pointers and the length of the test string.
    push    di              
    push    cx
    
    rep     cmpsb           ;Compare the strings.
    
    pop     cx              
    pop     di              
    pop     si
    
    je      Found           ;If we found the substring.
    dec     bl
    jnz     k               ;Try next entry in source string.
    
   
 L: 
    xor     ax, ax          ;INDEX = 0

 Found: 
    
