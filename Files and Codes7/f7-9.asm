; counts the number of characters of a zero terminated string.
org 100h
;-------------------------------------------------------
.data
         s db 'alireza', 0 
        
;--------------------------------------------------------
.code
main proc far
         lea  bx, s       ; load address of string. 
         
         mov  ax, 0       ; reset counter.
         
         call len
       
         call print 
  
         mov  ah, 0
         int  16h 
main endp       
;-------------------------------------------------------
len proc
    l: 
         cmp  [bx], 0     ; is it end of string?
         je   done        
         inc  ax          ; count char.
         inc  bx          ; next memory position in string.
         jmp  l  
    
    done:
         mov bx, ax
         ret
len endp         
;------------------------------------------------------
; print result in binary:                  
print  proc
        mov   cx, 8
    k: 
        mov   ah, 2   
        mov   dl,'0'
        test  bl, 10000000b  
        jz    zero
        mov   dl,'1'
zero:  
        int  21h
        shl  bl, 1
        loop k
        ret
print endp
;-----------------------------------------------------
end main
