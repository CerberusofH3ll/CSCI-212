@ Constant for assembler
        .equ    maxChars,9
        .equ    theString,-16
        .equ    locals,16

@ Constant program data
        .section .rodata
        .align  2
prompt:
        .asciz        "Enter up to 32-bit hex number: "
display:
        .asciz        "The integer is: %i\n"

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
        
        add     r0, fp, theString
        mov     r1, maxChars
        bl      readLn
        
        add     r0, fp, theString
        bl      hexToInt

        mov     r1, r0
        ldr     r0, displayAddr
        bl      printf
        
        mov     r0, 0
        add     sp, sp, locals
        ldr     fp, [sp, 0]
        ldr     lr, [sp, 4]
        add     sp, sp, 8
        bx      lr

promptAddr:
        .word    prompt
displayAddr:
        .word    display