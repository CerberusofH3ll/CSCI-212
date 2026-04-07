@ Constants for assembler
        .equ    maxChars,2
        .equ    inputChar,-12
        .equ    locals,8

@ The program
        .text
        .align  2
        .global getChar
        .type   getChar, %function
getChar:
        sub     sp, sp, 8
        str     fp, [sp, 0]
        str     lr, [sp, 4]
        add     fp, sp, 4
        sub     sp, sp, locals
        
        add     r0, fp, inputChar
        mov     r1, maxChars
        bl      readLn

        ldrb    r0, [fp, inputChar]
        
        add     sp, sp, locals
        ldr     fp, [sp, 0]
        ldr     lr, [sp, 4]
        add     sp, sp, 8
        bx      lr