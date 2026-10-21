	.include "asm/macros.inc"
	.include "include/overlay_00_022F4B94.inc"

	.text

	arm_func_start TableNew
TableNew: ; 0x022F4B94
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr ip, [sp, #0x10]
	str r3, [sp]
	mov r3, r2
	mov r2, #4
	str ip, [sp, #4]
	bl TableNew2
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	arm_func_end TableNew

	arm_func_start TableNew2
TableNew2: ; 0x022F4BBC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov sl, r0
	mov sb, r1
	mov r0, #0x14
	mov r8, r2
	mov r7, r3
	ldr r6, [sp, #0x24]
	bl gsimalloc__cfg
	mov r4, r0
	mov r0, sb, lsl #2
	bl gsimalloc__cfg
	str r0, [r4]
	cmp sb, #0
	mov r5, #0
	ble _022F4C1C
_022F4BF8:
	mov r0, sl
	mov r1, r8
	mov r2, r6
	bl ArrayNew
	ldr r1, [r4]
	str r0, [r1, r5, lsl #2]
	add r5, r5, #1
	cmp r5, sb
	blt _022F4BF8
_022F4C1C:
	str sb, [r4, #4]
	ldr r0, [sp, #0x20]
	str r6, [r4, #8]
	str r0, [r4, #0x10]
	mov r0, r4
	str r7, [r4, #0xc]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end TableNew2

	arm_func_start TableFree
TableFree: ; 0x022F4C38
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r5, #4]
	mov r4, #0
	cmp r0, #0
	ble _022F4C70
_022F4C54:
	ldr r0, [r5]
	ldr r0, [r0, r4, lsl #2]
	bl ArrayFree
	ldr r0, [r5, #4]
	add r4, r4, #1
	cmp r4, r0
	blt _022F4C54
_022F4C70:
	ldr r0, [r5]
	bl gsifree__cfg
	mov r0, r5
	bl gsifree__cfg
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end TableFree

	arm_func_start TableCount_Gsi
TableCount_Gsi: ; 0x022F4C84
	stmdb sp!, {r4, r5, r6, lr}
	movs r6, r0
	mov r5, #0
	moveq r0, r5
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, [r6, #4]
	mov r4, r5
	cmp r0, #0
	ble _022F4CC8
_022F4CA8:
	ldr r0, [r6]
	ldr r0, [r0, r4, lsl #2]
	bl ArrayLength
	ldr r1, [r6, #4]
	add r4, r4, #1
	cmp r4, r1
	add r5, r5, r0
	blt _022F4CA8
_022F4CC8:
	mov r0, r5
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end TableCount_Gsi

	arm_func_start TableEnter
TableEnter: ; 0x022F4CD0
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	movs r6, r0
	mov r5, r1
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r1, [r6, #4]
	ldr r2, [r6, #0xc]
	mov r0, r5
	blx r2
	mov r3, #0
	str r3, [sp]
	ldr r1, [r6]
	mov r4, r0
	ldr r0, [r1, r4, lsl #2]
	ldr r2, [r6, #0x10]
	mov r1, r5
	bl ArraySearch
	mov r2, r0
	mvn r0, #0
	cmp r2, r0
	ldr r0, [r6]
	mov r1, r5
	bne _022F4D40
	ldr r0, [r0, r4, lsl #2]
	bl ArrayAppend
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
_022F4D40:
	ldr r0, [r0, r4, lsl #2]
	bl ArrayReplaceAt_Gsi
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end TableEnter

	arm_func_start TableRemove
TableRemove: ; 0x022F4D50
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	movs r6, r0
	mov r5, r1
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r1, [r6, #4]
	ldr r2, [r6, #0xc]
	mov r0, r5
	blx r2
	mov r3, #0
	str r3, [sp]
	ldr r1, [r6]
	mov r4, r0
	ldr r0, [r1, r4, lsl #2]
	ldr r2, [r6, #0x10]
	mov r1, r5
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, [r6]
	ldr r0, [r0, r4, lsl #2]
	bl ArrayDeleteAt
	mov r0, #1
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end TableRemove

	arm_func_start TableLookup
TableLookup: ; 0x022F4DCC
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	movs r6, r0
	mov r5, r1
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r1, [r6, #4]
	ldr r2, [r6, #0xc]
	mov r0, r5
	blx r2
	mov r3, #0
	str r3, [sp]
	ldr r1, [r6]
	mov r4, r0
	ldr r0, [r1, r4, lsl #2]
	ldr r2, [r6, #0x10]
	mov r1, r5
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, [r6]
	ldr r0, [r0, r4, lsl #2]
	bl ArrayNth
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end TableLookup

	arm_func_start TableMapSafe
TableMapSafe: ; 0x022F4E44
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	ldr r0, [r7, #4]
	mov r6, r1
	mov r5, r2
	mov r4, #0
	cmp r0, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, pc}
_022F4E64:
	ldr r0, [r7]
	mov r1, r6
	ldr r0, [r0, r4, lsl #2]
	mov r2, r5
	bl ArrayMap_Gsi
	ldr r0, [r7, #4]
	add r4, r4, #1
	cmp r4, r0
	blt _022F4E64
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end TableMapSafe

	arm_func_start TableMapSafe2
TableMapSafe2: ; 0x022F4E8C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	ldr r0, [r7, #4]
	mov r6, r1
	mov r5, r2
	cmp r0, #0
	mov r4, #0
	ble _022F4ED8
_022F4EAC:
	ldr r0, [r7]
	mov r1, r6
	ldr r0, [r0, r4, lsl #2]
	mov r2, r5
	bl ArrayMapBackwards_Gsi
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r7, #4]
	add r4, r4, #1
	cmp r4, r0
	blt _022F4EAC
_022F4ED8:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end TableMapSafe2

	arm_func_start MD5Print
MD5Print: ; 0x022F4EE0
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, #0
	ldr ip, _022F4F38 ; =ov00_02318454
	mov r5, r4
_022F4EF0:
	ldrb r2, [r0, r4]
	add lr, r1, r5
	mov r2, r2, lsr #4
	ldrsb r2, [ip, r2]
	strb r2, [r1, r5]
	ldrb r2, [r0, r4]
	add r4, r4, #1
	cmp r4, #0x10
	mov r3, r2, lsr #0x1f
	rsb r2, r3, r2, lsl #28
	add r2, r3, r2, ror #28
	ldrsb r2, [ip, r2]
	add r5, r5, #2
	strb r2, [lr, #1]
	blo _022F4EF0
	mov r0, #0
	strb r0, [r1, #0x20]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F4F38: .word ov00_02318454
	arm_func_end MD5Print

	arm_func_start MD5Digest
MD5Digest: ; 0x022F4F3C
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x68
	mov r6, r0
	add r0, sp, #0x10
	mov r5, r1
	mov r4, r2
	bl MD5Init
	add r0, sp, #0x10
	mov r1, r6
	mov r2, r5
	bl MD5Update
	add r0, sp, #0
	add r1, sp, #0x10
	bl MD5Final
	add r0, sp, #0
	mov r1, r4
	bl MD5Print
	add sp, sp, #0x68
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end MD5Digest

