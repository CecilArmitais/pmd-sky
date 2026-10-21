	.include "asm/macros.inc"
	.include "include/gpiUnique.inc"

	.text

	arm_func_start GpiProcessRegisterUniqueNick
GpiProcessRegisterUniqueNick: ; 0x0230B728
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x10
	mov r4, r2
	mov r5, r1
	mov r1, r4
	mov r2, #1
	mov r6, r0
	bl gpiCheckForError
	cmp r0, #0
	addne sp, sp, #0x10
	movne r0, #4
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r1, _0230B820 ; =ov00_0231BD20
	mov r0, r4
	mov r2, #4
	bl strncmp
	cmp r0, #0
	beq _0230B79C
	ldr r2, _0230B824 ; =ov00_0231BD28
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x10
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_0230B79C:
	ldr r1, [r5, #0xc]
	ldr r0, [r5, #0x10]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	beq _0230B808
	mov r0, #4
	bl gsimalloc__cfg
	movs r3, r0
	bne _0230B7DC
	ldr r1, _0230B828 ; =ov00_0231BD58
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_0230B7DC:
	mov r2, #0
	str r2, [r3]
	str r5, [sp]
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, r6
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r4, r5, r6, pc}
_0230B808:
	mov r0, r6
	mov r1, r5
	bl gpiRemoveOperation
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0230B820: .word ov00_0231BD20
_0230B824: .word ov00_0231BD28
_0230B828: .word ov00_0231BD58
	arm_func_end GpiProcessRegisterUniqueNick

	arm_func_start GpiProcessRegisterCdKey
GpiProcessRegisterCdKey: ; 0x0230B82C
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x10
	mov r4, r2
	mov r5, r1
	mov r1, r4
	mov r2, #1
	mov r6, r0
	bl gpiCheckForError
	cmp r0, #0
	addne sp, sp, #0x10
	movne r0, #4
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r1, _0230B924 ; =ov00_0231BD68
	mov r0, r4
	mov r2, #4
	bl strncmp
	cmp r0, #0
	beq _0230B8A0
	ldr r2, _0230B928 ; =ov00_0231BD28
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x10
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_0230B8A0:
	ldr r1, [r5, #0xc]
	ldr r0, [r5, #0x10]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	beq _0230B90C
	mov r0, #4
	bl gsimalloc__cfg
	movs r3, r0
	bne _0230B8E0
	ldr r1, _0230B92C ; =ov00_0231BD58
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_0230B8E0:
	mov r2, #0
	str r2, [r3]
	str r5, [sp]
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, r6
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r4, r5, r6, pc}
_0230B90C:
	mov r0, r6
	mov r1, r5
	bl gpiRemoveOperation
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0230B924: .word ov00_0231BD68
_0230B928: .word ov00_0231BD28
_0230B92C: .word ov00_0231BD58
	arm_func_end GpiProcessRegisterCdKey

