;       horizontal line 
;	---------------------------      
	   
        MOV AH,0        
        MOV AL,13H      ;Mode 13, 320*200
        INT 10H        	

 
        Mov CX,30	
        MOV DX,70	
    L:	
        MOV AH,0CH	    ;Active pixels with 
        MOV AL,3H	    ;Color  
        INT 10H		
        	
        INC CX		
        CMP CX,120	
        JNE L   
        
