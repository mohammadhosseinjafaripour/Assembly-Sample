; bios scrolling functions.
; int 10h  , ah= 06h

org     100h
;----------------------------------------------
.data
    s    db 'aaaaaaaaaa', 0Dh,0Ah
         db 'bbbbbbbbbb', 0Dh,0Ah
         db 'cccccccccc', 0Dh,0Ah
         db 'dddddddddd', 0Dh,0Ah
         db 'eeeeeeeeee', 0Dh,0Ah
         db 'ffffffffff', 0Dh,0Ah
         db 'gggggggggg', 0Dh,0Ah
         db 'hhhhhhhhhh', 0Dh,0Ah ,'$'

;----------------------------------------------

.code 
main proc far
  
    lea     dx, s
    mov     ah, 9
    int     21h
    
    ; wait for any key
    xor     ax, ax         
    int     16h                 
   
   ; scroll window up
    mov     ah, 06h 
    mov     al, 3    ; lines 
    mov     bh, 34h  ; attribute for new lines.
    mov     ch, 0    ; upper row.
    mov     cl, 3    ; upper col.
    mov     dh, 5    ; lower row.
    mov     dl, 6    ; lower col.
    int     10h         
    
    ret     
main endp


end main