	.include "asm/macros.inc"
	.include "include/gbucket.inc"

	.text

	arm_func_start BucketSet
BucketSet: ; 0x0230BDDC
	stmdb sp!, {r4, lr}
	mov r4, r2
	bl DoFind
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	mov r2, #0
	mov r1, r4
	str r2, [r0, #8]
	bl DoSet
	ldmia sp!, {r4, pc}
	arm_func_end BucketSet

	arm_func_start BucketAdd
BucketAdd: ; 0x0230BE08
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	bl DoFind
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	bne _0230BE58
	bl DoGet
	ldr r1, [r5]
	ldr r0, [r0]
	add r0, r1, r0
	bl bint
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230BE58:
	cmp r1, #1
	bne _0230BE88
	bl DoGet
	mov r3, r0
	ldmia r5, {r0, r1}
	ldmia r3, {r2, r3}
	bl _dadd
	bl bfloat
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230BE88:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl BucketConcat
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end BucketAdd

	arm_func_start BucketSub
BucketSub: ; 0x0230BE9C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r2
	bl DoFind
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	bne _0230BEE4
	bl DoGet
	ldr r1, [r0]
	ldr r0, [r5]
	sub r0, r1, r0
	bl bint
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, pc}
_0230BEE4:
	cmp r1, #1
	bne _0230BF18
	bl DoGet
	ldr ip, [r0]
	ldr r1, [r0, #4]
	mov r0, ip
	ldmia r5, {r2, r3}
	bl _dsub
	bl bfloat
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, pc}
_0230BF18:
	bl DoGet
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end BucketSub

	arm_func_start BucketMult
BucketMult: ; 0x0230BF20
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r2
	bl DoFind
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	bne _0230BF68
	bl DoGet
	ldr r1, [r5]
	ldr r0, [r0]
	mul r0, r1, r0
	bl bint
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, pc}
_0230BF68:
	cmp r1, #1
	bne _0230BF98
	bl DoGet
	mov r3, r0
	ldmia r5, {r0, r1}
	ldmia r3, {r2, r3}
	bl _dmul
	bl bfloat
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, pc}
_0230BF98:
	bl DoGet
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end BucketMult

	arm_func_start BucketDiv
BucketDiv: ; 0x0230BFA0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r2
	bl DoFind
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	bne _0230BFE8
	bl DoGet
	ldr r0, [r0]
	ldr r1, [r5]
	bl _s32_div_f
	bl bint
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, pc}
_0230BFE8:
	cmp r1, #1
	bne _0230C01C
	bl DoGet
	ldr ip, [r0]
	ldr r1, [r0, #4]
	mov r0, ip
	ldmia r5, {r2, r3}
	bl _ddiv
	bl bfloat
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, pc}
_0230C01C:
	bl DoGet
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end BucketDiv

	arm_func_start BucketConcat
BucketConcat: ; 0x0230C024
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r2
	bl DoFind
	movs r6, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl DoGet
	mov r5, r0
	bl strlen
	mov r4, r0
	mov r0, r7
	bl strlen
	add r0, r4, r0
	add r0, r0, #1
	bl gsimalloc__cfg
	mov r4, r0
	mov r1, r5
	bl strcpy
	mov r0, r4
	mov r1, r7
	bl strcat
	mov r0, r6
	mov r1, r4
	bl DoSet
	mov r0, r4
	bl gsifree__cfg
	mov r0, r6
	bl DoGet
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end BucketConcat

	arm_func_start BucketAvg
BucketAvg: ; 0x0230C098
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r2
	bl DoFind
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	bne _0230C0F0
	bl DoGet
	ldr r1, [r4, #8]
	add r1, r1, #1
	str r1, [r4, #8]
	ldr r2, [r7]
	ldr r0, [r0]
	mla r0, r1, r0, r2
	bl _s32_div_f
	bl bint
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230C0F0:
	cmp r1, #1
	bne _0230C164
	bl DoGet
	ldr r1, [r4, #8]
	mov r5, r0
	add r6, r1, #1
	mov r0, r6
	str r6, [r4, #8]
	bl _dflt
	ldmia r5, {r2, r3}
	bl _dmul
	mov r2, r0
	mov r3, r1
	ldmia r7, {r0, r1}
	bl _dadd
	mov r5, r0
	mov r0, r6
	mov r6, r1
	bl _dflt
	mov r2, r0
	mov r3, r1
	mov r0, r5
	mov r1, r6
	bl _ddiv
	bl bfloat
	mov r1, r0
	mov r0, r4
	bl DoSet
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230C164:
	bl DoGet
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end BucketAvg

	arm_func_start bint
bint: ; 0x0230C16C
	ldr r1, _0230C17C ; =ov00_023289D8
	str r0, [r1, #4]
	ldr r0, _0230C180 ; =ov00_023289DC
	bx lr
	.align 2, 0
_0230C17C: .word ov00_023289D8
_0230C180: .word ov00_023289DC
	arm_func_end bint

	arm_func_start bfloat
bfloat: ; 0x0230C184
	ldr r2, _0230C198 ; =ov00_023289D8
	str r0, [r2, #8]
	ldr r0, _0230C19C ; =ov00_023289E0
	str r1, [r2, #0xc]
	bx lr
	.align 2, 0
_0230C198: .word ov00_023289D8
_0230C19C: .word ov00_023289E0
	arm_func_end bfloat

	arm_func_start stripchars
stripchars: ; 0x0230C1A0
	ldrsb r3, [r0]
	mov r2, r0
	cmp r3, #0
	beq _0230C1C8
	mov r1, #0x2f
_0230C1B4:
	cmp r3, #0x5c
	streqb r1, [r0]
	ldrsb r3, [r0, #1]!
	cmp r3, #0
	bne _0230C1B4
_0230C1C8:
	mov r0, r2
	bx lr
	arm_func_end stripchars

	arm_func_start DoSet
DoSet: ; 0x0230C1D0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r0, [r5, #4]
	mov r4, r1
	cmp r0, #0
	ldreq r0, [r4]
	streq r0, [r5, #0xc]
	beq _0230C240
	cmp r0, #1
	bne _0230C20C
	ldr r1, [r4]
	ldr r0, [r4, #4]
	str r1, [r5, #0xc]
	str r0, [r5, #0x10]
	b _0230C240
_0230C20C:
	cmp r0, #2
	bne _0230C240
	ldr r0, [r5, #0xc]
	cmp r0, #0
	beq _0230C224
	bl gsifree__cfg
_0230C224:
	cmp r4, #0
	moveq r0, #0
	beq _0230C23C
	mov r0, r4
	bl goastrdup
	bl stripchars
_0230C23C:
	str r0, [r5, #0xc]
_0230C240:
	mov r0, r5
	bl DoGet
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DoSet

	arm_func_start DoGet
DoGet: ; 0x0230C24C
	cmp r0, #0
	moveq r0, #0
	bxeq lr
	ldr r1, [r0, #4]
	cmp r1, #2
	ldreq r0, [r0, #0xc]
	addne r0, r0, #0xc
	bx lr
	arm_func_end DoGet

