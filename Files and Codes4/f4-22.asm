
        MOV AH,0        
        MOV AL,13H      ;Mode 13, 320*200
        INT 10H        	
    
        
	    MOV CX,20	    ;ROW , COL( begin POINT)
	    MOV DX,20	     
   
 L:	
        MOV AH,0CH	     ;Active pixels with
    	MOV AL,3H	     ;Color 
    	INT 10H		
    	
    	INC CX		
    	INC DX	
    		
    	CMP DX,100	
    	JNE L	
    
    	
    	MOV AX,4C00H	
    	INT 21H	