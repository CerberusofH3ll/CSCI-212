@ Program code
        .text
        .align  2
        .global maxNumber
        .type   maxNumber, %function
maxNumber:
        str     fp, [sp, -4]!
        add     fp, sp, 0

        mov     r0, 0xff

        sub     sp, fp, 0
        ldr     fp, [sp], 4
        bx      lr