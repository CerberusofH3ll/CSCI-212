@ Useful source code constants
        .equ    STDOUT,1
        .equ    STDIN,0
        .equ    NUL,0
        .equ    response,-20
        .equ    local,8

@ Constant program data
        .section .rodata
        .align  2
prompt:
        .asciz  "Enter a single character: "
        .align  2
numeral:
        .asciz  "You entered a numeral.\n"
        .align  2
other:
        .asciz  "You entered a non-numeric character.\n"
        
@ The program
        .text
        .align  2
        .global main
        .type   main, %function
main:
        sub     sp, sp, 16
                                
        str     r4, [sp, 4]
        str     fp, [sp, 8]
        str     lr, [sp, 12]
        add     fp, sp, 12
        sub     sp, sp, local

        ldr     r4, promptAddr
promptLoop:
        ldrb    r3, [r4]
        cmp     r3, NUL
        beq     getResponse

        mov     r0, STDOUT
        mov     r1, r4
        mov     r2, 1
        bl      write

        add     r4, r4, 1
        b       promptLoop

getResponse:
        mov     r0, STDIN
        add     r1, fp, response
        mov     r2, 2
        bl      read
        
        ldrb    r3, [fp, response]
        cmp     r3, '9'
        bhi     notNumeral
        cmp     r3, '0'
        blo     notNumeral

        ldr     r4, numeralAddr
numLoop:
        ldrb    r3, [r4]
        cmp     r3, NUL
        beq     endThen
        mov     r0, STDOUT
        mov     r1, r4
        mov     r2, 1
        bl      write
        add     r4, r4, 1
        b       numLoop
endThen:
        b       endElse

notNumeral:
        ldr     r4, otherAddr
notNumLoop:
        ldrb    r3, [r4]
        cmp     r3, NUL
        beq     endElse
        mov     r0, STDOUT
        mov     r1, r4
        mov     r2, 1
        bl      write 
        add     r4, r4, 1
        b       notNumLoop

endElse:
        mov     r0, 0
        add     sp, sp, local
        ldr     r4, [sp, 4]
        ldr     fp, [sp, 8]
        ldr     lr, [sp, 12]
        add     sp, sp, 16 
        bx      lr 

        .align        2
promptAddr:
        .word   prompt
numeralAddr:
        .word   numeral
otherAddr:
        .word   other