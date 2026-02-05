; if (ch >='A' ) && (ch <= 'Z') 
;         cout<< ch

;--------------------------------------------------
    ;al=ch
    
    CMP  AL, 'A'
    JNGE Exit

    CMP  AL,'Z'
    JNLE Exit
 
    ; display character
    
Exit: 
    ret

        
