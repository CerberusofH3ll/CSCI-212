@ Constants for assembler
        .equ    x,-12
        .equ    locals,8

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
        sub     sp, sp, locals
        
@ construct the fraction
        add     r0, fp, x
        bl      fractionConstr

@ get user input
        add     r0, fp, x
        bl      fractionGet

@ add 1
        add     r0, fp, x
        mov     r1, 1 
        bl      fractionAddInt
        
@ display result
        add     r0, fp, x
        bl      fractionDisplay

        mov     r0, 0
        add     sp, sp, locals
        ldr     fp, [sp, 0]
        ldr     lr, [sp, 4]
        add     sp, sp, 8
        bx      lr