	.include "asm/macros.inc"
	.include "include/MSL_Common_mbstring.inc"

	.text

	arm_func_start mbtowc
mbtowc: ; 0x020871BC
	cmp r1, #0
	moveq r0, #0
	bxeq lr
	cmp r2, #0
	mvneq r0, #0
	bxeq lr
	cmp r0, #0
	ldrneb r2, [r1]
	strneh r2, [r0]
	ldrsb r0, [r1]
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	bx lr
	arm_func_end mbtowc

	arm_func_start TryAssignByte
TryAssignByte: ; 0x020871F4
	cmp r0, #0
	moveq r0, #0
	strneb r1, [r0]
	movne r0, #1
	bx lr
	arm_func_end TryAssignByte

	arm_func_start TryAssignByteWrapper
TryAssignByteWrapper: ; 0x02087208
	stmdb sp!, {r3, lr}
	ldr r2, _02087220 ; =_020B301C
	ldr r2, [r2, #8]
	ldr r2, [r2, #4]
	blx r2
	ldmia sp!, {r3, pc}
	.align 2, 0
_02087220: .word _020B301C
	arm_func_end TryAssignByteWrapper

	arm_func_start wcstombs
wcstombs: ; 0x02087224
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	movs r4, r0
	mov sb, r1
	cmpne sb, #0
	mov r8, r2
	mov r7, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r6, sp, #0
_02087248:
	ldrh r1, [sb]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, r7]
	beq _02087294
	mov r0, r6
	add sb, sb, #2
	bl TryAssignByteWrapper
	mov r5, r0
	add r0, r7, r5
	cmp r0, r8
	bhi _02087294
	mov r1, r6
	mov r2, r5
	add r0, r4, r7
	bl strncpy
	add r7, r7, r5
	cmp r7, r8
	bls _02087248
_02087294:
	mov r0, r7
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end wcstombs
