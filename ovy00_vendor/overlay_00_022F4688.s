	.include "asm/macros.inc"
	.include "include/overlay_00_022F4688.inc"

	.text

	arm_func_start FreeElement
FreeElement: ; 0x022F4688
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r2, [r4, #0x10]
	cmp r2, #0
	ldmeqia sp!, {r4, pc}
	bl ArrayNth_Gsi
	ldr r1, [r4, #0x10]
	blx r1
	ldmia sp!, {r4, pc}
	arm_func_end FreeElement

	arm_func_start ArrayGrow_Gsi
ArrayGrow_Gsi: ; 0x022F46AC
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r1, [r4, #4]
	ldr r0, [r4, #0xc]
	add r2, r1, r0
	str r2, [r4, #4]
	ldr r0, [r4, #8]
	mul r1, r2, r0
	ldr r0, [r4, #0x14]
	bl gsirealloc
	str r0, [r4, #0x14]
	ldmia sp!, {r4, pc}
	arm_func_end ArrayGrow_Gsi

	arm_func_start SetElement
SetElement: ; 0x022F46DC
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	mov r1, r2
	bl ArrayNth_Gsi
	ldr r2, [r5, #8]
	mov r1, r4
	bl memcpy
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SetElement

	arm_func_start ArrayNew_Gsi
ArrayNew_Gsi: ; 0x022F4700
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r0, #0x18
	mov r5, r2
	bl gsimalloc
	mov r4, r0
	cmp r6, #0
	moveq r6, #8
	mov r0, #0
	stmia r4, {r0, r6, r7}
	str r6, [r4, #0xc]
	str r5, [r4, #0x10]
	ldr r1, [r4, #4]
	cmp r1, #0
	beq _022F474C
	ldr r0, [r4, #8]
	mul r0, r1, r0
	bl gsimalloc
_022F474C:
	str r0, [r4, #0x14]
	mov r0, r4
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end ArrayNew_Gsi

	arm_func_start ArrayFree_Gsi
ArrayFree_Gsi: ; 0x022F4758
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r0, [r5]
	mov r4, #0
	cmp r0, #0
	ble _022F478C
_022F4770:
	mov r0, r5
	mov r1, r4
	bl FreeElement
	ldr r0, [r5]
	add r4, r4, #1
	cmp r4, r0
	blt _022F4770
_022F478C:
	ldr r0, [r5, #0x14]
	bl gsifree
	mov r0, r5
	bl gsifree
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end ArrayFree_Gsi

	arm_func_start ArrayLength
ArrayLength: ; 0x022F47A0
	ldr r0, [r0]
	bx lr
	arm_func_end ArrayLength

	arm_func_start ArrayNth_Gsi
ArrayNth_Gsi: ; 0x022F47A8
	cmp r1, #0
	blt _022F47BC
	ldr r2, [r0]
	cmp r1, r2
	blt _022F47C4
_022F47BC:
	mov r0, #0
	bx lr
_022F47C4:
	ldr r3, [r0, #0x14]
	ldr r2, [r0, #8]
	mla r0, r2, r1, r3
	bx lr
	arm_func_end ArrayNth_Gsi

	arm_func_start ArrayAppend_Gsi
ArrayAppend_Gsi: ; 0x022F47D4
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r2, [r0]
	bl ArrayInsertAt_Gsi
	ldmia sp!, {r3, pc}
	arm_func_end ArrayAppend_Gsi

	arm_func_start ArrayInsertAt_Gsi
ArrayInsertAt_Gsi: ; 0x022F47EC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r6, r0
	ldr r7, [r6]
	ldr r3, [r6, #4]
	mov r5, r1
	mov r4, r2
	cmp r7, r3
	bne _022F4810
	bl ArrayGrow_Gsi
_022F4810:
	ldr r0, [r6]
	add r0, r0, #1
	sub r8, r0, #1
	str r0, [r6]
	cmp r4, r8
	bge _022F485C
	mov r0, r6
	add r1, r4, #1
	bl ArrayNth_Gsi
	mov r7, r0
	mov r0, r6
	mov r1, r4
	bl ArrayNth_Gsi
	mov r1, r0
	ldr r3, [r6, #8]
	sub r0, r8, r4
	mul r2, r3, r0
	mov r0, r7
	bl memmove
_022F485C:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl SetElement
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end ArrayInsertAt_Gsi

	arm_func_start ArrayInsertSorted_Gsi
ArrayInsertSorted_Gsi: ; 0x022F4870
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0xc
	add r3, sp, #8
	stmia sp, {r2, r3}
	mov r5, r0
	mov r4, r1
	ldr r1, [r5, #0x14]
	ldr r2, [r5]
	ldr r3, [r5, #8]
	mov r0, r4
	bl mybsearch
	ldr r2, [r5, #0x14]
	ldr r1, [r5, #8]
	sub r0, r0, r2
	bl _s32_div_f
	mov r2, r0
	mov r0, r5
	mov r1, r4
	bl ArrayInsertAt_Gsi
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, pc}
	arm_func_end ArrayInsertSorted_Gsi

	arm_func_start ArrayRemoveAt_Gsi
ArrayRemoveAt_Gsi: ; 0x022F48C4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	ldr r2, [r4]
	mov r7, r1
	sub r6, r2, #1
	cmp r7, r6
	bge _022F490C
	bl ArrayNth_Gsi
	mov r5, r0
	mov r0, r4
	add r1, r7, #1
	bl ArrayNth_Gsi
	mov r1, r0
	ldr r3, [r4, #8]
	sub r0, r6, r7
	mul r2, r3, r0
	mov r0, r5
	bl memmove
_022F490C:
	ldr r0, [r4]
	sub r0, r0, #1
	str r0, [r4]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end ArrayRemoveAt_Gsi

	arm_func_start ArrayDeleteAt_Gsi
ArrayDeleteAt_Gsi: ; 0x022F491C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl FreeElement
	mov r0, r5
	mov r1, r4
	bl ArrayRemoveAt_Gsi
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end ArrayDeleteAt_Gsi

	arm_func_start ArrayReplaceAt_Gsi
ArrayReplaceAt_Gsi: ; 0x022F493C
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r2
	mov r5, r1
	mov r6, r0
	mov r1, r4
	bl FreeElement
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl SetElement
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end ArrayReplaceAt_Gsi

	arm_func_start ArraySearch
ArraySearch: ; 0x022F4968
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0xc
	mov ip, #1
	movs r7, r0
	str ip, [sp, #8]
	ldrne r8, [r7]
	mov r6, r1
	cmpne r8, #0
	mov r5, r2
	mov r4, r3
	addeq sp, sp, #0xc
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r1, [sp, #0x28]
	cmp r1, #0
	mov r1, r4
	beq _022F49D4
	bl ArrayNth_Gsi
	add r1, sp, #8
	str r5, [sp]
	str r1, [sp, #4]
	mov r1, r0
	ldr r3, [r7, #8]
	mov r0, r6
	sub r2, r8, r4
	bl mybsearch
	b _022F49F0
_022F49D4:
	bl ArrayNth_Gsi
	str r5, [sp]
	mov r1, r0
	ldr r3, [r7, #8]
	mov r0, r6
	sub r2, r8, r4
	bl mylsearch
_022F49F0:
	cmp r0, #0
	ldrne r1, [sp, #8]
	cmpne r1, #0
	addeq sp, sp, #0xc
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r2, [r7, #0x14]
	ldr r1, [r7, #8]
	sub r0, r0, r2
	bl _s32_div_f
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	arm_func_end ArraySearch

	arm_func_start ArrayMap_Gsi
ArrayMap_Gsi: ; 0x022F4A20
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	ldr r0, [r7]
	mov r6, r1
	mov r5, r2
	subs r4, r0, #1
	ldmmiia sp!, {r3, r4, r5, r6, r7, pc}
_022F4A3C:
	mov r0, r7
	mov r1, r4
	bl ArrayNth_Gsi
	mov r1, r5
	blx r6
	subs r4, r4, #1
	bpl _022F4A3C
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end ArrayMap_Gsi

	arm_func_start ArrayMapBackwards_Gsi
ArrayMapBackwards_Gsi: ; 0x022F4A5C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	ldr r0, [r8]
	mov r7, r1
	mov r6, r2
	subs r5, r0, #1
	bmi _022F4AA4
_022F4A78:
	mov r0, r8
	mov r1, r5
	bl ArrayNth_Gsi
	mov r1, r6
	mov r4, r0
	blx r7
	cmp r0, #0
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	subs r5, r5, #1
	bpl _022F4A78
_022F4AA4:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end ArrayMapBackwards_Gsi

	arm_func_start ArrayClear
ArrayClear: ; 0x022F4AAC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl ArrayLength
	subs r4, r0, #1
	ldmmiia sp!, {r3, r4, r5, pc}
_022F4AC0:
	mov r0, r5
	mov r1, r4
	bl ArrayDeleteAt_Gsi
	subs r4, r4, #1
	bpl _022F4AC0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end ArrayClear

	arm_func_start mylsearch
mylsearch: ; 0x022F4AD8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov r8, r2
	mov sl, r0
	mov sb, r1
	mov r7, r3
	cmp r8, #0
	ldr r6, [sp, #0x20]
	mov r4, #0
	ble _022F4B28
	mov r5, r4
_022F4B00:
	mov r0, sl
	add r1, sb, r5
	blx r6
	cmp r0, #0
	mlaeq r0, r7, r4, sb
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	add r4, r4, #1
	cmp r4, r8
	add r5, r5, r7
	blt _022F4B00
_022F4B28:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end mylsearch

	arm_func_start mybsearch
mybsearch: ; 0x022F4B30
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r7, [sp, #0x2c]
	mov r4, #0
	mov fp, r0
	mov sl, r1
	mov sb, r3
	str r4, [r7]
	subs r5, r2, #1
	ldr r8, [sp, #0x28]
	bmi _022F4B8C
_022F4B58:
	add r0, r4, r5
	mov r6, r0, asr #1
	mla r0, r6, sb, sl
	mov r1, fp
	blx r8
	cmp r0, #0
	moveq r1, #1
	streq r1, [r7]
	cmp r0, #0
	addlt r4, r6, #1
	subge r5, r6, #1
	cmp r4, r5
	ble _022F4B58
_022F4B8C:
	mla r0, r4, sb, sl
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end mybsearch

	arm_func_start TableNew
TableNew: ; 0x022F4B94
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr ip, [sp, #0x10]
	str r3, [sp]
	mov r3, r2
	mov r2, #4
	str ip, [sp, #4]
	bl TableNew2_Gsi
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	arm_func_end TableNew

	arm_func_start TableNew2_Gsi
TableNew2_Gsi: ; 0x022F4BBC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov sl, r0
	mov sb, r1
	mov r0, #0x14
	mov r8, r2
	mov r7, r3
	ldr r6, [sp, #0x24]
	bl gsimalloc
	mov r4, r0
	mov r0, sb, lsl #2
	bl gsimalloc
	str r0, [r4]
	cmp sb, #0
	mov r5, #0
	ble _022F4C1C
_022F4BF8:
	mov r0, sl
	mov r1, r8
	mov r2, r6
	bl ArrayNew_Gsi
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
	arm_func_end TableNew2_Gsi

	arm_func_start TableFree_Gsi
TableFree_Gsi: ; 0x022F4C38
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
	bl ArrayFree_Gsi
	ldr r0, [r5, #4]
	add r4, r4, #1
	cmp r4, r0
	blt _022F4C54
_022F4C70:
	ldr r0, [r5]
	bl gsifree
	mov r0, r5
	bl gsifree
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end TableFree_Gsi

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

	arm_func_start TableEnter_Gsi
TableEnter_Gsi: ; 0x022F4CD0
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
	bl ArrayAppend_Gsi
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
_022F4D40:
	ldr r0, [r0, r4, lsl #2]
	bl ArrayReplaceAt_Gsi
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end TableEnter_Gsi

	arm_func_start TableRemove_Gsi
TableRemove_Gsi: ; 0x022F4D50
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
	bl ArrayDeleteAt_Gsi
	mov r0, #1
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end TableRemove_Gsi

	arm_func_start TableLookup_Gsi
TableLookup_Gsi: ; 0x022F4DCC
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
	bl ArrayNth_Gsi
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end TableLookup_Gsi

	arm_func_start TableMap_Gsi
TableMap_Gsi: ; 0x022F4E44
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
	arm_func_end TableMap_Gsi

	arm_func_start TableMapSafe2_Gsi
TableMapSafe2_Gsi: ; 0x022F4E8C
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
	arm_func_end TableMapSafe2_Gsi

	arm_func_start MD5Print_Gsi
MD5Print_Gsi: ; 0x022F4EE0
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
	arm_func_end MD5Print_Gsi

	arm_func_start MD5Digest
MD5Digest: ; 0x022F4F3C
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x68
	mov r6, r0
	add r0, sp, #0x10
	mov r5, r1
	mov r4, r2
	bl MD5Init_Ghi
	add r0, sp, #0x10
	mov r1, r6
	mov r2, r5
	bl MD5Update_Ghi
	add r0, sp, #0
	add r1, sp, #0x10
	bl MD5Final_Ghi
	add r0, sp, #0
	mov r1, r4
	bl MD5Print_Gsi
	add sp, sp, #0x68
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end MD5Digest

	arm_func_start CheckRcode
CheckRcode: ; 0x022F4F88
	cmp r0, #0
	ldrlt r2, _022F4F9C ; =ov00_02328788
	strlt r0, [r2, #4]
	movlt r0, r1
	bx lr
	.align 2, 0
_022F4F9C: .word ov00_02328788
	arm_func_end CheckRcode

	arm_func_start SocketCreate
SocketCreate: ; 0x022F4FA0
	stmdb sp!, {r3, lr}
	bl SOC_Socket
	mvn r1, #0
	bl CheckRcode
	ldmia sp!, {r3, pc}
	arm_func_end SocketCreate

	arm_func_start SocketClose
SocketClose: ; 0x022F4FB4
	stmdb sp!, {r3, lr}
	bl SOC_Close
	mvn r1, #0
	bl CheckRcode
	ldmia sp!, {r3, pc}
	arm_func_end SocketClose

	arm_func_start shutdown
shutdown: ; 0x022F4FC8
	stmdb sp!, {r3, lr}
	bl SOC_Shutdown
	mvn r1, #0
	bl CheckRcode
	ldmia sp!, {r3, pc}
	arm_func_end shutdown

	arm_func_start bind
bind: ; 0x022F4FDC
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldrh r3, [r1, #2]
	cmp r3, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	add r4, sp, #0
	mov lr, #4
_022F5000:
	ldrb ip, [r1]
	ldrb r3, [r1, #1]
	add r1, r1, #2
	subs lr, lr, #1
	strb ip, [r4]
	strb r3, [r4, #1]
	add r4, r4, #2
	bne _022F5000
	add r1, sp, #0
	strb r2, [sp]
	bl SOC_Bind
	mvn r1, #0
	bl CheckRcode
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	arm_func_end bind

	arm_func_start SocketConnect
SocketConnect: ; 0x022F503C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	add r4, sp, #0
	mov lr, #4
_022F504C:
	ldrb ip, [r1]
	ldrb r3, [r1, #1]
	add r1, r1, #2
	subs lr, lr, #1
	strb ip, [r4]
	strb r3, [r4, #1]
	add r4, r4, #2
	bne _022F504C
	add r1, sp, #0
	strb r2, [sp]
	bl SOC_Connect
	mvn r1, #0
	bl CheckRcode
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	arm_func_end SocketConnect

	arm_func_start SocketRecv
SocketRecv: ; 0x022F5088
	stmdb sp!, {r3, lr}
	bl SOC_Recv
	mvn r1, #0
	bl CheckRcode
	ldmia sp!, {r3, pc}
	arm_func_end SocketRecv

	arm_func_start recvfrom
recvfrom: ; 0x022F509C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r4, [sp, #0x14]
	ldr r5, [sp, #0x10]
	ldr ip, [r4]
	strb ip, [r5]
	str r5, [sp]
	bl SOC_RecvFrom
	ldrb r2, [r5]
	mvn r1, #0
	str r2, [r4]
	bl CheckRcode
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end recvfrom

	arm_func_start SocketSend
SocketSend: ; 0x022F50CC
	stmdb sp!, {r3, lr}
	bl SOC_Send
	mvn r1, #0
	bl CheckRcode
	ldmia sp!, {r3, pc}
	arm_func_end SocketSend

	arm_func_start sendto
sendto: ; 0x022F50E0
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0xc
	ldr r5, [sp, #0x20]
	add r6, sp, #4
	mov r4, #4
_022F50F4:
	ldrb lr, [r5]
	ldrb ip, [r5, #1]
	add r5, r5, #2
	subs r4, r4, #1
	strb lr, [r6]
	strb ip, [r6, #1]
	add r6, r6, #2
	bne _022F50F4
	ldr lr, [sp, #0x24]
	add ip, sp, #4
	strb lr, [sp, #4]
	str ip, [sp]
	bl SOC_SendTo
	mvn r1, #0
	bl CheckRcode
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end sendto

	arm_func_start setsockopt
setsockopt: ; 0x022F5138
	ldr ip, _022F5148 ; =CheckRcode
	mov r0, #0
	sub r1, r0, #1
	bx ip
	.align 2, 0
_022F5148: .word CheckRcode
	arm_func_end setsockopt

	arm_func_start getsockname
getsockname: ; 0x022F514C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r2
	ldr r2, [r4]
	mov r5, r1
	strb r2, [r5]
	bl SOC_GetSockName
	ldrb r2, [r5]
	mvn r1, #0
	str r2, [r4]
	bl CheckRcode
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end getsockname

	arm_func_start inet_addr
inet_addr: ; 0x022F5178
	stmdb sp!, {r3, lr}
	add r1, sp, #0
	bl SOC_InetAtoN
	cmp r0, #0
	mvneq r0, #0
	ldrne r0, [sp]
	ldmia sp!, {r3, pc}
	arm_func_end inet_addr

	arm_func_start GOAGetLastError
GOAGetLastError: ; 0x022F5194
	ldr r0, _022F51A0 ; =ov00_02328788
	ldr r0, [r0, #4]
	bx lr
	.align 2, 0
_022F51A0: .word ov00_02328788
	arm_func_end GOAGetLastError

	arm_func_start GSISocketSelect
GSISocketSelect: ; 0x022F51A4
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	movs r6, r1
	mov r1, #0
	strh r1, [sp, #4]
	str r0, [sp]
	ldrnesh r0, [sp, #4]
	mov r5, r2
	mov r2, #0
	orrne r0, r0, #1
	strneh r0, [sp, #4]
	cmp r5, #0
	ldrnesh r0, [sp, #4]
	mov r4, r3
	mov r3, r2
	orrne r0, r0, #8
	strneh r0, [sp, #4]
	add r0, sp, #0
	mov r1, #1
	strh r2, [sp, #6]
	bl SOC_Poll
	cmp r0, #0
	addlt sp, sp, #8
	mvnlt r0, #0
	ldmltia sp!, {r4, r5, r6, pc}
	cmp r6, #0
	beq _022F5234
	cmp r0, #0
	ble _022F522C
	ldrsh r1, [sp, #6]
	tst r1, #0x41
	movne r1, #1
	strne r1, [r6]
	bne _022F5234
_022F522C:
	mov r1, #0
	str r1, [r6]
_022F5234:
	cmp r5, #0
	beq _022F5260
	cmp r0, #0
	ble _022F5258
	ldrsh r1, [sp, #6]
	tst r1, #8
	movne r1, #1
	strne r1, [r5]
	bne _022F5260
_022F5258:
	mov r1, #0
	str r1, [r5]
_022F5260:
	cmp r4, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, r5, r6, pc}
	cmp r0, #0
	ble _022F528C
	ldrsh r1, [sp, #6]
	tst r1, #0x20
	movne r1, #1
	addne sp, sp, #8
	strne r1, [r4]
	ldmneia sp!, {r4, r5, r6, pc}
_022F528C:
	mov r1, #0
	str r1, [r4]
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end GSISocketSelect

	arm_func_start SetSockBlocking
SetSockBlocking: ; 0x022F529C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r1, #3
	mov r2, #0
	mov r5, r0
	bl SOC_Fcntl
	cmp r4, #0
	bicne r2, r0, #4
	orreq r2, r0, #4
	mov r0, r5
	mov r1, #4
	bl SOC_Fcntl
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SetSockBlocking

	arm_func_start SetReceiveBufferSize
SetReceiveBufferSize: ; 0x022F52DC
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, lr}
	ldr r1, _022F5318 ; =0x0000FFFF
	mov ip, #4
	ldr r2, _022F531C ; =0x00001002
	add r3, sp, #0xc
	str ip, [sp]
	bl setsockopt
	mvn r1, #0
	cmp r0, r1
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, lr}
	add sp, sp, #0x10
	bx lr
	.align 2, 0
_022F5318: .word 0x0000FFFF
_022F531C: .word 0x00001002
	arm_func_end SetReceiveBufferSize

	arm_func_start CanReceiveOnSocket
CanReceiveOnSocket: ; 0x022F5320
	stmdb sp!, {r3, lr}
	mov r2, #0
	add r1, sp, #0
	mov r3, r2
	str r2, [sp]
	bl GSISocketSelect
	cmp r0, #1
	ldreq r0, [sp]
	movne r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end CanReceiveOnSocket

	arm_func_start CanSendOnSocket
CanSendOnSocket: ; 0x022F5348
	stmdb sp!, {r3, lr}
	mov r1, #0
	add r2, sp, #0
	mov r3, r1
	str r1, [sp]
	bl GSISocketSelect
	cmp r0, #1
	ldreq r0, [sp]
	movne r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end CanSendOnSocket

	arm_func_start getlocalhost_gsi
getlocalhost_gsi: ; 0x022F5370
	stmdb sp!, {r3, lr}
	ldr r2, _022F53E4 ; =ov00_0231A7B0
	ldr r0, _022F53E8 ; =ov00_02328788
	ldr r1, _022F53EC ; =ov00_02328788
	str r2, [r0, #0x18]
	str r1, [r0, #0x1c]
	mov r1, #2
	strh r1, [r0, #0x20]
	mov r2, #0
	ldr r1, _022F53F0 ; =ov00_023287C4
	strh r2, [r0, #0x22]
	str r1, [r0, #0x24]
	str r2, [r0, #0x28]
	bl SOCL_GetHostID
	ldr r1, _022F53F4 ; =ov00_023287B0
	bl SOC_U32to4U8
	ldr r1, _022F53E8 ; =ov00_02328788
	ldr r0, [r1, #0x28]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r2, _022F53F4 ; =ov00_023287B0
	mov r0, #4
	str r2, [r1, #0x3c]
	strh r0, [r1, #0x22]
	mov r2, #0
	ldr r0, _022F53F8 ; =ov00_023287A0
	str r2, [r1, #0x40]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F53E4: .word ov00_0231A7B0
_022F53E8: .word ov00_02328788
_022F53EC: .word ov00_02328788
_022F53F0: .word ov00_023287C4
_022F53F4: .word ov00_023287B0
_022F53F8: .word ov00_023287A0
	arm_func_end getlocalhost_gsi

	arm_func_start IsPrivateIP
IsPrivateIP: ; 0x022F53FC
	ldr r3, [r0]
	mov r1, r3, lsr #0x18
	mov r0, r3, lsr #8
	mov r2, r3, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	mov r3, r3, lsl #0x18
	orr r0, r1, r0
	and r2, r2, #0xff0000
	and r1, r3, #0xff000000
	orr r0, r2, r0
	orr r1, r1, r0
	mov r0, r1, lsr #0x18
	and r2, r0, #0xff
	mov r0, r1, lsr #0x10
	and r0, r0, #0xff
	cmp r2, #0xa
	moveq r0, #1
	bxeq lr
	cmp r2, #0xac
	bne _022F5464
	cmp r0, #0x10
	blt _022F5464
	cmp r0, #0x1f
	movle r0, #1
	bxle lr
_022F5464:
	cmp r2, #0xc0
	cmpeq r0, #0xa8
	moveq r0, #1
	movne r0, #0
	bx lr
	arm_func_end IsPrivateIP

	arm_func_start time_gsi
time_gsi: ; 0x022F5478
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_GetTick
	mov r1, r1, lsl #6
	orr r1, r1, r0, lsr #26
	ldr r2, _022F54A8 ; =0x01FF6210
	mov r0, r0, lsl #6
	mov r3, #0
	bl _ll_udiv
	cmp r4, #0
	strne r0, [r4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F54A8: .word 0x01FF6210
	arm_func_end time_gsi

	arm_func_start GsiStartResolvingHostname
GsiStartResolvingHostname: ; 0x022F54AC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r1
	bl SOC_GetHostByName
	movs r4, r0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, #8
	bl gsimalloc
	cmp r0, #0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r4, #0xc]
	ldr r1, [r1]
	ldr r1, [r1]
	str r1, [r0, #4]
	str r0, [r5]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GsiStartResolvingHostname

	arm_func_start GsiCancelResolvingHostname
GsiCancelResolvingHostname: ; 0x022F54F4
	ldr ip, _022F54FC ; =gsifree
	bx ip
	.align 2, 0
_022F54FC: .word gsifree
	arm_func_end GsiCancelResolvingHostname

	arm_func_start GsiGetResolvedIP
GsiGetResolvedIP: ; 0x022F5500
	stmdb sp!, {r4, lr}
	ldr r4, [r0, #4]
	bl gsifree
	mov r0, r4
	ldmia sp!, {r4, pc}
	arm_func_end GsiGetResolvedIP

	arm_func_start goastrdup
goastrdup: ; 0x022F5514
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	bl strlen
	add r0, r0, #1
	bl gsimalloc
	movs r4, r0
	beq _022F5540
	mov r1, r5
	bl strcpy
_022F5540:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end goastrdup

	arm_func_start _strlwr
_strlwr: ; 0x022F5548
	ldrsb r3, [r0]
	mov r2, r0
	cmp r3, #0
	beq _022F5580
	ldr r1, _022F5588 ; =_020AECB0
_022F555C:
	cmp r3, #0
	blt _022F5570
	cmp r3, #0x80
	bge _022F5570
	ldrb r3, [r1, r3]
_022F5570:
	strb r3, [r0]
	ldrsb r3, [r0, #1]!
	cmp r3, #0
	bne _022F555C
_022F5580:
	mov r0, r2
	bx lr
	.align 2, 0
_022F5588: .word _020AECB0
	arm_func_end _strlwr

	arm_func_start SocketStartUp_Ghi
SocketStartUp_Ghi: ; 0x022F558C
	bx lr
	arm_func_end SocketStartUp_Ghi

	arm_func_start SocketShutDown
SocketShutDown: ; 0x022F5590
	bx lr
	arm_func_end SocketShutDown

	arm_func_start current_time_gsi
current_time_gsi: ; 0x022F5594
	stmdb sp!, {r3, lr}
	bl OS_GetTick
	mov r1, r1, lsl #6
	orr r1, r1, r0, lsr #26
	ldr r2, _022F55B8 ; =0x000082EA
	mov r0, r0, lsl #6
	mov r3, #0
	bl _ll_udiv
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F55B8: .word 0x000082EA
	arm_func_end current_time_gsi

	arm_func_start current_time_hires_gsi
current_time_hires_gsi: ; 0x022F55BC
	stmdb sp!, {r3, lr}
	bl OS_GetTick
	mov r2, #0xfa00
	umull ip, r3, r0, r2
	mla r3, r1, r2, r3
	ldr r2, _022F55E8 ; =0x000082EA
	mov r0, ip
	mov r1, r3
	mov r3, #0
	bl _ll_udiv
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F55E8: .word 0x000082EA
	arm_func_end current_time_hires_gsi

	arm_func_start msleep
msleep: ; 0x022F55EC
	ldr ip, _022F55F4 ; =OS_Sleep
	bx ip
	.align 2, 0
_022F55F4: .word OS_Sleep
	arm_func_end msleep

	arm_func_start nextlongrand
nextlongrand: ; 0x022F55F8
	ldr r2, _022F5640 ; =0x000041A7
	mov r1, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mul r3, r0, r2
	mov r1, r1, lsr #0x10
	mul r2, r1, r2
	mov r0, r3, lsl #0x11
	add r0, r2, r0, lsr #1
	mvn r1, #0x80000000
	cmp r0, r1
	bichi r0, r0, #0x80000000
	addhi r0, r0, #1
	add r0, r0, r3, lsr #15
	mvn r1, #0x80000000
	cmp r0, r1
	bichi r0, r0, #0x80000000
	addhi r0, r0, #1
	bx lr
	.align 2, 0
_022F5640: .word 0x000041A7
	arm_func_end nextlongrand

	arm_func_start longrand
longrand: ; 0x022F5644
	stmdb sp!, {r3, lr}
	ldr r0, _022F5660 ; =ov00_0231A740
	ldr r0, [r0]
	bl nextlongrand
	ldr r1, _022F5660 ; =ov00_0231A740
	str r0, [r1]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5660: .word ov00_0231A740
	arm_func_end longrand

	arm_func_start Util_RandSeed
Util_RandSeed: ; 0x022F5664
	cmp r0, #0
	bicne r1, r0, #0x80000000
	ldr r0, _022F567C ; =ov00_0231A740
	moveq r1, #1
	str r1, [r0]
	bx lr
	.align 2, 0
_022F567C: .word ov00_0231A740
	arm_func_end Util_RandSeed

	arm_func_start Util_RandInt
Util_RandInt: ; 0x022F5680
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	subs r4, r1, r5
	ldmeqia sp!, {r3, r4, r5, pc}
	bl longrand
	mov r1, r4
	bl _u32_div_f
	add r0, r1, r5
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Util_RandInt

	arm_func_start QuartToTrip
QuartToTrip: ; 0x022F56A4
	cmp r2, #2
	blt _022F56C0
	ldrsb r3, [r0, #1]
	ldrsb ip, [r0]
	mov r3, r3, asr #4
	orr r3, r3, ip, lsl #2
	strb r3, [r1]
_022F56C0:
	cmp r2, #3
	blt _022F56E0
	ldrsb ip, [r0, #1]
	ldrsb r3, [r0, #2]
	mov ip, ip, lsl #0x1c
	mov r3, r3, asr #2
	orr r3, r3, ip, lsr #24
	strb r3, [r1, #1]
_022F56E0:
	cmp r2, #4
	bxlt lr
	ldrsb r2, [r0, #2]
	ldrsb r0, [r0, #3]
	mov r2, r2, lsl #0x1e
	orr r0, r0, r2, lsr #24
	strb r0, [r1, #2]
	bx lr
	arm_func_end QuartToTrip

	arm_func_start TripToQuart
TripToQuart: ; 0x022F5700
	stmdb sp!, {r3, lr}
	cmp r2, #0
	mov ip, #0
	ble _022F5728
	add lr, sp, #0
_022F5714:
	ldrsb r3, [r0, ip]
	add ip, ip, #1
	cmp ip, r2
	strb r3, [lr], #1
	blt _022F5714
_022F5728:
	cmp ip, #3
	bge _022F574C
	add r0, sp, #0
	add r2, r0, ip
	mov r0, #0
_022F573C:
	add ip, ip, #1
	cmp ip, #3
	strb r0, [r2], #1
	blt _022F573C
_022F574C:
	ldrb r0, [sp]
	mov r0, r0, asr #2
	strb r0, [r1]
	ldrb r2, [sp]
	ldrb r0, [sp, #1]
	mov r2, r2, lsl #0x1e
	mov r0, r0, asr #4
	orr r0, r0, r2, lsr #26
	strb r0, [r1, #1]
	ldrb r2, [sp, #1]
	ldrb r0, [sp, #2]
	mov r2, r2, lsl #0x1c
	mov r0, r0, asr #6
	orr r0, r0, r2, lsr #26
	strb r0, [r1, #2]
	ldrb r0, [sp, #2]
	and r0, r0, #0x3f
	strb r0, [r1, #3]
	ldmia sp!, {r3, pc}
	arm_func_end TripToQuart

	arm_func_start B64Decode
B64Decode: ; 0x022F5798
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r4, [sp, #0x28]
	mov r7, #0
	mov sl, r0
	mov sb, r1
	mov r8, r2
	mov fp, r3
	mov r6, r7
	cmp r4, #1
	beq _022F57CC
	cmp r4, #2
	beq _022F57D4
	b _022F57DC
_022F57CC:
	ldr r5, _022F5980 ; =ov00_02318468
	b _022F57E0
_022F57D4:
	ldr r5, _022F5984 ; =ov00_0231846C
	b _022F57E0
_022F57DC:
	ldr r5, _022F5988 ; =ov00_02318470
_022F57E0:
	cmp r8, #0
	bgt _022F5800
	cmp fp, #0
	movne r0, #0
	strne r0, [fp]
	mov r0, #0
	strb r0, [sb]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F5800:
	add r4, sp, #0
	b _022F5914
_022F5808:
	cmp r0, #0x30
	blt _022F5830
	cmp r0, #0x39
	bgt _022F5830
	mov r2, r7, lsr #0x1f
	rsb r1, r2, r7, lsl #30
	add r1, r2, r1, ror #30
	add r0, r0, #4
	strb r0, [r4, r1]
	b _022F58F4
_022F5830:
	cmp r0, #0x61
	blt _022F5858
	cmp r0, #0x7a
	bgt _022F5858
	mov r2, r7, lsr #0x1f
	rsb r1, r2, r7, lsl #30
	add r1, r2, r1, ror #30
	sub r0, r0, #0x47
	strb r0, [r4, r1]
	b _022F58F4
_022F5858:
	cmp r0, #0x41
	blt _022F5880
	cmp r0, #0x5a
	bgt _022F5880
	mov r2, r7, lsr #0x1f
	rsb r1, r2, r7, lsl #30
	add r1, r2, r1, ror #30
	sub r0, r0, #0x41
	strb r0, [r4, r1]
	b _022F58F4
_022F5880:
	ldrsb r1, [r5]
	cmp r1, r0
	bne _022F58A4
	mov r1, r7, lsr #0x1f
	rsb r0, r1, r7, lsl #30
	add r1, r1, r0, ror #30
	mov r0, #0x3e
	strb r0, [r4, r1]
	b _022F58F4
_022F58A4:
	ldrsb r1, [r5, #1]
	cmp r1, r0
	bne _022F58C8
	mov r1, r7, lsr #0x1f
	rsb r0, r1, r7, lsl #30
	add r1, r1, r0, ror #30
	mov r0, #0x3f
	strb r0, [r4, r1]
	b _022F58F4
_022F58C8:
	ldrsb r1, [sl, r7]
	ldrsb r0, [r5, #2]
	cmp r0, r1
	cmpne r1, #0
	beq _022F592C
	cmp fp, #0
	movne r0, #0
	strne r0, [fp]
	mov r0, #0
	strb r0, [sb]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F58F4:
	cmp r1, #3
	bne _022F5910
	mov r0, r4
	mov r2, #4
	add r1, sb, r6
	bl QuartToTrip
	add r6, r6, #3
_022F5910:
	add r7, r7, #1
_022F5914:
	cmp r7, r8
	bge _022F592C
	ldrsb r0, [sl, r7]
	ldrsb r1, [r5, #2]
	cmp r1, r0
	bne _022F5808
_022F592C:
	cmp r7, #0
	beq _022F5974
	mov r1, r7, lsr #0x1f
	rsb r0, r1, r7, lsl #30
	adds r4, r1, r0, ror #30
	beq _022F5974
	ldrsb r1, [r5, #2]
	add r0, sp, #0
	add r0, r0, r4
	rsb r2, r4, #4
	bl memset
	add r0, sp, #0
	mov r2, r4
	add r1, sb, r6
	bl QuartToTrip
	cmp r4, #3
	addeq r6, r6, #2
	addne r6, r6, #1
_022F5974:
	cmp fp, #0
	strne r6, [fp]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F5980: .word ov00_02318468
_022F5984: .word ov00_0231846C
_022F5988: .word ov00_02318470
	arm_func_end B64Decode

	arm_func_start B64Encode
B64Encode: ; 0x022F598C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov r7, r1
	mov r6, r2
	mov sl, r0
	mov r5, r7
	mov sb, r6
	cmp r3, #1
	beq _022F59B8
	cmp r3, #2
	beq _022F59C0
	b _022F59C8
_022F59B8:
	ldr r4, _022F5AB4 ; =ov00_02318468
	b _022F59CC
_022F59C0:
	ldr r4, _022F5AB8 ; =ov00_0231846C
	b _022F59CC
_022F59C8:
	ldr r4, _022F5ABC ; =ov00_02318470
_022F59CC:
	cmp r6, #0
	ble _022F5A04
	mov r8, #3
_022F59D8:
	cmp sb, #3
	movlt r2, sb
	movge r2, r8
	mov r0, sl
	mov r1, r7
	bl TripToQuart
	sub sb, sb, #3
	cmp sb, #0
	add r7, r7, #4
	add sl, sl, #3
	bgt _022F59D8
_022F5A04:
	ldr r1, _022F5AC0 ; =0x55555556
	mov r2, #3
	smull r0, r3, r1, r6
	add r3, r3, r6, lsr #31
	smull r0, r1, r2, r3
	sub r3, r6, r0
	mov r1, r7
	cmp r3, #1
	subeq r1, r7, #2
	beq _022F5A34
	cmp r3, #2
	subeq r1, r7, #1
_022F5A34:
	mov r0, #0
	strb r0, [r7]
	cmp r7, r5
	ldmlsia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022F5A44:
	sub r7, r7, #1
	cmp r7, r1
	ldrhssb r0, [r4, #2]
	strhsb r0, [r7]
	bhs _022F5AA8
	ldrsb r0, [r7]
	cmp r0, #0x19
	addle r0, r0, #0x41
	strleb r0, [r7]
	ble _022F5AA8
	cmp r0, #0x33
	addle r0, r0, #0x47
	strleb r0, [r7]
	ble _022F5AA8
	cmp r0, #0x3d
	suble r0, r0, #4
	strleb r0, [r7]
	ble _022F5AA8
	cmp r0, #0x3e
	ldreqsb r0, [r4]
	streqb r0, [r7]
	beq _022F5AA8
	cmp r0, #0x3f
	ldreqsb r0, [r4, #1]
	streqb r0, [r7]
_022F5AA8:
	cmp r7, r5
	bhi _022F5A44
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F5AB4: .word ov00_02318468
_022F5AB8: .word ov00_0231846C
_022F5ABC: .word ov00_02318470
_022F5AC0: .word 0x55555556
	arm_func_end B64Encode

	arm_func_start GsDebugAssert
GsDebugAssert: ; 0x022F5AC4
	bx lr
	arm_func_end GsDebugAssert

	arm_func_start GsiMemoryCallbacksSet
GsiMemoryCallbacksSet: ; 0x022F5AC8
	ldr ip, _022F5AE0 ; =ov00_02328788
	str r0, [ip, #8]
	str r1, [ip, #0xc]
	str r2, [ip, #0x10]
	str r3, [ip, #0x14]
	bx lr
	.align 2, 0
_022F5AE0: .word ov00_02328788
	arm_func_end GsiMemoryCallbacksSet

	arm_func_start gsimalloc
gsimalloc: ; 0x022F5AE4
	stmdb sp!, {r3, lr}
	ldr r1, _022F5AF8 ; =ov00_02328788
	ldr r1, [r1, #8]
	blx r1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5AF8: .word ov00_02328788
	arm_func_end gsimalloc

	arm_func_start gsirealloc
gsirealloc: ; 0x022F5AFC
	stmdb sp!, {r3, lr}
	ldr r2, _022F5B10 ; =ov00_02328788
	ldr r2, [r2, #0x10]
	blx r2
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5B10: .word ov00_02328788
	arm_func_end gsirealloc

	arm_func_start gsifree
gsifree: ; 0x022F5B14
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r1, _022F5B30 ; =ov00_02328788
	ldr r1, [r1, #0xc]
	blx r1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5B30: .word ov00_02328788
	arm_func_end gsifree

	arm_func_start get_sockaddrin
get_sockaddrin: ; 0x022F5B34
	stmdb sp!, {r3, r4, r5, lr}
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	mov r3, r1, asr #8
	mov r1, r1, lsl #8
	mov r4, r2
	mov ip, #2
	and r2, r3, #0xff
	and r1, r1, #0xff00
	strb ip, [r4, #1]
	orr r1, r2, r1
	mov r5, r0
	strh r1, [r4, #2]
	bl inet_addr
	mvn r1, #0
	str r0, [r4, #4]
	cmp r0, r1
	bne _022F5BA0
	mov r0, r5
	bl SOC_GetHostByName
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r0, #0xc]
	ldr r0, [r0]
	ldr r0, [r0]
	str r0, [r4, #4]
_022F5BA0:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end get_sockaddrin

	arm_func_start SendPacket_Gsi
SendPacket_Gsi: ; 0x022F5BA8
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r1, _022F5BEC ; =ov00_02328888
	mov r0, #8
	str r1, [sp]
	ldr r1, _022F5BF0 ; =ov00_02328884
	str r0, [sp, #4]
	ldr r0, [r1]
	ldr r2, [r1, #0x4c]
	ldr r1, _022F5BF4 ; =ov00_02328890
	mov r3, #0
	bl sendto
	bl current_time_gsi
	ldr r1, _022F5BF0 ; =ov00_02328884
	str r0, [r1, #0x50]
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5BEC: .word ov00_02328888
_022F5BF0: .word ov00_02328884
_022F5BF4: .word ov00_02328890
	arm_func_end SendPacket_Gsi

	arm_func_start ResolveAvailableNintendoWifi
ResolveAvailableNintendoWifi: ; 0x022F5BF8
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x40
	mov r4, r0
	ldr r0, _022F5CD4 ; =ov00_02328804
	mov r1, r4
	bl strcpy
	ldr r0, _022F5CD8 ; =ov00_02328884
	mvn r1, #0
	str r1, [r0]
	bl SocketStartUp_Ghi
	ldr r0, _022F5CDC ; =ov00_02328844
	ldrsb r5, [r0]
	cmp r5, #0
	bne _022F5C40
	ldr r1, _022F5CE0 ; =ov00_0231A7BC
	add r0, sp, #0
	mov r2, r4
	bl OS_SPrintf
_022F5C40:
	cmp r5, #0
	ldrne r0, _022F5CDC ; =ov00_02328844
	ldr r1, _022F5CE4 ; =0x00006CFC
	ldr r2, _022F5CE8 ; =ov00_02328888
	addeq r0, sp, #0
	bl get_sockaddrin
	cmp r0, #0
	addeq sp, sp, #0x40
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, #2
	mov r1, r0
	mov r2, #0
	bl SocketCreate
	ldr r2, _022F5CD8 ; =ov00_02328884
	mvn r1, #0
	cmp r0, r1
	str r0, [r2]
	addeq sp, sp, #0x40
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r1, #9
	mov r0, r4
	strb r1, [r2, #0xc]
	bl strlen
	mov r5, r0
	ldr r0, _022F5CEC ; =ov00_02328895
	mov r1, r4
	add r2, r5, #1
	bl memcpy
	ldr r0, _022F5CD8 ; =ov00_02328884
	add r1, r5, #6
	str r1, [r0, #0x4c]
	bl SendPacket_Gsi
	ldr r0, _022F5CD8 ; =ov00_02328884
	mov r1, #0
	str r1, [r0, #0x54]
	add sp, sp, #0x40
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F5CD4: .word ov00_02328804
_022F5CD8: .word ov00_02328884
_022F5CDC: .word ov00_02328844
_022F5CE0: .word ov00_0231A7BC
_022F5CE4: .word 0x00006CFC
_022F5CE8: .word ov00_02328888
_022F5CEC: .word ov00_02328895
	arm_func_end ResolveAvailableNintendoWifi

	arm_func_start HandlePacket
HandlePacket: ; 0x022F5CF0
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	cmp r1, #7
	mov r6, r2
	mov r4, r3
	movlt r0, #1
	ldmltia sp!, {r4, r5, r6, pc}
	ldr r1, _022F5D9C ; =ov00_0232888C
	add r0, r6, #4
	mov r2, #4
	bl memcmp
	cmp r0, #0
	movne r0, #1
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r0, _022F5DA0 ; =ov00_02328884
	ldrh r1, [r6, #2]
	ldrh r0, [r0, #6]
	cmp r1, r0
	movne r0, #1
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r1, _022F5DA4 ; =ov00_0231A7E0
	mov r0, r5
	mov r2, #3
	bl memcmp
	cmp r0, #0
	movne r0, #1
	ldmneia sp!, {r4, r5, r6, pc}
	ldrsb r2, [r5, #3]
	ldrsb r1, [r5, #4]
	ldrsb r0, [r5, #5]
	mov r3, r2, lsl #0x18
	mov r2, r1, lsl #0x10
	mov r1, r0, lsl #8
	and r3, r3, #0xff000000
	and r2, r2, #0xff0000
	ldrb r0, [r5, #6]
	orr r2, r3, r2
	and r1, r1, #0xff00
	orr r1, r2, r1
	orr r0, r1, r0
	str r0, [r4]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022F5D9C: .word ov00_0232888C
_022F5DA0: .word ov00_02328884
_022F5DA4: .word ov00_0231A7E0
	arm_func_end HandlePacket

	arm_func_start GsiAvailableCheckThink
GsiAvailableCheckThink: ; 0x022F5DA8
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x58
	ldr r0, _022F5EE8 ; =ov00_02328884
	mov r2, #8
	ldr r0, [r0]
	sub r1, r2, #9
	str r2, [sp, #0xc]
	cmp r0, r1
	bne _022F5DE0
	ldr r1, _022F5EEC ; =ov00_02328800
	mov r0, #1
	str r0, [r1]
	add sp, sp, #0x58
	ldmia sp!, {r3, pc}
_022F5DE0:
	bl CanReceiveOnSocket
	cmp r0, #0
	beq _022F5E88
	add r0, sp, #0x10
	str r0, [sp]
	add r1, sp, #0xc
	str r1, [sp, #4]
	ldr r0, _022F5EE8 ; =ov00_02328884
	add r1, sp, #0x18
	ldr r0, [r0]
	mov r2, #0x40
	mov r3, #0
	bl recvfrom
	mov r1, r0
	add r0, sp, #0x18
	add r2, sp, #0x10
	add r3, sp, #8
	bl HandlePacket
	cmp r0, #0
	bne _022F5E88
	ldr r0, _022F5EE8 ; =ov00_02328884
	ldr r0, [r0]
	bl SocketClose
	ldr r0, [sp, #8]
	tst r0, #1
	beq _022F5E58
	ldr r0, _022F5EEC ; =ov00_02328800
	mov r1, #2
	str r1, [r0]
	b _022F5E78
_022F5E58:
	tst r0, #2
	ldreq r0, _022F5EEC ; =ov00_02328800
	moveq r1, #1
	streq r1, [r0]
	beq _022F5E78
	ldr r0, _022F5EEC ; =ov00_02328800
	mov r1, #3
	str r1, [r0]
_022F5E78:
	ldr r0, _022F5EEC ; =ov00_02328800
	add sp, sp, #0x58
	ldr r0, [r0]
	ldmia sp!, {r3, pc}
_022F5E88:
	bl current_time_gsi
	ldr r1, _022F5EE8 ; =ov00_02328884
	ldr r2, [r1, #0x50]
	add r2, r2, #0x7d0
	cmp r0, r2
	bls _022F5EDC
	ldr r0, [r1, #0x54]
	cmp r0, #1
	bne _022F5EC8
	ldr r0, [r1]
	bl SocketClose
	ldr r1, _022F5EEC ; =ov00_02328800
	mov r0, #1
	str r0, [r1]
	add sp, sp, #0x58
	ldmia sp!, {r3, pc}
_022F5EC8:
	bl SendPacket_Gsi
	ldr r0, _022F5EE8 ; =ov00_02328884
	ldr r1, [r0, #0x54]
	add r1, r1, #1
	str r1, [r0, #0x54]
_022F5EDC:
	mov r0, #0
	add sp, sp, #0x58
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5EE8: .word ov00_02328884
_022F5EEC: .word ov00_02328800
	arm_func_end GsiAvailableCheckThink

	arm_func_start GsiCryptRsaGeneratePad
GsiCryptRsaGeneratePad: ; 0x022F5EF0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r1
	mov r8, r0
	bl current_time_gsi
	bl Util_RandSeed
	mov r6, #0
	cmp r7, #0
	ldmlsia sp!, {r4, r5, r6, r7, r8, pc}
	mov r5, r6
	mov r4, #0xff
_022F5F18:
	mov r0, r5
	mov r1, r4
	bl Util_RandInt
	add r0, r0, #1
	strb r0, [r8, r6]
	add r6, r6, #1
	cmp r6, r7
	blo _022F5F18
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end GsiCryptRsaGeneratePad

	arm_func_start GsCryptRsaEncryptBuffer
GsCryptRsaEncryptBuffer: ; 0x022F5F3C
	ldr ip, _022F5F44 ; =GsCryptRsaPkcs1EncryptBuffer
	bx ip
	.align 2, 0
_022F5F44: .word GsCryptRsaPkcs1EncryptBuffer
	arm_func_end GsCryptRsaEncryptBuffer

	arm_func_start GsCryptRsaPkcs1EncryptBuffer
GsCryptRsaPkcs1EncryptBuffer: ; 0x022F5F48
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x184
	mov r7, r2
	mov sb, r0
	cmp r7, #0x75
	add r4, sp, #0x104
	mov r8, r1
	mov r6, r3
	addhi sp, sp, #0x184
	mvnhi r0, #0
	ldmhiia sp!, {r4, r5, r6, r7, r8, sb, pc}
	rsb r5, r7, #0x7d
	mov r3, #0
	mov r2, #2
	mov r1, r5
	add r0, r4, #2
	strb r3, [r4]
	strb r2, [r4, #1]
	bl GsiCryptRsaGeneratePad
	add r3, r4, #2
	rsb r0, r7, #0x7e
	add r4, r4, r5
	mov r5, #0
	mov r1, r8
	mov r2, r7
	add r0, r3, r0
	strb r5, [r4, #2]
	bl memcpy
	add r0, sp, #0
	add r1, sp, #0x104
	mov r2, #0x80
	bl GsLargeIntSetFromMemoryStream
	cmp r0, #0
	beq _022F6000
	add r0, sp, #0
	mov r2, sb
	mov r3, r0
	add r1, sb, #0x104
	bl GsLargeIntPowerMod
	cmp r0, #0
	beq _022F6000
	add r0, sp, #0
	mov r1, r6
	bl GsLargeIntWriteToMemoryStream
	cmp r0, #0
	bne _022F600C
_022F6000:
	add sp, sp, #0x184
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_022F600C:
	mov r0, r5
	add sp, sp, #0x184
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	arm_func_end GsCryptRsaPkcs1EncryptBuffer

	arm_func_start GsiLargeIntTimerEnter
GsiLargeIntTimerEnter: ; 0x022F6018
	stmdb sp!, {r4, lr}
	ldr r1, _022F605C ; =ov00_023288E8
	mov r4, r0
	ldr r0, [r1, r4, lsl #4]
	cmp r0, #0
	ldmneia sp!, {r4, pc}
	ldr r1, _022F6060 ; =ov00_023288E4
	ldr r0, [r1, r4, lsl #4]
	add r0, r0, #1
	str r0, [r1, r4, lsl #4]
	bl current_time_hires_gsi
	ldr r2, _022F6064 ; =ov00_023288DC
	ldr r1, _022F605C ; =ov00_023288E8
	str r0, [r2, r4, lsl #4]
	mov r0, #1
	str r0, [r1, r4, lsl #4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F605C: .word ov00_023288E8
_022F6060: .word ov00_023288E4
_022F6064: .word ov00_023288DC
	arm_func_end GsiLargeIntTimerEnter

	arm_func_start GsiLargeIntTimerExit
GsiLargeIntTimerExit: ; 0x022F6068
	stmdb sp!, {r4, lr}
	ldr r1, _022F60B0 ; =ov00_023288E8
	mov r4, r0
	ldr r0, [r1, r4, lsl #4]
	cmp r0, #1
	ldmneia sp!, {r4, pc}
	bl current_time_hires_gsi
	ldr r1, _022F60B4 ; =ov00_023288DC
	ldr r3, _022F60B8 ; =ov00_023288E0
	ldr r1, [r1, r4, lsl #4]
	ldr r2, [r3, r4, lsl #4]
	sub r0, r0, r1
	add r1, r2, r0
	ldr r0, _022F60B0 ; =ov00_023288E8
	str r1, [r3, r4, lsl #4]
	mov r1, #0
	str r1, [r0, r4, lsl #4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F60B0: .word ov00_023288E8
_022F60B4: .word ov00_023288DC
_022F60B8: .word ov00_023288E0
	arm_func_end GsiLargeIntTimerExit

	arm_func_start GsiLargeIntCompare
GsiLargeIntCompare: ; 0x022F60BC
	b _022F60C4
_022F60C0:
	sub r1, r1, #1
	arm_func_end GsiLargeIntCompare
_022F60C4:
	add ip, r0, r1, lsl #2
	ldr ip, [ip, #-4]
	cmp ip, #0
	bne _022F60E4
	cmp r1, #0
	bne _022F60C0
	b _022F60E4
_022F60E0:
	sub r3, r3, #1
_022F60E4:
	add ip, r2, r3, lsl #2
	ldr ip, [ip, #-4]
	cmp ip, #0
	bne _022F60FC
	cmp r3, #0
	bne _022F60E0
_022F60FC:
	cmp r1, r3
	mvnlo r0, #0
	bxlo lr
	movhi r0, #1
	bxhi lr
	cmp r1, #0
	beq _022F6144
_022F6118:
	add ip, r2, r1, lsl #2
	add r3, r0, r1, lsl #2
	ldr ip, [ip, #-4]
	ldr r3, [r3, #-4]
	cmp r3, ip
	mvnlo r0, #0
	bxlo lr
	movhi r0, #1
	bxhi lr
	subs r1, r1, #1
	bne _022F6118
_022F6144:
	mov r0, #0
	bx lr

	arm_func_start GsiLargeIntStripLeadingZeroes
GsiLargeIntStripLeadingZeroes: ; 0x022F614C
	b _022F615C
_022F6150:
	ldr r1, [r0]
	sub r1, r1, #1
	str r1, [r0]
	arm_func_end GsiLargeIntStripLeadingZeroes
_022F615C:
	ldr r1, [r0]
	cmp r1, #0
	beq _022F6174
	ldr r1, [r0, r1, lsl #2]
	cmp r1, #0
	beq _022F6150
_022F6174:
	mov r0, #1
	bx lr

	arm_func_start GsiLargeIntAdd
GsiLargeIntAdd: ; 0x022F617C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r6, #0
	mov sl, r0
	mov r0, #3
	mov fp, r1
	mov sb, r2
	mov r8, r3
	mov r5, r6
	mov r4, r6
	ldr r7, [sp, #0x28]
	bl GsiLargeIntTimerEnter
	ldr r0, [sp, #0x30]
	cmp r0, fp
	cmphs r0, r8
	movlo r0, #0
	ldmloia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp fp, r8
	movlo r0, fp
	movlo r1, sb
	movhs r0, r8
	movhs r8, fp
	movhs r1, sl
	cmp r0, #0
	bls _022F620C
	mov r2, #0
_022F61E0:
	ldr fp, [sl, r6, lsl #2]
	ldr r3, [sb, r6, lsl #2]
	adds fp, fp, r3
	adc r3, r2, #0
	adds r5, r5, fp
	str r5, [r7, r6, lsl #2]
	adc r5, r4, r3
	add r6, r6, #1
	cmp r6, r0
	mov r4, #0
	blo _022F61E0
_022F620C:
	mov r2, #0
	mov r0, r2
	b _022F6230
_022F6218:
	ldr r3, [r1, r6, lsl #2]
	adds r3, r5, r3
	str r3, [r7, r6, lsl #2]
	adc r5, r4, #0
	add r6, r6, #1
	mov r4, #0
_022F6230:
	cmp r4, r2
	cmpeq r5, r0
	beq _022F6244
	cmp r6, r8
	blo _022F6218
_022F6244:
	mov r0, #0
	cmp r4, r0
	cmpeq r5, r0
	beq _022F6270
	ldr r2, [sp, #0x30]
	cmp r2, r6
	ldmlsia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	str r5, [r7, r6, lsl #2]
	mov r5, r0
	mov r4, r0
	add r6, r6, #1
_022F6270:
	cmp r6, r8
	bhs _022F6298
	add r1, r1, r6, lsl #2
	add r0, r7, r6, lsl #2
	cmp r0, r1
	beq _022F6294
	sub r2, r8, r6
	mov r2, r2, lsl #2
	bl memcpy
_022F6294:
	mov r6, r8
_022F6298:
	ldr r1, [sp, #0x2c]
	mov r0, #3
	str r6, [r1]
	bl GsiLargeIntTimerExit
	mov r0, #0
	cmp r4, r0
	cmpeq r5, r0
	moveq r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GsiLargeIntAdd

	arm_func_start GsiLargeIntSub
GsiLargeIntSub: ; 0x022F62BC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov fp, r1
	mov r8, r3
	cmp fp, r8
	strlo fp, [sp]
	mov r5, #0
	mov sl, r0
	strhs r8, [sp]
	mov r0, #4
	mov sb, r2
	mov r4, r5
	ldr r7, [sp, #0x28]
	mov r6, #0
	bl GsiLargeIntTimerEnter
	ldr r0, [sp]
	cmp r0, #0
	bls _022F6338
	mov r1, r6
_022F6304:
	ldr r2, [sb, r6, lsl #2]
	ldr r0, [sl, r6, lsl #2]
	subs r2, r2, r0
	rsc r0, r1, #0
	subs r3, r2, r5
	sbc r2, r0, r4
	str r3, [r7, r6, lsl #2]
	ldr r0, [sp]
	add r6, r6, #1
	cmp r6, r0
	mov r5, r2, lsr #0x1f
	mov r4, #0
	blo _022F6304
_022F6338:
	cmp r6, r8
	bhs _022F6364
_022F6340:
	ldr r0, [sb, r6, lsl #2]
	subs r1, r0, r5
	rsc r0, r4, #0
	str r1, [r7, r6, lsl #2]
	add r6, r6, #1
	cmp r6, r8
	mov r5, r0, lsr #0x1f
	mov r4, #0
	blo _022F6340
_022F6364:
	cmp r4, #0
	cmpeq r5, #0
	beq _022F6380
	mov r0, #4
	bl GsiLargeIntTimerExit
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F6380:
	cmp r6, fp
	bhs _022F63B0
_022F6388:
	ldr r0, [sl, r6, lsl #2]
	cmp r0, #0
	beq _022F63A4
	mov r0, #4
	bl GsiLargeIntTimerExit
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F63A4:
	add r6, r6, #1
	cmp r6, fp
	blo _022F6388
_022F63B0:
	ldr r1, [sp, #0x2c]
	mov r0, #4
	str r8, [r1]
	bl GsiLargeIntTimerExit
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GsiLargeIntSub

	arm_func_start GsiLargeIntMult
GsiLargeIntMult: ; 0x022F63C8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x114
	str r0, [sp]
	ldr r0, [sp, #0x13c]
	ldr r4, [sp, #0x140]
	str r0, [sp, #0x13c]
	mov r0, #0
	str r1, [sp, #4]
	str r2, [sp, #8]
	str r3, [sp, #0xc]
	add r6, sp, #0x10
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r5, #8
_022F6404:
	stmia r6!, {r0, r1, r2, r3}
	stmia r6!, {r0, r1, r2, r3}
	subs r5, r5, #1
	bne _022F6404
	ldr r1, [sp, #0x13c]
	str r0, [r6]
	mov r0, #0
	str r0, [r1]
	bl GsiLargeIntTimerEnter
	ldr r0, [sp, #0xc]
	mov fp, #0
	cmp r0, #0
	bls _022F6534
_022F6438:
	ldr r0, [sp, #8]
	ldr r0, [r0, fp, lsl #2]
	cmp r0, #0
	beq _022F6524
	ldr r0, [sp, #4]
	mov r7, #0
	cmp r0, #0
	bls _022F6524
	add r6, sp, #0x10
	mov r3, r7
	mov r2, r7
	mov r1, r7
	mov r0, r7
	mov ip, r7
_022F6470:
	ldr r5, [sp]
	ldr r8, [sp, #8]
	ldr r5, [r5, r7, lsl #2]
	ldr r8, [r8, fp, lsl #2]
	add sl, fp, r7
	umull sb, r8, r5, r8
	cmp sl, r4
	blo _022F64A4
	mov r0, #0
	bl GsiLargeIntTimerExit
	add sp, sp, #0x114
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F64A4:
	cmp r8, #0
	cmpeq sb, ip
	beq _022F6508
_022F64B0:
	add r5, r6, sl, lsl #2
	ldr lr, [r5, #4]
	add sl, sl, #1
	adds sb, sb, lr
	str sb, [r5, #4]
	adc sb, r8, #0
	cmp sl, r4
	mov r8, #0
	bhi _022F64E8
	cmp sl, r4
	bne _022F64FC
	cmp r8, r3
	cmpeq sb, r2
	beq _022F64FC
_022F64E8:
	mov r0, #0
	bl GsiLargeIntTimerExit
	add sp, sp, #0x114
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F64FC:
	cmp r8, r1
	cmpeq sb, r0
	bne _022F64B0
_022F6508:
	ldr r5, [sp, #0x10]
	add r7, r7, #1
	cmp sl, r5
	ldr r5, [sp, #4]
	strhi sl, [sp, #0x10]
	cmp r7, r5
	blo _022F6470
_022F6524:
	ldr r0, [sp, #0xc]
	add fp, fp, #1
	cmp fp, r0
	blo _022F6438
_022F6534:
	add r1, sp, #0x10
	b _022F6548
_022F653C:
	ldr r0, [sp, #0x10]
	sub r0, r0, #1
	str r0, [sp, #0x10]
_022F6548:
	ldr r4, [sp, #0x10]
	cmp r4, #0
	beq _022F6560
	ldr r0, [r1, r4, lsl #2]
	cmp r0, #0
	beq _022F653C
_022F6560:
	ldr r3, [sp, #0x13c]
	ldr r0, [sp, #0x138]
	add r1, sp, #0x14
	mov r2, r4, lsl #2
	str r4, [r3]
	bl memcpy
	mov r0, #0
	bl GsiLargeIntTimerExit
	mov r0, #1
	add sp, sp, #0x114
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GsiLargeIntMult

	arm_func_start GsLargeIntDiv
GsLargeIntDiv: ; 0x022F658C
	stmdb sp!, {r3, lr}
	str r3, [sp]
	mov ip, r1
	mov r3, r2
	ldr r1, [r0], #4
	mov r2, ip
	bl GsiLargeIntDiv
	ldmia sp!, {r3, pc}
	arm_func_end GsLargeIntDiv

	arm_func_start GsiLargeIntDiv
GsiLargeIntDiv: ; 0x022F65AC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x314
	mov r4, r0
	mov r0, #5
	mov r6, r1
	mov r5, r3
	add r8, r2, #4
	ldr fp, [sp, #0x338]
	ldr sb, [r2]
	mov r7, #0x1f
	mov sl, #0
	bl GsiLargeIntTimerEnter
	mov r0, sl
	add ip, sp, #0x10
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov lr, #0x10
_022F65F4:
	stmia ip!, {r0, r1, r2, r3}
	stmia ip!, {r0, r1, r2, r3}
	subs lr, lr, #1
	bne _022F65F4
	cmp r6, #0x40
	bls _022F6624
	cmp r5, #0
	addne sp, sp, #0x314
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	b _022F6624
_022F6620:
	sub r6, r6, #1
_022F6624:
	cmp r6, #0
	beq _022F6644
	add r0, r4, r6, lsl #2
	ldr r0, [r0, #-4]
	cmp r0, #0
	beq _022F6620
	b _022F6644
_022F6640:
	sub sb, sb, #1
_022F6644:
	cmp sb, #0
	beq _022F665C
	add r0, r8, sb, lsl #2
	ldr r0, [r0, #-4]
	cmp r0, #0
	beq _022F6640
_022F665C:
	mov r0, r6, lsl #2
	str r0, [sp, #8]
	ldr r2, [sp, #8]
	add r0, sp, #0x10
	mov r1, r4
	bl memcpy
	mov r0, #0
	add ip, sp, #0x210
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r4, #8
_022F668C:
	stmia ip!, {r0, r1, r2, r3}
	stmia ip!, {r0, r1, r2, r3}
	subs r4, r4, #1
	bne _022F668C
	cmp r6, #0
	str r0, [ip]
	cmpne sb, #0
	bne _022F66E8
	cmp r5, #0
	movne r0, #0
	strne r0, [r5, #4]
	strne r0, [r5]
	cmp fp, #0
	movne r0, #0
	strne r0, [fp, #4]
	strne r0, [fp]
	mov r0, #5
	bl GsiLargeIntTimerExit
	cmp sb, #0
	moveq r0, #0
	add sp, sp, #0x314
	movne r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F66E8:
	add r0, sp, #0x10
	mov r1, r6
	mov r2, r8
	mov r3, sb
	bl GsiLargeIntCompare
	mvn r1, #0
	cmp r0, r1
	bne _022F6740
	cmp r5, #0
	movne r0, #0
	strne r0, [r5]
	strne r0, [r5, #4]
	ldr r2, [sp, #8]
	add r1, sp, #0x10
	add r0, fp, #4
	str r6, [fp]
	bl memcpy
	mov r0, #5
	bl GsiLargeIntTimerExit
	add sp, sp, #0x314
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F6740:
	sub r2, sb, #1
	ldr r1, [r8, r2, lsl #2]
	mov r0, #1
	b _022F6754
_022F6750:
	sub r7, r7, #1
_022F6754:
	tst r1, r0, lsl r7
	bne _022F6764
	cmp r7, #0
	bge _022F6750
_022F6764:
	mvn r0, #0
	cmp r7, r0
	bne _022F6784
	mov r0, #5
	bl GsiLargeIntTimerExit
	add sp, sp, #0x314
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F6784:
	mov r4, sb
	add r7, r7, r2, lsl #5
	sub r6, r6, sb
_022F6790:
	add r0, sp, #0x10
	mov r1, r4
	mov r2, r8
	mov r3, sb
	add r0, r0, r6, lsl #2
	bl GsiLargeIntCompare
	mvn r1, #0
	cmp r0, r1
	bne _022F67C8
	cmp r6, #0
	subgt r6, r6, #1
	addgt r4, r4, #1
	movle sl, #1
	b _022F68CC
_022F67C8:
	cmp r0, #0
	mov r1, #0
	add r0, sp, #0x10
	bne _022F6818
	mov r2, r4, lsl #2
	add r0, r0, r6, lsl #2
	bl memset
	add r0, sp, #0x210
	add r2, r0, r6, lsl #2
	ldr r0, [r2, #4]
	add r1, r6, r4
	add r0, r0, #1
	str r0, [r2, #4]
	ldr r0, [sp, #0x210]
	cmp r0, r1
	strlo r1, [sp, #0x210]
	subs r6, r6, r4
	mov r4, #1
	movmi sl, r4
	b _022F68CC
_022F6818:
	str r1, [sp, #0xc]
	add ip, sp, #0xc
	mov r1, r4
	mov r2, r8
	mov r3, sb
	add r0, r0, r6, lsl #2
	stmia sp, {r7, ip}
	bl GsiLargeIntSubDivide
	cmp r0, #0
	bne _022F6854
	mov r0, #5
	bl GsiLargeIntTimerExit
	add sp, sp, #0x314
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F6854:
	add r0, sp, #0x210
	add r2, r0, r6, lsl #2
	ldr r3, [sp, #0xc]
	ldr r0, [r2, #4]
	add r1, r6, r4
	add r0, r3, r0
	str r0, [r2, #4]
	ldr r0, [sp, #0x210]
	cmp r0, r1
	add r0, sp, #0x10
	strlo r1, [sp, #0x210]
	add r1, r0, r6, lsl #2
	b _022F688C
_022F6888:
	sub r4, r4, #1
_022F688C:
	add r0, r1, r4, lsl #2
	ldr r0, [r0, #-4]
	cmp r0, #0
	bne _022F68A4
	cmp r4, #1
	bgt _022F6888
_022F68A4:
	add r0, sp, #0x10
	add r1, r0, r4, lsl #2
	b _022F68B4
_022F68B0:
	sub r6, r6, #1
_022F68B4:
	add r0, r1, r6, lsl #2
	ldr r0, [r0, #-4]
	cmp r0, #0
	bne _022F68CC
	cmp r6, #1
	bgt _022F68B0
_022F68CC:
	cmp sl, #0
	beq _022F6790
	cmp r6, #0
	movlt r0, #0
	strlt r0, [fp, #4]
	strlt r0, [fp]
	blt _022F6900
	add r1, sp, #0x10
	add r0, fp, #4
	add r1, r1, r6, lsl #2
	mov r2, r4, lsl #2
	bl memcpy
	str r4, [fp]
_022F6900:
	cmp r5, #0
	beq _022F6924
	ldr r2, [sp, #0x210]
	add r1, sp, #0x214
	add r0, r5, #4
	mov r2, r2, lsl #2
	bl memcpy
	ldr r0, [sp, #0x210]
	str r0, [r5]
_022F6924:
	mov r0, #5
	bl GsiLargeIntTimerExit
	mov r0, #1
	add sp, sp, #0x314
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GsiLargeIntDiv

	arm_func_start GsiLargeIntSubDivide
GsiLargeIntSubDivide: ; 0x022F6938
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x214
	mov r6, r0
	mov r0, #6
	mov r5, r2
	mov r4, r3
	bl GsiLargeIntTimerEnter
	ldr r2, [sp, #0x23c]
	cmp r2, r4
	subls r0, r2, #1
	ldrls sb, [r6, r0, lsl #2]
	movls ip, #0
	bls _022F6994
	sub r1, r2, #2
	sub r0, r4, #1
	sub r2, r2, #1
	ldr r2, [r6, r2, lsl #2]
	ldr r1, [r6, r1, lsl #2]
	ldr r0, [r5, r0, lsl #2]
	orr ip, r2, #0
	and r0, r1, r0
	orr sb, r0, #0
_022F6994:
	sub r0, r4, #1
	ldr r2, [r5, r0, lsl #2]
	mov r0, sb
	mov r1, ip
	mov r3, #0
	bl _ll_udiv
	mov sb, r0
	mov r0, #0
	mov ip, r1
	add r8, sp, #0xc
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r7, #8
_022F69CC:
	stmia r8!, {r0, r1, r2, r3}
	stmia r8!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022F69CC
	str r0, [r8]
	str sb, [sp, #0x10]
	str ip, [sp, #0x14]
	cmp ip, #0
	beq _022F6A00
	mvn r1, #0
	mov r0, #0
	str r1, [sp, #0x10]
	str r0, [sp, #0x14]
_022F6A00:
	mov r0, #1
	str r0, [sp, #0xc]
	add r1, sp, #0x114
	str r1, [sp]
	add r0, sp, #0x110
	str r0, [sp, #4]
	mov r0, #0x40
	str r0, [sp, #8]
	ldr r3, [sp, #0xc]
	add r2, sp, #0x10
	mov r0, r5
	mov r1, r4
	bl GsiLargeIntMult
	cmp r0, #0
	bne _022F6A58
	mov r0, #6
	bl GsiLargeIntTimerExit
	add sp, sp, #0x214
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	add sp, sp, #0x10
	bx lr
_022F6A58:
	ldr r1, [sp, #0x110]
	ldr r3, [sp, #0x23c]
	add r0, sp, #0x114
	mov r2, r6
	bl GsiLargeIntCompare
	cmp r0, #1
	bne _022F6AF0
	add sl, sp, #0x114
	add sb, sp, #0x110
	mov r8, #0x40
	add r7, sp, #0x10
_022F6A84:
	ldr r1, [sp, #0x10]
	mov r0, r5
	mov r1, r1, lsr #1
	str r1, [sp, #0x10]
	str sl, [sp]
	str sb, [sp, #4]
	str r8, [sp, #8]
	ldr r3, [sp, #0xc]
	mov r1, r4
	mov r2, r7
	bl GsiLargeIntMult
	cmp r0, #0
	bne _022F6AD4
	mov r0, #6
	bl GsiLargeIntTimerExit
	add sp, sp, #0x214
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	add sp, sp, #0x10
	bx lr
_022F6AD4:
	ldr r1, [sp, #0x110]
	ldr r3, [sp, #0x23c]
	mov r0, sl
	mov r2, r6
	bl GsiLargeIntCompare
	cmp r0, #1
	beq _022F6A84
_022F6AF0:
	add r0, sp, #0x23c
	str r6, [sp]
	str r0, [sp, #4]
	ldr r1, [sp, #0x110]
	ldr r3, [sp, #0x23c]
	add r0, sp, #0x114
	mov r2, r6
	bl GsiLargeIntSub
	ldr r2, [sp, #0x10]
	ldr r1, [sp, #0x24c]
	mov r0, #6
	str r2, [r1]
	bl GsiLargeIntTimerExit
	mov r0, #1
	add sp, sp, #0x214
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	add sp, sp, #0x10
	bx lr
	arm_func_end GsiLargeIntSubDivide

	arm_func_start GsLargeIntSquareMod
GsLargeIntSquareMod: ; 0x022F6B38
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	sub sp, sp, #0x400
	mov r7, r0
	ldr r4, [r7]
	mov r6, #0
	mov r0, #7
	str r1, [sp, #0xc]
	str r2, [sp, #0x10]
	mov r5, r6
	mov fp, r6
	str r6, [sp, #0x14]
	bl GsiLargeIntTimerEnter
	mov r0, r6
	add sb, sp, #0x218
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r8, #0x10
_022F6B84:
	stmia sb!, {r0, r1, r2, r3}
	stmia sb!, {r0, r1, r2, r3}
	subs r8, r8, #1
	bne _022F6B84
	mov r0, #0
	add sb, sp, #0x18
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r8, #0x10
_022F6BAC:
	stmia sb!, {r0, r1, r2, r3}
	stmia sb!, {r0, r1, r2, r3}
	subs r8, r8, #1
	bne _022F6BAC
	cmp r4, #1
	mov sb, #1
	ble _022F6C44
	mov r0, #0
_022F6BCC:
	mov sl, #0
	cmp sb, #0
	ble _022F6C18
	add r1, sp, #0x18
	add ip, r1, sb, lsl #2
	add r3, r7, sb, lsl #2
_022F6BE4:
	ldr r8, [ip, sl, lsl #2]
	ldr r2, [r3, #4]
	add r1, r7, sl, lsl #2
	ldr r1, [r1, #4]
	mov lr, #0
	umlal r8, lr, r2, r1
	adds r1, r6, r8
	str r1, [ip, sl, lsl #2]
	adc r6, r5, lr
	mov r5, #0
	add sl, sl, #1
	cmp sl, sb
	blt _022F6BE4
_022F6C18:
	cmp r5, #0
	cmpeq r6, r0
	beq _022F6C38
	add r2, sb, sl
	add r1, sp, #0x18
	str r6, [r1, r2, lsl #2]
	mov r6, r5
	mov r5, #0
_022F6C38:
	add sb, sb, #1
	cmp sb, r4
	blt _022F6BCC
_022F6C44:
	mov r1, r4, lsl #1
	cmp r1, #0
	mov r8, #0
	ble _022F6C8C
	mov r2, r8
	mov r3, #1
	add r5, sp, #0x18
_022F6C60:
	ldr r6, [r5, r8, lsl #2]
	and r0, r6, #0x80000000
	cmp r0, #0x80000000
	moveq sb, r3
	add r0, fp, r6, lsl #1
	movne sb, r2
	str r0, [r5, r8, lsl #2]
	add r8, r8, #1
	mov fp, sb
	cmp r8, r1
	blt _022F6C60
_022F6C8C:
	cmp r4, #0
	mov r8, #0
	ble _022F6CC8
	mov r6, r8
	add r2, sp, #0x218
_022F6CA0:
	add r0, r7, r8, lsl #2
	ldr r5, [r0, #4]
	add r8, r8, #1
	umull r0, r3, r5, r5
	str r0, [r2, r6, lsl #2]
	add r0, r2, r6, lsl #2
	str r3, [r0, #4]
	cmp r8, r4
	add r6, r6, #2
	blt _022F6CA0
_022F6CC8:
	add r2, sp, #0x218
	str r1, [sp, #0x14]
	add r0, sp, #0x14
	str r2, [sp]
	str r0, [sp, #4]
	mov r4, #0x80
	add r0, sp, #0x18
	mov r3, r1
	str r4, [sp, #8]
	bl GsiLargeIntAdd
	ldr r0, [sp, #0x10]
	ldr r2, [sp, #0xc]
	str r0, [sp]
	ldr r1, [sp, #0x14]
	add r0, sp, #0x218
	mov r3, #0
	bl GsiLargeIntDiv
	mov r4, r0
	mov r0, #7
	bl GsiLargeIntTimerExit
	mov r0, r4
	add sp, sp, #0x18
	add sp, sp, #0x400
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GsLargeIntSquareMod

	arm_func_start GsLargeIntPowerMod
GsLargeIntPowerMod: ; 0x022F6D28
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x28
	sub sp, sp, #0x800
	mov r6, r0
	mov r0, #8
	mov r5, r1
	mov r4, r2
	mov r8, r3
	bl GsiLargeIntTimerEnter
	mov r0, #0
	add sb, sp, #0x700
	add sb, sb, #0x24
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r7, #8
_022F6D68:
	stmia sb!, {r0, r1, r2, r3}
	stmia sb!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022F6D68
	str r0, [sb]
	mov r0, #0
	add sb, sp, #0x620
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r7, #8
_022F6D94:
	stmia sb!, {r0, r1, r2, r3}
	stmia sb!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022F6D94
	str r0, [sb]
	mov r0, #0
	add sb, sp, #0x500
	add sb, sb, #0x1c
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r7, #8
_022F6DC4:
	stmia sb!, {r0, r1, r2, r3}
	stmia sb!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022F6DC4
	str r0, [sb]
	mov r0, #0
	add sb, sp, #0x400
	add sb, sb, #0x18
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r7, #8
_022F6DF4:
	stmia sb!, {r0, r1, r2, r3}
	stmia sb!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022F6DF4
	str r0, [sb]
	mov r0, #0
	add sb, sp, #0x314
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r7, #8
_022F6E20:
	stmia sb!, {r0, r1, r2, r3}
	stmia sb!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022F6E20
	str r0, [sb]
	add r0, sp, #0x210
	mov r1, r6
	mov r2, #0x104
	bl memcpy
	add r0, sp, #0x10c
	mov r1, r5
	mov r2, #0x104
	bl memcpy
	add r0, sp, #8
	mov r1, r4
	mov r2, #0x104
	bl memcpy
	add r0, sp, #0x210
	bl GsiLargeIntStripLeadingZeroes
	add r0, sp, #0x10c
	bl GsiLargeIntStripLeadingZeroes
	add r0, sp, #8
	bl GsiLargeIntStripLeadingZeroes
	ldr r3, [sp, #8]
	cmp r3, #0
	bne _022F6EA8
	mov r1, #0
	mov r0, #8
	str r1, [r8]
	bl GsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F6EA8:
	cmp r3, #1
	ldreq r0, [sp, #0xc]
	cmpeq r0, #1
	bne _022F6EDC
	mov r1, #0
	str r1, [r8]
	mov r0, #8
	str r1, [r8, #4]
	bl GsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F6EDC:
	ldr r0, [sp, #0x10c]
	cmp r0, #0
	bne _022F6F0C
	mov r1, #1
	str r1, [r8]
	mov r0, #8
	str r1, [r8, #4]
	bl GsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F6F0C:
	ldr r0, [sp, #0xc]
	tst r0, #1
	bne _022F6F3C
	mov r1, #0
	str r1, [r8]
	mov r0, #8
	str r1, [r8, #4]
	bl GsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F6F3C:
	ldr r1, [sp, #0x210]
	add r0, sp, #0x214
	add r2, sp, #0xc
	bl GsiLargeIntCompare
	mvn r1, #0
	cmp r0, r1
	beq _022F6F6C
	add r0, sp, #0x210
	add r1, sp, #8
	mov r3, r0
	mov r2, #0
	bl GsLargeIntDiv
_022F6F6C:
	ldr r0, [sp, #0x210]
	cmp r0, #0
	bne _022F6F9C
	mov r1, #0
	str r1, [r8]
	mov r0, #8
	str r1, [r8, #4]
	bl GsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F6F9C:
	ldr r1, [sp, #0x10c]
	add r0, sp, #0x110
	sub r5, r1, #1
	ldr r0, [r0, r5, lsl #2]
	mov r4, #0x20
	tst r0, #0x80000000
	bne _022F6FD8
	add r0, sp, #0x10c
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #4]
	mov r2, #1
_022F6FC8:
	sub r4, r4, #1
	sub r1, r4, #1
	tst r0, r2, lsl r1
	beq _022F6FC8
_022F6FD8:
	mov r0, #0
	add r6, sp, #0x700
	add r4, r4, r5, lsl #5
	add r6, r6, #0x24
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r5, #8
_022F6FF8:
	stmia r6!, {r0, r1, r2, r3}
	stmia r6!, {r0, r1, r2, r3}
	subs r5, r5, #1
	bne _022F6FF8
	ldr r1, [sp, #8]
	str r0, [r6]
	add r3, r1, #1
	cmp r3, #0x40
	str r3, [sp, #0x724]
	addhi sp, sp, #0x28
	addhi sp, sp, #0x800
	movhi r0, #0
	ldmhiia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r2, sp, #0x700
	add r2, r2, #0x28
	add r0, sp, #8
	add r1, sp, #4
	sub r3, r3, #1
	mov r5, #1
	str r5, [r2, r3, lsl #2]
	bl GsiLargeIntInverseMod
	add r0, sp, #0x700
	add r0, r0, #0x24
	add r1, sp, #8
	add r3, sp, #0x620
	mov r2, #0
	bl GsLargeIntDiv
	cmp r0, #0
	bne _022F7084
	mov r0, #8
	bl GsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F7084:
	add r2, sp, #0x500
	add r0, sp, #0x620
	add r1, sp, #8
	add r2, r2, #0x1c
	bl GsLargeIntSquareMod
	cmp r0, #0
	bne _022F70B8
	mov r0, #8
	bl GsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F70B8:
	add r1, sp, #0x314
	str r1, [sp]
	add r1, sp, #0x500
	ldr r3, [sp, #4]
	add r0, sp, #0x210
	add r1, r1, #0x1c
	add r2, sp, #8
	bl GsiLargeIntMultM
	cmp r0, #0
	bne _022F70F8
	mov r0, #8
	bl GsiLargeIntTimerExit
	add sp, sp, #0x28
	add sp, sp, #0x800
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F70F8:
	add r1, sp, #0x620
	mov r0, r8
	mov r2, #0x104
	bl memcpy
	subs r7, r4, #1
	bmi _022F7170
	add sb, sp, #0x314
	add r6, sp, #8
	add r4, sp, #0x10c
_022F711C:
	str r8, [sp]
	ldr r3, [sp, #4]
	mov r0, r8
	mov r1, r8
	mov r2, r6
	bl GsiLargeIntMultM
	mov r0, r7, lsr #5
	add r0, r4, r0, lsl #2
	ldr r0, [r0, #4]
	and r1, r7, #0x1f
	and r0, r0, r5, lsl r1
	cmp r0, r5, lsl r1
	bne _022F7168
	str r8, [sp]
	ldr r3, [sp, #4]
	mov r0, r8
	mov r1, sb
	mov r2, r6
	bl GsiLargeIntMultM
_022F7168:
	subs r7, r7, #1
	bpl _022F711C
_022F7170:
	mov r0, #1
	str r0, [sp, #0x418]
	str r0, [sp, #0x41c]
	str r8, [sp]
	add r1, sp, #0x400
	ldr r3, [sp, #4]
	add r1, r1, #0x18
	add r2, sp, #8
	mov r0, r8
	bl GsiLargeIntMultM
	mov r0, #8
	bl GsiLargeIntTimerExit
	mov r0, #1
	add sp, sp, #0x28
	add sp, sp, #0x800
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end GsLargeIntPowerMod

	arm_func_start GsiLargeIntMultM
GsiLargeIntMultM: ; 0x022F71B0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x218
	mov r6, r0
	mov r0, #0
	mov r5, r1
	ldr r1, [sp, #0x240]
	mov r4, r2
	str r3, [sp, #0xc]
	str r0, [sp, #0x14]
	str r1, [sp, #0x240]
	ldr r1, [r4]
	add r8, sp, #0x18
	str r1, [sp, #0x10]
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r7, #0x10
_022F71F4:
	stmia r8!, {r0, r1, r2, r3}
	stmia r8!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022F71F4
	add r1, sp, #0x18
	add r0, sp, #0x14
	str r1, [sp]
	str r0, [sp, #4]
	mov r0, #0x80
	str r0, [sp, #8]
	ldr r1, [r6]
	ldr r3, [r5]
	add r0, r6, #4
	add r2, r5, #4
	bl GsiLargeIntMult
	cmp r0, #0
	addeq sp, sp, #0x218
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r6, [r4]
	ldr r0, [sp, #0x14]
	add r2, sp, #0x18
	sub r3, r6, #1
	add r1, r4, #4
	cmp r0, r6, lsl #1
	add fp, r2, r3, lsl #2
	add r5, r1, r3, lsl #2
	bhs _022F7284
	rsb r1, r0, r6, lsl #1
	add r0, r2, r0, lsl #2
	mov r2, r1, lsl #2
	mov r1, #0
	bl memset
	ldr r0, [r4]
	mov r0, r0, lsl #1
	str r0, [sp, #0x14]
_022F7284:
	add lr, sp, #0x18
	cmp lr, fp
	bhi _022F735C
_022F7290:
	ldr r1, [lr]
	ldr r0, [sp, #0xc]
	add r6, r4, #4
	umull sb, r1, r0, r1
	mov sl, #0
	cmp r6, r5
	mov r7, lr
	mov r8, sl
	cmpls r6, r5
	bhi _022F72EC
	mov r0, sl
_022F72BC:
	ldr r1, [r6], #4
	ldr ip, [r7]
	umull r3, r2, sb, r1
	adds r3, ip, r3
	mla r2, sb, r0, r2
	mla r2, r8, r1, r2
	adc r1, r2, #0
	adds sl, sl, r3
	str sl, [r7], #4
	adc sl, r1, #0
	cmp r6, r5
	bls _022F72BC
_022F72EC:
	ldr r0, [sp, #0x14]
	mov r3, #0
	add r1, sp, #0x18
	sub r0, r0, #1
	add r2, r1, r0, lsl #2
	mov r8, r3
	mov r1, r3
	mov r0, r3
	b _022F7320
_022F7310:
	ldr r6, [r7]
	adds sl, r6, sl
	str sl, [r7], #4
	adc sl, r3, #0
_022F7320:
	cmp r8, r1
	cmpeq sl, r0
	beq _022F7334
	cmp r7, r2
	bls _022F7310
_022F7334:
	cmp r8, #0
	cmpeq sl, #0
	beq _022F7350
	ldr r0, [sp, #0x14]
	str sl, [r7]
	add r0, r0, #1
	str r0, [sp, #0x14]
_022F7350:
	add lr, lr, #4
	cmp lr, fp
	bls _022F7290
_022F735C:
	ldr r0, [sp, #0x10]
	add r1, sp, #0x18
	add r5, r1, r0, lsl #2
	ldr r2, [sp, #0x14]
	ldr r1, [sp, #0x10]
	ldr r3, [r4]
	sub r1, r2, r1
	mov r0, r5
	add r2, r4, #4
	bl GsiLargeIntCompare
	mvn r1, #0
	cmp r0, r1
	beq _022F740C
	ldr r0, [sp, #0x240]
	ldr r3, [sp, #0x10]
	add r0, r0, #4
	str r0, [sp]
	ldr r0, [sp, #0x240]
	mov r2, r5
	str r0, [sp, #4]
	ldr r6, [sp, #0x14]
	ldr r1, [r4]
	add r0, r4, #4
	sub r3, r6, r3
	bl GsiLargeIntSub
	cmp r0, #0
	bne _022F746C
	mov r0, #0
	add r5, sp, #0x18
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r4, #0x10
_022F73E0:
	stmia r5!, {r0, r1, r2, r3}
	stmia r5!, {r0, r1, r2, r3}
	subs r4, r4, #1
	bne _022F73E0
	ldr r0, [sp, #0x240]
	mov r1, #0
	mov r2, #0x104
	bl memset
	add sp, sp, #0x218
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F740C:
	ldr r0, [sp, #0x240]
	mov r1, #0
	mov r2, #0x104
	bl memset
	ldr r1, [r4]
	ldr r0, [sp, #0x240]
	add r3, sp, #0x18
	str r1, [r0], #4
	ldr r2, [sp, #0x14]
	ldr r1, [sp, #0x10]
	sub r2, r2, r1
	add r1, r3, r1, lsl #2
	mov r2, r2, lsl #2
	bl memcpy
	mov r0, #0
	add r5, sp, #0x18
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r4, #0x10
_022F745C:
	stmia r5!, {r0, r1, r2, r3}
	stmia r5!, {r0, r1, r2, r3}
	subs r4, r4, #1
	bne _022F745C
_022F746C:
	mov r0, #1
	add sp, sp, #0x218
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GsiLargeIntMultM

	arm_func_start GsiLargeIntInverseMod
GsiLargeIntInverseMod: ; 0x022F7478
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov r3, #2
	mov r2, #0
	ldr r5, [r0, #4]
	mov r0, r2
	mov lr, r3
	mov ip, #1
	mov r4, r2
	mvn r6, #0
_022F749C:
	umull sl, sb, r5, ip
	mla sb, r5, r0, sb
	mov r7, r2, lsl #1
	adds r8, r6, r3, lsl #1
	and r8, sl, r8
	orr r7, r7, r3, lsr #31
	adc r7, r7, r6
	mla sb, r4, ip, sb
	and r7, sb, r7
	cmp r2, r7
	cmpeq r3, r8
	bhs _022F74D4
	adds ip, ip, r3
	adc r0, r0, r2
_022F74D4:
	mov r2, r2, lsl #1
	add lr, lr, #1
	orr r2, r2, r3, lsr #31
	cmp lr, #0x20
	mov r3, r3, lsl #1
	bls _022F749C
	subs r0, r3, ip
	str r0, [r1]
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end GsiLargeIntInverseMod

	arm_func_start GsLargeIntReverseBytes
GsLargeIntReverseBytes: ; 0x022F74FC
	ldr r1, [r0]
	add r2, r0, #4
	add r0, r2, r1, lsl #2
	cmp r1, #0
	sub r3, r0, #1
	moveq r0, #1
	bxeq lr
	cmp r2, r3
	bhs _022F7538
_022F7520:
	ldrsb r0, [r3]
	ldrsb r1, [r2]
	strb r0, [r2], #1
	strb r1, [r3], #-1
	cmp r2, r3
	blo _022F7520
_022F7538:
	mov r0, #1
	bx lr
	arm_func_end GsLargeIntReverseBytes

	arm_func_start GsLargeIntSetFromMemoryStream
GsLargeIntSetFromMemoryStream: ; 0x022F7540
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r2
	and r3, r5, #3
	mov r4, r0
	rsb r0, r3, #4
	mov ip, #0
	add r3, r4, #4
	and r0, r0, #3
	add r0, r3, r0
	str ip, [r4, #4]
	bl memcpy
	add r0, r5, #3
	mov r1, r0, lsr #2
	mov r0, r4
	str r1, [r4]
	bl GsLargeIntReverseBytes
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GsLargeIntSetFromMemoryStream

	arm_func_start GsLargeIntWriteToMemoryStream
GsLargeIntWriteToMemoryStream: ; 0x022F7584
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x104
	mov r2, r0
	mov r4, r1
	mov r1, r2
	add r0, sp, #0
	mov r2, #0x104
	bl memcpy
	add r0, sp, #0
	bl GsLargeIntReverseBytes
	ldr r2, [sp]
	add r1, sp, #4
	mov r0, r4
	mov r2, r2, lsl #2
	bl memcpy
	mov r0, #1
	add sp, sp, #0x104
	ldmia sp!, {r3, r4, pc}
	arm_func_end GsLargeIntWriteToMemoryStream

