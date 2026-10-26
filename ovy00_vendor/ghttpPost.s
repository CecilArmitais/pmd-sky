	.include "asm/macros.inc"
	.include "include/ghttpPost.inc"

	.text

	arm_func_start ghiIsPostAutoFree
ghiIsPostAutoFree: ; 0x022FC1F0
	ldr r0, [r0, #0x18]
	bx lr
	arm_func_end ghiIsPostAutoFree


	arm_func_start ghiFreePost
ghiFreePost: ; 0x022FC1F8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4]
	bl ArrayFree
	mov r0, r4
	bl gsifree
	ldmia sp!, {r4, pc}
	arm_func_end ghiFreePost

	arm_func_start ghiPostGetContentType
ghiPostGetContentType: ; 0x022FC214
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
	arm_func_end ghiPostGetContentType

	arm_func_start ghiPostGetNoFilesContentLength
ghiPostGetNoFilesContentLength: ; 0x022FC26C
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
	bl gsXmlWriterGetDataLength
	add r8, r8, r0
_022FC2EC:
	add r6, r6, #1
	cmp r6, r7
	blt _022FC298
_022FC2F8:
	sub r0, r7, #1
	add r0, r8, r0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end ghiPostGetNoFilesContentLength

	arm_func_start ghiPostGetHasFilesContentLength
