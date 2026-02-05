INT  xx     (00 .. FF)

INT  10H  (BIOS)

INT  21H  (DOS)



INT  10H:
  02 : gotoxy
  03 : read position
  O6 : clrscr
  

INT  21:  
   01 : read  A character
   02 : PRINT A character
   07 : read  A character (no echo)
   09 : PRINT A string
   0A : READ  A string
   

