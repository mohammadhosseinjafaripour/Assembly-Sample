.code 
main: 
    mov ah , 0      ;set graphics video mode.
    mov al , 12h
    int 10h   
    
    mov ax , 1      ;shows mouse cursor
    int 33h

back:
    mov ax , 3      ;get cursor positon in cx,dx
    int 33h
    
    mov ah , 0ch    
    mov al , 7      ;color of pixel  
    shr cx , 1    
    int 10h         ;set pixel.
    
    jmp back
    
 
 END MAIN


