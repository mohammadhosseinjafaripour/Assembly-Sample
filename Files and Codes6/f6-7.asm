; STOSB  : stores  AL at  es:di
; DF=0   : DI = DI + 1  
; DF=1   : DI = DI - 1; 
;---------------------------------------------------------------
; STOSW  :  stores  AX at  es:di  
; DF=0   :  DI = DI + 2  
; DF=1   :  DI = DI - 2; 

;---------------------------------------------------------

.DATA
    A  DW  2 dup(?)
  
;-----------------------------------------------
.CODE
    cld 
    
    lea      di, A  
    
    mov      cx, 2                  
    
    xor      ax, ax                 
    
    rep      stosw
 
 
 
 
 
    
; rep          : Repeat while CX > 0

; repz, repe   : Repeat while ZF=1 and CX > 0  

; repnz, repne : Repeat while ZF=0 and CX > 0
 