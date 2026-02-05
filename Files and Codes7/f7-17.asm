;Passing Parameters to Procedures
; 1 - By value   using Registers
; 2 - By address using Registers
; 3 - Using the stack(Copy SP to BP)  (Access parameters from stack using BP register)
;--------------------------------------------------------------------------------------------
;p(int i;int j; int k)
;{
; int t,m,n;  //local variables
; t = i+3;
; j = t*k+j;
; n = j-t;
; m = t+j+n;
;} 
   
; Call:  p(1,2,3) 

;--------------------------------

    i         equ      8[bp]
    j         equ      6[bp]
    k         equ      4[bp]    
    
    t         equ      -4[bp]
    m         equ      -6[bp]
    n         equ      -8[bp]  

;--------------------------------------------------
p       proc     near
    push     bp
    mov      bp, sp
    push     ax
   
    sub      sp, 6                 ;Allocate local variables.  
    
 L0:
   ; t = i+3;
    mov      ax,i
    add      ax,3   
    mov      t, ax
    
    ; j = t*k+j;
    mov      ax,t
    mul      k
    add      ax, j
    mov      j, ax    
    
   ; n = j-t;  
    sub      ax, t                 ;AX already contains j
    mov      n, ax
     
   ; m = t+j+n;
    add      ax, t                 ;AX already contains n
    add      ax, j
    mov      m, ax  
   
    add      sp, 6                 ;Deallocate local storage
    
    pop      ax
    pop      bp  
    
    ret      6
p       endp

