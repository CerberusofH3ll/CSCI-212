@ Constants for assembler
        .equ    maxChars,11
        .equ    inputString,-16
        .equ    outputString,-28
        .equ    locals,32

@ Constant program data
        .section .rodata
        .align  2
prompt:
        .asciz        "Enter an unsigned number up to 4294967294: "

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
        
        ldr     r0, promptAddr
        bl      writeStr
        
        add     r0, fp, inputString
        mov     r1, maxChars
        bl      readLn
        
        add     r0, fp, inputString
        bl      uDecToInt
        
        add     r1, r0, 1
        add     r0, fp, outputString
        bl      uIntToDec
        
        add     r0, fp, outputString
        bl      writeStr
        bl      newLine
        
        mov     r0, 0
        add     sp, sp, locals
        ldr     fp, [sp, 0]
        ldr     lr, [sp, 4]
        add     sp, sp, 8
        bx      lr

promptAddr:
        .word    prompt