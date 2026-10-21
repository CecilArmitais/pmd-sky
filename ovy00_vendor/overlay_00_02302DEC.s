	.include "asm/macros.inc"
	.include "include/overlay_00_02302DEC.inc"

	.text

	arm_func_start gpiCallErrorCallback
gpiCallErrorCallback: ; 0x02302DEC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r4, r0
	mov r6, r2
	cmp r6, #1
	ldr r5, [r4]
	moveq r0, #1
	streq r0, [r5, #0x5bc]
	mov r7, r1
	ldr r1, [r5, #0x1a8]
	ldr r0, [r5, #0x1ac]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	addeq sp, sp, #0x10
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, #0x10
	bl gsimalloc__cfg
	movs r3, r0
	beq _02302E4C
	str r7, [r3]
	str r6, [r3, #0xc]
	ldr r0, [r5, #0x5b8]
	stmib r3, {r0, r5}
_02302E4C:
	mov r2, #0
	str r2, [sp]
	mov r2, #1
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, r4
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end gpiCallErrorCallback

