;  while (j >= k) 
;    {
;      j = j - 1;
;      k = k + 1;
;    }
;---------------------------------------------
    w:         
        mov      ax, j
        
        cmp      ax, k
        
        jnge     EXIT
       
        dec      j
        
        inc      k

        jmp      w
  EXIT:
        .............