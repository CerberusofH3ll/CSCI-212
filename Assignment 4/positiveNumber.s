@ Program code
        .text
        .align  2
        .global positiveNumber
        .type   positiveNumber, %function
positiveNumber:
        str     fp, [sp, -4]!
        add     fp, sp, 0

        mov     r0, 100

        sub     sp, fp, 0
        ldr     fp, [sp], 4
        bx      lr