@ Constant program data
        .section .rodata
        .align   2
theString:
        .asciz        "Hello World.\n"

@ The program
        .text
        .align  2
        .global main
        .type   main, %function
main:
        sub     sp, sp, 8
        str     fp, [sp, 0]
        str     lr, [sp, 4]
        add     fp, sp, 4
        
        ldr     r0, theStringAddr
        bl      writeStr

        mov     r0, 0
        ldr     fp, [sp, 0]
        ldr     lr, [sp, 4]
        add     sp, sp, 8
        bx      lr

theStringAddr:
        .word    theString