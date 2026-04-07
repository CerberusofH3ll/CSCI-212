@ Constants for assembler
        .equ    decString,-20
        .equ    locals,8

@ Useful source code constants
        .equ    POS,0
        .equ    NEGBIT,0x80000000

@ The program
        .text
        .align  2
        .global putDecInt
        .type   putDecInt, %function
putDecInt:
        sub     sp, sp, 16
                                
        str     r4, [sp, 4]
        str     fp, [sp, 8]
        str     lr, [sp, 12]
        add     fp, sp, 12
        sub     sp, sp, locals
        
        add     r4, fp, decString
        mov     r1, '+'
        strb    r1, [r4]
        tst     r0, NEGBIT
        beq     positive
        mov     r1, '-'
        strb    r1, [r4]
        mvn     r0, r0
        add     r0, r0, 1
positive:
        mov     r1, r0
        add     r0, r4, 1
        bl      uIntToDec

        add     r0, fp, decString
        bl      writeStr

        add     sp, sp, locals
        ldr     r4, [sp, 4]
        ldr     fp, [sp, 8]
        ldr     lr, [sp, 12]
        add     sp, sp, 16
        bx      lr