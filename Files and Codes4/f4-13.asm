MOUSE (INT 33H) (AX= 3,4,5,6,7,8)

.......................................................

AX=03 :  Get Mouse Position & Button Status  
                      
            CX = horizontal (X) position  (0..639)
	        DX = vertical   (Y) position  (0..199)     
	        
	        BX = button status:

	    	|8|7|6|5|4|3|2|1|0|  
		                     ---- left button (1 = pressed)
		                   ----- right button (1 = pressed)
		 

.......................................................
AX=04 :  Set Mouse Cursor Position
             CX = NEW horizontal position
	         DX = NEW vertical   position

Output :NONE

.......................................................

AX=05 :  Get Button Press Information

        BX = button of interest (0=L , 1=R , 2=M)
Output
        AX = button status
        BX = number of buutton presses on specified button
        CX = horizontal position at last press
        DX = vertical   position at last press

.......................................................

AX=06  : Get Button Release Information

        BX = button of interest (0=L , 1=R , 2=M)
Output
        AX = button status 
        BX 
        CX = horizontal position at last release
        DX = vertical   position at last release

.......................................................                               

AX=07  : Set Minimum and Maximum X Position
        CX = minimum horizontal position
	    DX = maximum horizontal position

Output:NONE

.......................................................                               

AX=08  :Set Minimum and Maximum Y Position
        CX = minimum vertical  position
	    DX = maximum vertical  position

Output:NONE