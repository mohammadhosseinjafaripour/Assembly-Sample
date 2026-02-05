 ; convert to uppercase
 ; upper case letter do not have third bit set
 ; 'a'             : 01100001b
 ; 'A'             : 01000001b
 ; upper case mask : 11011111b
;------------------------------------------------------------    
org 100h

.data
    buf db  20, 22 dup('?')
    
    new_line db 0Dh,0Ah, '$'   
;------------------------------------------------------------    
.code
main  proc  far
start:
    lea  dx, buf
    mov  ah, 0ah
    int  21h
    
    mov  bx, dx
    mov  ah, 0
    mov  al, ds:[bx+1]
    add  bx, ax               ; point to end of buf.
    mov  byte ptr [bx+2], '$' ; put dollar to the end.
    
    lea  dx, new_line
    mov  ah, 09h
    int  21h
    
    lea  bx, buf
    mov  ch, 0
    mov  cl, [bx+1]       ; get buf size.
    jcxz l                ; is buf is empty?
    add  bx, 2            ; skip control chars.
    
    call convert
    
    lea  dx, buf+2
    mov  ah, 09h
    int  21h
     
    ; wait for any key press....
    mov  ah, 0
    int  16h 
     
  l:       
     ret 
main endp     
;-------------------------------------------------------
convert proc
    pusha
 uc:
    ; check if it's a lower case letter:
    cmp  byte ptr [bx], 'a'
    jb   ok 
    cmp  byte ptr [bx], 'z'
    ja   ok
 
    and  byte ptr [bx], 11011111b   
 ok:
    inc   bx          ; next char.
    loop  uc
 
    popa
    ret
convert endp
;--------------------------------------------------------
end main
