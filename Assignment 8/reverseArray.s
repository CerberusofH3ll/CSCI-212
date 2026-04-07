@ Constants for assembler
        .equ    nElements,10
        .equ    intArray,-52
        .equ    locals,40

@ Constant program data
        .section .rodata
        .align  2
prompt:
        .asciz        "Enter an integer:\n"
display:
        .asciz        "In reverse order:\n"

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
                
        add     r4, fp, intArray
        mov     r5, 0
fillLoop:
        cmp     r5, nElements
        bge     allFull
        ldr     r0, promptAddr
        bl      writeStr
        bl      getDecInt
        lsl     r1, r5, 2
        str     r0, [r4, r1]
        add     r5, r5, 1
        b       fillLoop
allFull:
        ldr     r0, displayAddr
        bl      writeStr
        
        add     r4, fp, intArray
        mov     r5, 9
printLoop:
        lsl     r1, r5, 2
        ldr     r0, [r4, r1]
        bl      putDecInt
        bl      newLine
        subs    r5, r5, 1
        bge     printLoop
allDone:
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