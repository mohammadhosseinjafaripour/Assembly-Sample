
     	MOV   BL,0	
     	
    	MOV   CL,8	            ;Number of rotate
    	
    	MOV   AL,01001011B    
    	
     L:	
        ROL   AL,1	         
    	JNC   N	
    	INC   BL	
     N:	
        LOOP L	 
 	   
 	   
 	   
    	MOV   AH,02H	
    	MOV   DL,BL	            ;ASCII code IN DL
    	ADD   DL,30H	        ;Change DL to ASCII
    	INT   21H		
 
 