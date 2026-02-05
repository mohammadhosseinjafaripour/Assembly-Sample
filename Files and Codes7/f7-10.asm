; Count number of key presses. the result is in bx register.

org  100h 
;--------------------------------------------------------------------------------
.data
    s  db  "Enter:(press 'Esc' to stop) ", 0Dh,0Ah, "$"
    msg db  0Dh,0Ah, "keypresses= $" 

;--------------------------------------------------------------------------------
.code
main proc
       mov dx, offset s
       mov ah, 9
       int 21h
        
       xor bx, bx       ; zero bx register.   
    n:  
       mov ah, 0        ; wait for any key
       int 16h

       cmp al, 27       ; if key is 'esc' then exit.
       je  stop

       mov ah, 0eh      ; print it.
       int 10h

       inc bx           ; increase bx on every key press.
       jmp n

  stop:  
       mov dx, offset msg
       mov ah, 9
       int 21h

       mov  ax, bx
       call print
        
       ; wait for any key press:
       mov ah, 0
       int 16h

main endp
;--------------------------------------------------
print proc
    cmp  ax, 0
    jne  l
    push ax
    
    mov  ah, 0eh
    mov  al, '0'
    int  10h    
    
    pop  ax
    ret 
 
 l:
    pusha
    mov  dx, 0
    cmp  ax, 0
    je   k
    mov  bx, 10
    div  bx    
    call l
    
    mov  ax, dx
    add  al, 30h
    mov  ah, 0eh
    int  10h    
    jmp  k
 k:
    popa  
    ret  
print endp
;-----------------------------------
  end main

