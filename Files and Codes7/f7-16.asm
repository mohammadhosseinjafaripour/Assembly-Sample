; stack(parameters)

; int p(int i; int j; int k)
; {
;   return i+j+k;
; }

;  p(1,2,3) =1+2+3=6


;------------------------------------------
.code
main proc
    push     ax          ;Space for function return result
   
    push     1
    push     2
    push     3  
    
    call     p 
    
    pop      ax  
            
main endp
;------------------------------------------
  
p    proc     near
    push     bp
    mov      bp, sp
    push     ax 
    
    mov      ax, 8[bp]  ; 1
    add      ax, 6[bp]  ; 2
    add      ax, 4[bp]  ; 3
    
    mov      10[bp], ax
    
    pop      ax
    pop      bp
    ret      6
p          endp