@ Constant for assembler
        .equ    maxChars,9
        .equ    inString1,-24
        .equ    inString2,-36
        .equ    outString,-52
        .equ    locals,40

@ Constant program data
        .section .rodata
        .align  2
prompt:
        .asciz        "Enter up to 32-bit hex number: "
display:
        .asciz        "Their sum is: "

@ The program
        .text
        .align  2
        .global main
        .type   main, %function
main:
        sub     sp, sp, 16
        str     r4, [sp, 0]
        str     r5, [sp, 4]
        str     fp, [sp, 8]
        str     lr, [sp, 12]
        add     fp, sp, 12
        sub     sp, sp, locals
        
        ldr     r0, promptAddr
        bl      writeStr
        
        add     r0, fp, inString1
        mov     r1, maxChars
        bl      readLn
        add     r0, fp, inString1
        bl      hexToInt
        mov     r4, r0

        ldr     r0, promptAddr
        bl      writeStr

        add     r0, fp, inString2
        mov     r1, maxChars
        bl      readLn
        add     r0, fp, inString2
        bl      hexToInt
        mov     r5, r0

        add     r1, r4, r5
        add     r0, fp, outString
        bl      intToHex
        
        ldr     r0, displayAddr
        bl      writeStr
        
        add     r0, fp, outString
        bl      writeStr
        
        bl      newLine
        
        mov     r0, 0
        add     sp, sp, locals
        ldr     r4, [sp, 0]
        ldr     r5, [sp, 4]
        ldr     fp, [sp, 8]
        ldr     lr, [sp, 12]
        add     sp, sp, 16
        bx      lr

promptAddr:
        .word    prompt
displayAddr:
        .word    display