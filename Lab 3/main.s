.data
	.file	"main.c"
	.text
	.section	.rodata
	.align	2
	
.LC0:
	.ascii	"Enter two positive integers: \000"
	.align	2
	
.LC1:
	.ascii	"%d %d\000"
	.align	2
	
.LC2:
	.ascii	"Prime numbers between %d and %d are: \000"
	.align	2
	
.LC3:
	.ascii	"%d \000"
	.text
	.align	2
	.global	main
	.arch armv6
	.syntax unified
	.arm
	.fpu vfp
	.type	main, %function
	
main:
	push	{fp, lr}
	add	fp, sp, #4
	sub	sp, sp, #16
	ldr	r0, .L6
	bl	printf
	sub	r2, fp, #20
	sub	r3, fp, #16
	mov	r1, r3
	ldr	r0, .L6+4
	bl	__isoc99_scanf
	ldr	r3, [fp, #-16]
	ldr	r2, [fp, #-20]
	mov	r1, r3
	ldr	r0, .L6+8
	bl	printf
	ldr	r3, [fp, #-16]
	add	r3, r3, #1
	str	r3, [fp, #-8]
	b	.L2
	
.L4:
	ldr	r0, [fp, #-8]
	bl	checkPrimeNumber
	str	r0, [fp, #-12]
	ldr	r3, [fp, #-12]
	cmp	r3, #1
	bne	.L3
	ldr	r1, [fp, #-8]
	ldr	r0, .L6+12
	bl	printf
	
.L3:
	ldr	r3, [fp, #-8]
	add	r3, r3, #1
	str	r3, [fp, #-8]
	
.L2:
	ldr	r3, [fp, #-20]
	ldr	r2, [fp, #-8]
	cmp	r2, r3
	blt	.L4
	mov	r3, #0
	mov	r0, r3
	sub	sp, fp, #4
	pop	{fp, pc}