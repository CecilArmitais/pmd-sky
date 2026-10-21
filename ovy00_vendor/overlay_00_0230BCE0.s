	.include "asm/macros.inc"
	.include "include/overlay_00_0230BCE0.inc"

	.text

	arm_func_start PasswordEncryptString
PasswordEncryptString: ; 0x0230BCE0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x20
	mov sl, r0
	mov sb, r1
	bl strlen
	mov r7, r0
	ldr r0, _0230BD64 ; =0x79707367
	bl Util_RandSeed
	cmp r7, #0
	mov r6, #0
	bls _0230BD40
	add r8, sp, #0
	mov r5, r6
	mov r4, #0xff
_0230BD18:
	mov r0, r5
	mov r1, r4
	bl Util_RandInt
	ldrsb r1, [sl, r6]
	mov r0, r0, lsl #0x18
	add r6, r6, #1
	eor r0, r1, r0, asr #24
	cmp r6, r7
	strb r0, [r8], #1
	blo _0230BD18
_0230BD40:
	add r0, sp, #0
	mov r4, #0
	mov r1, sb
	mov r2, r7
	mov r3, #1
	strb r4, [r0, r6]
	bl B64Encode
	add sp, sp, #0x20
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_0230BD64: .word 0x79707367
	arm_func_end PasswordEncryptString

	arm_func_start BucketNew
BucketNew: ; 0x0230BD68
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x14
	movs r7, r0
	ldreq r0, _0230BDD8 ; =ov00_023289D8
	mov r6, r1
	ldreq r7, [r0]
	mov r0, r6
	mov r5, r2
	mov r4, r3
	bl goastrdup
	mov r3, #0
	mov r2, #1
	str r0, [sp]
	add r0, sp, #0
	mov r1, r4
	str r5, [sp, #4]
	str r3, [sp, #0xc]
	str r2, [sp, #8]
	bl DoSet
	ldr r0, [r7]
	add r1, sp, #0
	bl TableEnter
	mov r0, r7
	mov r1, r6
	bl DoFind
	bl DoGet
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0230BDD8: .word ov00_023289D8
	arm_func_end BucketNew

