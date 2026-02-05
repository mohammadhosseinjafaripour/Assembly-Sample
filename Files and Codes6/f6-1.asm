     
          SOURCE          DESTINATION
-------------------------------------          
CMPSB     DS:SI           ES:DI 
CMPSW     DS:SI           ES:DI 
 
 
MOVSB     DS:SI           ES:DI 
MOVSW     DS:SI           ES:DI  
 
LODSB     DS:SI           AL 
LODSW     DS:SI           AX

 
STOSB     AL              ES:DI 
STOSW     AX              ES:DI 

 
SCASB     AL              ES:DI
SCASW     AX              ES:DI
 
 
CLD      DF=0
STD      DF=1
 
 
REP 
