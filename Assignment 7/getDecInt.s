@ Constants for assembler
        .equ    maxChars,12
        .equ    inputString,-20
        .equ    locals,8

@ Useful source code constants
        .equ    POS,0
        .equ    NEG,1

@ The program
        .text
        .align  2
        .global getDecInt
        .type   getDecInt, %function
getDecInt:
        sub     sp, sp, 16
                                
        str     r4, [sp, 4]
        str     fp, [sp, 8]
        str     lr, [sp, 12]
        add     fp, sp, 12
        sub     sp, sp, locals
        
        add     r0, fp, inputString
        mov     r1, maxChars
        bl      readLn
        
        add     r0, fp, inputString
        mov     r4, POS

        ldrb    r1, [r0]
        cmp     r1, '-'
        bne     checkPlus
        mov     r4, NEG
        add     r0, r0, 1
        b       convert
checkPlus:  
        cmp     r1, '+'
        bne     convert
        add     r0, r0, 1
convert:
        bl      uDecToInt
        
        cmp     r4, POS
        beq     allDone
        mvn     r0, r0
        add     r0, r0, 1
allDone:        
        add     sp, sp, locals
        ldr     r4, [sp, 4]
        ldr     fp, [sp, 8]
        ldr     lr, [sp, 12]
        add     sp, sp, 16
        bx      lr