;programming (32 bit) for 386 , 486 

; eax , ecx , edx  :pointer

ds is default segment register for( eax , ecx , edx) 
ss:is default segment register for(esp,ebp)       
cs:is default segment register for  eip 

mov  ax,fs:[ecx] --> for changing default registers, we can use colon 
ecx-->tafavot makan     


 fs=12e0
 ecx=00000120
 fs:ecx  12e00 +00000120 = 14000 h
 
 
mov  bl,[cx] ; this was an error in 16-bit computers.

mov  ax,[ecx]  ;in 32-bit computer ECX can be used as a pointer