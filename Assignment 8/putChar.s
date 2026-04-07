@ Constants for assembler
        .equ    STDOUT,1
        .equ    theChar,-5
        .equ    locals,8

@ The code
        .text
        .align  2
        .global putChar
        .type   putChar, %function
putChar:
        sub     sp, sp, 8
        str     fp, [sp, 0]
        str     lr, [sp, 4]
        add     fp, sp, 4
        sub     sp, sp, locals

        strb    r0, [fp, theChar]
        mov     r0, STDOUT
        add     r1, fp, theChar
        mov     r2, 1
        bl      write

        mov     r0, 0
        add     sp, sp, locals
        ldr     fp, [sp, 0]
        ldr     lr, [sp, 4]
        add     sp, sp, 8
        bx      lr