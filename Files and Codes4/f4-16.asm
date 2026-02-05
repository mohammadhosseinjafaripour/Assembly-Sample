;loop

org 100h

.code
    mov  cx, 2  
k1: 
    mov  al, 'a'
    mov  ah, 0eh
    int  10h 
    push cx
    
    mov  cx, 3
    k2:
           mov  al, 'b'
           mov  ah, 0eh
           int  10h      
           loop  k2          ; internal loop.
           
    pop  cx                 
    loop k1                  ; external loop.
ret
  