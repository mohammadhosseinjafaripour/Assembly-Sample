 
; CMP  A , B 
 
;    A > B   :  OF=SF               (JG)

;    A = B   :  ZF=1                (JE)

;    A < B   :  OF=INVERSE SF       (JL)



MOV  AL , -2 

CMP  AL , -2     ; -2= -2
