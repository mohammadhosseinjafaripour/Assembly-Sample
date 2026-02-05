.stack
    db 32 dup(0)
;-----------------------------
; int  f(int a,int b)
; {
;    return a+b;
; }   
; call : f(5,2)  =7
;--------------------------------   
.code 

main proc  
    push  ax 
    
    push 5           
    push 2            
   
    call f       
    
    pop  ax
   
    mov ah,4ch
    int 21h
    
main endp             
    
;-------------------------------------------    
f  PROC
    push bp
    
    mov  bp,sp         ; base of stack frame
    
    push ax
    
    mov  ax,[bp + 6]   ; 5
    add  ax,[bp + 4]   ; 2
    
    mov  [bp+8],ax
    
    pop  ax
    pop  bp
    
    ret  4             ; clean up the stack
 f ENDP   
;-------------------------------------------
end main