ghiPostGetHasFilesContentLength: ; 0x022FC304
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
	bl gsXmlWriterGetDataLength
	add r8, r8, r0
	ldr r0, [r6, #8]
	bl gsXmlWriterGetDataLength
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
	arm_func_end ghiPostGetHasFilesContentLength

	arm_func_start ghiPostGetContentLength
ghiPostGetContentLength: ; 0x022FC61C
	stmdb sp!, {r3, lr}
	ldr r1, [r0, #0x160]
	cmp r1, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r1, [r1, #0xc]
	cmp r1, #0
	beq _022FC644
	bl ghiPostGetHasFilesContentLength
	ldmia sp!, {r3, pc}
_022FC644:
	bl ghiPostGetNoFilesContentLength
	ldmia sp!, {r3, pc}
	arm_func_end ghiPostGetContentLength

	arm_func_start ghiPostStateInit
ghiPostStateInit: ; 0x022FC64C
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
	arm_func_end ghiPostStateInit

	arm_func_start ghiPostStateCleanup
ghiPostStateCleanup: ; 0x022FC6DC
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
	arm_func_end ghiPostStateCleanup

	arm_func_start ghiPostInitState
ghiPostInitState: ; 0x022FC718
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
	bl ghiPostStateInit
	cmp r0, #0
	bne _022FC814
	subs r7, r7, #1
	bmi _022FC7FC
_022FC7E4:
	ldr r0, [r4, #0x164]
	mov r1, r7
	bl ArrayNth
	bl ghiPostStateCleanup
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
	bl ghiPostGetContentLength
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
	arm_func_end ghiPostInitState

	arm_func_start ghiPostCleanupState
ghiPostCleanupState: ; 0x022FC85C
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
	bl ghiPostStateCleanup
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
	arm_func_end ghiPostCleanupState

	arm_func_start ghiPostStringStateDoPosting
ghiPostStringStateDoPosting: ; 0x022FC8D4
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
	bl ghiAppendCharToBuffer
	b _022FC9DC
_022FC98C:
	cmp r7, #0x20
	bne _022FC9A4
	mov r0, sb
	mov r1, fp
	bl ghiAppendCharToBuffer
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
	bl ghiTrySendThenBuffer
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FCA0C:
	ldr r0, [sl, #0x194]
	cmp r0, #0
	bne _022FCA4C
	mov r0, sl
	bl ghiSendBufferedData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sl, #0x64]
	ldr r0, [sl, #0x60]
	cmp r1, r0
	bne _022FCA44
	add r0, sl, #0x54
	bl ghiResetBuffer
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
	arm_func_end ghiPostStringStateDoPosting

	arm_func_start ghiPostXmlStateDoPosting
ghiPostXmlStateDoPosting: ; 0x022FCA60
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
	bl gsXmlWriterGetDataLength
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
	bl gsXmlWriterGetData
	mov r7, r0
	mov r0, r4
	bl gsXmlWriterGetDataLength
	mov r2, r0
	mov r0, r6
	mov r1, r7
	bl ghiTrySendThenBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	add r1, sp, #0
	mov r0, r6
	mov r2, r5
	bl ghiTrySendThenBuffer
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FCB10:
	bl gsXmlWriterGetData
	mov r7, r0
	mov r0, r4
	bl gsXmlWriterGetDataLength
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
	bl ghiEncryptDataToBuffer
	cmp r0, #0
	bne _022FCB70
_022FCB68:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FCB70:
	add r0, r6, #0x78
	bl ghiResetBuffer
	mov r0, r6
	bl ghiSendBufferedData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r6, #0x64]
	ldr r0, [r6, #0x60]
	cmp r1, r0
	bne _022FCBA4
	add r0, r6, #0x54
	bl ghiResetBuffer
_022FCBA4:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end ghiPostXmlStateDoPosting

	arm_func_start ghiPostFileDiskStateDoPosting
ghiPostFileDiskStateDoPosting: ; 0x022FCBAC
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
	bl ghiTrySendThenBuffer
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
	bl ghiTrySendThenBuffer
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
	arm_func_end ghiPostFileDiskStateDoPosting

	arm_func_start ghiPostFileMemoryStateDoPosting
ghiPostFileMemoryStateDoPosting: ; 0x022FCD00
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
	bl ghiDoSend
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
	bl ghiTrySendThenBuffer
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
	bl ghiTrySendThenBuffer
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
	bl ghiTrySendThenBuffer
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
	arm_func_end ghiPostFileMemoryStateDoPosting

	arm_func_start ghiPostStateDoPosting
ghiPostStateDoPosting: ; 0x022FCEDC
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
	bl gsXmlWriterGetDataLength
	ldr r1, [r8]
	mov sb, r0
	ldr r0, [r1, #8]
	bl gsXmlWriterGetDataLength
	ldr r1, [r8]
	mov r5, r0
	ldr r0, [r1, #8]
	bl gsXmlWriterGetDataLength
	ldr r1, [r8]
	mov r4, r0
	ldr r0, [r1, #8]
	bl gsXmlWriterGetDataLength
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
	bl ghiTrySendThenBuffer
	cmp r0, #0
	addeq sp, sp, #0x820
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	cmp r0, #2
	addeq sp, sp, #0x820
	moveq r0, #2
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	add r0, r7, #0x54
	bl ghiResetBuffer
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
	bl ghiEncryptDataToBuffer
	cmp r0, #0
	addeq sp, sp, #0x820
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	mov r0, r7
	bl ghiSendBufferedData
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
	bl ghiResetBuffer
_022FD518:
	ldr r0, [r8]
	ldr r0, [r0]
	cmp r0, #0
	bne _022FD53C
	mov r0, r8
	mov r1, r7
	bl ghiPostStringStateDoPosting
	add sp, sp, #0x820
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022FD53C:
	cmp r0, #3
	bne _022FD558
	mov r0, r8
	mov r1, r7
	bl ghiPostXmlStateDoPosting
	add sp, sp, #0x820
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022FD558:
	cmp r0, #1
	mov r0, r8
	mov r1, r7
	bne _022FD574
	bl ghiPostFileDiskStateDoPosting
	add sp, sp, #0x820
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022FD574:
	bl ghiPostFileMemoryStateDoPosting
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
	arm_func_end ghiPostStateDoPosting

	arm_func_start ghiPostDoPosting
ghiPostDoPosting: ; 0x022FD5A0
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
	bl ghiSendBufferedData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sl, #0x64]
	ldr r0, [sl, #0x60]
	cmp r1, r0
	movlt r0, #2
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sl, #0x54
	bl ghiResetBuffer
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
	bl ghiTrySendThenBuffer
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
	bl ghiPostStateDoPosting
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
	bl ghiEncryptDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sl, #0x78
	bl ghiResetBuffer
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
	bl ghiTrySendThenBuffer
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
	arm_func_end ghiPostDoPosting
