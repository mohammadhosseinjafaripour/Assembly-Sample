; LODSB   : Copies the byte pointed at by  ds:si into the  al

; LODSW   : Copies the word pointed at by  ds:si into the  ax  

;-----------------------------------------------

.DATA
    A	DB '1234'
  
;-----------------------------------------------
.CODE
	CLD		         ;Clear flag DF  
	
	LEA  SI,A	    

    INC  SI
    
    LODSB		    
	
	
