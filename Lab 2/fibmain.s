.data

userinput: .asciz "Enter nth fibonacci number: "
input: .asciz "%d"
ouptupt: .aciz "The %dnth fibonacci is %d\n"

.text
.align 2
.global fibmain
.type fibmain, %function

fibmain:
	push {fp, lr}
	add fp, sp, #4
	
	ldr r0, =userinput
	bl printf 
	
	sub sp, sp, #4
	mov r1, sp
	ldr r0, =input
	bl scanf
	
	ldr r0, [sp]
	bl fib
	
	mov r2, r0
	pop {r1}
	ldr r0, =ouptupt
	
	bl printf
	
	sub sp, fp, #4
	pop {fp, pc}