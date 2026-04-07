.cpu cortex-a53
.fpu neon-fp-armv8

.data

outp: .asciz "sum = %d\n"
outp2: .asciz "[assembler] Enter two numbers: "
inp: .asciz  "%d %d"


.text
.align 2
.global main
.type main, %function
.global get_inp
.type get_inp, %function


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



get_inp:
    push {fp, lr}
    add fp, sp, #4

    @ r0 --> &n, r1 --> &m

    @ temporarily store r0 and r1 into r4 and r5
    mov r4, r0
    mov r5, r1

    @ call printf("[assembler] Enter two numbers: ")
    ldr r0, =outp2
    bl printf

    @ scanf("%d %d", &n, &m)
    ldr r0, =inp
    mov r1, r4
    mov r2, r5

    bl scanf


    sub sp, fp, #4
    pop {fp, pc}

