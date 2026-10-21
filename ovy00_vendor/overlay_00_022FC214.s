	.include "asm/macros.inc"
	.include "include/overlay_00_022FC214.inc"

	.text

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

	arm_func_start GhiPostStringStateDoPosting
GhiPostStringStateDoPosting: ; 0x022FC8D4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r3, [r0]
	mov sl, r1
	ldr r2, [r3, #0xc]
	cmp r2, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sl, #0x160]
	ldr r0, [r1, #0xc]
	cmp r0, #0
	ldreq r0, [r1, #0x10]
	cmpeq r0, #0
	bne _022FC9F0
	ldr r0, [r3, #0x10]
	cmp r0, #0
	beq _022FC9F0
	ldr r0, _022FCA54 ; =ov00_023184A0
	ldr r8, [r3, #8]
	ldrb r2, [r0]
	ldrb r1, [r0, #1]
	mov r6, #0
	strb r2, [sp]
	strb r1, [sp, #1]
	ldrb r1, [r0, #2]
	ldrb r0, [r0, #3]
	strb r1, [sp, #2]
	strb r0, [sp, #3]
	ldr r0, [sl, #0x194]
	ldrsb r7, [r8]
	cmp r0, #0
	addeq sb, sl, #0x54
	addne sb, sl, #0x78
	cmp r7, #0
	beq _022FCA0C
	ldr r4, _022FCA58 ; =ov00_0231A9C4
	ldr r5, _022FCA5C ; =ov00_0231A898
	mov fp, #0x2b
_022FC968:
	mov r0, r5
	mov r1, r7
	bl strchr
	cmp r0, #0
	beq _022FC98C
	mov r0, sb
	mov r1, r7
	bl GhiAppendCharToBuffer
	b _022FC9DC
_022FC98C:
	cmp r7, #0x20
	bne _022FC9A4
	mov r0, sb
	mov r1, fp
	bl GhiAppendCharToBuffer
	b _022FC9DC
_022FC9A4:
	mov r0, r7, asr #3
	mov r2, r7, lsr #0x1f
	add r0, r7, r0, lsr #28
	rsb r1, r2, r7, lsl #28
	mov r3, r0, asr #4
	add r0, r2, r1, ror #28
	ldrsb r7, [r4, r3]
	ldrsb r3, [r4, r0]
	mov r0, sb
	add r1, sp, #0
	mov r2, #3
	strb r7, [sp, #1]
	strb r3, [sp, #2]
	bl ghiAppendDataToBuffer
_022FC9DC:
	add r6, r6, #1
	ldrsb r7, [r8, r6]
	cmp r7, #0
	bne _022FC968
	b _022FCA0C
_022FC9F0:
	ldr r1, [r3, #8]
	mov r0, sl
	bl GhiTrySendThenBuffer
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FCA0C:
	ldr r0, [sl, #0x194]
	cmp r0, #0
	bne _022FCA4C
	mov r0, sl
	bl GhiSendBufferedData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sl, #0x64]
	ldr r0, [sl, #0x60]
	cmp r1, r0
	bne _022FCA44
	add r0, sl, #0x54
	bl GhiResetBuffer
_022FCA44:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FCA4C:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022FCA54: .word ov00_023184A0
_022FCA58: .word ov00_0231A9C4
_022FCA5C: .word ov00_0231A898
	arm_func_end GhiPostStringStateDoPosting

	arm_func_start GhiPostXmlStateDoPosting
GhiPostXmlStateDoPosting: ; 0x022FCA60
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r2, [r0]
	add r0, sp, #0
	ldr r4, [r2, #8]
	mov r5, #0
	mov r6, r1
	strb r5, [r0]
	strb r5, [r0, #1]
	strb r5, [r0, #2]
	ldr r0, [r6, #0x160]
	ldr r0, [r0, #0x14]
	cmp r0, #0
	beq _022FCAB4
	mov r0, r4
	bl GsXmlWriterGetDataLength
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r5, r0, #4
	cmp r5, #4
	moveq r5, #0
_022FCAB4:
	ldr r0, [r6, #0x194]
	cmp r0, #0
	mov r0, r4
	bne _022FCB10
	bl GsXmlWriterGetData
	mov r7, r0
	mov r0, r4
	bl GsXmlWriterGetDataLength
	mov r2, r0
	mov r0, r6
	mov r1, r7
	bl GhiTrySendThenBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	add r1, sp, #0
	mov r0, r6
	mov r2, r5
	bl GhiTrySendThenBuffer
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FCB10:
	bl GsXmlWriterGetData
	mov r7, r0
	mov r0, r4
	bl GsXmlWriterGetDataLength
	mov r2, r0
	mov r1, r7
	add r0, r6, #0x78
	bl ghiAppendDataToBuffer
	cmp r0, #0
	beq _022FCB68
	add r1, sp, #0
	mov r2, r5
	add r0, r6, #0x78
	bl ghiAppendDataToBuffer
	cmp r0, #0
	beq _022FCB68
	ldr r1, [r6, #0x7c]
	ldr r2, [r6, #0x84]
	add r0, r6, #0x54
	bl GhiEncryptDataToBuffer
	cmp r0, #0
	bne _022FCB70
_022FCB68:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FCB70:
	add r0, r6, #0x78
	bl GhiResetBuffer
	mov r0, r6
	bl GhiSendBufferedData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r6, #0x64]
	ldr r0, [r6, #0x60]
	cmp r1, r0
	bne _022FCBA4
	add r0, r6, #0x54
	bl GhiResetBuffer
_022FCBA4:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GhiPostXmlStateDoPosting

	arm_func_start GhiPostFileDiskStateDoPosting
GhiPostFileDiskStateDoPosting: ; 0x022FCBAC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #4
	sub sp, sp, #0x1000
	mov r8, r0
	mov r7, r1
	add r6, sp, #3
	mov r5, #1
	mov r4, #0x1000
_022FCBCC:
	ldr r3, [r8, #8]
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl fread
	mov r2, r0
	cmp r2, #0
	bgt _022FCC0C
	mov r0, #1
	add sp, sp, #4
	str r0, [r7, #0x120]
	mov r0, #0xe
	str r0, [r7, #0x3c]
	add sp, sp, #0x1000
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022FCC0C:
	ldr r0, [r8, #4]
	add r1, r0, r2
	str r1, [r8, #4]
	ldr r0, [r8, #0xc]
	cmp r1, r0
	ble _022FCC44
	mov r0, #1
	add sp, sp, #4
	str r0, [r7, #0x120]
	mov r0, #0xe
	str r0, [r7, #0x3c]
	add sp, sp, #0x1000
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022FCC44:
	mov r0, r7
	mov r1, r6
	bl GhiTrySendThenBuffer
	cmp r0, #0
	addeq sp, sp, #4
	addeq sp, sp, #0x1000
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r2, [r8, #4]
	ldr r1, [r8, #0xc]
	cmp r2, r1
	bne _022FCCE8
	ldr r0, [r7, #0x160]
	ldr r0, [r0, #0x14]
	cmp r0, #0
	beq _022FCCD8
	add r1, sp, #0
	mov r0, #0
	strb r0, [r1]
	strb r0, [r1, #1]
	strb r0, [r1, #2]
	ldr r0, [r8, #0xc]
	mov r2, r0, lsr #0x1f
	rsb r0, r2, r0, lsl #30
	add r0, r2, r0, ror #30
	rsb r2, r0, #4
	cmp r2, #4
	beq _022FCCD8
	cmp r2, #0
	ble _022FCCD8
	mov r0, r7
	bl GhiTrySendThenBuffer
	cmp r0, #0
	addeq sp, sp, #4
	addeq sp, sp, #0x1000
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022FCCD8:
	add sp, sp, #4
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022FCCE8:
	cmp r0, #1
	beq _022FCBCC
	mov r0, #2
	add sp, sp, #4
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	arm_func_end GhiPostFileDiskStateDoPosting

	arm_func_start GhiPostFileMemoryStateDoPosting
GhiPostFileMemoryStateDoPosting: ; 0x022FCD00
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	mov r5, r0
	ldr r2, [r5]
	mov r4, r1
	ldr r7, [r2, #0xc]
	cmp r7, #0
	addeq sp, sp, #8
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r4, #0x194]
	cmp r0, #0
	bne _022FCE00
	mvn r6, #0
_022FCD38:
	ldr r3, [r5, #4]
	ldr r1, [r2, #8]
	mov r0, r4
	add r1, r1, r3
	sub r2, r7, r3
	bl GhiDoSend
	cmp r0, r6
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r5, #4]
	add r1, r1, r0
	str r1, [r5, #4]
	ldr r2, [r5]
	ldr r7, [r2, #0xc]
	cmp r7, r1
	bne _022FCDEC
	ldr r0, [r4, #0x160]
	ldr r0, [r0, #0x14]
	cmp r0, #0
	beq _022FCDE0
	add r1, sp, #3
	mov r0, #0
	strb r0, [r1]
	strb r0, [r1, #1]
	strb r0, [r1, #2]
	ldr r0, [r5]
	ldr r0, [r0, #0xc]
	mov r2, r0, lsr #0x1f
	rsb r0, r2, r0, lsl #30
	add r0, r2, r0, ror #30
	rsb r2, r0, #4
	cmp r2, #4
	beq _022FCDE0
	cmp r2, #0
	ble _022FCDE0
	mov r0, r4
	bl GhiTrySendThenBuffer
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022FCDE0:
	add sp, sp, #8
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FCDEC:
	cmp r0, #0
	bne _022FCD38
	add sp, sp, #8
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FCE00:
	ldr r6, _022FCED8 ; =0x00003F01
_022FCE04:
	ldr r3, [r5, #4]
	ldr r1, [r2, #8]
	sub r7, r7, r3
	cmp r7, r6
	movge r7, r6
	mov r0, r4
	mov r2, r7
	add r1, r1, r3
	bl GhiTrySendThenBuffer
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r5, #4]
	add r1, r1, r7
	str r1, [r5, #4]
	ldr r2, [r5]
	ldr r7, [r2, #0xc]
	cmp r7, r1
	bne _022FCEC4
	ldr r0, [r4, #0x160]
	ldr r0, [r0, #0x14]
	cmp r0, #0
	beq _022FCEB8
	add r1, sp, #0
	mov r0, #0
	strb r0, [r1]
	strb r0, [r1, #1]
	strb r0, [r1, #2]
	ldr r0, [r5]
	ldr r0, [r0, #0xc]
	mov r2, r0, lsr #0x1f
	rsb r0, r2, r0, lsl #30
	add r0, r2, r0, ror #30
	rsb r2, r0, #4
	cmp r2, #4
	beq _022FCEB8
	cmp r2, #0
	ble _022FCEB8
	mov r0, r4
	bl GhiTrySendThenBuffer
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022FCEB8:
	add sp, sp, #8
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FCEC4:
	cmp r0, #1
	beq _022FCE04
	mov r0, #2
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022FCED8: .word 0x00003F01
	arm_func_end GhiPostFileMemoryStateDoPosting

	arm_func_start GhiPostStateDoPosting
GhiPostStateDoPosting: ; 0x022FCEDC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x820
	mov r8, r0
	mov r6, #0
	ldr r4, [r8, #4]
	sub r0, r6, #1
	mov r7, r1
	cmp r4, r0
	bne _022FD518
	str r6, [r8, #4]
	ldr sb, [r7, #0x160]
	ldr r0, [sb, #0xc]
	cmp r0, #0
	ldreq r0, [sb, #0x10]
	cmpeq r0, #0
	bne _022FCF48
	ldr r1, [r8]
	cmp r2, #0
	add r0, sp, #0x20
	ldr r2, [r1, #4]
	beq _022FCF3C
	ldr r1, _022FD580 ; =ov00_0231A9D8
	bl OS_SPrintf
	b _022FD450
_022FCF3C:
	ldr r1, _022FD584 ; =ov00_0231A9DC
	bl OS_SPrintf
	b _022FD450
_022FCF48:
	ldr sl, [r8]
	ldr r1, [sl]
	cmp r1, #0
	bne _022FCF78
	cmp r2, #0
	ldrne r2, _022FD588 ; =ov00_0231A9E4
	ldr r3, [sl, #4]
	ldreq r2, _022FD58C ; =ov00_0231AA0C
	ldr r1, _022FD590 ; =ov00_0231AA38
	add r0, sp, #0x20
	bl OS_SPrintf
	b _022FD450
_022FCF78:
	cmp r1, #3
	bne _022FD1FC
	ldr r0, [sb, #0x14]
	cmp r0, #0
	beq _022FD1F0
	mov r0, #8
	cmp r2, #0
	strb r0, [sp, #0x14]
	andne r0, r0, #0xff
	orrne r0, r0, #4
	strneb r0, [sp, #0x14]
	cmp r3, #0
	ldrneb r0, [sp, #0x14]
	mov r2, #0x20
	mov r1, #0
	orrne r0, r0, #2
	strneb r0, [sp, #0x14]
	ldr r0, _022FD594 ; =ov00_0231A990
	mov r6, #0
	strb r2, [sp, #0x15]
	strh r1, [sp, #0x16]
	bl strlen
	mov r4, r0
	ldr r0, _022FD594 ; =ov00_0231A990
	bl strlen
	mov r1, r0, lsl #0x10
	mov r0, r4, lsl #0x10
	mov r0, r0, asr #0x10
	mov r0, r0, lsl #0x10
	mov r1, r1, asr #0x10
	mov r2, r0, lsr #0x10
	mov r0, r1, lsl #0x10
	mov r1, r2, asr #8
	mov r0, r0, lsr #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r1, r1, r0
	ldr r0, _022FD598 ; =ov00_0231A998
	strh r1, [sp, #0x18]
	bl strlen
	mov r4, r0
	ldr r0, _022FD598 ; =ov00_0231A998
	bl strlen
	mov r1, r4, lsl #0x10
	mov r2, r1, asr #0x10
	mov r1, r0, lsl #0x10
	mov r0, r2, lsl #0x10
	mov r1, r1, asr #0x10
	mov r2, r0, lsr #0x10
	mov r0, r1, lsl #0x10
	mov r1, r2, asr #8
	mov r0, r0, lsr #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp, #0x1a]
	ldr r0, [r8]
	ldr r0, [r0, #8]
	bl GsXmlWriterGetDataLength
	ldr r1, [r8]
	mov sb, r0
	ldr r0, [r1, #8]
	bl GsXmlWriterGetDataLength
	ldr r1, [r8]
	mov r5, r0
	ldr r0, [r1, #8]
	bl GsXmlWriterGetDataLength
	ldr r1, [r8]
	mov r4, r0
	ldr r0, [r1, #8]
	bl GsXmlWriterGetDataLength
	mov r2, r5, lsl #8
	and r3, r2, #0xff0000
	mov r2, r4, lsr #0x18
	mov r0, r0, lsr #8
	mov r1, sb, lsl #0x18
	and r2, r2, #0xff
	and r0, r0, #0xff00
	orr r0, r2, r0
	orr r0, r3, r0
	and r1, r1, #0xff000000
	orr r0, r1, r0
	add r4, sp, #0x20
	add r3, sp, #0x14
	str r0, [sp, #0x1c]
	mov r2, #6
_022FD0D0:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [r4]
	strb r0, [r4, #1]
	add r4, r4, #2
	subs r2, r2, #1
	bne _022FD0D0
	add r0, sp, #0x20
	add r6, r6, #0xc
	ldr r3, _022FD594 ; =ov00_0231A990
	add r4, r0, r6
	mov r2, #4
_022FD104:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [r4]
	strb r0, [r4, #1]
	add r4, r4, #2
	subs r2, r2, #1
	bne _022FD104
	ldr r0, _022FD594 ; =ov00_0231A990
	bl strlen
	add r6, r6, r0
	ldr r0, _022FD594 ; =ov00_0231A990
	bl strlen
	and r0, r0, #3
	rsb r0, r0, #4
	cmp r0, #4
	beq _022FD170
	cmp r0, #0
	sub r2, r0, #1
	ble _022FD170
	mov r1, #0
	add r0, sp, #0x20
_022FD15C:
	strb r1, [r0, r6]
	cmp r2, #0
	add r6, r6, #1
	sub r2, r2, #1
	bgt _022FD15C
_022FD170:
	add r0, sp, #0x20
	ldr r3, _022FD598 ; =ov00_0231A998
	add r4, r0, r6
	mov r2, #0x15
_022FD180:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [r4]
	strb r0, [r4, #1]
	add r4, r4, #2
	subs r2, r2, #1
	bne _022FD180
	ldr r0, _022FD598 ; =ov00_0231A998
	bl strlen
	add r6, r6, r0
	ldr r0, _022FD598 ; =ov00_0231A998
	bl strlen
	and r0, r0, #3
	rsb r0, r0, #4
	cmp r0, #4
	beq _022FD450
	cmp r0, #0
	sub r2, r0, #1
	ble _022FD450
	mov r1, #0
	add r0, sp, #0x20
_022FD1D8:
	strb r1, [r0, r6]
	cmp r2, #0
	add r6, r6, #1
	sub r2, r2, #1
	bgt _022FD1D8
	b _022FD450
_022FD1F0:
	mov r0, #0
	strb r0, [sp, #0x20]
	b _022FD450
_022FD1FC:
	sub r0, r1, #1
	cmp r0, #1
	bhi _022FD450
	cmp r1, #1
	ldrne r5, [sl, #0xc]
	ldrne r1, [sl, #0x10]
	ldrne r4, [sl, #0x14]
	bne _022FD228
	ldr r5, [r8, #0xc]
	ldr r1, [sl, #0xc]
	ldr r4, [sl, #0x10]
_022FD228:
	ldr r0, [sb, #0x14]
	cmp r0, #0
	beq _022FD430
	mov r0, #8
	strb r0, [sp, #8]
	cmp r2, #0
	andne r0, r0, #0xff
	orrne r0, r0, #4
	strneb r0, [sp, #8]
	cmp r3, #0
	ldrneb r0, [sp, #8]
	mov r1, #0x10
	strb r1, [sp, #9]
	orrne r0, r0, #2
	strneb r0, [sp, #8]
	mov r0, #0
	strh r0, [sp, #0xa]
	ldr r0, [r8]
	mov r6, #0
	ldr sl, [r0, #4]
	mov r0, sl
	bl strlen
	mov sb, r0
	mov r0, sl
	bl strlen
	mov r1, r0, lsl #0x10
	mov r0, sb, lsl #0x10
	mov r0, r0, asr #0x10
	mov r0, r0, lsl #0x10
	mov r1, r1, asr #0x10
	mov r2, r0, lsr #0x10
	mov r0, r1, lsl #0x10
	mov r1, r2, asr #8
	mov r0, r0, lsr #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r1, r1, r0
	mov r0, r4
	strh r1, [sp, #0xc]
	bl strlen
	mov sb, r0
	mov r0, r4
	bl strlen
	mov r1, sb, lsl #0x10
	mov r2, r1, asr #0x10
	mov r1, r0, lsl #0x10
	mov r0, r2, lsl #0x10
	mov r2, r0, lsr #0x10
	mov r1, r1, asr #0x10
	mov ip, r5, lsr #0x18
	mov r3, r2, asr #8
	mov r1, r1, lsl #0x10
	mov r2, r1, lsr #8
	mov r1, r5, lsl #0x18
	mov sb, r5, lsr #8
	mov r0, r5, lsl #8
	and r5, sb, #0xff00
	and ip, ip, #0xff
	and sb, r0, #0xff0000
	orr r0, ip, r5
	and r3, r3, #0xff
	and r2, r2, #0xff00
	orr r2, r3, r2
	strh r2, [sp, #0xe]
	and r1, r1, #0xff000000
	orr r0, sb, r0
	orr r0, r1, r0
	add r5, sp, #0x20
	add r3, sp, #8
	str r0, [sp, #0x10]
	mov r2, #6
_022FD344:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [r5]
	strb r0, [r5, #1]
	add r5, r5, #2
	subs r2, r2, #1
	bne _022FD344
	ldr r0, [r8]
	add r2, sp, #0x20
	add r6, r6, #0xc
	ldr r1, [r0, #4]
	add r0, r2, r6
	bl strcpy
	ldr r0, [r8]
	ldr r5, [r0, #4]
	mov r0, r5
	bl strlen
	add r6, r6, r0
	mov r0, r5
	bl strlen
	and r0, r0, #3
	rsb r0, r0, #4
	cmp r0, #4
	beq _022FD3D0
	cmp r0, #0
	sub r2, r0, #1
	ble _022FD3D0
	mov r1, #0
	add r0, sp, #0x20
_022FD3BC:
	strb r1, [r0, r6]
	cmp r2, #0
	add r6, r6, #1
	sub r2, r2, #1
	bgt _022FD3BC
_022FD3D0:
	add r0, sp, #0x20
	mov r1, r4
	add r0, r0, r6
	bl strcpy
	mov r0, r4
	bl strlen
	add r6, r6, r0
	mov r0, r4
	bl strlen
	and r0, r0, #3
	rsb r0, r0, #4
	cmp r0, #4
	beq _022FD450
	cmp r0, #0
	sub r2, r0, #1
	ble _022FD450
	mov r1, #0
	add r0, sp, #0x20
_022FD418:
	strb r1, [r0, r6]
	cmp r2, #0
	add r6, r6, #1
	sub r2, r2, #1
	bgt _022FD418
	b _022FD450
_022FD430:
	stmia sp, {r1, r4}
	cmp r2, #0
	ldrne r2, _022FD588 ; =ov00_0231A9E4
	ldr r3, [sl, #4]
	ldreq r2, _022FD58C ; =ov00_0231AA0C
	ldr r1, _022FD59C ; =ov00_0231AA68
	add r0, sp, #0x20
	bl OS_SPrintf
_022FD450:
	ldr r0, [r7, #0x194]
	cmp r0, #0
	bne _022FD4AC
	cmp r6, #0
	bne _022FD470
	add r0, sp, #0x20
	bl strlen
	mov r6, r0
_022FD470:
	add r1, sp, #0x20
	mov r0, r7
	mov r2, r6
	bl GhiTrySendThenBuffer
	cmp r0, #0
	addeq sp, sp, #0x820
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	cmp r0, #2
	addeq sp, sp, #0x820
	moveq r0, #2
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	add r0, r7, #0x54
	bl GhiResetBuffer
	b _022FD518
_022FD4AC:
	cmp r6, #0
	bne _022FD4C0
	add r0, sp, #0x20
	bl strlen
	mov r6, r0
_022FD4C0:
	add r1, sp, #0x20
	mov r2, r6
	add r0, r7, #0x54
	bl GhiEncryptDataToBuffer
	cmp r0, #0
	addeq sp, sp, #0x820
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	mov r0, r7
	bl GhiSendBufferedData
	cmp r0, #0
	addeq sp, sp, #0x820
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, [r7, #0x64]
	ldr r0, [r7, #0x60]
	cmp r1, r0
	addlt sp, sp, #0x820
	movlt r0, #2
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	add r0, r7, #0x54
	bl GhiResetBuffer
_022FD518:
	ldr r0, [r8]
	ldr r0, [r0]
	cmp r0, #0
	bne _022FD53C
	mov r0, r8
	mov r1, r7
	bl GhiPostStringStateDoPosting
	add sp, sp, #0x820
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022FD53C:
	cmp r0, #3
	bne _022FD558
	mov r0, r8
	mov r1, r7
	bl GhiPostXmlStateDoPosting
	add sp, sp, #0x820
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022FD558:
	cmp r0, #1
	mov r0, r8
	mov r1, r7
	bne _022FD574
	bl GhiPostFileDiskStateDoPosting
	add sp, sp, #0x820
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022FD574:
	bl GhiPostFileMemoryStateDoPosting
	add sp, sp, #0x820
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022FD580: .word ov00_0231A9D8
_022FD584: .word ov00_0231A9DC
_022FD588: .word ov00_0231A9E4
_022FD58C: .word ov00_0231AA0C
_022FD590: .word ov00_0231AA38
_022FD594: .word ov00_0231A990
_022FD598: .word ov00_0231A998
_022FD59C: .word ov00_0231AA68
	arm_func_end GhiPostStateDoPosting

	arm_func_start GhiPostDoPosting
GhiPostDoPosting: ; 0x022FD5A0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	ldr r0, [sl, #0x164]
	bl ArrayLength
	ldr r2, [sl, #0x64]
	ldr r1, [sl, #0x60]
	mov r8, r0
	cmp r2, r1
	bge _022FD614
	mov r0, sl
	bl GhiSendBufferedData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sl, #0x64]
	ldr r0, [sl, #0x60]
	cmp r1, r0
	movlt r0, #2
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sl, #0x54
	bl GhiResetBuffer
	ldr r0, [sl, #0x17c]
	cmp r0, #0
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sl, #0x168]
	cmp r0, r8
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FD614:
	ldr r0, [sl, #0x17c]
	cmp r0, #0
	beq _022FD684
	ldr r1, [sl, #0x160]
	ldr r0, [r1, #0xc]
	cmp r0, #0
	ldreq r0, [r1, #0x10]
	cmpeq r0, #0
	beq _022FD67C
	ldr r0, _022FD79C ; =ov00_0231AABC
	bl strlen
	mov r2, r0
	ldr r1, _022FD79C ; =ov00_0231AABC
	mov r0, sl
	bl GhiTrySendThenBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #2
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sl, #0x17c]
	cmp r0, #1
	bne _022FD684
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FD67C:
	mov r0, #0
	str r0, [sl, #0x17c]
_022FD684:
	ldr r1, [sl, #0x168]
	cmp r1, r8
	bge _022FD70C
	mov r5, #0
	mov r6, #1
	mov fp, r5
	mov r4, r6
_022FD6A0:
	ldr r0, [sl, #0x164]
	bl ArrayNth
	mov r7, r0
	ldr r0, [sl, #0x164]
	ldr sb, [sl, #0x168]
	bl ArrayLength
	sub r0, r0, #1
	cmp sb, r0
	moveq r3, r6
	movne r3, r5
	cmp sb, #0
	moveq r2, r4
	movne r2, fp
	mov r0, r7
	mov r1, sl
	bl GhiPostStateDoPosting
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #2
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sl, #0x168]
	add r1, r0, #1
	str r1, [sl, #0x168]
	cmp r1, r8
	blt _022FD6A0
_022FD70C:
	ldr r0, [sl, #0x194]
	cmp r0, #0
	beq _022FD744
	ldr r2, [sl, #0x84]
	cmp r2, #0
	ble _022FD744
	ldr r1, [sl, #0x7c]
	add r0, sl, #0x54
	bl GhiEncryptDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sl, #0x78
	bl GhiResetBuffer
_022FD744:
	ldr r1, [sl, #0x160]
	ldr r0, [r1, #0xc]
	cmp r0, #0
	beq _022FD784
	ldr r0, [r1, #0x14]
	cmp r0, #0
	bne _022FD784
	ldr r0, _022FD7A0 ; =ov00_0231AAC0
	bl strlen
	mov r2, r0
	ldr r1, _022FD7A0 ; =ov00_0231AAC0
	mov r0, sl
	bl GhiTrySendThenBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FD784:
	ldr r1, [sl, #0x64]
	ldr r0, [sl, #0x60]
	cmp r1, r0
	movlt r0, #2
	movge r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022FD79C: .word ov00_0231AABC
_022FD7A0: .word ov00_0231AAC0
	arm_func_end GhiPostDoPosting

	arm_func_start GhiParseUrl
GhiParseUrl: ; 0x022FD7A4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r5, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r4, [r5, #0x14]
	cmp r4, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, _022FD910 ; =ov00_0231AAEC
	mov r0, r4
	mov r2, #7
	bl strncmp
	cmp r0, #0
	bne _022FD7EC
	mov r0, #0
	str r0, [r5, #0x28]
	add r4, r4, #7
	b _022FD81C
_022FD7EC:
	ldr r1, _022FD914 ; =ov00_0231AAF4
	mov r0, r4
	mov r2, #8
	bl strncmp
	cmp r0, #0
	bne _022FD814
	mov r0, #1
	str r0, [r5, #0x28]
	add r4, r4, #8
	b _022FD81C
_022FD814:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FD81C:
	ldr r1, _022FD918 ; =ov00_0231AB00
	mov r0, r4
	bl strcspn
	mov r6, r0
	ldrsb r7, [r4, r6]
	mov r1, #0
	mov r0, r4
	strb r1, [r4, r6]
	bl goastrdup
	str r0, [r5, #0x18]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	strb r7, [r4, r6]
	ldrsb r0, [r4, r6]!
	cmp r0, #0x3a
	bne _022FD898
	add r4, r4, #1
	mov r0, r4
	bl atoi
	strh r0, [r5, #0x20]
	ldrh r0, [r5, #0x20]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022FD880:
	ldrsb r0, [r4, #1]!
	cmp r0, #0
	beq _022FD8B0
	cmp r0, #0x2f
	bne _022FD880
	b _022FD8B0
_022FD898:
	ldr r0, [r5, #0x28]
	cmp r0, #1
	ldreq r0, _022FD91C ; =0x000001BB
	streqh r0, [r5, #0x20]
	movne r0, #0x50
	strneh r0, [r5, #0x20]
_022FD8B0:
	ldrsb r0, [r4]
	cmp r0, #0
	ldreq r4, _022FD920 ; =ov00_0231AB04
	mov r0, r4
	bl goastrdup
	mov r1, #0x20
	mov r7, r0
	str r0, [r5, #0x24]
	bl strchr
	cmp r0, #0
	beq _022FD900
	mov r6, #0x2b
	mov r4, #0x20
_022FD8E4:
	strb r6, [r0]
	ldr r7, [r5, #0x24]
	mov r1, r4
	mov r0, r7
	bl strchr
	cmp r0, #0
	bne _022FD8E4
_022FD900:
	cmp r7, #0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022FD910: .word ov00_0231AAEC
_022FD914: .word ov00_0231AAF4
_022FD918: .word ov00_0231AB00
_022FD91C: .word 0x000001BB
_022FD920: .word ov00_0231AB04
	arm_func_end GhiParseUrl

	arm_func_start GhiDoSocketInit
GhiDoSocketInit: ; 0x022FD924
	stmdb sp!, {r4, lr}
	mov r1, #0
	mov r4, r0
	mov r2, r1
	bl GhiCallProgressCallback
	bl SocketStartUp_Ghi
	mov r0, r4
	bl GhiParseUrl
	cmp r0, #0
	bne _022FD960
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #3
	str r0, [r4, #0x3c]
	ldmia sp!, {r4, pc}
_022FD960:
	ldr r1, [r4, #0x28]
	cmp r1, #1
	ldreq r0, [r4, #0x194]
	cmpeq r0, #0
	bne _022FD984
	ldr r0, [r4, #4]
	mov r1, #1
	bl GhttpSetRequestEncryptionEngine
	b _022FD9A0
_022FD984:
	cmp r1, #1
	ldrne r0, [r4, #0x194]
	cmpne r0, #0
	beq _022FD9A0
	ldr r0, [r4, #4]
	mov r1, #0
	bl GhttpSetRequestEncryptionEngine
_022FD9A0:
	mov r1, #0
	mov r3, #1
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	ldmia sp!, {r4, pc}
	arm_func_end GhiDoSocketInit

	arm_func_start GhiDoHostLookup
GhiDoHostLookup: ; 0x022FD9BC
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	ldr r1, [r4, #0x1b0]
	cmp r1, #0
	beq _022FD9E8
	mov r1, #0
	mov r3, #2
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	ldmia sp!, {r3, r4, r5, pc}
_022FD9E8:
	ldr r5, [r4, #0x188]
	cmp r5, #0
	bne _022FDA04
	ldr r0, _022FDA94 ; =ov00_023289AC
	ldr r5, [r0]
	cmp r5, #0
	ldreq r5, [r4, #0x18]
_022FDA04:
	mov r0, r5
	bl inet_addr
	mvn r1, #0
	str r0, [r4, #0x1c]
	cmp r0, r1
	bne _022FDA50
	mov r0, r5
	add r1, r4, #0x1b0
	bl GsiStartResolvingHostname
	mvn r1, #0
	cmp r0, r1
	bne _022FDA50
	mov r0, #0
	str r0, [r4, #0x1b0]
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #4
	str r0, [r4, #0x3c]
	ldmia sp!, {r3, r4, r5, pc}
_022FDA50:
	ldr r1, [r4, #0x1c]
	mvn r0, #0
	cmp r1, r0
	mov r1, #0
	bne _022FDA7C
	mov r3, #2
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	ldmia sp!, {r3, r4, r5, pc}
_022FDA7C:
	mov r3, #3
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022FDA94: .word ov00_023289AC
	arm_func_end GhiDoHostLookup

	arm_func_start GhiDoLookupPending
GhiDoLookupPending: ; 0x022FDA98
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x1b0]
	bl GsiGetResolvedIP
	mvn r1, #0
	str r0, [r4, #0x1c]
	cmp r0, r1
	bne _022FDAD4
	mov r0, #0
	str r0, [r4, #0x1b0]
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #4
	str r0, [r4, #0x3c]
	ldmia sp!, {r4, pc}
_022FDAD4:
	cmp r0, #0
	mov r1, #0
	bne _022FDAF8
	mov r3, #2
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	ldmia sp!, {r4, pc}
_022FDAF8:
	mov r0, r4
	mov r2, r1
	str r1, [r4, #0x1b0]
	mov r3, #3
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	ldmia sp!, {r4, pc}
	arm_func_end GhiDoLookupPending

	arm_func_start GhiDoConnecting
GhiDoConnecting: ; 0x022FDB14
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	mov r4, r0
	ldr r1, [r4, #0x4c]
	mvn r0, #0
	cmp r1, r0
	bne _022FDCC0
	mov r0, #2
	mov r1, #1
	mov r2, #0
	bl SocketCreate
	mvn r1, #0
	str r0, [r4, #0x4c]
	cmp r0, r1
	bne _022FDB74
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #5
	str r0, [r4, #0x3c]
	ldr r0, [r4, #0x4c]
	bl GOAGetLastError
	add sp, sp, #0x10
	str r0, [r4, #0x50]
	ldmia sp!, {r4, pc}
_022FDB74:
	mov r1, #0
	bl SetSockBlocking
	cmp r0, #0
	bne _022FDBA8
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #5
	str r0, [r4, #0x3c]
	ldr r0, [r4, #0x4c]
	bl GOAGetLastError
	add sp, sp, #0x10
	str r0, [r4, #0x50]
	ldmia sp!, {r4, pc}
_022FDBA8:
	ldr r0, [r4, #0x158]
	cmp r0, #0
	beq _022FDBC4
	ldr r1, _022FDD70 ; =ov00_0231A7F4
	ldr r0, [r4, #0x4c]
	ldr r1, [r1]
	bl SetReceiveBufferSize
_022FDBC4:
	add r2, sp, #8
	mov r1, #0
	str r1, [r2]
	mov r0, #2
	str r1, [r2, #4]
	strb r0, [sp, #9]
	ldr r0, [r4, #0x188]
	cmp r0, #0
	beq _022FDC0C
	add r0, r4, #0x100
	ldrh r0, [r0, #0x8c]
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp, #0xa]
	b _022FDC5C
_022FDC0C:
	ldr r0, _022FDD74 ; =ov00_023289AC
	ldr r0, [r0]
	cmp r0, #0
	beq _022FDC40
	ldr r0, _022FDD78 ; =ov00_023289A8
	ldrh r0, [r0]
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp, #0xa]
	b _022FDC5C
_022FDC40:
	ldrh r0, [r4, #0x20]
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp, #0xa]
_022FDC5C:
	ldr r0, [r4, #0x1c]
	add r1, sp, #8
	str r0, [sp, #0xc]
	ldr r0, [r4, #0x4c]
	mov r2, #8
	bl SocketConnect
	mvn r1, #0
	cmp r0, r1
	bne _022FDCC0
	ldr r0, [r4, #0x4c]
	bl GOAGetLastError
	mvn r2, #5
	cmp r0, r2
	subne r1, r2, #0x14
	cmpne r0, r1
	subne r1, r2, #0x46
	cmpne r0, r1
	beq _022FDCC0
	mov r1, #1
	str r1, [r4, #0x120]
	mov r1, #6
	str r1, [r4, #0x3c]
	add sp, sp, #0x10
	str r0, [r4, #0x50]
	ldmia sp!, {r4, pc}
_022FDCC0:
	ldr r0, [r4, #0x4c]
	add r2, sp, #4
	add r3, sp, #0
	mov r1, #0
	bl GSISocketSelect
	mvn r1, #0
	cmp r0, r1
	beq _022FDCF4
	cmp r0, #1
	bne _022FDD28
	ldr r1, [sp]
	cmp r1, #0
	beq _022FDD28
_022FDCF4:
	mov r1, #1
	mov r2, #6
	str r1, [r4, #0x120]
	sub r1, r2, #7
	cmp r0, r1
	str r2, [r4, #0x3c]
	movne r0, #0
	bne _022FDD1C
	ldr r0, [r4, #0x4c]
	bl GOAGetLastError
_022FDD1C:
	add sp, sp, #0x10
	str r0, [r4, #0x50]
	ldmia sp!, {r4, pc}
_022FDD28:
	cmp r0, #1
	addne sp, sp, #0x10
	ldmneia sp!, {r4, pc}
	ldr r0, [sp, #4]
	cmp r0, #0
	addeq sp, sp, #0x10
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0x194]
	mov r1, #0
	cmp r0, #0
	moveq r0, #5
	movne r0, #4
	str r0, [r4, #0x10]
	mov r0, r4
	mov r2, r1
	bl GhiCallProgressCallback
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_022FDD70: .word ov00_0231A7F4
_022FDD74: .word ov00_023289AC
_022FDD78: .word ov00_023289A8
	arm_func_end GhiDoConnecting

	arm_func_start GhiDoSecuringSession
GhiDoSecuringSession: ; 0x022FDD7C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	sub sp, sp, #0x400
	mov r4, r0
	ldr r1, [r4, #0x198]
	cmp r1, #0
	bne _022FDDC8
	ldr r2, [r4, #0x1a0]
	add r1, r4, #0x190
	blx r2
	cmp r0, #3
	bne _022FDDC8
	mov r0, #1
	add sp, sp, #8
	str r0, [r4, #0x120]
	mov r0, #0x11
	add sp, sp, #0x400
	str r0, [r4, #0x3c]
	ldmia sp!, {r4, pc}
_022FDDC8:
	ldr r1, [r4, #0x64]
	ldr r0, [r4, #0x60]
	cmp r1, r0
	bge _022FDE10
	mov r0, r4
	bl GhiSendBufferedData
	cmp r0, #0
	addeq sp, sp, #8
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, pc}
	ldr r1, [r4, #0x64]
	ldr r0, [r4, #0x60]
	cmp r1, r0
	addlt sp, sp, #8
	addlt sp, sp, #0x400
	ldmltia sp!, {r4, pc}
	add r0, r4, #0x54
	bl GhiResetBuffer
_022FDE10:
	ldr r3, _022FDEE4 ; =0x00000401
	add r1, sp, #4
	add r2, sp, #0
	mov r0, r4
	str r3, [sp]
	bl GhiDoReceive
	sub r1, r0, #2
	cmp r1, #1
	bhi _022FDE50
	mov r0, #1
	add sp, sp, #8
	str r0, [r4, #0x120]
	mov r0, #0x11
	add sp, sp, #0x400
	str r0, [r4, #0x3c]
	ldmia sp!, {r4, pc}
_022FDE50:
	cmp r0, #0
	addne sp, sp, #8
	addne sp, sp, #0x400
	ldmneia sp!, {r4, pc}
	ldr r2, [sp]
	add r1, sp, #4
	add r0, r4, #0xc0
	bl ghiAppendDataToBuffer
	cmp r0, #0
	addeq sp, sp, #8
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, pc}
	mov r0, r4
	bl GhiDecryptReceivedData
	cmp r0, #0
	bne _022FDEAC
	mov r0, #1
	add sp, sp, #8
	str r0, [r4, #0x120]
	mov r0, #0x11
	add sp, sp, #0x400
	str r0, [r4, #0x3c]
	ldmia sp!, {r4, pc}
_022FDEAC:
	ldr r0, [r4, #0x19c]
	cmp r0, #0
	addeq sp, sp, #8
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, pc}
	mov r1, #0
	mov r3, #5
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	add sp, sp, #8
	add sp, sp, #0x400
	ldmia sp!, {r4, pc}
	.align 2, 0
_022FDEE4: .word 0x00000401
	arm_func_end GhiDoSecuringSession

	arm_func_start GhiDoSendingRequest
GhiDoSendingRequest: ; 0x022FDEE8
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x10
	mov r5, r0
	ldr r0, [r5, #0x60]
	cmp r0, #0
	bne _022FE110
	ldr r0, [r5, #0x194]
	cmp r0, #0
	addeq r4, r5, #0x54
	ldr r0, [r5, #0x160]
	addne r4, r5, #0x78
	cmp r0, #0
	beq _022FDF2C
	ldr r0, [r5, #0x180]
	cmp r0, #0
	ldreq r1, _022FE180 ; =ov00_0231AB08
	beq _022FDF3C
_022FDF2C:
	ldr r0, [r5, #0xc]
	cmp r0, #3
	ldreq r1, _022FE184 ; =ov00_0231AB10
	ldrne r1, _022FE188 ; =ov00_0231AB18
_022FDF3C:
	mov r0, r4
	mov r2, #0
	bl ghiAppendDataToBuffer
	ldr r0, [r5, #0x188]
	mov r2, #0
	cmp r0, #0
	ldreq r0, _022FE18C ; =ov00_023289AC
	ldreq r0, [r0]
	cmpeq r0, #0
	beq _022FDF74
	ldr r1, [r5, #0x14]
	mov r0, r4
	bl ghiAppendDataToBuffer
	b _022FDF80
_022FDF74:
	ldr r1, [r5, #0x24]
	mov r0, r4
	bl ghiAppendDataToBuffer
_022FDF80:
	ldr r1, _022FE190 ; =ov00_0231AB20
	mov r0, r4
	mov r2, #0
	bl ghiAppendDataToBuffer
	ldrh r0, [r5, #0x20]
	cmp r0, #0x50
	bne _022FDFB0
	ldr r2, [r5, #0x18]
	ldr r1, _022FE194 ; =ov00_0231AB2C
	mov r0, r4
	bl ghiAppendHeaderToBuffer
	b _022FDFF8
_022FDFB0:
	ldr r1, _022FE198 ; =ov00_0231AB34
	mov r0, r4
	mov r2, #0
	bl ghiAppendDataToBuffer
	ldr r1, [r5, #0x18]
	mov r0, r4
	mov r2, #0
	bl ghiAppendDataToBuffer
	mov r0, r4
	mov r1, #0x3a
	bl GhiAppendCharToBuffer
	ldrh r1, [r5, #0x20]
	mov r0, r4
	bl ghiAppendIntToBuffer
	mov r0, r4
	ldr r1, _022FE19C ; =ov00_0231AB3C
	mov r2, #2
	bl ghiAppendDataToBuffer
_022FDFF8:
	ldr r0, [r5, #0x2c]
	cmp r0, #0
	beq _022FE014
	ldr r1, _022FE1A0 ; =ov00_0231AB40
	bl strstr
	cmp r0, #0
	bne _022FE024
_022FE014:
	ldr r1, _022FE1A0 ; =ov00_0231AB40
	ldr r2, _022FE1A4 ; =ov00_0231AB4C
	mov r0, r4
	bl ghiAppendHeaderToBuffer
_022FE024:
	ldr r0, [r5, #0x38]
	cmp r0, #0
	beq _022FE044
	ldr r1, _022FE1A8 ; =ov00_0231AB5C
	ldr r2, _022FE1AC ; =ov00_0231AB68
	mov r0, r4
	bl ghiAppendHeaderToBuffer
	b _022FE054
_022FE044:
	ldr r1, _022FE1A8 ; =ov00_0231AB5C
	ldr r2, _022FE1B0 ; =ov00_0231AB74
	mov r0, r4
	bl ghiAppendHeaderToBuffer
_022FE054:
	ldr r0, [r5, #0x160]
	cmp r0, #0
	beq _022FE0A4
	ldr r0, [r5, #0x180]
	cmp r0, #0
	bne _022FE0A4
	ldr r2, [r5, #0x170]
	ldr r1, _022FE1B4 ; =ov00_0231AB7C
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _022FE1B8 ; =ov00_0231AB80
	add r2, sp, #0
	mov r0, r4
	bl ghiAppendHeaderToBuffer
	mov r0, r5
	bl GhiPostGetContentType
	mov r2, r0
	ldr r1, _022FE1BC ; =ov00_0231AB90
	mov r0, r4
	bl ghiAppendHeaderToBuffer
_022FE0A4:
	ldr r1, [r5, #0x2c]
	cmp r1, #0
	beq _022FE0BC
	mov r0, r4
	mov r2, #0
	bl ghiAppendDataToBuffer
_022FE0BC:
	ldr r1, _022FE19C ; =ov00_0231AB3C
	mov r0, r4
	mov r2, #2
	bl ghiAppendDataToBuffer
	ldr r0, [r5, #0x194]
	cmp r0, #0
	beq _022FE110
	ldr r1, [r4, #4]
	ldr r2, [r4, #0xc]
	add r0, r5, #0x54
	bl GhiEncryptDataToBuffer
	cmp r0, #0
	bne _022FE108
	mov r0, #1
	str r0, [r5, #0x120]
	mov r0, #0x11
	add sp, sp, #0x10
	str r0, [r5, #0x3c]
	ldmia sp!, {r3, r4, r5, pc}
_022FE108:
	mov r0, r4
	bl GhiResetBuffer
_022FE110:
	mov r0, r5
	bl GhiSendBufferedData
	cmp r0, #0
	addeq sp, sp, #0x10
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r5, #0x64]
	ldr r0, [r5, #0x60]
	cmp r1, r0
	addlt sp, sp, #0x10
	ldmltia sp!, {r3, r4, r5, pc}
	add r0, r5, #0x54
	bl GhiResetBuffer
	ldr r0, [r5, #0x160]
	cmp r0, #0
	beq _022FE160
	ldr r0, [r5, #0x180]
	cmp r0, #0
	moveq r0, #6
	streq r0, [r5, #0x10]
	beq _022FE168
_022FE160:
	mov r0, #7
	str r0, [r5, #0x10]
_022FE168:
	mov r1, #0
	mov r0, r5
	mov r2, r1
	bl GhiCallProgressCallback
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022FE180: .word ov00_0231AB08
_022FE184: .word ov00_0231AB10
_022FE188: .word ov00_0231AB18
_022FE18C: .word ov00_023289AC
_022FE190: .word ov00_0231AB20
_022FE194: .word ov00_0231AB2C
_022FE198: .word ov00_0231AB34
_022FE19C: .word ov00_0231AB3C
_022FE1A0: .word ov00_0231AB40
_022FE1A4: .word ov00_0231AB4C
_022FE1A8: .word ov00_0231AB5C
_022FE1AC: .word ov00_0231AB68
_022FE1B0: .word ov00_0231AB74
_022FE1B4: .word ov00_0231AB7C
_022FE1B8: .word ov00_0231AB80
_022FE1BC: .word ov00_0231AB90
	arm_func_end GhiDoSendingRequest

	arm_func_start GhiDoPosting
GhiDoPosting: ; 0x022FE1C0
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r4, r0
	ldr r6, [r4, #0x16c]
	bl GhiPostDoPosting
	movs r5, r0
	bne _022FE23C
	mov r1, #0
	mov r0, r4
	str r1, [sp]
	bl GhiPostCleanupState
	mov r2, #0
	ldr r0, [r4, #0x4c]
	add r1, sp, #0
	mov r3, r2
	bl GSISocketSelect
	cmp r0, #1
	addne sp, sp, #4
	ldmneia sp!, {r3, r4, r5, r6, pc}
	ldr r0, [sp]
	cmp r0, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	mov r1, #0
	mov r3, #8
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
_022FE23C:
	cmp r5, #3
	moveq r0, #0
	addeq sp, sp, #4
	streq r0, [r4, #0x17c]
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, [r4, #0x16c]
	cmp r6, r0
	beq _022FE264
	mov r0, r4
	bl GhiCallPostCallback
_022FE264:
	cmp r5, #1
	addne sp, sp, #4
	ldmneia sp!, {r3, r4, r5, r6, pc}
	mov r0, r4
	bl GhiPostCleanupState
	mov r3, #1
	mov r1, #0
	str r3, [r4, #0x180]
	mov r3, #7
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end GhiDoPosting

	arm_func_start GhiDoWaiting
GhiDoWaiting: ; 0x022FE2A0
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	mov r4, r0
	ldr r0, [r4, #0x4c]
	add r1, sp, #4
	add r3, sp, #0
	mov r2, #0
	bl GSISocketSelect
	mvn r1, #0
	cmp r0, r1
	beq _022FE2E0
	cmp r0, #1
	bne _022FE314
	ldr r1, [sp]
	cmp r1, #0
	beq _022FE314
_022FE2E0:
	mov r1, #1
	mov r2, #5
	str r1, [r4, #0x120]
	sub r1, r2, #6
	cmp r0, r1
	str r2, [r4, #0x3c]
	movne r0, #0
	bne _022FE308
	ldr r0, [r4, #0x4c]
	bl GOAGetLastError
_022FE308:
	add sp, sp, #8
	str r0, [r4, #0x50]
	ldmia sp!, {r4, pc}
_022FE314:
	cmp r0, #1
	addne sp, sp, #8
	ldmneia sp!, {r4, pc}
	ldr r0, [sp, #4]
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, pc}
	mov r1, #0
	mov r3, #8
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	arm_func_end GhiDoWaiting

	arm_func_start GhiParseStatus
GhiParseStatus: ; 0x022FE350
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x18
	add r2, sp, #0xc
	str r2, [sp]
	add r1, sp, #8
	str r1, [sp, #4]
	mov r4, r0
	ldr r0, [r4, #0xa0]
	ldr r1, _022FE444 ; =ov00_0231ABA0
	add r2, sp, #0x14
	add r3, sp, #0x10
	bl STD_TSScanf
	cmp r0, #3
	bne _022FE3A4
	ldr r6, [sp, #0x14]
	cmp r6, #1
	ldrge r0, [sp, #0xc]
	cmpge r0, #0x64
	blt _022FE3A4
	cmp r0, #0x258
	blt _022FE3C0
_022FE3A4:
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #7
	str r0, [r4, #0x3c]
	add sp, sp, #0x18
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022FE3C0:
	mov r3, #0
	ldr lr, [sp, #8]
	mov ip, #1
	ldr r1, _022FE448 ; =_020AEDB0
	mov r2, r3
	b _022FE3E0
_022FE3D8:
	add lr, lr, #1
	str lr, [sp, #8]
_022FE3E0:
	ldr r0, [r4, #0xa0]
	ldrsb r0, [r0, lr]
	cmp r0, #0
	beq _022FE41C
	mov r5, ip
	blt _022FE400
	cmp r0, #0x80
	movlt r5, r3
_022FE400:
	cmp r5, #0
	movne r0, r2
	moveq r0, r0, lsl #1
	ldreqh r0, [r1, r0]
	andeq r0, r0, #0x100
	cmp r0, #0
	bne _022FE3D8
_022FE41C:
	str r6, [r4, #0x10c]
	ldr r1, [sp, #0x10]
	mov r0, #1
	str r1, [r4, #0x110]
	ldr r1, [sp, #0xc]
	str r1, [r4, #0x114]
	ldr r1, [sp, #8]
	str r1, [r4, #0x118]
	add sp, sp, #0x18
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022FE444: .word ov00_0231ABA0
_022FE448: .word _020AEDB0
	arm_func_end GhiParseStatus

	arm_func_start GhiDoReceivingStatus
GhiDoReceivingStatus: ; 0x022FE44C
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #4
	sub sp, sp, #0x400
	mov r3, #0x400
	add r1, sp, #4
	add r2, sp, #0
	mov r4, r0
	str r3, [sp]
	bl GhiDoReceive
	mov r5, r0
	cmp r5, #3
	cmpne r5, #1
	addeq sp, sp, #4
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, r5, pc}
	cmp r5, #0
	bne _022FE504
	ldr r0, [r4, #0x194]
	add r1, sp, #4
	cmp r0, #0
	beq _022FE4E8
	ldr r2, [sp]
	add r0, r4, #0xc0
	bl ghiAppendDataToBuffer
	cmp r0, #0
	addeq sp, sp, #4
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, r5, pc}
	mov r0, r4
	bl GhiDecryptReceivedData
	cmp r0, #0
	bne _022FE504
	mov r0, #1
	add sp, sp, #4
	str r0, [r4, #0x120]
	mov r0, #0x11
	add sp, sp, #0x400
	str r0, [r4, #0x3c]
	ldmia sp!, {r4, r5, pc}
_022FE4E8:
	ldr r2, [sp]
	add r0, r4, #0x9c
	bl ghiAppendDataToBuffer
	cmp r0, #0
	addeq sp, sp, #4
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, r5, pc}
_022FE504:
	ldr r0, [r4, #0xa0]
	ldr r1, _022FE5F0 ; =ov00_0231AB3C
	bl strstr
	cmp r0, #0
	beq _022FE5B8
	mov r1, #0
	strb r1, [r0]
	ldr r1, [r4, #0xa0]
	sub r5, r0, r1
	mov r0, r4
	bl GhiParseStatus
	cmp r0, #0
	addeq sp, sp, #4
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, r5, pc}
	add r0, r5, #2
	str r0, [r4, #0x11c]
	ldr r0, [r4, #0x114]
	cmp r0, #0x64
	bne _022FE594
	ldr r0, [r4, #0x17c]
	cmp r0, #0
	beq _022FE594
	mov r1, #0
	add r0, r4, #0x9c
	str r1, [r4, #0x17c]
	bl GhiResetBuffer
	mov r1, #0
	mov r3, #6
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	add sp, sp, #4
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, pc}
_022FE594:
	mov r1, #0
	mov r3, #9
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	add sp, sp, #4
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, pc}
_022FE5B8:
	cmp r5, #2
	addne sp, sp, #4
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, pc}
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #7
	str r0, [r4, #0x3c]
	ldr r0, [r4, #0x4c]
	bl GOAGetLastError
	str r0, [r4, #0x50]
	add sp, sp, #4
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_022FE5F0: .word ov00_0231AB3C
	arm_func_end GhiDoReceivingStatus

	arm_func_start GhiDeliverIncomingFileData
GhiDeliverIncomingFileData: ; 0x022FE5F4
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x124]
	mov ip, #0
	add r3, r0, r2
	str r3, [r4, #0x124]
	ldr r0, [r4, #0x128]
	mov lr, ip
	cmp r3, r0
	beq _022FE628
	ldr r0, [r4, #0x154]
	cmp r0, #0
	beq _022FE630
_022FE628:
	mov r0, #1
	str r0, [r4, #0x120]
_022FE630:
	ldr r0, [r4, #0xc]
	cmp r0, #0
	bne _022FE65C
	add r0, r4, #0xe4
	bl ghiAppendDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr ip, [r4, #0xe8]
	ldr lr, [r4, #0xf0]
	b _022FE69C
_022FE65C:
	cmp r0, #1
	bne _022FE690
	cmp r2, #0
	beq _022FE684
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #0xd
	str r0, [r4, #0x3c]
	mov r0, #0
	ldmia sp!, {r4, pc}
_022FE684:
	mov ip, r1
	mov lr, r2
	b _022FE69C
_022FE690:
	cmp r0, #2
	moveq ip, r1
	moveq lr, r2
_022FE69C:
	mov r0, r4
	mov r1, ip
	mov r2, lr
	bl GhiCallProgressCallback
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end GhiDeliverIncomingFileData

	arm_func_start GhiParseChunkSize
GhiParseChunkSize: ; 0x022FE6B4
	stmdb sp!, {r3, lr}
	ldr r1, _022FE6D8 ; =ov00_0231ABB0
	add r2, sp, #0
	add r0, r0, #0x138
	bl STD_TSScanf
	cmp r0, #1
	mvnne r0, #0
	ldreq r0, [sp]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FE6D8: .word ov00_0231ABB0
	arm_func_end GhiParseChunkSize

	arm_func_start GhiAppendToChunkHeaderBuffer
GhiAppendToChunkHeaderBuffer: ; 0x022FE6DC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	cmp r2, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r3, [r5, #0x144]
	cmp r3, #0xa
	ldmgeia sp!, {r3, r4, r5, pc}
	rsb r4, r3, #0xa
	cmp r4, r2
	movge r4, r2
	add r0, r5, #0x138
	mov r2, r4
	add r0, r0, r3
	bl memcpy
	ldr r0, [r5, #0x144]
	mov r1, #0
	add r0, r0, r4
	str r0, [r5, #0x144]
	add r0, r5, r0
	strb r1, [r0, #0x138]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GhiAppendToChunkHeaderBuffer

	arm_func_start GhiProcessIncomingFileData
GhiProcessIncomingFileData: ; 0x022FE730
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r6, r0
	ldr r3, [r6, #0x134]
	mov r5, r1
	mov r4, r2
	cmp r3, #0
	beq _022FE8B0
	cmp r4, #0
	ble _022FE8A8
	mov r8, #0
	mov fp, #1
	mov sb, #3
	mvn r7, #0
_022FE764:
	ldr r0, [r6, #0x14c]
	cmp r0, #0
	bne _022FE7F8
	mov r0, r5
	mov r1, #0xa
	bl strchr
	movs sl, r0
	beq _022FE7E0
	mov r0, r6
	mov r1, r5
	sub r2, sl, r5
	bl GhiAppendToChunkHeaderBuffer
	add r1, sl, #1
	sub r2, r1, r5
	mov r0, r6
	sub r4, r4, r2
	mov r5, r1
	bl GhiParseChunkSize
	str r0, [r6, #0x148]
	cmp r0, r7
	bne _022FE7D0
	mov r0, #1
	str r0, [r6, #0x120]
	mov r0, #7
	str r0, [r6, #0x3c]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE7D0:
	cmp r0, #0
	streq sb, [r6, #0x14c]
	strne fp, [r6, #0x14c]
	b _022FE8A0
_022FE7E0:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl GhiAppendToChunkHeaderBuffer
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE7F8:
	cmp r0, #1
	bne _022FE848
	ldr sl, [r6, #0x148]
	mov r0, r6
	cmp sl, r4
	movge sl, r4
	mov r1, r5
	mov r2, sl
	bl GhiDeliverIncomingFileData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r6, #0x148]
	add r5, r5, sl
	subs r0, r0, sl
	str r0, [r6, #0x148]
	moveq r0, #2
	sub r4, r4, sl
	streq r0, [r6, #0x14c]
	b _022FE8A0
_022FE848:
	cmp r0, #2
	bne _022FE88C
	mov r0, r5
	mov r1, #0xa
	bl strchr
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	strb r8, [r6, #0x138]
	str r8, [r6, #0x144]
	add r0, r0, #1
	sub r1, r0, r5
	str r8, [r6, #0x148]
	mov r5, r0
	str r8, [r6, #0x14c]
	sub r4, r4, r1
	b _022FE8A0
_022FE88C:
	cmp r0, #3
	moveq r0, #1
	streq r0, [r6, #0x120]
	movne r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE8A0:
	cmp r4, #0
	bgt _022FE764
_022FE8A8:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE8B0:
	bl GhiDeliverIncomingFileData
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GhiProcessIncomingFileData

	arm_func_start GhiDoReceivingHeaders
GhiDoReceivingHeaders: ; 0x022FE8B8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	mov sl, r0
	mov r0, #0x1000
	mov r7, #1
	bl gsimalloc__cfg
	str r0, [sp, #4]
	cmp r0, #0
	bne _022FE8F0
	mov r0, r7
	str r0, [sl, #0x120]
	add sp, sp, #0x18
	str r0, [sl, #0x3c]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE8F0:
	ldr r1, [sp, #4]
	mov r3, #0x1000
	add r2, sp, #8
	mov r0, sl
	str r3, [sp, #8]
	bl GhiDoReceive
	mov r6, r0
	cmp r6, #3
	cmpne r6, #1
	beq _022FEDA0
	cmp r6, #0
	bne _022FE980
	ldr r0, [sl, #0x194]
	cmp r0, #0
	beq _022FE968
	ldr r2, [sp, #8]
	ldr r1, [sp, #4]
	add r0, sl, #0xc0
	bl ghiAppendDataToBuffer
	cmp r0, #0
	beq _022FEDA0
	mov r0, sl
	bl GhiDecryptReceivedData
	cmp r0, #0
	bne _022FE980
	mov r0, r7
	str r0, [sl, #0x120]
	mov r0, #0x11
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FE968:
	ldr r2, [sp, #8]
	ldr r1, [sp, #4]
	add r0, sl, #0x9c
	bl ghiAppendDataToBuffer
	cmp r0, #0
	beq _022FEDA0
_022FE980:
	ldr r1, [sl, #0x114]
	ldr r2, _022FEDB0 ; =0x51EB851F
	mov r0, r1, lsr #0x1f
	smull r1, r3, r2, r1
	add r3, r0, r3, asr #5
	cmp r3, #1
	ldr r5, [sl, #0xa0]
	ldr r4, [sl, #0x11c]
	bne _022FE9E0
	ldr r1, _022FEDB4 ; =ov00_0231AB3C
	add r0, r5, r4
	mov r2, #2
	bl strncmp
	cmp r0, #0
	beq _022FE9D4
	ldr r1, _022FEDB8 ; =ov00_0231ABB4
	add r0, r5, r4
	mov r2, #2
	bl strncmp
	cmp r0, #0
	bne _022FE9E0
_022FE9D4:
	add r0, r5, r4
	mov r7, #0
	b _022FE9EC
_022FE9E0:
	ldr r1, _022FEDBC ; =ov00_0231ABB8
	add r0, r5, r4
	bl strstr
_022FE9EC:
	cmp r0, #0
	bne _022FEA00
	ldr r1, _022FEDB8 ; =ov00_0231ABB4
	add r0, r5, r4
	bl strstr
_022FEA00:
	cmp r0, #0
	beq _022FED7C
	cmp r7, #1
	addeq r0, r0, #2
	mov r1, #0
	strb r1, [r0]
	ldr r1, [sl, #0xa0]
	add r6, r0, #2
	sub r0, r0, r1
	ldr r7, [sl, #0xa8]
	add r0, r0, #1
	str r0, [sl, #0xa8]
	str r0, [sl, #0xac]
	ldr r2, [sl, #0x114]
	sub r1, r6, r1
	ldr r3, _022FEDB0 ; =0x51EB851F
	mov r0, r2, lsr #0x1f
	smull r2, r8, r3, r2
	add r8, r0, r8, asr #5
	cmp r8, #1
	sub r7, r7, r1
	bne _022FEAC4
	cmp r7, #0
	beq _022FEA78
	ldr r0, [sl, #0xa0]
	mov r1, r6
	add r2, r7, #1
	bl memmove
	str r7, [sl, #0xa8]
	b _022FEA80
_022FEA78:
	add r0, sl, #0x9c
	bl GhiResetBuffer
_022FEA80:
	ldr r0, [sl, #0x17c]
	cmp r0, #0
	beq _022FEAA8
	mov r1, #0
	mov r0, sl
	mov r2, r1
	str r1, [sl, #0x17c]
	mov r3, #6
	str r3, [sl, #0x10]
	bl GhiCallProgressCallback
_022FEAA8:
	mov r1, #0
	mov r3, #8
	mov r0, sl
	mov r2, r1
	str r3, [sl, #0x10]
	bl GhiCallProgressCallback
	b _022FEDA0
_022FEAC4:
	cmp r8, #3
	bne _022FEC14
	ldr r0, [sl, #0x130]
	cmp r0, #0xa
	ble _022FEAEC
	mov r0, #1
	str r0, [sl, #0x120]
	mov r0, #0xb
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FEAEC:
	ldr r1, _022FEDC0 ; =ov00_0231ABC0
	add r0, r5, r4
	bl strstr
	cmp r0, #0
	beq _022FEC14
	add r4, r0, #9
	ldr r1, _022FEDC4 ; =_020AEDB0
	mov r2, #0
	b _022FEB14
_022FEB10:
	add r4, r4, #1
_022FEB14:
	ldrsb r0, [r4]
	cmp r0, #0
	blt _022FEB28
	cmp r0, #0x80
	blt _022FEB30
_022FEB28:
	mov r0, r2
	b _022FEB3C
_022FEB30:
	mov r0, r0, lsl #1
	ldrh r0, [r1, r0]
	and r0, r0, #0x100
_022FEB3C:
	cmp r0, #0
	bne _022FEB10
	mov r3, r4
	ldr r1, _022FEDC4 ; =_020AEDB0
	mov r2, #0
	b _022FEB58
_022FEB54:
	add r3, r3, #1
_022FEB58:
	ldrsb r0, [r3]
	cmp r0, #0
	beq _022FEB8C
	blt _022FEB70
	cmp r0, #0x80
	blt _022FEB78
_022FEB70:
	mov r0, r2
	b _022FEB84
_022FEB78:
	mov r0, r0, lsl #1
	ldrh r0, [r1, r0]
	and r0, r0, #0x100
_022FEB84:
	cmp r0, #0
	beq _022FEB54
_022FEB8C:
	mov r0, #0
	strb r0, [r3]
	ldrsb r0, [r4]
	cmp r0, #0x2f
	bne _022FEBF0
	ldr r0, [sl, #0x18]
	bl strlen
	mov r5, r0
	mov r0, r4
	bl strlen
	add r1, r5, #0xe
	add r0, r1, r0
	bl gsimalloc__cfg
	str r0, [sl, #0x12c]
	cmp r0, #0
	moveq r0, #1
	streq r0, [sl, #0x120]
	streq r0, [sl, #0x3c]
	str r4, [sp]
	ldrh r3, [sl, #0x20]
	ldr r0, [sl, #0x12c]
	ldr r2, [sl, #0x18]
	ldr r1, _022FEDC8 ; =ov00_0231ABCC
	bl OS_SPrintf
	b _022FEDA0
_022FEBF0:
	mov r0, r4
	bl goastrdup
	str r0, [sl, #0x12c]
	cmp r0, #0
	bne _022FEDA0
	mov r0, #1
	str r0, [sl, #0x120]
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FEC14:
	ldr r1, _022FEDCC ; =ov00_0231ABDC
	add r0, r5, r4
	bl strstr
	movs fp, r0
	beq _022FECEC
	ldr r8, _022FEDD0 ; =ov00_023184AC
	add r1, sp, #0xc
	mov r3, #5
_022FEC34:
	ldrb r2, [r8]
	ldrb r0, [r8, #1]
	add r8, r8, #2
	strb r2, [r1]
	strb r0, [r1, #1]
	add r1, r1, #2
	subs r3, r3, #1
	bne _022FEC34
	ldrb r2, [r8]
	add r8, fp, #0x10
	add r0, sp, #0xc
	mov sb, r8
	strb r2, [r1]
	bl strlen
	b _022FEC74
_022FEC70:
	add sb, sb, #1
_022FEC74:
	cmp sb, #0
	ldrnesb r1, [sb]
	cmpne r1, #0
	cmpne r1, #0xa
	cmpne r1, #0xd
	cmpne r1, #0x20
	bne _022FEC70
	sub r2, sb, r8
	cmp r2, r0
	ble _022FECB0
	mov r0, #1
	str r0, [sl, #0x120]
	mov r0, #0x10
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FECB0:
	cmp r0, r2
	bne _022FECE0
	add r1, sp, #0xc
	mov r0, r8
	bl strncmp
	cmp r0, #0
	blt _022FECE0
	mov r0, #1
	str r0, [sl, #0x120]
	mov r0, #0x10
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FECE0:
	mov r0, r8
	bl atoi
	str r0, [sl, #0x128]
_022FECEC:
	ldr r1, _022FEDD4 ; =ov00_0231ABEC
	add r0, r5, r4
	bl strstr
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	str r0, [sl, #0x134]
	cmp r0, #0
	beq _022FED24
	mov r0, #0
	strb r0, [sl, #0x138]
	str r0, [sl, #0x144]
	str r0, [sl, #0x148]
	str r0, [sl, #0x14c]
_022FED24:
	ldr r0, [sl, #0xc]
	sub r0, r0, #3
	cmp r0, #1
	movls r0, #1
	strls r0, [sl, #0x120]
	bls _022FEDA0
	mov r0, #0xa
	str r0, [sl, #0x10]
	cmp fp, #0
	beq _022FED60
	ldr r0, [sl, #0x128]
	cmp r0, #0
	moveq r0, #1
	streq r0, [sl, #0x120]
	beq _022FEDA0
_022FED60:
	cmp r7, #0
	ble _022FEDA0
	mov r0, sl
	mov r1, r6
	mov r2, r7
	bl GhiProcessIncomingFileData
	b _022FEDA0
_022FED7C:
	cmp r6, #2
	bne _022FEDA0
	mov r0, #1
	str r0, [sl, #0x120]
	mov r0, #7
	str r0, [sl, #0x3c]
	ldr r0, [sl, #0x4c]
	bl GOAGetLastError
	str r0, [sl, #0x50]
_022FEDA0:
	ldr r0, [sp, #4]
	bl gsifree__cfg
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022FEDB0: .word 0x51EB851F
_022FEDB4: .word ov00_0231AB3C
_022FEDB8: .word ov00_0231ABB4
_022FEDBC: .word ov00_0231ABB8
_022FEDC0: .word ov00_0231ABC0
_022FEDC4: .word _020AEDB0
_022FEDC8: .word ov00_0231ABCC
_022FEDCC: .word ov00_0231ABDC
_022FEDD0: .word ov00_023184AC
_022FEDD4: .word ov00_0231ABEC
	arm_func_end GhiDoReceivingHeaders

	arm_func_start GhiDoReceivingFile
GhiDoReceivingFile: ; 0x022FEDD8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov sb, r0
	bl current_time
	mov r7, r0
	mov r0, #0x2000
	mov r8, #0
	bl gsimalloc__cfg
	movs r6, r0
	bne _022FEE0C
	mov r0, #1
	str r0, [sb, #0x120]
	str r0, [sb, #0x3c]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022FEE0C:
	mov r5, #0x2000
	add r4, sp, #0
	b _022FEF04
_022FEE18:
	mov r0, sb
	mov r1, r6
	mov r2, r4
	str r5, [sp]
	bl GhiDoReceive
	cmp r0, #3
	cmpne r0, #1
	beq _022FEF1C
	cmp r0, #2
	bne _022FEE68
	mov r0, #1
	str r0, [sb, #0x120]
	ldr r1, [sb, #0x128]
	cmp r1, #0
	ble _022FEF1C
	ldr r0, [sb, #0x124]
	cmp r0, r1
	movlt r0, #0xf
	strlt r0, [sb, #0x3c]
	b _022FEF1C
_022FEE68:
	ldr r0, [sb, #0x194]
	cmp r0, #0
	beq _022FEEE4
	ldr r2, [sp]
	mov r1, r6
	add r0, sb, #0xc0
	bl ghiAppendDataToBuffer
	cmp r0, #0
	beq _022FEF1C
	ldr r1, [sb, #0xac]
	mov r0, sb
	str r1, [sb, #0xa8]
	bl GhiDecryptReceivedData
	cmp r0, #0
	bne _022FEEB8
	mov r0, #1
	str r0, [sb, #0x120]
	mov r0, #0x11
	str r0, [sb, #0x3c]
	b _022FEF1C
_022FEEB8:
	ldr r3, [sb, #0xac]
	ldr r0, [sb, #0xa8]
	subs r2, r0, r3
	beq _022FEEFC
	ldr r1, [sb, #0xa0]
	mov r0, sb
	add r1, r1, r3
	bl GhiProcessIncomingFileData
	cmp r0, #0
	beq _022FEF1C
	b _022FEEFC
_022FEEE4:
	ldr r2, [sp]
	mov r0, sb
	mov r1, r6
	bl GhiProcessIncomingFileData
	cmp r0, #0
	beq _022FEF1C
_022FEEFC:
	bl current_time
	sub r8, r0, r7
_022FEF04:
	ldr r0, [sb, #0x120]
	cmp r0, #0
	bne _022FEF1C
	ldr r0, [sb, #0x184]
	cmp r8, r0
	blo _022FEE18
_022FEF1C:
	mov r0, r6
	bl gsifree__cfg
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end GhiDoReceivingFile

	arm_func_start GpInitialize
GpInitialize: ; 0x022FEF28
	stmdb sp!, {r3, lr}
	ldr ip, _022FEF54 ; =ov00_02328800
	ldr ip, [ip]
	cmp ip, #1
	movne r0, #2
	ldmneia sp!, {r3, pc}
	cmp r0, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	bl GpiInitialize
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FEF54: .word ov00_02328800
	arm_func_end GpInitialize

