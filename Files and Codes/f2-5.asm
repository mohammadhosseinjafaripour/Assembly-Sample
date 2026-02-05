;stack     ss:sp   cs:ip     
mov   ax,12e4h
push  ax

mov   di,7f52h
push  di 

pop   cx


;push al   : error we can not push 8-bit register
  