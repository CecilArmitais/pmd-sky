	.include "asm/macros.inc"
	.include "asm/include/wl_MA.inc"

	.text

	arm_func_start MA_DataReqCmd
MA_DataReqCmd: ; 0x027EF5EC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r1, _027EF7B0 ; =0x0380FFF4
	mov r8, r0
	ldr r4, [r1]
	ldrh r1, [r8, #0x16]
	ldr r0, _027EF7B4 ; =0x000005E4
	add r5, r4, #0x344
	cmp r1, r0
	add r6, r4, #0x31c
	movhi r0, #5
	bhi _027EF7A8
	ldrh r0, [r6, #0x12]
	cmp r0, #1
	bne _027EF64C
	add r0, r8, #0x28
	bl CAM_Search
	mov r7, r0
	cmp r7, #0xff
	beq _027EF644
	bl CAM_GetStaState
	cmp r0, #0x40
	beq _027EF650
_027EF644:
	mov r0, #0xa
	b _027EF7A8
_027EF64C:
	ldrh r7, [r5, #0x88]
_027EF650:
	ldr r0, _027EF7B0 ; =0x0380FFF4
	strh r7, [r8, #0x12]
	ldr r0, [r0]
	ldr r0, [r0, #0x3ec]
	strh r0, [r8, #0x14]
	ldrh r0, [r8, #0x1e]
	tst r0, #0xff
	strneh r0, [r8, #0x20]
	movne r0, #0
	strneh r0, [r8, #0x1e]
	bne _027EF688
	mov r0, r7
	bl CAM_GetTxRate
	strh r0, [r8, #0x20]
_027EF688:
	ldrh r0, [r8, #0x16]
	cmp r0, #0
	bne _027EF6B0
	ldrh r1, [r5, #0x8a]
	mov r0, #0x1c
	orr r1, r1, #0x40
	bic r1, r1, #0x4000
	strh r1, [r8, #0x24]
	strh r0, [r8, #0x22]
	b _027EF6D4
_027EF6B0:
	ldrh r0, [r5, #0x8a]
	strh r0, [r8, #0x24]
	ldrh r0, [r6, #0x18]
	cmp r0, #0
	ldrh r0, [r8, #0x16]
	addeq r0, r0, #0x1c
	streqh r0, [r8, #0x22]
	addne r0, r0, #0x24
	strneh r0, [r8, #0x22]
_027EF6D4:
	ldrh r0, [r6, #0x12]
	cmp r0, #1
	beq _027EF6F0
	cmp r0, #2
	cmpne r0, #3
	beq _027EF76C
	b _027EF7A4
_027EF6F0:
	add r0, r8, #0x34
	add r1, r8, #0x2e
	bl sub_027EA0E0
	add r0, r8, #0x2e
	add r1, r5, #0x64
	bl sub_027EA0E0
	cmp r7, #0
	bne _027EF748
	mov r1, r8
	add r0, r4, #0x200
	bl CAM_AddBcFrame
	ldr r0, _027EF7B0 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x500
	ldrh r1, [r0, #0x32]
	ldrh r2, [r0, #0x2e]
	mvn r0, r1
	tst r2, r0
	bne _027EF7A4
	mov r0, #2
	bl TxqPri
	b _027EF7A4
_027EF748:
	add r0, r8, #0x10
	bl CAM_IncFrameCount
	mov r2, r8
	add r0, r4, #0x200
	add r1, r4, #0x194
	bl MoveHeapBuf
	mov r0, #0
	bl TxqPri
	b _027EF7A4
_027EF76C:
	add r0, r8, #0x34
	add r1, r8, #0x28
	bl sub_027EA0E0
	add r0, r8, #0x28
	add r1, r5, #0x64
	bl sub_027EA0E0
	add r0, r8, #0x10
	bl CAM_IncFrameCount
	mov r2, r8
	add r0, r4, #0x200
	add r1, r4, #0x194
	bl MoveHeapBuf
	mov r0, #0
	bl TxqPri
_027EF7A4:
	mov r0, #0x81
_027EF7A8:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_027EF7B0: .word 0x0380FFF4
_027EF7B4: .word 0x000005E4
	arm_func_end MA_DataReqCmd

	arm_func_start MA_KeyDataReqCmd
MA_KeyDataReqCmd: ; 0x027EF7B8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r2, _027EF944 ; =0x0380FFF4
	mov sl, r0
	ldr r2, [r2]
	mov sb, #1
	add r0, r2, #0x600
	ldrh r6, [r0, #0x90]
	add r4, r2, #0x31c
	strh sb, [r1, #2]
	ldrh r1, [r4, #0x12]
	add r0, r2, #0x2c
	add r5, r0, #0x400
	cmp r1, #2
	movne r0, #0xb
	bne _027EF93C
	ldrh r0, [sl, #0x10]
	cmp r0, #0x204
	movhi r0, #5
	bhi _027EF93C
	ldrh r0, [r5, #0x50]
	add fp, r5, #0x50
	cmp r0, #0
	moveq sb, #0
	mov r0, #0x14
	mul r8, sb, r0
	ldrh r1, [fp, r8]
	cmp r1, #0
	movne r0, #8
	bne _027EF93C
	ldr r1, _027EF948 ; =0x04808094
	ldrh r1, [r1]
	tst r1, #0x8000
	movne r0, #8
	bne _027EF93C
	add r1, r5, r8
	ldr r7, [r1, #0x58]
	mov r1, #0
	strh r1, [r7]
	strh r1, [r7, #4]
	strh r0, [r7, #8]
	ldrh r0, [sl, #0x10]
	ldr r3, _027EF94C ; =_027F74AC
	add r0, r0, #0x1e
	strh r0, [r7, #0xa]
	mov r0, #0x118
	strh r0, [r7, #0xc]
	add r0, r7, #0x10
	add r1, r2, #0x3a8
	add r2, r4, #8
	bl WSetMacAdrs3
	ldrh r0, [sl, #0x12]
	strh r0, [r7, #0x24]
	ldrh r0, [sl, #0x10]
	cmp r0, #0
	beq _027EF8B0
	cmp sb, #0
	bne _027EF8A0
	bl WUpdateCounter
_027EF8A0:
	ldr r1, [sl, #0x14]
	ldrh r2, [sl, #0x10]
	add r0, r7, #0x26
	bl DMA_Write
_027EF8B0:
	tst r6, #4
	beq _027EF8E0
	ldrh r0, [sl, #0x10]
	add r1, r7, #0x24
	add r0, r0, #2
	add r0, r1, r0
	add r0, r0, #3
	ldr r1, _027EF950 ; =0x0000B6B8
	bic r2, r0, #3
	ldr r0, _027EF954 ; =0x00001D46
	strh r1, [r2]
	strh r0, [r2, #2]
_027EF8E0:
	mov r0, #0x1000000
	bl OS_DisableIrqMask
	mov r2, #2
	ldr r1, _027EF958 ; =0x00003FFF
	strh r2, [fp, r8]
	add r5, r5, #0x52
	ldrh r2, [r5, r8]
	and r1, r7, r1
	add r3, r2, #1
	mov r2, r1, lsr #1
	ldr r1, _027EF948 ; =0x04808094
	strh r3, [r5, r8]
	orr r2, r2, #0x8000
	strh r2, [r1]
	ldrh r1, [r4, #0x1e]
	mov r4, r0
	mov r0, r1, lsl #0x18
	movs r0, r0, lsr #0x1f
	bne _027EF930
	bl WSetKSID
_027EF930:
	mov r0, r4
	bl OS_EnableIrqMask
	mov r0, #0
_027EF93C:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027EF944: .word 0x0380FFF4
_027EF948: .word 0x04808094
_027EF94C: .word _027F74AC
_027EF950: .word 0x0000B6B8
_027EF954: .word 0x00001D46
_027EF958: .word 0x00003FFF
	arm_func_end MA_KeyDataReqCmd

	arm_func_start MA_MpReqCmd
MA_MpReqCmd: ; 0x027EF95C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	ldr r2, _027EFDE8 ; =0x0380FFF4
	mov sl, r0
	ldr r4, [r2]
	mov sb, #1
	add r0, r4, #0x600
	ldrh r0, [r0, #0x90]
	add r7, r4, #0x31c
	strh sb, [r1, #2]
	ldrh r1, [r7, #0x12]
	str r0, [sp, #4]
	add r0, r4, #0x2c
	add r6, r0, #0x400
	cmp r1, #1
	movne r0, #0xb
	bne _027EFDDC
	ldrh r0, [r6, #0x3c]
	cmp r0, #0
	movne r0, #8
	bne _027EFDDC
	ldrh r0, [sl, #0x10]
	ldr r5, [r6, #0x44]
	tst r0, #0x8000
	beq _027EFA00
	tst r0, #2
	ldreqh r0, [r6, #0x94]
	streqh r0, [sl, #0x14]
	ldrh r0, [sl, #0x10]
	tst r0, #4
	ldreqh r0, [r6, #0xa0]
	streqh r0, [sl, #0x16]
	ldrh r0, [sl, #0x10]
	tst r0, #8
	ldreqh r0, [r6, #0x96]
	streqh r0, [sl, #0x18]
	ldrh r0, [sl, #0x10]
	tst r0, #0x10
	ldreqh r0, [r6, #0x9c]
	moveq sb, #0
	streqh r0, [sl, #0x1c]
_027EFA00:
	ldrh r0, [sl, #0x1c]
	cmp r0, #0x204
	movhi r0, #5
	bhi _027EFDDC
	mov r1, #2
	mov r8, #0
	b _027EFA30
_027EFA1C:
	ldrh r0, [sl, #0x16]
	tst r0, r1
	mov r0, r1, lsl #0x11
	addne r8, r8, #1
	mov r1, r0, lsr #0x10
_027EFA30:
	cmp r1, #0
	bne _027EFA1C
	ldrh r0, [sl, #0x14]
	strh r0, [r6, #0x94]
	ldrh r0, [sl, #0x14]
	tst r0, #0x8000
	beq _027EFA7C
	ldr r1, _027EFDEC ; =0x00007FFF
	mov r2, #0xea
	and r0, r0, r1
	strh r0, [sl, #0x14]
	ldrh r0, [sl, #0x14]
	sub r0, r0, #0xd0
	mov r0, r0, lsr #2
	strh r2, [r5, #0xe]
	cmp r0, #0x10000
	bls _027EFACC
	mov r0, #5
	b _027EFDDC
_027EFA7C:
	ldr r1, [sp, #4]
	tst r1, #2
	movne fp, #1
	moveq fp, #0
	add r3, fp, #6
	movne r1, #2
	movne r2, #6
	add r0, r0, fp
	add r3, r3, #0x200
	moveq r1, fp
	moveq r2, fp
	cmp r0, r3
	movhi r0, #5
	bhi _027EFDDC
	mov r3, r0, lsl #2
	add r3, r3, #0xd0
	add r1, r1, r3
	strh r1, [sl, #0x14]
	add r1, r2, #0xea
	strh r1, [r5, #0xe]
_027EFACC:
	add r0, r0, #9
	bic fp, r0, #1
	mul r0, fp, r8
	str r0, [sp]
	ldr r1, [sp]
	add r0, r4, #0x188
	add r1, r1, #0x1a
	bl AllocateHeapBuf
	str r0, [r6, #0x90]
	cmp r0, #0
	moveq r0, #8
	beq _027EFDDC
	mov r0, #1
	strh r0, [r6, #0x3c]
	ldrh r0, [r6, #0x3e]
	mov r2, #0
	add r0, r0, #1
	strh r0, [r6, #0x3e]
	ldrh r0, [sl, #0x18]
	add r3, r7, #8
	strh r0, [r6, #0x96]
	ldrh r0, [sl, #0x16]
	mov ip, #0x14
	strh r0, [r6, #0x98]
	strh r2, [r6, #0x9a]
	ldrh r0, [sl, #0x1c]
	mov lr, #0x228
	strh r0, [r6, #0x9c]
	ldrh r1, [sl, #0x12]
	add r0, r5, #0x10
	strh r1, [r6, #0x9e]
	strh r2, [r5]
	ldrh r7, [sl, #0x16]
	ldr r1, _027EFDF0 ; =_027F74BC
	strh r7, [r5, #2]
	strh r2, [r5, #4]
	strh ip, [r5, #8]
	ldrh r7, [sl, #0x1c]
	add r2, r4, #0x3a8
	add r7, r7, #0x22
	strh r7, [r5, #0xa]
	strh lr, [r5, #0xc]
	ldrh ip, [sl, #0x14]
	ldrh r7, [r5, #0xe]
	add ip, ip, #0xa
	mla r7, ip, r8, r7
	strh r7, [r5, #0xe]
	bl WSetMacAdrs3
	ldrh r0, [sl, #0x10]
	tst r0, #0x8000
	ldrneh r1, [r5, #0x22]
	ldrne r0, _027EFDF4 ; =0x0000FFFF
	cmpne r1, r0
	ldreq r0, _027EFDF4 ; =0x0000FFFF
	movne r7, #0x4000
	streqh r0, [r5, #0x22]
	ldrh r0, [sl, #0x14]
	moveq r7, #0
	strh r0, [r5, #0x24]
	ldrh r0, [sl, #0x16]
	cmp sb, #0
	strh r0, [r5, #0x26]
	ldrh r0, [sl, #0x1e]
	strh r0, [r5, #0x28]
	ldrneh r0, [sl, #0x1c]
	cmpne r0, #0
	beq _027EFBEC
	bl WUpdateCounter
	ldr r1, [sl, #0x20]
	ldrh r2, [sl, #0x1c]
	add r0, r5, #0x2a
	bl DMA_Write
_027EFBEC:
	ldr r0, [sp, #4]
	tst r0, #4
	beq _027EFC20
	ldrh r0, [sl, #0x1c]
	add r1, r5, #0x28
	add r0, r0, #2
	add r0, r1, r0
	add r0, r0, #3
	ldr r1, _027EFDF8 ; =0x0000B6B8
	bic r2, r0, #3
	ldr r0, _027EFDFC ; =0x00001D46
	strh r1, [r2]
	strh r0, [r2, #2]
_027EFC20:
	ldr r0, [r6, #0x90]
	mov r1, #0x184
	strh r1, [r0, #0xc]
	ldr r0, [sp]
	ldr r1, [r6, #0x90]
	add r0, r0, #0xb
	mov r0, r0, lsr #1
	strh r0, [r1, #0xe]
	ldrh r1, [sl, #0x16]
	ldr r0, [r6, #0x90]
	mov r3, #0
	strh r1, [r0, #0x10]
	ldr r0, [r6, #0x90]
	ldr sb, _027EFDF4 ; =0x0000FFFF
	strh r8, [r0, #0x14]
	ldr r0, [r6, #0x90]
	mov r1, #1
	strh fp, [r0, #0x16]
	ldr r0, [r6, #0x90]
	mov r2, #2
	strh r3, [r0, #0x18]
	ldr r0, [r6, #0x90]
	add r0, r0, #0x1a
	b _027EFCA8
_027EFC80:
	ldrh ip, [sl, #0x16]
	tst ip, r2
	strneh sb, [r0]
	strneh r3, [r0, #2]
	strneh r3, [r0, #6]
	strneh r1, [r0, #4]
	mov r2, r2, lsl #0x11
	addne r0, r0, fp
	mov r2, r2, lsr #0x10
	add r1, r1, #1
_027EFCA8:
	cmp r2, #0
	bne _027EFC80
	ldrh r0, [sl, #0x14]
	ldr r2, _027EFE00 ; =0x048080C4
	strh r0, [r2]
	ldrh r0, [r5, #0xe]
	strh r0, [r2, #-4]
	ldrh r1, [sl, #0x1a]
	ldrh r0, [sl, #0x18]
	rsb sb, r1, #0x10000
	cmp r0, #0
	bne _027EFD40
	ldrh r0, [r2, #-0xc4]
	ldrh r1, [sl, #0x1c]
	cmp r0, #0x1440
	ldrh r0, [sl, #0x14]
	add r1, r1, #0x22
	mul r2, r0, r8
	mov r1, r1, lsl #2
	add r3, r1, #0x60
	addne r3, r3, #0x3e8
	add r0, r2, #0x388
	add r0, r3, r0
	mov r1, #0xa
	add r0, r0, #0x32
	bl _u32_div_f
	mov r4, r0
	bl OS_DisableInterrupts
	ldr r1, _027EFE04 ; =0x00003FFF
	ldr r2, _027EFE08 ; =0x04808118
	and r1, r5, r1
	mov r1, r1, lsr #1
	orr r1, r1, #0x8000
	strh r4, [r2]
	orr r1, r1, r7
	strh r1, [r2, #-0x88]
	bl OS_RestoreInterrupts
	b _027EFDD8
_027EFD40:
	bl OS_DisableInterrupts
	ldr r1, _027EFE0C ; =0x048080F8
	mov r8, r0
	ldrh r0, [r1]
	mov r1, #0xa
	add r0, sb, r0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl _u32_div_f
	ldrh r3, [sl, #0x18]
	add r1, r0, #3
	cmp r1, r3
	bhs _027EFDA8
	ldr r1, _027EFE04 ; =0x00003FFF
	ldr r2, _027EFE08 ; =0x04808118
	sub r3, r3, r0
	and r0, r5, r1
	sub r1, r3, #1
	mov r0, r0, lsr #1
	orr r0, r0, #0x8000
	strh r1, [r2]
	orr r1, r0, r7
	mov r0, r8
	strh r1, [r2, #-0x88]
	bl OS_RestoreInterrupts
	b _027EFDD8
_027EFDA8:
	mov r0, r8
	bl OS_RestoreInterrupts
	ldr r1, [r6, #0x90]
	add r0, r4, #0x188
	bl ReleaseHeapBuf
	mov r0, #0
	strh r0, [r6, #0x3c]
	ldrh r1, [r6, #0x3e]
	mov r0, #5
	sub r1, r1, #1
	strh r1, [r6, #0x3e]
	b _027EFDDC
_027EFDD8:
	mov r0, #0
_027EFDDC:
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027EFDE8: .word 0x0380FFF4
_027EFDEC: .word 0x00007FFF
_027EFDF0: .word _027F74BC
_027EFDF4: .word 0x0000FFFF
_027EFDF8: .word 0x0000B6B8
_027EFDFC: .word 0x00001D46
_027EFE00: .word 0x048080C4
_027EFE04: .word 0x00003FFF
_027EFE08: .word 0x04808118
_027EFE0C: .word 0x048080F8
	arm_func_end MA_MpReqCmd

	arm_func_start MA_TestDataReqCmd
MA_TestDataReqCmd: ; 0x027EFE10
	stmdb sp!, {r4, lr}
	mov r2, #1
	strh r2, [r1, #2]
	mov r4, r0
	rsb r0, r2, #0x10000
	strh r0, [r4, #0xc]
	mov r0, #0
	strh r0, [r4, #0x12]
	ldrh r1, [r4, #0x16]
	add r0, r4, #0x10
	strh r1, [r4, #0x22]
	bl CAM_IncFrameCount
	ldr r0, _027EFE6C ; =0x0380FFF4
	mov r2, r4
	ldr r1, [r0]
	add r0, r1, #0x200
	add r1, r1, #0x194
	bl MoveHeapBuf
	mov r0, #0
	bl TxqPri
	mov r0, #0
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EFE6C: .word 0x0380FFF4
	arm_func_end MA_TestDataReqCmd

	arm_func_start MA_ClrDataReqCmd
MA_ClrDataReqCmd: ; 0x027EFE70
	stmdb sp!, {r4, lr}
	mov r2, #1
	strh r2, [r1, #2]
	mov r4, r0
	ldrh r0, [r4, #0x10]
	tst r0, #1
	beq _027EFE90
	bl ClearTxKeyData
_027EFE90:
	ldrh r0, [r4, #0x10]
	tst r0, #2
	beq _027EFEA0
	bl ClearTxMp
_027EFEA0:
	ldrh r0, [r4, #0x10]
	tst r0, #4
	beq _027EFEB0
	bl ClearTxData
_027EFEB0:
	mov r0, #0
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end MA_ClrDataReqCmd

	arm_func_start IssueMaDataConfirm
IssueMaDataConfirm: ; 0x027EFEBC
	stmdb sp!, {r3, lr}
	ldrh r2, [r1, #0xe]
	mov r3, #2
	add lr, r1, r2, lsl #1
	ldrh ip, [lr, #0x10]
	mov r2, #0
	strh ip, [r1, #0xc]
	strh r3, [lr, #0x12]
	strh r2, [lr, #0x14]
	ldrh r2, [r1, #0x18]
	strh r2, [lr, #0x16]
	bl SendMessageToWmDirect
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end IssueMaDataConfirm
