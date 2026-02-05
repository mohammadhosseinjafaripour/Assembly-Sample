; keyboard functions.  (int 16h)                                                              
                                                                   

; Enter = carriage return    Ctrl + Enter = line feed    Esc = exit

org  100h
.data
msg  db  "Enter :" , 0Dh , 0Ah, "$"
;-------------------------------------------------------
.code  
    mov  dx, offset msg
    mov  ah, 9
    int  21h
    
  w:
    mov  ah, 1       ;Get the State of the keyboard buffer 
    int  16h         ;ZF = 0 if a key pressed (even Ctrl-Break)
    jz   w
    
    ;call readkeypress
    mov  ah, 0       ;Read key press (AL = ASCII character)
    int  16h
    
    ;call print
    mov  ah, 0eh     ; print the key (AL = ASCII character to write)
    int  10h        
   
    cmp  al, 1bh     ; press 'esc' 
    jz   exit
    
    jmp  w
 
 exit:
    ret 
 end