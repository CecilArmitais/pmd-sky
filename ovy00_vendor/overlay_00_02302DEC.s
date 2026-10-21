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

	arm_func_start gpiAddCallback
gpiAddCallback: ; 0x02302E74
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r0, #0x18
	mov r5, r3
	ldr r4, [r6]
	bl gsimalloc__cfg
	cmp r0, #0
	bne _02302EB4
	ldr r1, _02302F14 ; =ov00_0231B02C
	mov r0, r6
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, lr}
	add sp, sp, #0x10
	bx lr
_02302EB4:
	ldr r1, [sp, #0x14]
	ldr r2, [sp, #0x18]
	str r1, [r0]
	ldr r1, [sp, #0x20]
	stmib r0, {r2, r5}
	cmp r1, #0
	ldrne r1, [r1, #0x18]
	ldr r2, [sp, #0x24]
	moveq r1, #0
	str r1, [r0, #0x10]
	mov r1, #0
	str r2, [r0, #0xc]
	str r1, [r0, #0x14]
	ldr r1, [r4, #0x5d8]
	cmp r1, #0
	streq r0, [r4, #0x5d8]
	ldr r1, [r4, #0x5dc]
	cmp r1, #0
	strne r0, [r1, #0x14]
	str r0, [r4, #0x5dc]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, lr}
	add sp, sp, #0x10
	bx lr
	.align 2, 0
_02302F14: .word ov00_0231B02C
	arm_func_end gpiAddCallback

	arm_func_start GpiCallCallback
GpiCallCallback: ; 0x02302F18
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r4, r1
	ldr r1, [r4, #8]
	ldr r2, [r4, #4]
	ldr r3, [r4]
	mov r5, r0
	blx r3
	ldr r0, [r4, #0xc]
	cmp r0, #2
	bne _02302F5C
	ldr r0, [r4, #8]
	ldr r0, [r0, #8]
	bl gsifree__cfg
	ldr r0, [r4, #8]
	mov r1, #0
	str r1, [r0, #8]
	b _02303194
_02302F5C:
	cmp r0, #0xb
	bne _02302F80
	ldr r0, [r4, #8]
	ldr r0, [r0, #8]
	bl gsifree__cfg
	ldr r0, [r4, #8]
	mov r1, #0
	str r1, [r0, #8]
	b _02303194
_02302F80:
	cmp r0, #3
	bne _02303000
	ldr r7, [r4, #8]
	mov r6, #0
	ldr r0, [r7, #0x38]
	cmp r0, #0
	ble _02302FDC
	mov r5, r6
	mov r8, r6
_02302FA4:
	ldr r0, [r7, #0x3c]
	ldr r0, [r0, r6, lsl #2]
	bl gsifree__cfg
	ldr r0, [r7, #0x3c]
	str r5, [r0, r6, lsl #2]
	ldr r0, [r7, #0x40]
	ldr r0, [r0, r6, lsl #2]
	bl gsifree__cfg
	ldr r0, [r7, #0x40]
	str r8, [r0, r6, lsl #2]
	ldr r0, [r7, #0x38]
	add r6, r6, #1
	cmp r6, r0
	blt _02302FA4
_02302FDC:
	ldr r0, [r7, #0x3c]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r7, #0x3c]
	ldr r0, [r7, #0x40]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r7, #0x40]
	b _02303194
_02303000:
	cmp r0, #4
	bne _02303020
	ldr r5, [r4, #8]
	ldr r0, [r5, #0xc]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r5, #0xc]
	b _02303194
_02303020:
	cmp r0, #7
	bne _02303048
	ldr r5, [r4, #8]
	ldr r0, [r5, #0x10]
	cmp r0, #0
	beq _02303194
	bl gsifree__cfg
	mov r0, #0
	str r0, [r5, #0x10]
	b _02303194
_02303048:
	cmp r0, #8
	bne _02303070
	ldr r5, [r4, #8]
	ldr r0, [r5, #8]
	cmp r0, #0
	beq _02303194
	bl gsifree__cfg
	mov r0, #0
	str r0, [r5, #8]
	b _02303194
_02303070:
	cmp r0, #9
	bne _023030C8
	ldr r6, [r4, #8]
	mov r5, #0
	ldr r0, [r6, #4]
	cmp r0, #0
	ble _023030B4
	mov r7, r5
_02303090:
	ldr r0, [r6, #8]
	ldr r0, [r0, r5, lsl #2]
	bl gsifree__cfg
	ldr r0, [r6, #8]
	str r7, [r0, r5, lsl #2]
	ldr r0, [r6, #4]
	add r5, r5, #1
	cmp r5, r0
	blt _02303090
_023030B4:
	ldr r0, [r6, #8]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r6, #8]
	b _02303194
_023030C8:
	cmp r0, #0xc
	bne _023030E8
	ldr r1, [r4, #8]
	mov r0, r5
	ldr r1, [r1]
	mov r2, #0
	bl GpiDeleteBuddy
	b _02303194
_023030E8:
	cmp r0, #0xd
	bne _02303110
	ldr r5, [r4, #8]
	ldr r0, [r5, #8]
	cmp r0, #0
	beq _02303194
	bl gsifree__cfg
	mov r0, #0
	str r0, [r5, #8]
	b _02303194
_02303110:
	cmp r0, #0xe
	bne _02303194
	ldr r6, [r4, #8]
	ldr r0, [r6, #0xc]
	cmp r0, #0
	beq _02303194
	cmp r0, #0
	mov r7, #0
	ble _02303174
	mov r5, r7
	mov r8, r7
_0230313C:
	ldr r0, [r6, #4]
	ldr r0, [r0, r7, lsl #2]
	bl gsifree__cfg
	ldr r0, [r6, #4]
	str r5, [r0, r7, lsl #2]
	ldr r0, [r6, #8]
	ldr r0, [r0, r7, lsl #2]
	bl gsifree__cfg
	ldr r0, [r6, #8]
	str r8, [r0, r7, lsl #2]
	ldr r0, [r6, #0xc]
	add r7, r7, #1
	cmp r7, r0
	blt _0230313C
_02303174:
	ldr r0, [r6, #4]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r6, #4]
	ldr r0, [r6, #8]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r6, #8]
_02303194:
	ldr r0, [r4, #8]
	bl gsifree__cfg
	mov r1, #0
	mov r0, r4
	str r1, [r4, #8]
	bl gsifree__cfg
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end GpiCallCallback

	arm_func_start GpiProcessCallbacks
GpiProcessCallbacks: ; 0x023031B0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov sl, r0
	movs sb, r1
	ldr r4, [sl]
	beq _0230324C
	ldr r5, [r4, #0x5d8]
	ldr r6, [r4, #0x5dc]
	mov r7, #0
	str r7, [r4, #0x5d8]
	mov r1, r5
	str r7, [r4, #0x5dc]
	cmp r5, #0
	beq _0230322C
_023031E4:
	ldr r0, [r1, #0x10]
	ldr r8, [r1, #0x14]
	cmp r0, sb
	ldrne r0, [r1, #0xc]
	cmpne r0, #1
	bne _0230321C
	mov r0, sl
	cmp r7, #0
	strne r8, [r7, #0x14]
	moveq r5, r8
	cmp r6, r1
	moveq r6, r7
	bl GpiCallCallback
	b _02303220
_0230321C:
	mov r7, r1
_02303220:
	mov r1, r8
	cmp r8, #0
	bne _023031E4
_0230322C:
	ldr r0, [r4, #0x5d8]
	cmp r0, #0
	ldrne r0, [r4, #0x5dc]
	strne r5, [r0, #0x14]
	streq r5, [r4, #0x5d8]
	str r6, [r4, #0x5dc]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0230324C:
	ldr r1, [r4, #0x5d8]
	cmp r1, #0
	beq _02303290
	mov r5, #0
_0230325C:
	str r5, [r4, #0x5d8]
	str r5, [r4, #0x5dc]
	cmp r1, #0
	beq _02303284
_0230326C:
	ldr r6, [r1, #0x14]
	mov r0, sl
	bl GpiCallCallback
	mov r1, r6
	cmp r6, #0
	bne _0230326C
_02303284:
	ldr r1, [r4, #0x5d8]
	cmp r1, #0
	bne _0230325C
_02303290:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end GpiProcessCallbacks

