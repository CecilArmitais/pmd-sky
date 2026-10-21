	.include "asm/macros.inc"
	.include "include/hashtable.inc"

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

