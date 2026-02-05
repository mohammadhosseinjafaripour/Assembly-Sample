;programming (32 bit) for 386 , 486 

;1mb   :  0000h - fffff h
    
;32bit :  0000000 h   - ffffffff h

;---------------------------------------------------------
.model  small
.386
.stack  100h
.data
    r   dd  ?

.code
  main:
       mov  ax,@data
       mov  ds,ax
       
       sub  eax,eax
       add  eax,200000
       add  eax,50000      
       mov  r,eax
       
       mov ah,4ch
       int 21h
       
       end  main

