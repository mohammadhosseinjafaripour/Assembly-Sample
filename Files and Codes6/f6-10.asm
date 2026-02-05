; DELETE 
; removes some substring from a string.

; ‘Hello there world’   =>   ‘Hello world’

; dx=7
; cx=6
; source : DS:SI    
;-------------------------------------------------------------------------------
      
    mov      ax, ds      ;Source and destination strings are the same.  
    mov      es, ax      
    
    mov      ah, 0
    mov      dh, ah      
    mov      ch, ah  
    
   ; DX > length : exit
    mov      al, [si]     ;string length
    cmp      dl, al       
    ja       exit    
    
    ; DX+CX > length ,deletes those characters from DX through the end .
    mov      al, dl      
    add      al, cl      
    jc       T   
    
    cmp      al, [si]
    jbe      OK
    
 T:        
    mov      cl, [si]     
    sub      cl, dl
    inc      cl

    ; Compute the length of the new string.
 OK:      
    mov      al, [si]
    sub      al, cl
    mov      [si], al  
    
    ; delete 
    add      si, dx      
    mov      di, si      
    add      di, cx      
    cld
    rep      movsb      ;Delete the string.

exit:
    ret


;movsb:  Move byte at address DS:SI  to address ES:DI.

