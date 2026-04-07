.data

.text
.align 2
.global fib
.type fib, %function

fib:
	push {fp, lr}
	add fp, sp, #4
	
	mov r9, #1
	mov r10, #1
	
	cmp r0, #1
	beq quit
	
	cmp r0, #2
	beq quit
	
	mov r8, #3
	
	forloop:
		cmp r8, r0
		bgt quit
		
		add r9, r9, r10
		sub r10, r9, r1
		
		add r8, r8, #1
		
		b forloop
		
	quit:
	mov r0, r9
	
	sub sp, fp, #4
	pop {fp, pc}