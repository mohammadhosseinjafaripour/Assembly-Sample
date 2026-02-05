; convert celsius to fahrenheit : f = c * 9 / 5 + 32

org 100h

jmp start
;-----------------
    c  db  12     
    f  db   ?      
;-----------------------------------------
start:
    mov   cl, c
    mov   al, 9
    imul  cl       ;al=al*cl
    
    mov   cl, 5
    idiv  cl       ;al=al/cl
    
    add   al, 32   ;al=al+32
    
    mov   f, al
    
    mov   bl, f
    call  print  
    
    mov  ah, 0
    int  16h
ret  
;----------------------------------------------

print proc near
       pusha 
       
       mov   cx, 8
p1:    
       mov   ah, 2   
       mov   dl, '0'
       test  bl, 10000000b  ; test first bit.
       jz    zero
       mov   dl, '1'
zero:  
       int  21h
       shl  bl, 1
       loop p1
    
       popa
        
       ret  
print endp