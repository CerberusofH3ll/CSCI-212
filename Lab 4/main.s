.data
	.file	"main.c"
	.text
	.section	.rodata
	.align	2
	
.LC0:
	.ascii	"%d\000"
	.align	2
	
.LC1:
	.ascii	"\012\000"
	.align	2
	
.LC2:
	.ascii	"\012success....\000"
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
	sub	sp, sp, #48
	mov	r3, #0
	strb	r3, [fp, #-5]
	b	.L2
	
.L9:
	mov	r3, #0
	str	r3, [fp, #-12]
	mov	r3, #0
	str	r3, [fp, #-16]
	b	.L3
	
.L8:
	bl	rand
	mov	r1, r0
	ldr	r3, .L12
	smull	r2, r3, r3, r1
	add	r3, r3, r1
	asr	r2, r3, #5
	asr	r3, r1, #31
	sub	r2, r2, r3
	mov	r3, r2
	lsl	r3, r3, #1
	add	r3, r3, r2
	lsl	r2, r3, #4
	sub	r2, r2, r3
	sub	r2, r1, r2
	add	r2, r2, #1
	ldr	r3, [fp, #-16]
	lsl	r3, r3, #2
	sub	r1, fp, #4
	add	r3, r1, r3
	str	r2, [r3, #-48]
	ldr	r3, [fp, #-16]
	lsl	r3, r3, #2
	sub	r2, fp, #4
	add	r3, r2, r3
	ldr	r3, [r3, #-48]
	ldr	r2, [fp, #-12]
	add	r3, r2, r3
	str	r3, [fp, #-12]
	ldr	r3, [fp, #-12]
	cmp	r3, #45
	ble	.L4
	ldr	r3, [fp, #-12]
	rsb	r2, r3, #45
	ldr	r3, [fp, #-16]
	lsl	r3, r3, #2
	sub	r1, fp, #4
	add	r3, r1, r3
	ldr	r3, [r3, #-48]
	add	r3, r2, r3
	mov	r1, r3
	ldr	r0, .L12+4
	bl	printf
	b	.L5
	
.L4:
	ldr	r3, [fp, #-16]
	lsl	r3, r3, #2
	sub	r2, fp, #4
	add	r3, r2, r3
	ldr	r3, [r3, #-48]
	mov	r1, r3
	ldr	r0, .L12+4
	bl	printf
	ldr	r3, [fp, #-12]
	cmp	r3, #45
	bne	.L6
	ldr	r3, [fp, #-16]
	cmp	r3, #8
	bne	.L6
	mov	r3, #1
	strb	r3, [fp, #-5]
	b	.L7
	
.L6:
	ldr	r3, [fp, #-12]
	cmp	r3, #45
	beq	.L11
	
.L7:
	ldr	r3, [fp, #-16]
	add	r3, r3, #1
	str	r3, [fp, #-16]
	
.L3:
	ldr	r3, [fp, #-16]
	cmp	r3, #8
	bgt	.L5
	ldrb	r3, [fp, #-5]
	eor	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #0
	bne	.L8
	b	.L5
	
.L11:
	nop
	
.L5:
	ldr	r0, .L12+8
	bl	puts
	
.L2:
	ldrb	r3, [fp, #-5]
	eor	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #0
	bne	.L9
	ldr	r0, .L12+12
	bl	printf
	mov	r3, #0
	mov	r0, r3
	sub	sp, fp, #4
	pop	{fp, pc}