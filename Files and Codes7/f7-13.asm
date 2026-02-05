;stack

org     100h  
;----------------------------------------
.code
    mov     ax, 1234h
    push    ax
    
    mov     dx, 5678h
    push    dx
    
    pop     bx
    pop     cx
    
    ; function call pushes ip value of the next instruction:
    
    call    f
    
    mov     ax, 7890h
    push    ax
    pop     bx
    
    ; interrupts are like funtions,but in addition they push code segment into the stack
    mov     ax, 3
    int     10h      ; set standart video mode.
    
    ; a typical use of stack is to set segment registers.
    ; set ds to video memory segment:
    mov     ax, 0b800h
    push    ax
    pop     ds
    
    ret   ; "pop" the ip value 
    
; ----------------------------------------
    
 f   proc
       xor   bx, bx
       xor   cx, cx
       ret          ;"pop" the ip value
 f  endp  
 ;----------------------------------------
