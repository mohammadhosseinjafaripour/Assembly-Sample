; mov  destination , source
org 100h

mov al, 45

mov bh,al

mov cx,341fh

mov dx,cx  

; mov bl,dx   : error 

; mov al,7f2  : error

mov ax,6h


;mov ds,235h : error
mov ax,235h
mov ds,ax