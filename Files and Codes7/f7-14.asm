;sort  
;------------------------------------------------------
.data  
    n1      dw    ?
    n2      dw    ?
    n3      dw    ?     
    
    new_line  db    0ah,  0dh, '$'  
    
    msg1      db    "first:"
              db    0ah,  0dh, '$'      
              
    msg2      db    0ah,  0dh, "second:"
              db    0ah,  0dh, '$'          
              
    msg3      db    0ah,  0dh, "third :"
              db    0ah,  0dh, '$'    
              
    msg4      db     0dh, 0ah,  0dh, 0ah, "sort:", '$'      

;------------------------------------------------------
.stack 
      dw      100h    dup(?)

;------------------------------------------------------
.code 
 main  proc    far

; set segment registers:                
    mov     ax, data
    mov     ds, ax
    mov     es, ax

    call    clear_screen

    gotoxy  0, 3


; first number:
    lea     dx, msg1
    call    puts     
    
    call    scan_num   
    mov     n1, cx

; second number:
    lea     dx, msg2
    call    puts  
         
    call    scan_num   
    mov     n2, cx

; third number:
    lea     dx, msg3
    call    puts 
          
    call    scan_num   
    mov     n3, cx
 
 
; sorting:
    mov     bx, n1
    mov     cx, n2
    call    sort       ; exchange if bx < cx
    mov     n1, bx
    mov     n2, cx

    mov     bx, n2
    mov     cx, n3
    call    sort      
    mov     n2, bx
    mov     n3, cx

    mov     bx, n1
    mov     cx, n2
    call    sort       
    mov     n1, bx
    mov     n2, cx

; print the result:
    lea     dx, msg4
    call    puts

    lea     dx, new_line
    call    puts    
    
    mov     ax, n1
    call    print_num       ; print ax.

    lea     dx, new_line
    call    puts  
    
    mov     ax, n2
    call    print_num 

    lea     dx, new_line
    call    puts 
    
    mov     ax, n3
    call    print_num 

    lea     dx, new_line
    call    puts
    
    mov     ah, 0
    int     16h


    retf
 main    endp

;------------------------------------------------------

putc    macro   char
        push    ax
        mov     al, char
        mov     ah, 0eh
        int     10h     
        pop     ax
endm
;------------------------------------------------------

; this macro sets current cursor position:
gotoxy  macro   col, row
        push    ax
        push    bx
        push    dx  
        
        mov     ah, 02h
        mov     dh, row
        mov     dl, col
        mov     bh, 0
        int     10h   
        
        pop     dx
        pop     bx
        pop     ax
endm
;------------------------------------------------------
CLEAR_SCREEN PROC NEAR
        PUSH    AX              ; store registers...
        PUSH    DS      
        PUSH    BX      
        PUSH    CX      
        PUSH    DI      

        MOV     AX, 40h
        MOV     DS, AX          ; for getting screen parameters.
        MOV     AH, 06h         ; scroll up function id.
        MOV     AL, 0           ; scroll all lines!
        MOV     BH, 07          ; attribute for new lines.
        MOV     CH, 0           ; upper row.
        MOV     CL, 0           ; upper col.
        MOV     DI, 84h         ; rows on screen -1,
        MOV     DH, [DI]        ; lower row (byte).
        MOV     DI, 4Ah         ; columns on screen,
        MOV     DL, [DI]
        DEC     DL              ; lower col.
        INT     10h

        ; set cursor position to top of the screen:
        MOV     BH, 0           ; current page.
        MOV     DL, 0           ; col.
        MOV     DH, 0           ; row.
        MOV     AH, 02
        INT     10h

        POP     DI              ; re-store registers...
        POP     CX      
        POP     BX      
        POP     DS      
        POP     AX      

        RET
CLEAR_SCREEN ENDP
;-----------------------------------------------------
puts    proc    near
        push    ax   
        
        mov     ah, 09h
        int     21h 
        
        pop     ax
        ret
endp

;------------------------------------------------------

sort    proc    near
        cmp     bx, cx
        jge     compared
        xchg    bx, cx
compared:
        ret
endp

;------------------------------------------------------
SCAN_NUM        PROC    NEAR
        PUSH    DX
        PUSH    AX
        PUSH    SI
        
        MOV     CX, 0

        ; reset flag:
        MOV     CS:make_minus, 0

next_digit:
        ; get char from keyboard into AL:
        MOV     AH, 00h
        INT     16h
        ; and print it:
        MOV     AH, 0Eh
        INT     10h

        ; check for MINUS:
        CMP     AL, '-'
        JE      set_minus

        ; check for ENTER key:
        CMP     AL, 13                  ; carriage return?
        JNE     not_cr
        JMP     stop_input
