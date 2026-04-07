@ Useful source code constants
        .equ    STDIN,0
        .equ    STDOUT,1
        .equ    char1,-8
        .equ    char2,-7
        .equ    char3,-6
        .equ    char4,-5
        .equ    nChars,4
        .equ    local,8

@ Constant program data
        .section  .rodata
        .align  2
promptMsg:
        .asciz  "Enter four characters: "
        .equ    promptLngth,.-promptMsg
responseMsg:
        .asciz	"You entered: "
        .equ    responseLngth,.-responseMsg

@ Program code
        .text
        .align  2
        .global main
        .type   main, %function
main:
        sub     sp, sp, 8
        str     fp, [sp, 0]
        str     lr, [sp, 4]
        add     fp, sp, 4
        sub     sp, sp, local

        mov     r0, STDOUT
        ldr     r1, promptMsgAddr
        mov     r2, promptLngth
        bl      write

        mov     r0, STDIN
        add     r1, fp, char1
        mov     r2, 1
        bl      read

        mov     r0, STDIN
        add     r1, fp, char2
        mov     r2, 1
        bl      read

        mov     r0, STDIN
        add     r1, fp, char3
        mov     r2, 1
        bl      read

        mov     r0, STDIN
        add     r1, fp, char4
        mov     r2, 1
        bl      read

        mov     r0, STDOUT
        ldr     r1, responseMsgAddr
        mov     r2, responseLngth
        bl      write

        mov     r0, STDOUT
        add     r1, fp, char1
        mov     r2, nChars
        bl      write

        mov     r0, 0
        add     sp, sp, local
        ldr     fp, [sp, 0]
        ldr     lr, [sp, 4]
        add     sp, sp, 8
        bx      lr

@ Addresses of messages
        .align  2
promptMsgAddr:
        .word   promptMsg
responseMsgAddr:
        .word   responseMsg
