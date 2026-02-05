quicksort
a[left..right]

sort(int left,int right)
{
    int i,j;
    i=left;
    j=right;  
    
    mid=a[(left+right) DIV 2];
    
    do{
        while (a[i] < mid)  
            i=i+1; 
            
        while (a[j] > mid)  
            j=j-1; 
            
        if (i <= j)  
           {
              t=a[i];
              a[i]=a[j];
              a[j]=t;
              
              i=i+1;
              j=j-1;
           }
    }while( i<=j);   
   
        
    if(left < j)  
        sort(left,j);
   
    if (i<right)
      sort(i,right);
} 

   
;-------------------------------------------------------------------------
    left      equ      6[bp]
    right     equ      4[bp]
    
    i         equ      -2[bp]
    j         equ      -4[bp] 
;-------------------------------------------------------------------------
sort            proc     near
    push     bp
    mov      bp, sp
    
    sub      sp, 4                 ;Make room for i and j. 
    
    ; i=left
    mov      ax, left              
    mov      i, ax    
    
    ;j=right
    mov      bx, right                 
    mov      j, bx
    
    ;mid=a[(left+right) DIV 2];    
    add      bx, left              
    and      bx, 0FFFEh           
    mov      ax, a[bx]     ;ax=mid           
    
    
    ;do... while(i<=j) 
     
    lea      bx, a                 ;Compute the address of a[i] and leave it in BX.
    add      bx, i                 
    add      bx, i 
    
    lea      si, a                 ;Compute the address of a[j] and leave it in SI.
    add      si, j                 
    add      si, j  
    
RP:
    ; While (a [i] < Mid)  i = i + 1;
    sub      bx, 2  
                   
w1:          
    add      bx, 2
    cmp      ax, [bx]              ;AX still contains middle
    jg       w1
    
    ; While (a[j] >mid)  j = j-1
    add      si, 2                 
    
w2:          
    add      si, 2
    cmp      ax, [si]               ; AX still contains middle
    jl       w2                     ; value.
    cmp      bx, si
    jnle     L    
    
    ; swap(a[i],a[j])
    mov      dx, [bx]
    xchg     dx, [si]
    xchg     dx, [bx]

    add      bx, 2      ; i=i+1;
    sub      si, 2      ; j=j-1;
    
 L:          
    cmp      bx, si
    jng      RP  
    
    ; Convert SI and BX back to I and J
    lea      ax, a
    sub      bx, ax
    shr      bx, 1
    sub      si, ax
    shr      si, 1 
    
    ;if (left < j)  sort(left,j);
    
    mov      ax, left
    cmp      ax, si
    jnl      NR1
    push     ax
    push     si
    call     sort   ; recursive 



   ;if (i<right)   sort(i,right);    
NR1:          
    cmp      bx, right
    jnl      NR2
    push     bx
    push     r
    call     sort  ; recursive

    
NR2:          
    mov      sp, bp
    pop      bp
    
    ret      4
Sort            endp  

end      main
    
    
