.cpu cortex-a53
.fpu neon-fp-armv8

.data

outp: .asciz "sum = %d\n"


.text
.align 2
.global main
.type main, %function


main:
    push {fp, lr}
    add fp, sp, #4

    @ sp -> n
    sub sp, sp, #4
    mov r0, sp

    sub sp, sp, #4
    mov r1, sp

    bl get_inp

    @ mov n --> r4
    ldr r4, [sp]
    @ mov m --> r5
    ldr r5, [sp, #4]

    add r4, r4, r5
    @ printf("sum = %d\n", sum)
    mov r1, r4
    ldr r0, =outp

    bl printf


    sub sp, fp, #4
    pop {fp, pc}
