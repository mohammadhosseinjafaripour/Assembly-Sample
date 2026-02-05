#include <iostream>
#include <conio.h>
using namespace std;
//////////////////////////////////////////
int main()
{
        int  x = 1;
		int  y = 2;
        
        __asm__ (
				  "addl  %%ebx , %%eax "
                  :"=a"(x)
                  :"a" (x) , "b"(y)
                );
        
		cout<<x;
        
     
     
    getch();
}





/*
| r |    Register(s)     
+---+--------------------
| a |   %eax, %ax, %al   
| b |   %ebx, %bx, %bl   
| c |   %ecx, %cx, %cl   
| d |   %edx, %dx, %dl  
| S |   %esi, %si        
| D |   %edi, %di        
*/
