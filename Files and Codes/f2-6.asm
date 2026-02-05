                                Addressing Mode
  
1- register:
   mov  ax,bx
   
   
2-immediate:
   mov  ax,1234h
   
   
3- direct:                 ;ds:1000
   mov dl,[1000] 

 
 4-register indirect
   mov al,[bx]            ; DS:BX
 
 5- base relative  
    mov  ax,[bx]+7        ; PA= DS(shifted left) + BX + 7  
    mov  cl,[bp]+4        ; PA= SS(shifted left) + BP + 4
 
 6- indexed relative    
    mov  dx,[si]+8        ; PA= DS(shifted left) + SI + 8
 
 7- based indexed relative
    mov   al,[bp][di]+5   ; PA= SS(shifted left) + BP + DI +5
    mov   Bl,[bX][si]+9   ; PA= DS(shifted left) + BP + SI +9