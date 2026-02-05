; Insert 

; source = ‘there’   
 
; dest   = ‘Hello world’  
  
; index  = 6    

; destnew =‘Hello there world’


; source : DS:SI       len source : cx
; dest   : ES:DI       len dest   : ax
;------------------------------------------------------------

    clc      ;clears the carry flag           
    pushf  
    
    mov      dh, 0      
    mov      ch, 0
    mov      ah, ch
    mov      bh, ch
    
    mov      al, es:[di]     ;AX = len of dest 
    
    mov      cl,[si]        ;CX = len of source 
    
    mov      bl, al          
    add      bl, cl          ;BX = len of new 
    jc       TL              ;Abort if too long.
    
    mov      es:[di], bl     ;Update len.
    
    ; See if the index value is too large:
    cmp      dl, al
    jbe      OK
    mov      dl, al  
    
 OK:
    ; make room for the string that’s about to be inserted.
    push     si            
    push     cx  
    
    mov      si, di         
    add      si, ax         ;Point SI at the end of current destination string.
             
    add      di, bx         ;Point DI at the end of new str.
    
    std                     ;sets the direction flag
    
    rep       movsb         ;Open up space for new string.
    
    ;copy the source string into the space opened up.
    pop      cx
    pop      si  
    
    add      si, cx         ;Point at end of source string.
    
    rep      movsb 
    
    jmp      D  
    
 TL:         
    popf                   
    stc                     ;sets the carry flag
    pushf   
    
 D:      
    ret
