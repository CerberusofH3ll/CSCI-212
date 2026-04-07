@ Program code
        .text
        .align  2
        .global z
        .type   z, %function
z:
        str     fp, [sp, -4]!
        add     fp, sp, 0

        mov     r0, 'z'

        sub     sp, fp, 0
        ldr     fp, [sp], 4
        bx      lr