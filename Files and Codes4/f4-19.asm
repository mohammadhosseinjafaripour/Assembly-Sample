;loop

org 100h
;-------------------------------------
.data
        s db 0Dh,0Ah, '$' 
;-------------------------------------
.code
    mov bx, 0       ; total step counter

    mov cx, 2  
k1: 
    add  bx, 1 
            
    mov  al, 'a'
    mov  ah, 0eh
    int  10h 
    
    push cx
    
    mov  cx, 3
    k2: 
       add  bx, 1  
       mov  al, 'b'
       mov  ah, 0eh
       int  10h      
      
       push cx
      
       mov  cx, 4
       
       k3: 
          add bx, 1 
          mov al, 'c'
          mov ah, 0eh
          int 10h
          loop k3               ; internal in internal loop.
          
          pop  cx 
       
       loop  k2                 ; internal loop.
       
       pop   cx                 
         
       lea dx,s 
       mov ah,09h
       int 21h   
       
   loop k1                      ; external loop.
ret
