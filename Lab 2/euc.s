.data
.text
.align	2
.global	swap
.arch armv6
.syntax unified
.arm
.fpu vfp
.type	swap, %function
	
swap:
	str	fp, [sp, #-4]!
	add	fp, sp, #0
	sub	sp, sp, #20
	str	r0, [fp, #-16]
	str	r1, [fp, #-20]
	ldr	r3, [fp, #-16]
	ldr	r3, [r3]
	str	r3, [fp, #-8]
	ldr	r3, [fp, #-20]
	ldr	r2, [r3]
	ldr	r3, [fp, #-16]
	str	r2, [r3]
	ldr	r3, [fp, #-20]
	ldr	r2, [fp, #-8]
	str	r2, [r3]
	nop
	add	sp, fp, #0
	ldr	fp, [sp], #4
	bx	lr
	
	.size	swap, .-swap
	.global	__aeabi_idivmod
	.align	2
	.global	gcd
	.syntax unified
	.arm
	.fpu vfp
	.type	gcd, %function
	
gcd:
	push	{fp, lr}
	add	fp, sp, #4
	sub	sp, sp, #16
	str	r0, [fp, #-16]
	str	r1, [fp, #-20]
	ldr	r2, [fp, #-16]
	ldr	r3, [fp, #-20]
	cmp	r2, r3
	bge	.L3
	sub	r2, fp, #20
	sub	r3, fp, #16
	mov	r1, r2
	mov	r0, r3
	bl	swap
	
.L3:
	ldr	r3, [fp, #-16]
	ldr	r2, [fp, #-20]
	mov	r1, r2
	mov	r0, r3
	bl	__aeabi_idivmod
	mov	r3, r1
	str	r3, [fp, #-8]
	ldr	r3, [fp, #-8]
	cmp	r3, #0
	bne	.L4
	ldr	r3, [fp, #-20]
	b	.L5
	
.L4:
	ldr	r3, [fp, #-20]
	ldr	r1, [fp, #-8]
	mov	r0, r3
	bl	gcd
	mov	r3, r0
	
.L5:
	mov	r0, r3
	sub	sp, fp, #4
	pop	{fp, pc}
	.size	gcd, .-gcd
	.section	.rodata
	.align	2
	
.LC0:
	.ascii	"Enter first positive integer: \000"
	.align	2
	
.LC1:
	.ascii	"%d\000"
	.align	2
	
.LC2:
	.ascii	"Enter second positive integer: \000"
	.align	2
	
.LC3:
	.ascii	"The GCD is %d\000"
	.text
	.align	2
	.global	main
	.syntax unified
	.arm
	.fpu vfp
	.type	main, %function
	
main:
	push	{fp, lr}
	add	fp, sp, #4
	sub	sp, sp, #8
	ldr	r0, .L8
	bl	printf
	sub	r3, fp, #8
	mov	r1, r3
	ldr	r0, .L8+4
	bl	__isoc99_scanf
	ldr	r0, .L8+8
	bl	printf
	sub	r3, fp, #12
	mov	r1, r3
	ldr	r0, .L8+4
	bl	__isoc99_scanf
	ldr	r3, [fp, #-8]
	ldr	r2, [fp, #-12]
	mov	r1, r2
	mov	r0, r3
	bl	gcd
	mov	r3, r0
	mov	r1, r3
	ldr	r0, .L8+12
	bl	printf
	mov	r3, #0
	mov	r0, r3
	sub	sp, fp, #4
	pop	{fp, pc}