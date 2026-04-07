@ Constants for assembler
        .include "fractionObject.s"  @ fraction object defs.
        
@ Constant program data
        .section .rodata
        .align  2
numPrompt:
        .asciz        "  Enter numerator: "
denPrompt:
        .asciz        "Enter denominator: "

@ The code
        .text
        .align  2
        .global fractionGet
        .type   fractionGet, %function
fractionGet:
        sub     sp, sp, 16
                                
        str     r4, [sp, 4]
        str     fp, [sp, 8]
        str     lr, [sp, 12]
        add     fp, sp, 12
        
        mov     r4, r0
        
        ldr     r0, numPromptAddr
        bl      writeStr
        bl      getDecInt
        str     r0, [r4, num]
                
        ldr     r0, denPromptAddr
        bl      writeStr
        bl      getDecInt
        str     r0, [r4, den]

        mov     r0, 0
        ldr     r4, [sp, 4]
        ldr     fp, [sp, 8]
        ldr     lr, [sp, 12]
        add     sp, sp, 16
        bx      lr

        .align  2
@ addresses of messages
numPromptAddr:
        .word   numPrompt
denPromptAddr:
        .word   denPrompt