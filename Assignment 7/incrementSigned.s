@ Constant program data
        .section .rodata
        .align  2
prompt:
        .asciz        "Enter a signed integer between -2147483648 and +2147483646: "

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
        
        ldr     r0, promptAddr
        bl      writeStr
        
        bl      getDecInt
        
        add     r0, r0, 1
        bl      putDecInt
        bl      newLine
        
        mov     r0, 0
        ldr     fp, [sp, 0]
        ldr     lr, [sp, 4]
        add     sp, sp, 8
        bx      lr

promptAddr:
        .word    prompt