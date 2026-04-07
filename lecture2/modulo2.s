
@ define the architecture
.cpu cortex-a53
.fpu neon-fp-armv8

@ define constants
.data

output: .asciz "The modulo is %d\n"
output2: .asciz "Enter a number: "
input: .asciz "%d"


@ define the actual function main
.align 2
.global main
.type main, %function


main:
    @ save LR register
    mov r4, lr


    @ r5 = 79
    mov r5, #79
    @ r6 = 4
    mov r6, #4

    @ r7 = r5/r6
    udiv r7, r5, r6

    @ r7 = r7*r6
    mul r7, r7, r6

    @ r7 = r5 - r7
    sub r7, r5, r7

    @ printf("The modulo = %d\n", r7)
    mov r1, r7
    ldr r0, =output

    bl printf

    @ restore LR register
    mov lr, r4
    bx lr  @ quits function
