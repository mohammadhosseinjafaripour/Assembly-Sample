
; if (ch =='y' || ch =='Y') 
;        cout << ch;


;---------------------------------------
  
    CMP   AL, 'y'
    JE    Then    
    
    CMP   AL, 'Y'
    JE    Then  
    
    JMP   Exit   
    
Then:
    ;display
    
    JMP END_IF 
    
Exit:
      ......
    
END_IF:
     ........

