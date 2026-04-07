@ Useful source code constants
        .equ    STDOUT,1

@ Constant program data
        .section .rodata
        .align   2
theChar:
        .ascii        "\n"

@ The code
        .text
        .align  2
        .global newLine
        .type   newLine, %function
newLine:
        sub     sp, sp, 8
        str     fp, [sp, 0]
        str     lr, [sp, 4]
        add     fp, sp, 4

        mov     r0, STDOUT
        ldr     r1, theCharAddr
        mov     r2, 1
        bl      write

        mov     r0, 0
        ldr     fp, [sp, 0]
        ldr     lr, [sp, 4]
        add     sp, sp, 8
        bx      lr

theCharAddr:
        .word   theChar