@ Constants for assembler
        .include "fractionObject.s"
        
@ The code
        .text
        .align  2
        .global fractionDisplay
        .type   fractionDisplay, %function
fractionDisplay:
        sub     sp, sp, 16
                                
        str     r4, [sp, 4]
        str     fp, [sp, 8]
        str     lr, [sp, 12]
        add     fp, sp, 12
        
        mov     r4, r0
        
        ldr     r0, [r4, num]
        bl      putDecInt
        mov     r0, '/'
        bl      putChar
        ldr     r0, [r4, den]
        bl      putDecInt
        bl      newLine

        mov     r0, 0
        ldr     r4, [sp, 4]
        ldr     fp, [sp, 8]
        ldr     lr, [sp, 12]
        add     sp, sp, 16
        bx      lr