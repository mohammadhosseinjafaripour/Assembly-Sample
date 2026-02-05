; INT 21H (09)
;---------------------------
 .model small
 ;---------------------------
 .stack 100h
;---------------------------
 .data    
        s   db 'hello','$'
 
;---------------------------
.code
main:
            mov ax, @data
            mov ds, ax              

           
            mov ah, 9                   
            mov dx, offset s      
            int 21h
         
            end main
   

