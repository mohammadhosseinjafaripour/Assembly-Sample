; writing directly to video memory.
; in vga memory: first byte is ascii character,byte that follows is character attribute

;-----------------------------------
main  proc far 
    mov  ax, 0b800h
    mov  ds, ax
    
    mov  ax, 3     ; set video mode to text mode 80x25, 16 colors, 8 pages (ah=0, al=3)
    int  10h    
    
    call print
 
    mov ah, 0
    int 16h   
main endp

;-----------------------------------------------------------------------    

print  proc       
    ; first byte is ascii code, second byte is color code.
    mov  [02h], 'a' 
    mov  [03h], 10011110b         ;high 4 bits (background color)  and low 4 bits(foreground color)
    
    mov  [04h], 'l'
    mov  [05h], 11001111b         
    
    mov  [06h], 'i'
    mov  [07h], 10100000b         

    ret
print  endp
;-----------------------------------
end main


; hex    bin       color
; 0      0000      black
; 1      0001      blue
; 2      0010      green
; 3      0011      cyan
; 4      0100      red
; 5      0101      magenta
; 6      0110      brown
; 7      0111      light gray
; 8      1000      dark  gray
; 9      1001      light blue
; a      1010      light green
; b      1011      light cyan
; c      1100      light red
; d      1101      light magenta
; e      1110      yellow
; f      1111      white