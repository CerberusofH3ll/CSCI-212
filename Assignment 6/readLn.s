@ Useful source code constants
        .equ    STDIN,0
        .equ    NUL,0
        .equ    LF,10

@ The code
        .text
        .align  2
        .global readLn
        .type   readLn, %function
readLn:
        sub     sp, sp, 24
                                
        str     r4, [sp, 4]
        str     r5, [sp, 8]
        str     r6, [sp,12]
        str     fp, [sp, 16]
        str     lr, [sp, 20]
        add     fp, sp, 20

        mov     r4, r0
        mov     r5, 0
        mov     r6, r1
        sub     r6, 1

        mov     r0, STDIN
        mov     r1, r4
        mov     r2, 1
        bl      read
whileLoop:
        ldrb    r3, [r4]
        cmp     r3, LF
        beq     endOfString
        cmp     r5, r6
        bge     ignore
        add     r4, r4, 1
        add     r5, r5, 1
ignore:
        mov     r0, STDIN
        mov     r1, r4
        mov     r2, 1
        bl      read
        b       whileLoop
endOfString:
        mov     r0, NUL
        strb    r0, [r4]
        
        mov     r0, r5
        ldr     r4, [sp, 4]
        ldr     r5, [sp, 8]
        ldr     r6, [sp,12]
        ldr     fp, [sp, 16]
        ldr     lr, [sp, 20]
        add     sp, sp, 24
        bx      lr