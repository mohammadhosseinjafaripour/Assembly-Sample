programming (32 bit) for 386 , 486 

8088 , 8086, 80286



386 and 486 computers have two modes : 
1)   Real        Mode  : access to 1 MB of RAM  => like 8086 , 8088 , 80286

2)   Protection  Mode  :  access to 4 GB of RAM   => needs complex OS


; ----------------------------------
  8088 , 8086, 80286   : 16-bit register    AX  (AH,AL)
                         
  386 , 486            : 32-bit register   EAX  (-,AH,AL)       

EAX,EBX,ECX,EDX  ==> general registers
EDI,ESI,EBP,ESP  

EIP,EFR(Extended Flag Register) --> for accessing 16 most significant bits of these registers , must be in the protection mode

CS,DS,SS,ES ,FS(file segment),GS(Graphic segment) ==> each of these registers can support 64KB of RAM     --> 6*64 KB= 384KB