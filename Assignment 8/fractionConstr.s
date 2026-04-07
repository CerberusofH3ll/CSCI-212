@ Constants for assembler
        .include "fractionObject.s"
        
@ The code
        .text
        .align  2
        .global fractionConstr
        .type   fractionConstr, %function
fractionConstr:
        sub     sp, sp, 8
        str     fp, [sp, 0]
        str     lr, [sp, 4]
        add     fp, sp, 4
        
        mov     r1, 1
        str     r1, [r0, num]
        
        mov     r1, 2
        str     r1, [r0, den]

        mov     r0, 0
        ldr     fp, [sp, 0]
        ldr     lr, [sp, 4]
        add     sp, sp, 8
        bx      lr