;switch

switch( n )
{
    case 1 , case 3 : cout<<'A'; break;
    
    case 2 , case 4 : cout<<'B';
}
;--------------------------------------------
   
    CMP   AL, 1
    JE    L1
    
    CMP   AL, 3
    JE    L1
    
    CMP   AL, 2
    JE    L2
    
    CMP   AL, 4
    JE    L2
    
    JMP   END_CASE 
    
 L1:
    MOV   DL, 'A'
    JMP   DISPLAY
    
 L2:
    MOV   DL, 'B'   
    
 DISPLAY:   
      ...........
    
 END_CASE:
      ...........