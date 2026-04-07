@ Useful source code constants
        .equ    STDIN,0
        .equ    NUL,0
        .equ    LF,10

@ The code
        .text
        .align  2
        .global readLn
        .type   readLn, %function
readLn:
        sub     sp, sp, 16
        str     r4, [sp, 4]
        str     r5, [sp, 8]
        str     fp, [sp, 12]
        str     lr, [sp, 16]
        add     fp, sp, 12

        mov     r4, r0
        mov     r5, 0

        mov     r0, STDIN
        mov     r1, r4
        mov     r2, 1
        bl      read
whileLoop:
        ldrb    r3, [r4]
        cmp     r3, LF
        beq     endOfString
        add     r4, r4, 1
        add     r5, r5, 1
        mov     r0, STDIN
        mov     r1, r4
        mov     r2, #1
        bl      read
        b       whileLoop
endOfString:
        mov     r0, NUL
        strb    r0, [r4]
        
        mov     r0, r5
        ldr     r4, [sp, 4]
        ldr     r5, [sp, 8]
        ldr     fp, [sp, 12]
        ldr     lr, [sp, 16]
        add     sp, sp, 16
        bx      lr