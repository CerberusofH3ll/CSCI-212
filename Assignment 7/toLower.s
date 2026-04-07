@ Useful source code constants
        .equ    lowerMask,0x20
        .equ    NUL,0

@ The code
        .text
        .align  2
        .global toLower
        .type   toLower, %function
toLower:
        sub     sp, sp, 16
        str     r4, [sp, 0]
        str     r5, [sp, 4]
        str     fp, [sp, 8]
        str     lr, [sp, 12]
        add     fp, sp, 12

        mov     r4, r0
        mov     r5, #0
whileLoop:
        ldrb    r3, [r4]
        cmp     r3, NUL
        beq     allDone

        orr     r3, r3, lowerMask
        strb    r3, [r4]

        add     r4, r4, 1
        add     r5, r5, 1
        b       whileLoop
allDone:
        mov     r0, r5
        ldr     r4, [sp, 0]
        ldr     r5, [sp, 4]
        ldr     fp, [sp, 8]
        ldr     lr, [sp, 12]
        add     sp, sp, 16
        bx      lr