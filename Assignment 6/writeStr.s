@ Useful source code constants
        .equ    STDOUT,1
        .equ    NUL,0

@ The code
        .text
        .align  2
        .global writeStr
        .type   writeStr, %function
writeStr:
        sub     sp, sp, 16
        str     r4, [sp, 0]
        str     r5, [sp, 4]
        str     fp, [sp, 8]
        str     lr, [sp, 12]
        add     fp, sp, 12

        mov     r4, r0
        mov     r5, 0
whileLoop:
        ldrb    r3, [r4]
        cmp     r3, NUL
        beq     allDone

        mov     r0, STDOUT
        mov     r1, r4
        mov     r2, 1
        bl      write

        add     r4, r4, 1
        add     r5, r5, 1
        b       whileLoop
allDone:
        mov     r0, r5
        ldr     r4, [sp, 0]
        ldr     r5, [sp, 4]
        ldr     fp, [sp, 8]
        ldr     lr, [sp, 12]
        add     sp, sp, 16
        bx      lr