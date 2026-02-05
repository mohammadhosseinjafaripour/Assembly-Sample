;FOR
;  for(i=1 ; i<=10 ; i++)
;        cout<<'*';
  
    
    MOV  CX, 10 
    
    MOV  AH, 2
    
    MOV  DL, '*'

  L:
    INT   21H
    Loop  L