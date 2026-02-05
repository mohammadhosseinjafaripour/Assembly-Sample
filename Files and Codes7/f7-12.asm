;int 10h / ah=13h  
; AH = 13h

;	AL = write mode 
;	   = 0 string is chars only, attribute in BL, cursor not moved
;	   = 1 string is chars only, attribute in BL, cursor moved 

;	   = 2 string contains chars and attributes, cursor not moved
;	   = 3 string contains chars and attributes, cursor moved

;	BH = video page number
;	BL = attribute if mode 0 or 1 (AL bit 1=0)
;	CX = length of string (ignoring attributes)
;	DH = row 
;	DL = column 
;	ES:BP = pointer to string

org     100h
;-----------------------------------------------------
.data                                            
    s1 db 'ali!'
    
    s2 db 'a', 11110000b, 'l', 10100100b, 'i', 00100110b
;------------------------------------------------------
.code    
main proc far
    mov     cx, 3           ; char number
    mov     dh, 0           ; row 
    mov     dl, 2           ; col  
    mov     bh, 0           ; page
    
    call    p1
    
    add     dh,5
    
    call    p2
    
    ; wait for any key press
    mov     ah, 0
    int     16h
main endp    
;---------------------------------------------------------
p1 proc    
    mov     bl, 11100010b   
    lea     bp, s1          
    mov     ah, 13h         
    mov     al, 1           
    int     10h                                           
    ret
p1 endp    
;---------------------------------------------------------    
p2 proc
    lea     bp, s2          
    mov     ah, 13h         
    mov     al, 3           
    int     10h
    ret
p2 endp  
;----------------------------------------------------------
end main
             
    
