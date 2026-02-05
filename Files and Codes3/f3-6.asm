
;  DAS

    X   DT   9876543210
    Y   DT   3219870451
    Z   DT    ?
    
    
    MOV  CX,10
    MOV  BX,00
    CLC         ; CF=0    
    
 L:
    MOV  AL , BYTE PTR X[BX]
    SBB  AL , BYTE PTR Y[BX]
    DAS
    MOV  BYTE PTR Z[BX],AL
    INC  BX
    LOOP L