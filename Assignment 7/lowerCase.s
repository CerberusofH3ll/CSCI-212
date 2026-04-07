@ Constant for assembler
        .equ    nBytes,50
@ Constant program data
        .section .rodata
        .align  2
prompt:
        .asciz        "Enter some alphabetic characters: "

@ The program
        .text
        .align  2
        .global main
        .type   main, %function
main:
        sub     sp, sp, 16
                                
        str     r4, [sp, 4]
        str     fp, [sp, 8]
        str     lr, [sp, 12]
        add     fp, sp, 12
        
        mov     r0, nBytes
        bl      malloc
        mov     r4, r0

        ldr     r0, promptAddr
        bl      writeStr
        
        mov     r0, r4
        mov     r1, nBytes
        bl      readLn
       
		mov	r0, r4
		bl	toLower
 
        mov     r0, r4
        bl      writeStr
        
        mov     r0, r4
        bl      free
        
        mov     r0, 0
        ldr     r4, [sp, 4]
        ldr     fp, [sp, 8]
        ldr     lr, [sp, 12]
        add     sp, sp, 16
        bx      lr

promptAddr:
        .word    prompt