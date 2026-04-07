@ Program code
        .text
        .align  2
        .global hashtag
        .type   hashtag, %function
hashtag:
        str     fp, [sp, -4]!
        add     fp, sp, 0

        mov     r0, #'#'

        sub     sp, fp, 0
        ldr     fp, [sp], 4
        bx      lr