not_cr:
        CMP     AL, 8                   ; 'BACKSPACE' pressed?
        JNE     backspace_checked
        MOV     DX, 0                   ; remove last digit by
        MOV     AX, CX                  ; division:
        DIV     CS:ten                  ; AX = DX:AX / 10 (DX-rem).
        MOV     CX, AX
        PUTC    ' '                     ; clear position.
        PUTC    8                       ; backspace again.
        JMP     next_digit
        
backspace_checked:
        ; allow only digits:
        CMP     AL, '0'
        JAE     ok_AE_0
        JMP     remove_not_digit
        
ok_AE_0:        
        CMP     AL, '9'
        JBE     ok_digit  
        
remove_not_digit:       
        PUTC    8                       ; backspace.
        PUTC    ' '                     ; clear last entered not digit.
        PUTC    8                       ; backspace again.        
        JMP     next_digit              ; wait for next input.   
            
ok_digit:


        ; multiply CX by 10 (first time the result is zero)
        PUSH    AX
        MOV     AX, CX
        MUL     CS:ten                  ; DX:AX = AX*10
        MOV     CX, AX
        POP     AX

        ; check if the number is too big (result should be 16 bits)
        CMP     DX, 0
        JNE     too_big

        ; convert from ASCII code:
        SUB     AL, 30h

        ; add AL to CX:
        MOV     AH, 0
        MOV     DX, CX               ; backup, in case the result will be too big.
        ADD     CX, AX
        JC      too_big2             ; jump if the number is too big.

        JMP     next_digit

set_minus:
        MOV     CS:make_minus, 1
        JMP     next_digit

too_big2:
        MOV     CX, DX               ; restore the backuped value before add.
        MOV     DX, 0                ; DX was zero before backup!
too_big:
        MOV     AX, CX
        DIV     CS:ten              ; reverse last DX:AX = AX*10, make AX = DX:AX / 10
        MOV     CX, AX
        PUTC    8                   ; backspace.
        PUTC    ' '                 ; clear last entered digit.
        PUTC    8                   ; backspace again.        
        JMP     next_digit          ; wait for Enter/Backspace.
                                    
        
stop_input:
        ; check flag:
        CMP     CS:make_minus, 0
        JE      not_minus
        NEG     CX
not_minus:

        POP     SI
        POP     AX
        POP     DX
        RET
make_minus      DB      ?            ; used as a flag.
SCAN_NUM        ENDP
;------------------------------------------------------
PRINT_NUM       PROC    NEAR
        PUSH    DX
        PUSH    AX

        CMP     AX, 0
        JNZ     not_zero

        PUTC    '0'
        JMP     printed

not_zero:
        ; the check SIGN of AX,
        ; make absolute if it's negative:
        CMP     AX, 0
        JNS     positive
        NEG     AX

        PUTC    '-'

positive:
        CALL    PRINT_NUM_UNS
printed:
        POP     AX
        POP     DX
        RET
PRINT_NUM       ENDP
;------------------------------------------------------
PRINT_NUM_UNS   PROC    NEAR
        PUSH    AX
        PUSH    BX
        PUSH    CX
        PUSH    DX

        ; flag to prevent printing zeros before number:
        MOV     CX, 1

        ; (result of "/ 10000" is always less or equal to 9).
        MOV     BX, 10000                ; 2710h - divider.

        ; AX is zero?
        CMP     AX, 0
        JZ      print_zero

begin_print:

        ; check divider (if zero go to end_print):
        CMP     BX,0
        JZ      end_print

        ; avoid printing zeros before number:
        CMP     CX, 0
        JE      calc
        ; if AX<BX then result of DIV will be zero:
        CMP     AX, BX
        JB      skip
calc:
        MOV     CX, 0                ; set flag.

        MOV     DX, 0
        DIV     BX                   ; AX = DX:AX / BX   (DX=remainder).

        ; print last digit
        ; AH is always ZERO, so it's ignored
        ADD     AL, 30h              ; convert to ASCII code.
        PUTC    AL


        MOV     AX, DX                ; get remainder from last div.

skip:
        ; calculate BX=BX/10
        PUSH    AX
        MOV     DX, 0
        MOV     AX, BX
        DIV     CS:ten                ; AX = DX:AX / 10   (DX=remainder).
        MOV     BX, AX
        POP     AX

        JMP     begin_print
        
print_zero:
        PUTC    '0'
        
end_print:

        POP     DX
        POP     CX
        POP     BX
        POP     AX
        RET
PRINT_NUM_UNS   ENDP



ten   DW   10      
;------------------------------------------------------

    end     main
