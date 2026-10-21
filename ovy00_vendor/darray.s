	.include "asm/macros.inc"
	.include "include/darray.inc"

	.text

	arm_func_start FreeElement
FreeElement: ; 0x022F4688
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r2, [r4, #0x10]
	cmp r2, #0
	ldmeqia sp!, {r4, pc}
	bl ArrayNth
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
	bl ArrayNth
	ldr r2, [r5, #8]
	mov r1, r4
	bl memcpy
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SetElement

	arm_func_start ArrayNew
ArrayNew: ; 0x022F4700
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r0, #0x18
	mov r5, r2
	bl gsimalloc__cfg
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
	bl gsimalloc__cfg
_022F474C:
	str r0, [r4, #0x14]
	mov r0, r4
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end ArrayNew

	arm_func_start ArrayFree
ArrayFree: ; 0x022F4758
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
	bl gsifree__cfg
	mov r0, r5
	bl gsifree__cfg
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end ArrayFree

	arm_func_start ArrayLength
ArrayLength: ; 0x022F47A0
	ldr r0, [r0]
	bx lr
	arm_func_end ArrayLength

	arm_func_start ArrayNth
ArrayNth: ; 0x022F47A8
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
	arm_func_end ArrayNth

	arm_func_start ArrayAppend
ArrayAppend: ; 0x022F47D4
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r2, [r0]
	bl ArrayInsertAt_Gsi
	ldmia sp!, {r3, pc}
	arm_func_end ArrayAppend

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
	bl ArrayNth
	mov r7, r0
	mov r0, r6
	mov r1, r4
	bl ArrayNth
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

	arm_func_start ArrayInsertSorted
ArrayInsertSorted: ; 0x022F4870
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
	arm_func_end ArrayInsertSorted

	arm_func_start ArrayRemoveAt_Gsi
ArrayRemoveAt_Gsi: ; 0x022F48C4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	ldr r2, [r4]
	mov r7, r1
	sub r6, r2, #1
	cmp r7, r6
	bge _022F490C
	bl ArrayNth
	mov r5, r0
	mov r0, r4
	add r1, r7, #1
	bl ArrayNth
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

	arm_func_start ArrayDeleteAt
ArrayDeleteAt: ; 0x022F491C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl FreeElement
	mov r0, r5
	mov r1, r4
	bl ArrayRemoveAt_Gsi
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end ArrayDeleteAt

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
	bl ArrayNth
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
	bl ArrayNth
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
	bl ArrayNth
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
	bl ArrayNth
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
	bl ArrayDeleteAt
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

