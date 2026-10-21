	.include "asm/macros.inc"
	.include "include/ghttpPost.inc"

	.text

	arm_func_start ghiFreePost
ghiFreePost: ; 0x022FC1F8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4]
	bl ArrayFree
	mov r0, r4
	bl gsifree__cfg
	ldmia sp!, {r4, pc}
	arm_func_end ghiFreePost

	arm_func_start GhiPostGetContentType
GhiPostGetContentType: ; 0x022FC214
	ldr r1, [r0, #0x160]
	cmp r1, #0
	ldreq r0, _022FC258 ; =ov00_0231A8DC
	bxeq lr
	ldr r0, [r1, #0x14]
	cmp r0, #0
	ldrne r0, _022FC25C ; =ov00_0231A8E0
	bxne lr
	ldr r0, [r1, #0xc]
	cmp r0, #0
	ldrne r0, _022FC260 ; =ov00_0231A8F4
	bxne lr
	ldr r0, [r1, #0x10]
	cmp r0, #0
	ldrne r0, _022FC264 ; =ov00_0231A938
	ldreq r0, _022FC268 ; =ov00_0231A944
	bx lr
	.align 2, 0
_022FC258: .word ov00_0231A8DC
_022FC25C: .word ov00_0231A8E0
_022FC260: .word ov00_0231A8F4
_022FC264: .word ov00_0231A938
_022FC268: .word ov00_0231A944
	arm_func_end GhiPostGetContentType

	arm_func_start GhiPostGetNoFilesContentLength
GhiPostGetNoFilesContentLength: ; 0x022FC26C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r5, [r0, #0x160]
	mov r8, #0
	ldr r0, [r5]
	bl ArrayLength
	movs r7, r0
	moveq r0, r8
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	cmp r7, #0
	mov r6, r8
	ble _022FC2F8
_022FC298:
	ldr r0, [r5]
	mov r1, r6
	bl ArrayNth
	mov r4, r0
	ldr r0, [r4]
	cmp r0, #0
	bne _022FC2D8
	ldr r0, [r4, #4]
	bl strlen
	ldr r1, [r4, #0xc]
	add r2, r8, r0
	ldr r0, [r4, #0x14]
	add r1, r2, r1
	add r0, r1, r0, lsl #1
	add r8, r0, #1
	b _022FC2EC
_022FC2D8:
	cmp r0, #3
	bne _022FC2EC
	ldr r0, [r4, #8]
	bl GsXmlWriterGetDataLength
	add r8, r8, r0
_022FC2EC:
	add r6, r6, #1
	cmp r6, r7
	blt _022FC298
_022FC2F8:
	sub r0, r7, #1
	add r0, r8, r0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end GhiPostGetNoFilesContentLength

	arm_func_start GhiPostGetHasFilesContentLength
GhiPostGetHasFilesContentLength: ; 0x022FC304
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	ldr r1, _022FC60C ; =ov00_023289C4
	str r0, [sp]
	ldr r2, [r1, #0x10]
	ldr r5, [r0, #0x160]
	cmp r2, #0
	mov r8, #0
	bne _022FC37C
	ldr r0, [r5, #0x14]
	cmp r0, #0
	beq _022FC34C
	mov r0, #0xc
	str r0, [r1, #0x10]
	str r0, [r1, #0xc]
	str r0, [r1, #8]
	stmia r1, {r0, r8}
	b _022FC37C
_022FC34C:
	ldr r0, _022FC610 ; =ov00_0231A968
	bl strlen
	ldr r1, _022FC60C ; =ov00_023289C4
	add r2, r0, #0x2f
	str r0, [r1, #0x10]
	str r2, [r1, #0xc]
	add r2, r0, #0x4c
	str r2, [r1, #8]
	mov r2, r8
	str r2, [r1]
	add r0, r0, #4
	str r0, [r1, #4]
_022FC37C:
	ldr r0, [r5]
	bl ArrayLength
	str r0, [sp, #8]
	cmp r0, #0
	mov r7, #0
	ble _022FC5F8
	ldr r4, _022FC60C ; =ov00_023289C4
_022FC398:
	ldr r0, [r5]
	mov r1, r7
	bl ArrayNth
	mov r6, r0
	ldr r0, [r6]
	cmp r0, #0
	bne _022FC3D4
	ldr r1, [r4, #0xc]
	ldr r0, [r6, #4]
	add r8, r8, r1
	bl strlen
	ldr r1, [r6, #0xc]
	add r0, r8, r0
	add r8, r0, r1
	b _022FC5E8
_022FC3D4:
	cmp r0, #1
	bne _022FC490
	ldr r1, [r4, #8]
	ldr r0, [r6, #4]
	add r8, r8, r1
	bl strlen
	add r8, r8, r0
	ldr r0, [r6, #0x10]
	bl strlen
	add r8, r8, r0
	ldr r0, [sp]
	mov r1, r7
	ldr r0, [r0, #0x164]
	bl ArrayNth
	ldr sb, [r0, #0xc]
	ldr sl, [r5, #0x14]
	add r8, r8, sb
	cmp sl, #0
	bne _022FC42C
	ldr r0, [r6, #0xc]
	bl strlen
	add r8, r8, r0
_022FC42C:
	cmp sl, #0
	beq _022FC5E8
	ldr r0, [r6, #4]
	bl strlen
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	addne r8, r8, r0
	ldr r0, [r6, #0x10]
	bl strlen
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	mov r1, sb, lsr #0x1f
	addne r8, r8, r0
	rsb r0, r1, sb, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	addne r8, r8, r0
	b _022FC5E8
_022FC490:
	cmp r0, #2
	bne _022FC544
	ldr r0, [r6, #4]
	ldr r1, [r4, #8]
	str r0, [sp, #4]
	add r8, r8, r1
	bl strlen
	ldr sl, [r6, #0x14]
	add r8, r8, r0
	mov r0, sl
	bl strlen
	ldr sb, [r5, #0x14]
	ldr fp, [r6, #0xc]
	add r0, r8, r0
	add r8, r0, fp
	cmp sb, #0
	bne _022FC4E0
	ldr r0, [r6, #0x10]
	bl strlen
	add r8, r8, r0
_022FC4E0:
	cmp sb, #0
	beq _022FC5E8
	ldr r0, [sp, #4]
	bl strlen
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	addne r8, r8, r0
	mov r0, sl
	bl strlen
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	mov r1, fp, lsr #0x1f
	addne r8, r8, r0
	rsb r0, r1, fp, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	addne r8, r8, r0
	b _022FC5E8
_022FC544:
	cmp r0, #3
	bne _022FC5DC
	ldr r1, [r4]
	ldr r0, [r6, #8]
	add r8, r8, r1
	bl GsXmlWriterGetDataLength
	add r8, r8, r0
	ldr r0, [r6, #8]
	bl GsXmlWriterGetDataLength
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	addne r8, r8, r0
	ldr r0, _022FC614 ; =ov00_0231A990
	bl strlen
	add r8, r8, r0
	ldr r0, _022FC614 ; =ov00_0231A990
	bl strlen
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	addne r8, r8, r0
	ldr r0, _022FC618 ; =ov00_0231A998
	bl strlen
	add r8, r8, r0
	ldr r0, _022FC618 ; =ov00_0231A998
	bl strlen
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	addne r8, r8, r0
	b _022FC5E8
_022FC5DC:
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FC5E8:
	ldr r0, [sp, #8]
	add r7, r7, #1
	cmp r7, r0
	blt _022FC398
_022FC5F8:
	ldr r0, _022FC60C ; =ov00_023289C4
	ldr r0, [r0, #4]
	add r0, r8, r0
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022FC60C: .word ov00_023289C4
_022FC610: .word ov00_0231A968
_022FC614: .word ov00_0231A990
_022FC618: .word ov00_0231A998
	arm_func_end GhiPostGetHasFilesContentLength

	arm_func_start GhiPostGetContentLength
GhiPostGetContentLength: ; 0x022FC61C
	stmdb sp!, {r3, lr}
	ldr r1, [r0, #0x160]
	cmp r1, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r1, [r1, #0xc]
	cmp r1, #0
	beq _022FC644
	bl GhiPostGetHasFilesContentLength
	ldmia sp!, {r3, pc}
_022FC644:
	bl GhiPostGetNoFilesContentLength
	ldmia sp!, {r3, pc}
	arm_func_end GhiPostGetContentLength

	arm_func_start GhiPostStateInit
GhiPostStateInit: ; 0x022FC64C
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r1, [r4]
	mvn r0, #0
	ldr r1, [r1]
	str r0, [r4, #4]
	cmp r1, #0
	beq _022FC6D4
	cmp r1, #1
	bne _022FC6C4
	ldr r0, [r4, #8]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	mov r1, #0
	mov r2, #2
	bl fseek
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r4, pc}
	ldr r0, [r4, #8]
	bl ftell
	mvn r1, #0
	str r0, [r4, #0xc]
	cmp r0, r1
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #8]
	bl rewind
	b _022FC6D4
_022FC6C4:
	cmp r1, #2
	cmpne r1, #3
	movne r0, #0
	ldmneia sp!, {r4, pc}
_022FC6D4:
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end GhiPostStateInit

	arm_func_start GhiPostStateCleanup
GhiPostStateCleanup: ; 0x022FC6DC
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4]
	ldr r0, [r0]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r0, #1
	ldmneia sp!, {r4, pc}
	ldr r0, [r4, #8]
	cmp r0, #0
	beq _022FC70C
	bl fclose
_022FC70C:
	mov r0, #0
	str r0, [r4, #8]
	ldmia sp!, {r4, pc}
	arm_func_end GhiPostStateCleanup

	arm_func_start GhiPostInitState
GhiPostInitState: ; 0x022FC718
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x10
	mov r4, r0
	ldr r0, [r4, #0x160]
	cmp r0, #0
	addeq sp, sp, #0x10
	mov r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	str r0, [r4, #0x168]
	str r0, [r4, #0x16c]
	str r0, [r4, #0x170]
	str r0, [r4, #0x180]
	ldr r0, [r4, #0x160]
	ldr r0, [r0, #4]
	str r0, [r4, #0x174]
	ldr r0, [r4, #0x160]
	ldr r0, [r0, #8]
	str r0, [r4, #0x178]
	ldr r0, [r4, #0x160]
	ldr r0, [r0]
	bl ArrayLength
	mov r8, r0
	mov r1, r8
	mov r0, #0x10
	mov r2, #0
	bl ArrayNew
	cmp r0, #0
	str r0, [r4, #0x164]
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	cmp r8, #0
	mov r7, #0
	ble _022FC82C
	add r6, sp, #0
	mov r5, r7
_022FC7A8:
	ldr r0, [r4, #0x160]
	mov r1, r7
	ldr r0, [r0]
	bl ArrayNth
	str r5, [r6]
	str r0, [sp]
	mov r0, r6
	str r5, [r6, #4]
	str r5, [r6, #8]
	str r5, [r6, #0xc]
	bl GhiPostStateInit
	cmp r0, #0
	bne _022FC814
	subs r7, r7, #1
	bmi _022FC7FC
_022FC7E4:
	ldr r0, [r4, #0x164]
	mov r1, r7
	bl ArrayNth
	bl GhiPostStateCleanup
	subs r7, r7, #1
	bpl _022FC7E4
_022FC7FC:
	ldr r0, [r4, #0x164]
	bl ArrayFree
	mov r0, #0
	add sp, sp, #0x10
	str r0, [r4, #0x164]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022FC814:
	ldr r0, [r4, #0x164]
	mov r1, r6
	bl ArrayAppend
	add r7, r7, #1
	cmp r7, r8
	blt _022FC7A8
_022FC82C:
	mov r0, r4
	bl GhiPostGetContentLength
	str r0, [r4, #0x170]
	ldr r0, [r4, #0x160]
	ldr r0, [r0, #0x10]
	cmp r0, #1
	moveq r0, #1
	movne r0, #0
	str r0, [r4, #0x17c]
	mov r0, #1
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end GhiPostInitState

	arm_func_start GhiPostCleanupState
GhiPostCleanupState: ; 0x022FC85C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r0, [r6, #0x164]
	cmp r0, #0
	beq _022FC8B0
	bl ArrayLength
	mov r5, r0
	cmp r5, #0
	mov r4, #0
	ble _022FC8A0
_022FC884:
	ldr r0, [r6, #0x164]
	mov r1, r4
	bl ArrayNth
	bl GhiPostStateCleanup
	add r4, r4, #1
	cmp r4, r5
	blt _022FC884
_022FC8A0:
	ldr r0, [r6, #0x164]
	bl ArrayFree
	mov r0, #0
	str r0, [r6, #0x164]
_022FC8B0:
	ldr r0, [r6, #0x160]
	cmp r0, #0
	ldrne r1, [r0, #0x18]
	cmpne r1, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	bl ghiFreePost
	mov r0, #0
	str r0, [r6, #0x160]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end GhiPostCleanupState

