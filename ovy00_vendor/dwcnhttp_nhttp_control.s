	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_control.inc"

	.text

	arm_local_func_start addHdrList
addHdrList: ; 0x022F1424
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov sb, r0
	ldr sl, [sb]
	mov r8, r1
	mov r7, r2
	mov r6, r3
	cmp sl, #0
	mov r4, #0
	beq _022F14A0
	ldr r1, [sl, #8]
	mov r0, r8
	mov r5, sl
	bl NHTTPi_compareToken
	cmp r0, #0
	beq _022F149C
	ldr r5, [sl, #4]
	ldr r0, [sb]
	cmp r5, r0
	beq _022F14A0
_022F1470:
	ldr r1, [r5, #8]
	mov r0, r8
	bl NHTTPi_compareToken
	cmp r0, #0
	moveq r4, #1
	beq _022F14A0
	ldr r5, [r5, #4]
	ldr r0, [sb]
	cmp r5, r0
	bne _022F1470
	b _022F14A0
_022F149C:
	mov r4, #1
_022F14A0:
	cmp r4, #0
	strne r7, [r5, #0xc]
	bne _022F152C
	ldr r1, _022F1534 ; =NHTTPi_alloc
	mov r0, r6
	ldr r2, [r1]
	mov r1, #4
	blx r2
	cmp r0, #0
	bne _022F14DC
	ldr r0, _022F1538 ; =NHTTPi_error
	mov r1, #1
	str r1, [r0]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022F14DC:
	str r8, [r0, #8]
	str r7, [r0, #0xc]
	mov r1, #0
	str r1, [r0, #0x10]
	str r1, [r0, #0x14]
	ldr r1, [sb]
	cmp r1, #0
	streq r0, [r0, #4]
	streq r0, [r0]
	streq r0, [sb]
	beq _022F152C
	ldr r1, [r1]
	str r1, [r0]
	ldr r1, [sb]
	str r1, [r0, #4]
	ldr r1, [sb]
	ldr r1, [r1]
	str r0, [r1, #4]
	ldr r1, [sb]
	str r0, [r1]
_022F152C:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F1534: .word NHTTPi_alloc
_022F1538: .word NHTTPi_error
	arm_func_end addHdrList

	arm_func_start NHTTPi_getHdrFromList
NHTTPi_getHdrFromList: ; 0x022F153C
	ldr r3, [r0]
	cmp r3, #0
	beq _022F1578
	ldr r2, [r3]
	cmp r3, r2
	moveq r1, #0
	streq r1, [r0]
	beq _022F1578
	ldr r1, [r3, #4]
	str r1, [r2, #4]
	ldr r2, [r3]
	ldr r1, [r3, #4]
	str r2, [r1]
	ldr r1, [r3, #4]
	str r1, [r0]
_022F1578:
	mov r0, r3
	bx lr
	arm_func_end NHTTPi_getHdrFromList

	arm_local_func_start incAscii
incAscii: ; 0x022F1580
	add r0, r0, #1
	and r0, r0, #0xff
	cmp r0, #0x7b
	moveq r0, #0x30
	beq _022F15A8
	cmp r0, #0x5b
	moveq r0, #0x61
	beq _022F15A8
	cmp r0, #0x3a
	moveq r0, #0x41
_022F15A8:
	mov r0, r0, lsl #0x18
	mov r0, r0, asr #0x18
	bx lr
	arm_func_end incAscii

	arm_local_func_start checkTagPost
checkTagPost: ; 0x022F15B4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	mov sb, r1
	mov r8, r2
	mov r0, sb
	mov r1, r8
	add r2, sl, #0x46
	mov r3, #0x12
	bl NHTTPi_memfind
	cmp r0, #0
	movlt r0, #1
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r6, _022F1650 ; =NHTTPi_strMultipartBound + 0x13
	mov fp, #0x13
	mov r4, #0x12
_022F15F0:
	add r7, sl, fp
	ldrsb r5, [r7, #0x44]
_022F15F8:
	and r0, r5, #0xff
	bl incAscii
	mov r5, r0
	strb r5, [r7, #0x44]
	ldrsb r0, [r6]
	cmp r5, r0
	beq _022F1638
	mov r0, sb
	mov r1, r8
	mov r3, r4
	add r2, sl, #0x46
	bl NHTTPi_memfind
	cmp r0, #0
	bge _022F15F8
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F1638:
	sub fp, fp, #1
	cmp fp, #2
	sub r6, r6, #1
	bge _022F15F0
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F1650: .word NHTTPi_strMultipartBound + 0x13
	arm_func_end checkTagPost

	arm_func_start NHTTP_AddHeaderField
NHTTP_AddHeaderField: ; 0x022F1654
	stmdb sp!, {r3, lr}
	ldr r3, [r0]
	cmp r3, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	add r0, r0, #0x34
	mov r3, #0x18
	bl addHdrList
	ldmia sp!, {r3, pc}
	arm_func_end NHTTP_AddHeaderField

	arm_func_start NHTTP_AddPostDataAscii
NHTTP_AddPostDataAscii: ; 0x022F1678
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	ldr r0, [r8]
	mov r7, r1
	mov r6, r2
	mov r5, #0
	cmp r0, #0
	movne r0, r5
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	mov r0, r6
	bl NHTTPi_strlen
	mov r4, r0
	mov r0, r8
	mov r1, r6
	mov r2, r4
	bl checkTagPost
	cmp r0, #0
	beq _022F16E4
	mov r1, r7
	mov r2, r6
	add r0, r8, #0x38
	mov r3, #0x18
	bl addHdrList
	movs r5, r0
	ldrne r0, [r8, #0x38]
	ldrne r0, [r0]
	strne r4, [r0, #0x10]
_022F16E4:
	mov r0, r5
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end NHTTP_AddPostDataAscii

	arm_func_start NHTTP_SetCAChain
NHTTP_SetCAChain: ; 0x022F16EC
	ldr r3, [r0]
	cmp r3, #0
	movne r0, #0
	streq r1, [r0, #0x1c]
	streq r2, [r0, #0x18]
	moveq r0, #1
	bx lr
	arm_func_end NHTTP_SetCAChain
