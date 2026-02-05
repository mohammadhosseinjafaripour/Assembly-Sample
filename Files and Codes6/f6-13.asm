; reverse string

org 100h
;---------------------------------------
.data
        s   db  'abcde$'  
;---------------------------------------
.code                                   
main proc far
            lea bx, s
            mov si, bx
         n:  
            cmp [si], '$'
            je  e
            inc si
            jmp n

         e: dec si    
         
        ;now bx points to beginning,si points to the end of string.        
        
         r: 
            cmp bx, si
            jae d
            
            mov al, [bx]
            mov ah, [si]
            
            mov [si], al
            mov [bx], ah
            
            inc bx
            dec si
            jmp r

         d:       
            lea dx, s
            mov ah, 09h
            int 21h
          
            ret
main endp
