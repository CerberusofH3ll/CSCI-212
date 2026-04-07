@ Program code
        .text
        .align  2
        .global A
        .type   A, %function
A:
        str     fp, [sp, -4]!
        add     fp, sp, 0

        mov     r0, 'A'

        sub     sp, fp, 0
        ldr     fp, [sp], 4
        bx      lr