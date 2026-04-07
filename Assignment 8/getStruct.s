@ Constants for assembler
        .include "theTagStruct.s"
        
@ Constant program data
        .section .rodata
        .align  2
charPrompt:
        .asciz        "Enter a character: "
intPrompt:
        .asciz        "Enter an integer: "

@ The program
        .text
        .align  2
        .global getStruct
        .type   getStruct, %function
getStruct:
        sub     sp, sp, 16
                                
        str     r4, [sp, 4]
        str     fp, [sp, 8]
        str     lr, [sp, 12]
        add     fp, sp, 12
        
        mov     r4, r0
        
        ldr     r0, charPromptAddr
        bl      writeStr
        bl      getChar
        strb    r0, [r4, aChar]
        
        
        ldr     r0, intPromptAddr
        bl      writeStr
        bl      getDecInt
        str     r0, [r4, anInt]

        ldr     r0, charPromptAddr
        bl      writeStr
        bl      getChar
        strb    r0, [r4, anotherChar]

        mov     r0, 0
        ldr     r4, [sp, 4]
        ldr     fp, [sp, 8]
        ldr     lr, [sp, 12]
        add     sp, sp, 16
        bx      lr

        .align  2
@ addresses of messages
charPromptAddr:
        .word   charPrompt
intPromptAddr:
        .word   intPrompt