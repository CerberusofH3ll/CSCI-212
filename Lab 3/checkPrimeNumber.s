.data
	.file	"checkPrimeNumber.c"
	.text
	.global	__aeabi_idivmod
	.align	2
	.global	checkPrimeNumber
	.arch armv6
	.syntax unified
	.arm
	.fpu vfp
	.type	checkPrimeNumber, %function

checkPrimeNumber:
	push	{fp, lr}
	add	fp, sp, #4
	sub	sp, sp, #16
	str	r0, [fp, #-16]
	mov	r3, #1
	str	r3, [fp, #-12]
	mov	r3, #2
	str	r3, [fp, #-8]
	b	.L2
	
.L5:
	ldr	r3, [fp, #-16]
	ldr	r1, [fp, #-8]
	mov	r0, r3
	bl	__aeabi_idivmod
	mov	r3, r1
	cmp	r3, #0
	bne	.L3
	mov	r3, #0
	str	r3, [fp, #-12]
	b	.L4
	
.L3:
	ldr	r3, [fp, #-8]
	add	r3, r3, #1
	str	r3, [fp, #-8]
	
.L2:
	ldr	r3, [fp, #-16]
	lsr	r2, r3, #31
	add	r3, r2, r3
	asr	r3, r3, #1
	mov	r2, r3
	ldr	r3, [fp, #-8]
	cmp	r3, r2
	ble	.L5
	
.L4:
	ldr	r3, [fp, #-12]
	mov	r0, r3
	sub	sp, fp, #4
	pop	{fp, pc}