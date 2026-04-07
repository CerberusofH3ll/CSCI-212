@ Constant for assembler
        .equ    tempString,-40
        .equ    locals,16
        .equ    zero,0x30
        .equ    NUL,0

@ The program
        .text
        .align  2
        .global uIntToDec
        .type   uIntToDec, %function
uIntToDec:
        sub     sp, sp, 24
        str     r4, [sp, 0]
        str     r5, [sp, 4]
        str     r6, [sp, 8]
        str     r7, [sp, 12]
        str     fp, [sp, 16]
        str     lr, [sp, 20]
        add     fp, sp, 20
        sub     sp, sp, locals
        
        mov     r4, r0
        add     r5, fp, tempString
        mov     r7, 10
        
        mov     r0, NUL
        strb    r0, [r5]
        add     r5, r5, 1

        mov     r0, zero
        strb    r0, [r5]
        movs    r6, r1
        beq     copyLoop
convertLoop:
        cmp     r6, 0
        beq     copy
        udiv    r0, r6, r7
        mls     r2, r0, r7, r6
        mov     r6, r0
        orr     r2, r2, zero
        strb    r2, [r5]
        add     r5, r5, 1
        b       convertLoop
copy:
        sub     r5, r5, 1
copyLoop:
        ldrb    r0, [r5]
        strb    r0, [r4]
        cmp     r0, NUL
        beq     allDone
        add     r4, r4, 1
        sub     r5, r5, 1
        b       copyLoop
        
allDone:        
        strb    r0, [r4]
        add     sp, sp, locals
        ldr     r4, [sp, 0]
        ldr     r5, [sp, 4]
        ldr     r6, [sp, 8]
        ldr     r7, [sp, 12]
        ldr     fp, [sp, 16]
        ldr     lr, [sp, 20]
        add     sp, sp, 24
        bx      lr