.CODE
MAIN PROC
L:
	    CALL CURSOR
	     
	    MOV   AH,2CH      
        INT   21H             
 
        MOV   AL,CH       ; hour 
        CALL  P     
        CALL  COLON    
          
        MOV   AL,CL       ; minute 
        CALL  P    
        CALL  COLON    
          
        MOV   AL,DH       ;seconds
        CALL  P   
        JMP   L	
        
	    MOV   AX,4C00H    
        INT   21H 
                
MAIN    ENDP           

;-------------------
CURSOR  PROC NEAR
        PUSH  DX		
	    MOV   AH,02H      
        MOV   BH,00H	    ;Use page 0
	    MOV   DH,5          ;Row 5
        MOV   DL,40         ;Coloumn 40
        INT   10H      
        POP   DX		
	RET             
CURSOR  ENDP           

;-----------------------
COLON   PROC NEAR
        PUSH  DX
        		
	    MOV   DL,':'          ;Move ASCII of : to DL
        MOV   AH,02H      
        INT   21H        
        
        POP   DX		    
	    RET                 
COLON   ENDP           

;--------------------------
P PROC NEAR
        PUSH   DX		
;	Changing binary to ASCII
	
	    MOV   BL,10       
        MOV   AH,00H      
        DIV   BL          ;Divide AX to 10
        MOV   BX,AX       
        ADD   BL,30H      ;Change BL to ASCII               
        ADD   BH,30H      ;Change BH to ASCII

;	Showing ASCII numbers on monitor
  
	    MOV   AH,02H      ;Display higher     
	    MOV   DL,BL       
        INT   21H   
              
        MOV   DL,BH       ;Display lower number
        INT   21H   
             
        POP   DX		
	RET             
P ENDP           

