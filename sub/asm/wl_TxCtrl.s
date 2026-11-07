	.include "asm/macros.inc"
	.include "asm/include/wl_TxCtrl.inc"

	.text

	arm_func_start TxqPri
TxqPri: ; 0x027EFEF4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	ldr r1, _027F0108 ; =0x0380FFF4
	mov sl, r0
	ldr r2, [r1]
	mov r0, #0xc
	add r1, r2, #0x194
	mla fp, sl, r0, r1
	add r0, r2, #0x2c
	ldrh r1, [fp, #8]
	add r5, r0, #0x400
	mov r0, #0x14
	mla r6, sl, r0, r5
	cmp r1, #0
	add r4, r2, #0x344
	beq _027F00FC
	mov r0, #0x1000000
	bl OS_DisableIrqMask
	ldrh r1, [r6]
	str r0, [sp]
	cmp r1, #0
	beq _027EFF54
	bl OS_EnableIrqMask
	b _027F00FC
_027EFF54:
	ldr r7, [fp]
	mvn r0, #0
	str r0, [sp, #8]
_027EFF60:
	ldr r0, [sp, #8]
	cmp r7, r0
	bne _027EFF78
	ldr r0, [sp]
	bl OS_EnableIrqMask
	b _027F00FC
_027EFF78:
	mov r0, r7
	str r7, [sp, #4]
	bl GetHeapBufNextAdrs
	mov r1, r7
	add r8, r1, #0x10
	mov r7, r0
	ldrh sb, [r8, #2]
	mov r0, r8
	bl CheckFrameTimeout
	cmp r0, #0
	beq _027EFFDC
	ldrh r1, [r5, #0xae]
	mov r0, r8
	add r1, r1, #1
	strh r1, [r5, #0xae]
	mov r1, #2
	strh r1, [r8, #8]
	ldrh r2, [r6, #4]
	mov r1, #0
	add r2, r2, #1
	strh r2, [r6, #4]
	ldr r2, [r6, #0x10]
	mov lr, pc
	bx r2
_027EFFD8:
	b _027EFF60
_027EFFDC:
	cmp sl, #0
	beq _027EFFFC
	cmp sl, #1
	bne _027F003C
	mov r0, sb
	bl CAM_GetStaState
	cmp r0, #0x40
	bne _027F003C
_027EFFFC:
	mov r0, sb
	bl CAM_IsActive
	cmp r0, #0
	beq _027EFF60
	mov r0, sb
	bl CAM_GetStaState
	cmp r0, #0x40
	beq _027F003C
	mov r2, #2
	mov r0, fp
	sub r1, r8, #0x10
	strh r2, [r8, #8]
	bl IssueMaDataConfirm
	mov r0, r8
	bl CAM_DecFrameCount
	b _027EFF60
_027F003C:
	mov r0, #1
	strh r0, [r6]
	ldrh r0, [r6, #2]
	add r0, r0, #1
	strh r0, [r6, #2]
	str r8, [r6, #0xc]
	ldrh r0, [r4, #0x10]
	ldr r5, [r6, #8]
	cmp r0, #0
	bne _027F006C
	mov r0, #2
	bl WSetPowerState
_027F006C:
	ldr r1, [sp, #4]
	mov r0, r5
	bl CopyTxFrmToMacBuf
	ldrh r0, [r4, #0xc]
	cmp r0, #1
	bne _027F009C
	mov r0, sb
	bl CAM_GetFrameCount
	cmp r0, #1
	ldrhih r0, [r5, #0xc]
	orrhi r0, r0, #0x2000
	strhih r0, [r5, #0xc]
_027F009C:
	ldr r1, _027F010C ; =0x00003FFF
	ldr r0, _027F0110 ; =0x048080A0
	ldrh r4, [r8, #0x14]
	and r2, r5, r1
	and r1, r4, #0xc
	cmp r1, #4
	mov r1, r2, lsr #1
	add r3, r0, sl, lsl #2
	moveq r0, r1, lsl #0x10
	moveq r0, r0, lsr #0x10
	orreq r0, r0, #0xa000
	streqh r0, [r3]
	beq _027F00F4
	and r0, r4, #0xfc
	cmp r0, #0x50
	mov r0, r1, lsl #0x10
	moveq r0, r0, lsr #0x10
	orreq r0, r0, #0x9000
	streqh r0, [r3]
	movne r0, r0, lsr #0x10
	orrne r0, r0, #0x8000
	strneh r0, [r3]
_027F00F4:
	ldr r0, [sp]
	bl OS_EnableIrqMask
_027F00FC:
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027F0108: .word 0x0380FFF4
_027F010C: .word 0x00003FFF
_027F0110: .word 0x048080A0
	arm_func_end TxqPri

	arm_func_start CopyTxFrmToMacBuf
CopyTxFrmToMacBuf: ; 0x027F0114
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	ldrh r1, [r4, #0x24]
	mov r5, r0
	tst r1, #0x4000
	beq _027F01F0
	ldr r0, _027F0268 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x50]
	cmp r0, #3
	bne _027F0148
	bl WUpdateCounter
_027F0148:
	ldrh r1, [r4, #0xc]
	ldr r0, _027F026C ; =0x0000FFFF
	cmp r1, r0
	bne _027F0170
	ldrh r3, [r4, #0x16]
	mov r0, r5
	add r1, r4, #0x18
	add r2, r4, #0x3c
	bl DMA_WepWriteHeaderData
	b _027F0184
_027F0170:
	ldr r2, [r4, #0x3c]
	ldrh r3, [r4, #0x16]
	mov r0, r5
	add r1, r4, #0x18
	bl DMA_WepWriteHeaderData
_027F0184:
	ldr r3, _027F0270 ; =0x04808044
	ldr r1, _027F0268 ; =0x0380FFF4
	ldrh r2, [r3]
	ldrh r0, [r3]
	add r0, r2, r0, lsl #8
	strh r0, [r5, #0x24]
	ldr r0, [r1]
	ldrh r2, [r3]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x36]
	and r2, r2, #0xff
	orr r0, r2, r0, lsl #14
	strh r0, [r5, #0x26]
	ldr r0, [r1]
	add r0, r0, #0x600
	ldrh r0, [r0, #0x90]
	tst r0, #8
	beq _027F0224
	ldrh r0, [r4, #0x22]
	add r1, r5, #0xc
	add r0, r1, r0
	sub r0, r0, #7
	bic r1, r0, #1
	mov r0, #0
	strh r0, [r1]
	strh r0, [r1, #2]
	b _027F0224
_027F01F0:
	ldrh r2, [r4, #0xc]
	ldr r1, _027F026C ; =0x0000FFFF
	cmp r2, r1
	bne _027F0214
	ldrh r2, [r4, #0x16]
	add r1, r4, #0x18
	add r2, r2, #0x24
	bl DMA_Write
	b _027F0224
_027F0214:
	ldr r2, [r4, #0x3c]
	ldrh r3, [r4, #0x16]
	add r1, r4, #0x18
	bl DMA_WriteHeaderData
_027F0224:
	ldr r0, _027F0268 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x600
	ldrh r0, [r0, #0x90]
	tst r0, #4
	beq _027F0260
	ldrh r0, [r4, #0x22]
	add r1, r5, #0xc
	add r0, r1, r0
	sub r0, r0, #1
	ldr r1, _027F0274 ; =0x0000B6B8
	bic r2, r0, #3
	ldr r0, _027F0278 ; =0x00001D46
	strh r1, [r2]
	strh r0, [r2, #2]
_027F0260:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F0268: .word 0x0380FFF4
_027F026C: .word 0x0000FFFF
_027F0270: .word 0x04808044
_027F0274: .word 0x0000B6B8
_027F0278: .word 0x00001D46
	arm_func_end CopyTxFrmToMacBuf

	arm_func_start CheckFrameTimeout
CheckFrameTimeout: ; 0x027F027C
	ldr r1, _027F02F8 ; =0x0380FFF4
	ldrh r2, [r0, #0x14]
	ldr r3, [r1]
	mov r1, r2, lsl #0x1c
	add ip, r3, #0x344
	ldrh r3, [ip, #0x8c]
	movs r1, r1, lsr #0x1e
	mov r1, r3, lsl #0x13
	mov r3, r1, lsr #0x10
	bne _027F02D0
	ldrh r1, [ip, #0xc]
	cmp r1, #1
	bne _027F02D8
	mov r1, r2, lsl #0x18
	mov r1, r1, lsr #0x1c
	cmp r1, #1
	cmpne r1, #3
	cmpne r1, #0xb
	moveq r1, r3, lsl #0xd
	moveq r3, r1, lsr #0x10
	b _027F02D8
_027F02D0:
	mov r1, r3, lsl #0xd
	mov r3, r1, lsr #0x10
_027F02D8:
	ldr r1, [ip, #0xa8]
	ldrh r0, [r0, #4]
	sub r0, r1, r0
	mov r0, r0, lsl #0x10
	cmp r3, r0, lsr #16
	movlo r0, #1
	movhs r0, #0
	bx lr
	.align 2, 0
_027F02F8: .word 0x0380FFF4
	arm_func_end CheckFrameTimeout

	arm_func_start TxqEndData
TxqEndData: ; 0x027F02FC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r2, _027F0474 ; =0x0380FFF4
	mov sb, r0
	ldr r4, [r2]
	mov r8, r1
	add r5, r4, #0x194
	add r6, r4, #0x344
	sub r7, sb, #0x10
	bl CAM_DecFrameCount
	ldrh r0, [sb, #8]
	tst r0, #2
	bne _027F0390
	ldr r0, [r4, #0x53c]
	add r0, r0, #1
	str r0, [r4, #0x53c]
	ldrh r0, [sb, #0x14]
	mov r0, r0, lsl #0x17
	movs r0, r0, lsr #0x1f
	beq _027F036C
	ldrh r0, [sb, #0x24]
	tst r0, #1
	ldrne r0, [r4, #0x550]
	addne r0, r0, #1
	strne r0, [r4, #0x550]
	ldreq r0, [r4, #0x54c]
	addeq r0, r0, #1
	streq r0, [r4, #0x54c]
	b _027F039C
_027F036C:
	ldrh r0, [sb, #0x18]
	tst r0, #1
	ldrne r0, [r4, #0x550]
	addne r0, r0, #1
	strne r0, [r4, #0x550]
	ldreq r0, [r4, #0x54c]
	addeq r0, r0, #1
	streq r0, [r4, #0x54c]
	b _027F039C
_027F0390:
	ldr r0, [r4, #0x540]
	add r0, r0, #1
	str r0, [r4, #0x540]
_027F039C:
	ldrh r0, [sb, #0x14]
	mov r1, r7
	mov r0, r0, lsl #0x11
	movs r0, r0, lsr #0x1f
	ldrne r0, [r4, #0x554]
	addne r0, r0, #1
	strne r0, [r4, #0x554]
	mov r0, r5
	bl IssueMaDataConfirm
	ldr r0, _027F0474 ; =0x0380FFF4
	mov r1, #0
	ldr r0, [r0]
	add r0, r0, #0x400
	strh r1, [r0, #0x2c]
	ldrh r0, [sb, #2]
	bl CAM_GetPowerMgtMode
	cmp r0, #0
	beq _027F03F8
	ldrh r0, [sb, #0x14]
	tst r0, #0x2000
	bne _027F03F8
	ldrh r0, [sb, #2]
	bl CAM_SetDoze
_027F03F8:
	cmp r8, #0
	beq _027F046C
	ldrh r0, [r5, #8]
	cmp r0, #0
	beq _027F0418
	mov r0, #0
	bl TxqPri
	b _027F046C
_027F0418:
	ldrh r0, [r6, #0xc]
	add r0, r0, #0xfe
	add r0, r0, #0xff00
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	cmp r0, #1
	bhi _027F046C
	ldrh r0, [r6, #8]
	cmp r0, #0x40
	bne _027F046C
	ldrh r0, [r6, #0xe]
	cmp r0, #0
	beq _027F046C
	ldrh r0, [r6, #0x88]
	bl CAM_GetFrameCount
	cmp r0, #0
	ldreqh r0, [r6, #0x8e]
	cmpeq r0, #0
	bne _027F046C
	mov r0, #1
	bl WSetPowerState
_027F046C:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_027F0474: .word 0x0380FFF4
	arm_func_end TxqEndData

	arm_func_start TxqEndManCtrl
TxqEndManCtrl: ; 0x027F0478
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r2, _027F0940 ; =0x0380FFF4
	mov sl, r0
	ldr r4, [r2]
	ldrh r2, [sl, #8]
	add r0, r4, #4
	ldrh r7, [sl, #2]
	mov sb, r1
	tst r2, #2
	add r8, r4, #0x344
	add r5, r0, #0x400
	add r6, r4, #0x1a0
	bne _027F0500
	ldr r0, [r4, #0x53c]
	add r0, r0, #1
	str r0, [r4, #0x53c]
	ldrh r0, [sl, #0x18]
	tst r0, #1
	ldrne r0, [r4, #0x550]
	addne r0, r0, #1
	strne r0, [r4, #0x550]
	ldreq r0, [r4, #0x54c]
	addeq r0, r0, #1
	streq r0, [r4, #0x54c]
	mov r0, r7
	bl CAM_GetPowerMgtMode
	cmp r0, #0
	beq _027F050C
	ldrh r0, [sl, #0x14]
	tst r0, #0x2000
	bne _027F050C
	mov r0, r7
	bl CAM_SetDoze
	b _027F050C
_027F0500:
	ldr r0, [r4, #0x540]
	add r0, r0, #1
	str r0, [r4, #0x540]
_027F050C:
	ldrh r0, [sl, #0x14]
	mov r0, r0, lsl #0x11
	movs r0, r0, lsr #0x1f
	ldrne r0, [r4, #0x554]
	addne r0, r0, #1
	strne r0, [r4, #0x554]
	ldrh r0, [sl, #0xc]
	ldr r1, [r4, #0x544]
	and r0, r0, #0xff
	add r0, r1, r0
	str r0, [r4, #0x544]
	ldrh r0, [sl, #0x14]
	and r4, r0, #0xfc
	cmp r4, #0xa0
	bhi _027F0568
	bhs _027F06D0
	cmp r4, #0x10
	bhi _027F055C
	beq _027F060C
	b _027F08F8
_027F055C:
	cmp r4, #0x30
	beq _027F060C
	b _027F08F8
_027F0568:
	cmp r4, #0xb0
	bhi _027F0578
	beq _027F0584
	b _027F08F8
_027F0578:
	cmp r4, #0xc0
	beq _027F07B4
	b _027F08F8
_027F0584:
	cmp r7, #0
	beq _027F08F8
	ldrh r0, [sl, #8]
	tst r0, #2
	bne _027F08F8
	ldrh r1, [sl, #0x2c]
	cmp r1, #0
	ldreqh r0, [sl, #0x2e]
	cmpeq r0, #2
	ldreqh r0, [sl, #0x30]
	cmpeq r0, #0
	bne _027F05D4
	mov r0, r7, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #0x30
	bl CAM_SetStaState
	ldrh r1, [sl, #0x2c]
	add r0, sl, #0x18
	bl MLME_IssueAuthIndication
	b _027F08F8
_027F05D4:
	cmp r1, #1
	ldreqh r0, [sl, #0x2e]
	cmpeq r0, #4
	ldreqh r0, [sl, #0x30]
	cmpeq r0, #0
	bne _027F08F8
	mov r0, r7, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #0x30
	bl CAM_SetStaState
	ldrh r1, [sl, #0x2c]
	add r0, sl, #0x18
	bl MLME_IssueAuthIndication
	b _027F08F8
_027F060C:
	cmp r7, #0
	beq _027F08F8
	ldrh r0, [sl, #8]
	tst r0, #2
	bne _027F0684
	ldrh r0, [sl, #0x2e]
	cmp r0, #0
	bne _027F08F8
	mov r0, r7
	bl CAM_GetStaState
	cmp r0, #0x30
	bne _027F08F8
	mov r0, r7, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #0x40
	bl CAM_SetStaState
	ldrh r2, [sl, #0x12]
	cmp r4, #0x10
	add r3, sl, #0x14
	bne _027F0670
	ldrh r1, [sl, #0x30]
	add r0, sl, #0x18
	add r2, r3, r2
	bl MLME_IssueAssIndication
	b _027F08F8
_027F0670:
	ldrh r1, [sl, #0x30]
	add r0, sl, #0x18
	add r2, r3, r2
	bl MLME_IssueReAssIndication
	b _027F08F8
_027F0684:
	mov r0, r7, lsl #0x10
	mov r0, r0, lsr #0x10
	bl CAM_ReleaseAID
	add r0, sl, #0x18
	mov r1, #1
	mov r2, #0
	bl MakeDeAuthFrame
	cmp r0, #0
	beq _027F08F8
	mov r1, #2
	strh r1, [r0]
	cmp sb, #0
	beq _027F06C8
	bl SetManCtrlFrame
	mov r0, #1
	bl TxqPri
	b _027F08F8
_027F06C8:
	bl SetManCtrlFrame
	b _027F08F8
_027F06D0:
	ldrh r0, [r8, #0xc]
	cmp r0, #1
	bne _027F0760
	cmp r7, #0
	beq _027F0708
	mov r0, r7
	bl CAM_GetStaState
	cmp r0, #0x30
	bls _027F0778
	mov r0, r7, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #0x30
	bl CAM_SetStaState
	b _027F0778
_027F0708:
	ldrh r0, [sl, #0x18]
	tst r0, #1
	beq _027F0778
	ldr r4, _027F0940 ; =0x0380FFF4
	mov r8, #1
	mov r7, #0x30
	b _027F0748
_027F0724:
	mov r0, r8
	bl CAM_GetStaState
	cmp r0, #0x30
	bls _027F0744
	mov r0, r8, lsl #0x10
	mov r1, r7
	mov r0, r0, lsr #0x10
	bl CAM_SetStaState
_027F0744:
	add r8, r8, #1
_027F0748:
	ldr r0, [r4]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x22]
	cmp r8, r0
	blo _027F0724
	b _027F0778
_027F0760:
	ldrh r0, [r8, #8]
	cmp r0, #0x30
	bls _027F0778
	mov r0, #0x30
	bl WSetStaState
	bl WClearAids
_027F0778:
	ldrh r0, [r5]
	cmp r0, #0x71
	ldreq r0, [r5, #4]
	cmpeq sl, r0
	bne _027F08F8
	ldrh r0, [sl, #8]
	tst r0, #2
	ldr r0, [r5, #0x1c]
	moveq r1, #0
	movne r1, #0xc
	strh r1, [r0, #4]
	mov r0, #0
	strh r0, [r5]
	bl IssueMlmeConfirm
	b _027F08F8
_027F07B4:
	ldrh r0, [r8, #0xc]
	cmp r0, #1
	bne _027F0844
	cmp r7, #0
	beq _027F07EC
	mov r0, r7
	bl CAM_GetStaState
	cmp r0, #0x20
	bls _027F085C
	mov r0, r7, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #0x20
	bl CAM_SetStaState
	b _027F085C
_027F07EC:
	ldrh r0, [sl, #0x18]
	tst r0, #1
	beq _027F085C
	ldr r4, _027F0940 ; =0x0380FFF4
	mov r8, #1
	mov fp, #0x20
	b _027F082C
_027F0808:
	mov r0, r8
	bl CAM_GetStaState
	cmp r0, #0x20
	bls _027F0828
	mov r0, r8, lsl #0x10
	mov r1, fp
	mov r0, r0, lsr #0x10
	bl CAM_SetStaState
_027F0828:
	add r8, r8, #1
_027F082C:
	ldr r0, [r4]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x22]
	cmp r8, r0
	blo _027F0808
	b _027F085C
_027F0844:
	ldrh r0, [r8, #8]
	cmp r0, #0x20
	bls _027F085C
	mov r0, #0x20
	bl WSetStaState
	bl WClearAids
_027F085C:
	ldrh r0, [r5]
	cmp r0, #0x41
	ldreq r0, [r5, #4]
	cmpeq sl, r0
	bne _027F0894
	ldrh r0, [sl, #8]
	tst r0, #2
	ldr r0, [r5, #0x1c]
	moveq r1, #0
	movne r1, #0xc
	strh r1, [r0, #4]
	mov r0, #0
	strh r0, [r5]
	bl IssueMlmeConfirm
_027F0894:
	ldrh r0, [sl]
	cmp r0, #1
	bne _027F08E4
	cmp r7, #0
	beq _027F08D4
	ldr r0, _027F0940 ; =0x0380FFF4
	mov r2, #1
	ldr r1, [r0]
	mov r0, r7, lsl #0x10
	add r1, r1, #0x500
	ldrh r3, [r1, #0x34]
	mvn r2, r2, lsl r7
	and r2, r3, r2
	mov r0, r0, lsr #0x10
	strh r2, [r1, #0x34]
	bl CAM_Delete
_027F08D4:
	add r0, sl, #0x18
	mov r1, #1
	bl MLME_IssueDeAuthIndication
	b _027F08F8
_027F08E4:
	cmp r0, #2
	bne _027F08F8
	ldrh r1, [sl, #0x2c]
	add r0, sl, #0x18
	bl MLME_IssueDeAuthIndication
_027F08F8:
	mov r0, sl
	bl CAM_DecFrameCount
	mov r0, r6
	sub r1, sl, #0x10
	bl ReleaseHeapBuf
	ldr r0, _027F0940 ; =0x0380FFF4
	mov r1, #0
	ldr r0, [r0]
	cmp sb, #0
	add r0, r0, #0x400
	strh r1, [r0, #0x40]
	ldrneh r0, [r6, #8]
	cmpne r0, #0
	beq _027F0938
	mov r0, #1
	bl TxqPri
_027F0938:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027F0940: .word 0x0380FFF4
	arm_func_end TxqEndManCtrl

	arm_func_start TxqEndPsPoll
TxqEndPsPoll: ; 0x027F0944
	ldr r2, _027F09A8 ; =0x0380FFF4
	ldrh r1, [r0, #4]
	ldr r3, [r2]
	and r1, r1, #0xff
	ldr r2, [r3, #0x544]
	add r1, r2, r1
	str r1, [r3, #0x544]
	ldrh r0, [r0]
	tst r0, #2
	ldrne r0, [r3, #0x540]
	addne r0, r0, #1
	strne r0, [r3, #0x540]
	bne _027F0990
	ldr r0, [r3, #0x53c]
	add r0, r0, #1
	str r0, [r3, #0x53c]
	ldr r0, [r3, #0x54c]
	add r0, r0, #1
	str r0, [r3, #0x54c]
_027F0990:
	ldr r0, _027F09A8 ; =0x0380FFF4
	mov r1, #0
	ldr r0, [r0]
	add r0, r0, #0x400
	strh r1, [r0, #0x54]
	bx lr
	.align 2, 0
_027F09A8: .word 0x0380FFF4
	arm_func_end TxqEndPsPoll

	arm_func_start TxqEndBroadCast
TxqEndBroadCast: ; 0x027F09AC
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _027F0AB0 ; =0x0380FFF4
	mov r6, r0
	ldr r2, [r2]
	mov r5, r1
	ldr r1, [r2, #0x550]
	add r4, r2, #0x17c
	add r1, r1, #1
	str r1, [r2, #0x550]
	ldrh r1, [r6, #0x14]
	mov r1, r1, lsl #0x1c
	movs r1, r1, lsr #0x1e
	bne _027F0A04
	bl CAM_IncFrameCount
	add r0, r4, #0x30
	add r1, r4, #0x24
	sub r2, r6, #0x10
	bl MoveHeapBuf
	mov r0, r6
	mov r1, #0
	bl TxqEndManCtrl
	b _027F0A10
_027F0A04:
	add r0, r4, #0x30
	sub r1, r6, #0x10
	bl IssueMaDataConfirm
_027F0A10:
	ldr r1, _027F0AB0 ; =0x0380FFF4
	mov r2, #0
	ldr r0, [r1]
	add r0, r0, #0x400
	strh r2, [r0, #0x54]
	ldr r0, [r1]
	ldr r0, [r0, #0x45c]
	ldrh r0, [r0, #0xc]
	mov r0, r0, lsl #0x12
	movs r0, r0, lsr #0x1f
	bne _027F0A80
	ldr r1, _027F0AB4 ; =0x048080AC
	mov r0, #8
	strh r0, [r1]
	mov r0, #5
	strh r0, [r1, #2]
	cmp r5, #0
	beq _027F0A80
	ldrh r0, [r4, #0x2c]
	cmp r0, #0
	beq _027F0A6C
	mov r0, #1
	bl TxqPri
_027F0A6C:
	ldrh r0, [r4, #0x20]
	cmp r0, #0
	beq _027F0A80
	mov r0, #0
	bl TxqPri
_027F0A80:
	ldrh r0, [r4, #0x38]
	cmp r0, #0
	beq _027F0AA0
	cmp r5, #0
	beq _027F0AA8
	mov r0, #2
	bl TxqPri
	b _027F0AA8
_027F0AA0:
	mov r0, #0
	bl CAM_ClrTIMElementBitmap
_027F0AA8:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027F0AB0: .word 0x0380FFF4
_027F0AB4: .word 0x048080AC
	arm_func_end TxqEndBroadCast

	arm_func_start TxEndKeyData
TxEndKeyData: ; 0x027F0AB8
	ldr r2, [r0, #8]
	ldr r1, _027F0AFC ; =0x0380FFF4
	ldrh r3, [r2, #4]
	ldr r2, [r1]
	ands r3, r3, #0xff
	ldreq r1, [r2, #0x5a8]
	addeq r1, r1, #1
	streq r1, [r2, #0x5a8]
	ldrne r1, [r2, #0x5a4]
	addne r1, r1, r3
	strne r1, [r2, #0x5a4]
	ldrh r2, [r0, #4]
	mov r1, #0
	add r2, r2, #1
	strh r2, [r0, #4]
	strh r1, [r0]
	bx lr
	.align 2, 0
_027F0AFC: .word 0x0380FFF4
	arm_func_end TxEndKeyData

	arm_func_start ClearTxKeyData
ClearTxKeyData: ; 0x027F0B00
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _027F0B6C ; =0x0380FFF4
	mov r0, #0x1000000
	ldr r1, [r1]
	add r1, r1, #0x2c
	add r4, r1, #0x400
	bl OS_DisableIrqMask
	ldr r1, _027F0B6C ; =0x0380FFF4
	mov r5, r0
	ldr r0, [r1]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x3a]
	mov r0, r0, lsl #0x18
	movs r0, r0, lsr #0x1f
	bne _027F0B44
	mov r0, #0
	bl WClearKSID
_027F0B44:
	ldr r0, _027F0B70 ; =0x048080B4
	mov r1, #0xc0
	strh r1, [r0]
	mov r1, #0
	strh r1, [r4, #0x50]
	mov r0, r5
	strh r1, [r4, #0x64]
	bl OS_EnableIrqMask
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F0B6C: .word 0x0380FFF4
_027F0B70: .word 0x048080B4
	arm_func_end ClearTxKeyData

	arm_func_start ClearTxMp
ClearTxMp: ; 0x027F0B74
	stmdb sp!, {r4, lr}
	ldr r1, _027F0BC0 ; =0x0380FFF4
	mov r0, #0x1000000
	ldr r1, [r1]
	add r1, r1, #0x2c
	add r4, r1, #0x400
	bl OS_DisableIrqMask
	ldr r1, _027F0BC4 ; =0x048080B4
	mov r2, #2
	strh r2, [r1]
	ldrh r1, [r4, #0x3c]
	mov r4, r0
	cmp r1, #0
	beq _027F0BB0
	bl WlIntrMpEndTask
_027F0BB0:
	mov r0, r4
	bl OS_EnableIrqMask
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027F0BC0: .word 0x0380FFF4
_027F0BC4: .word 0x048080B4
	arm_func_end ClearTxMp

	arm_func_start ClearTxData
ClearTxData: ; 0x027F0BC8
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _027F0C68 ; =0x0380FFF4
	mov r0, #0x1000000
	ldr r1, [r1]
	add r1, r1, #0x2c
	add r4, r1, #0x400
	bl OS_DisableIrqMask
	ldr r1, _027F0C68 ; =0x0380FFF4
	mov r5, r0
	ldr r0, [r1]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x50]
	cmp r0, #1
	ldr r0, _027F0C6C ; =0x048080B4
	bne _027F0C30
	mov r1, #9
	strh r1, [r0]
	ldrh r0, [r4, #0x28]
	cmp r0, #0
	beq _027F0C20
	mov r0, #2
	bl ClearQueuedPri
_027F0C20:
	mov r0, #2
	mov r1, #1
	bl MessageDeleteTx
	b _027F0C38
_027F0C30:
	mov r1, #1
	strh r1, [r0]
_027F0C38:
	ldrh r0, [r4]
	cmp r0, #0
	beq _027F0C4C
	mov r0, #0
	bl ClearQueuedPri
_027F0C4C:
	mov r0, #0
	mov r1, #1
	bl MessageDeleteTx
	mov r0, r5
	bl OS_EnableIrqMask
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F0C68: .word 0x0380FFF4
_027F0C6C: .word 0x048080B4
	arm_func_end ClearTxData

	arm_func_start ClearQueuedPri
ClearQueuedPri: ; 0x027F0C70
	stmdb sp!, {r3, lr}
	ldr r2, _027F0CD0 ; =0x0380FFF4
	mov r1, #0x14
	ldr r2, [r2]
	mul r1, r0, r1
	add r0, r2, #0x2c
	add r2, r0, #0x400
	ldrh r0, [r2, r1]
	add r2, r2, r1
	cmp r0, #0
	beq _027F0CC8
	ldr r0, [r2, #8]
	ldrh r1, [r0]
	ldr r0, [r2, #0xc]
	cmp r1, #0
	moveq r1, #2
	strh r1, [r0, #8]
	ldr r0, [r2, #0xc]
	ldr r2, [r2, #0x10]
	mov r1, #0
	mov lr, pc
	bx r2
_027F0CC8:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027F0CD0: .word 0x0380FFF4
	arm_func_end ClearQueuedPri

	arm_func_start ResetTxqPri
ResetTxqPri: ; 0x027F0CD4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _027F0D54 ; =0x0380FFF4
	mov r7, r0
	mov r0, #0x14
	ldr r1, [r1]
	mul r4, r7, r0
	add r0, r1, #0x2c
	add r5, r0, #0x400
	mov r0, #0x1000000
	add r6, r5, r4
	bl OS_DisableIrqMask
	ldr r1, _027F0D58 ; =_027F7870
	mov r2, r7, lsl #1
	ldrh r2, [r1, r2]
	ldr r1, _027F0D5C ; =0x048080B4
	strh r2, [r1]
	ldrh r1, [r5, r4]
	cmp r1, #0
	beq _027F0D48
	ldr r2, [r6, #0xc]
	ldrh r1, [r2, #0x14]
	tst r1, #0x4000
	ldreq r1, [r6, #8]
	ldreqh r1, [r1, #4]
	streqh r1, [r2, #0xc]
	ldr r2, [r6, #8]
	ldr r1, [r6, #0xc]
	ldrh r2, [r2, #0x22]
	strh r2, [r1, #0x2a]
_027F0D48:
	bl OS_EnableIrqMask
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027F0D54: .word 0x0380FFF4
_027F0D58: .word _027F7870
_027F0D5C: .word 0x048080B4
	arm_func_end ResetTxqPri

	arm_func_start DeleteTxFrames
DeleteTxFrames: ; 0x027F0D60
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov fp, r0
	mov r7, #0
	bl CAM_GetFrameCount
	cmp r0, #0
	beq _027F0E4C
	mov r8, r7
_027F0D7C:
	ldr r0, _027F0E54 ; =0x0380FFF4
	mov r1, #0xc
	ldr r2, [r0]
	mul sl, r8, r1
	sub r0, r1, #0xd
	add r1, r2, sl
	ldr r5, [r1, #0x194]
	cmp r5, r0
	beq _027F0E40
	mov r0, #0x14
	mul sb, r8, r0
	mvn r4, #0
_027F0DAC:
	mov r0, r5
	bl GetHeapBufNextAdrs
	add r6, r5, #0x10
	ldrh r1, [r6, #2]
	str r0, [sp]
	cmp r1, fp
	bne _027F0E30
	cmp r8, #1
	ldrne r0, _027F0E54 ; =0x0380FFF4
	ldrne r0, [r0]
	addne r0, sb, r0
	ldrne r0, [r0, #0x438]
	cmpne r6, r0
	bne _027F0E00
	mov r0, r6
	bl CAM_DecFrameCount
	mov r1, #0
	mov r0, r6
	strh r1, [r6, #2]
	bl CAM_IncFrameCount
	b _027F0E30
_027F0E00:
	mov r0, #2
	strh r0, [r6, #8]
	mov r0, r6
	bl CAM_DecFrameCount
	ldr r0, _027F0E54 ; =0x0380FFF4
	mov r1, r5
	ldr r0, [r0]
	add r0, r0, #0x194
	add r0, r0, sl
	bl IssueMaDataConfirm
	cmp r7, #0
	moveq r7, #1
_027F0E30:
	ldr r5, [sp]
	mov r0, r5
	cmp r0, r4
	bne _027F0DAC
_027F0E40:
	add r8, r8, #1
	cmp r8, #3
	blo _027F0D7C
_027F0E4C:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027F0E54: .word 0x0380FFF4
	arm_func_end DeleteTxFrames

	arm_func_start DeleteTxFrameByAdrs
DeleteTxFrameByAdrs: ; 0x027F0E58
	stmdb sp!, {r3, r4, r5, lr}
	ldr r4, _027F0F04 ; =0x0380FFF4
	ldrh r1, [r0]
	ldr r2, [r4]
	tst r1, #1
	beq _027F0EAC
	add r0, r2, #0x300
	ldrh r0, [r0, #0x22]
	mov r5, #1
	cmp r0, #1
	bls _027F0EFC
	b _027F0E94
_027F0E88:
	mov r0, r5
	bl DeleteTxFrames
	add r5, r5, #1
_027F0E94:
	ldr r0, [r4]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x22]
	cmp r5, r0
	blo _027F0E88
	b _027F0EFC
_027F0EAC:
	bl CAM_Search
	mov r4, r0
	cmp r4, #0xff
	beq _027F0EC0
	bl DeleteTxFrames
_027F0EC0:
	ldr r0, _027F0F04 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x2e]
	cmp r0, #1
	bne _027F0EFC
	mov r0, r4
	bl CAM_GetStaState
	cmp r0, #0x40
	bne _027F0EFC
	mov r0, r4, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #0x20
	bl CAM_SetStaState
	bl ClearTxKeyData
_027F0EFC:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F0F04: .word 0x0380FFF4
	arm_func_end DeleteTxFrameByAdrs

	arm_func_start DeleteAllTxFrames
DeleteAllTxFrames: ; 0x027F0F08
	stmdb sp!, {r4, lr}
	ldr r0, _027F0FEC ; =0x0380FFF4
	ldr r2, [r0]
	add r0, r2, #0x300
	ldrh r1, [r0, #0x50]
	add r0, r2, #0x2c
	cmp r1, #1
	add r4, r0, #0x400
	beq _027F0F3C
	cmp r1, #2
	cmpne r1, #3
	beq _027F0F98
	b _027F0FC0
_027F0F3C:
	mov r0, #0
	mov r1, #1
	bl MessageDeleteTx
	mov r0, #1
	mov r1, #0
	bl MessageDeleteTx
	mov r0, #2
	mov r1, #1
	bl MessageDeleteTx
	ldrh r0, [r4, #0x3c]
	cmp r0, #0
	beq _027F0FE4
	mov r0, #0
	strh r0, [r4, #0x3c]
	ldrh r1, [r4, #0x3e]
	ldr r0, _027F0FEC ; =0x0380FFF4
	sub r1, r1, #1
	strh r1, [r4, #0x3e]
	ldr r0, [r0]
	ldr r1, [r4, #0x90]
	add r0, r0, #0x188
	bl ReleaseHeapBuf
	b _027F0FE4
_027F0F98:
	mov r0, #0
	mov r1, #1
	bl MessageDeleteTx
	mov r0, #1
	mov r1, #0
	bl MessageDeleteTx
	mov r0, #2
	mov r1, #0
	bl MessageDeleteTx
	b _027F0FE4
_027F0FC0:
	mov r0, #0
	mov r1, r0
	bl MessageDeleteTx
	mov r0, #1
	mov r1, #0
	bl MessageDeleteTx
	mov r0, #2
	mov r1, #0
	bl MessageDeleteTx
_027F0FE4:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027F0FEC: .word 0x0380FFF4
	arm_func_end DeleteAllTxFrames

	arm_func_start MessageDeleteTx
MessageDeleteTx: ; 0x027F0FF0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r5, _027F1078 ; =0x0380FFF4
	mov r2, #0xc
	mov sl, r0
	mul r8, sl, r2
	ldr r3, [r5]
	sub r0, r2, #0xd
	add r2, r3, r8
	ldr r6, [r2, #0x194]
	mov sb, r1
	cmp r6, r0
	beq _027F1070
	mov fp, #2
	mvn r4, #0
_027F1028:
	mov r0, r6
	bl GetHeapBufNextAdrs
	mov r7, r0
	cmp sl, #2
	beq _027F1044
	add r0, r6, #0x10
	bl CAM_DecFrameCount
_027F1044:
	strh fp, [r6, #0x18]
	cmp sb, #0
	beq _027F1064
	ldr r0, [r5]
	mov r1, r6
	add r0, r0, #0x194
	add r0, r0, r8
	bl IssueMaDataConfirm
_027F1064:
	mov r6, r7
	cmp r7, r4
	bne _027F1028
_027F1070:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027F1078: .word 0x0380FFF4
	arm_func_end MessageDeleteTx

	arm_func_start TxManCtrlFrame
TxManCtrlFrame: ; 0x027F107C
	stmdb sp!, {r3, lr}
	bl SetManCtrlFrame
	mov r0, #1
	bl TxqPri
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end TxManCtrlFrame

	arm_func_start SetManCtrlFrame
SetManCtrlFrame: ; 0x027F1094
	stmdb sp!, {r4, lr}
	mov r4, r0
	add r0, r4, #0x18
	bl CAM_Search
	strh r0, [r4, #2]
	ldrh r0, [r4, #2]
	cmp r0, #0xff
	moveq r0, #0
	streqh r0, [r4, #2]
	ldr r0, _027F1104 ; =0x0380FFF4
	ldr r0, [r0]
	ldr r0, [r0, #0x3ec]
	strh r0, [r4, #4]
	ldrh r0, [r4, #0x14]
	tst r0, #0x4000
	ldrneh r0, [r4, #0x12]
	addne r0, r0, #8
	strneh r0, [r4, #0x12]
	mov r0, r4
	bl CAM_IncFrameCount
	ldr r0, _027F1104 ; =0x0380FFF4
	sub r2, r4, #0x10
	ldr r1, [r0]
	add r0, r1, #0x188
	add r1, r1, #0x1a0
	bl MoveHeapBuf
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027F1104: .word 0x0380FFF4
	arm_func_end SetManCtrlFrame

	arm_func_start TxPsPollFrame
TxPsPollFrame: ; 0x027F1108
	stmdb sp!, {r4, lr}
	ldr r0, _027F1190 ; =0x0380FFF4
	ldr r2, [r0]
	add r0, r2, #0x54
	add r4, r0, #0x400
	ldrh r1, [r4, #2]
	add r0, r2, #0x400
	add r1, r1, #1
	strh r1, [r4, #2]
	ldrh r0, [r0, #0x54]
	mov r1, #0
	cmp r0, #0
	ldrne r0, [r4, #8]
	strneh r1, [r0, #4]
	bne _027F1188
	mov r0, #1
	strh r0, [r4]
	ldr r0, [r4, #8]
	strh r1, [r0]
	ldr r0, [r4, #8]
	strh r1, [r0, #4]
	bl WCalcManRate
	ldr r2, [r4, #8]
	ldr r1, _027F1194 ; =0x00003FFF
	strh r0, [r2, #8]
	ldr r0, [r4, #8]
	ldr r2, _027F1198 ; =0x048080A8
	and r0, r0, r1
	mov r0, r0, lsl #0xf
	mov r0, r0, lsr #0x10
	orr r0, r0, #0x8000
	strh r0, [r2]
_027F1188:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027F1190: .word 0x0380FFF4
_027F1194: .word 0x00003FFF
_027F1198: .word 0x048080A8
	arm_func_end TxPsPollFrame

	arm_func_start StartBeaconFrame
StartBeaconFrame: ; 0x027F119C
	ldr r0, _027F11D4 ; =0x0380FFF4
	mov r2, #1
	ldr r3, [r0]
	rsb r1, r2, #0x4000
	add r0, r3, #0x400
	strh r2, [r0, #0xa4]
	add r0, r3, #0xa4
	ldr r2, [r0, #0x408]
	ldr r0, _027F11D8 ; =0x04808080
	and r1, r2, r1
	mov r1, r1, lsr #1
	orr r1, r1, #0x8000
	strh r1, [r0]
	bx lr
	.align 2, 0
_027F11D4: .word 0x0380FFF4
_027F11D8: .word 0x04808080
	arm_func_end StartBeaconFrame

	arm_func_start StopBeaconFrame
StopBeaconFrame: ; 0x027F11DC
	ldr r1, _027F11FC ; =0x0380FFF4
	ldr r0, _027F1200 ; =0x04808080
	ldr r2, [r1]
	mov r1, #0
	strh r1, [r0]
	add r0, r2, #0x400
	strh r1, [r0, #0xa4]
	bx lr
	.align 2, 0
_027F11FC: .word 0x0380FFF4
_027F1200: .word 0x04808080
	arm_func_end StopBeaconFrame

	arm_func_start MakeBeaconFrame
MakeBeaconFrame: ; 0x027F1204
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r1, _027F1560 ; =0x0380FFF4
	mov r0, #0
	ldr r1, [r1]
	ldr r8, [r1, #0x4ac]
	add r5, r1, #0x31c
	strh r0, [r8]
	strh r0, [r8, #2]
	strh r0, [r8, #4]
	strh r0, [r8, #6]
	add r6, r1, #0x344
	bl WCalcManRate
	strh r0, [r8, #8]
	mov r0, #0x80
	strh r0, [r8, #0xc]
	mov r0, #0
	add r2, r5, #8
	strh r0, [r8, #0xe]
	ldr r1, _027F1564 ; =BC_ADRS
	add r0, r8, #0x10
	mov r3, r2
	bl WSetMacAdrs3
	mov r1, #0
	strh r1, [r8, #0x22]
	add sl, r8, #0x24
	str r1, [r8, #0x24]
	str r1, [sl, #4]
	ldrh r0, [r6, #0x6e]
	add sb, sl, #0xc
	strh r0, [sl, #8]
	ldrh r0, [r6, #0x7c]
	strh r0, [sl, #0xa]
	ldrh r0, [r5, #0x1e]
	mov r0, r0, lsl #0x1f
	movs r0, r0, lsr #0x1f
	bne _027F1304
	sub r0, sb, sl
	strh r0, [r6, #0x92]
	mov r0, sb
	bl WL_WriteByte
	ldrh r1, [r6, #0x1e]
	add r0, sb, #1
	and r1, r1, #0xff
	add sb, sb, #2
	bl WL_WriteByte
	mov r7, #0
	add r4, r6, #0x20
	b _027F12E0
_027F12C4:
	add r0, r4, r7
	bl WL_ReadByte
	mov r1, r0
	mov r0, sb
	bl WL_WriteByte
	add sb, sb, #1
	add r7, r7, #1
_027F12E0:
	ldrh r0, [r6, #0x1e]
	cmp r7, r0
	blo _027F12C4
	mvn r0, #0
	sub r0, r0, r7
	add r0, sb, r0
	and r1, r7, #0xff
	bl WL_WriteByte
	b _027F1308
_027F1304:
	strh r1, [r6, #0x92]
_027F1308:
	mov r0, sb
	bl SetSupRateSet
	add sb, sb, r0
	mov r0, sb
	mov r1, #3
	bl WL_WriteByte
	add r0, sb, #1
	mov r1, #1
	bl WL_WriteByte
	ldrh r1, [r6, #0x7a]
	add r0, sb, #2
	and r1, r1, #0xff
	bl WL_WriteByte
	add r0, sb, #3
	sub r1, r0, sl
	strh r1, [r6, #0x94]
	ldrh r2, [r6, #0x94]
	ldr r1, _027F1568 ; =0x04808084
	add r2, r2, #2
	strh r2, [r1]
	mov r1, #5
	bl WL_WriteByte
	add r0, sb, #4
	mov r1, #5
	bl WL_WriteByte
	add r0, sb, #5
	mov r1, #0
	bl WL_WriteByte
	add r0, sb, #6
	ldrh r1, [r6, #0x74]
	and r1, r1, #0xff
	bl WL_WriteByte
	add r0, sb, #7
	mov r1, #0
	bl WL_WriteByte
	add r0, sb, #8
	mov r1, #0
	bl WL_WriteByte
	add r0, sb, #9
	mov r1, #0
	bl WL_WriteByte
	add r0, sb, #0xa
	sub r1, r0, sl
	strh r1, [r6, #0x96]
	ldrh r2, [r6, #0x96]
	mov r1, #0xdd
	and r2, r2, #1
	strh r2, [r6, #0xa2]
	bl WL_WriteByte
	add r0, sb, #0xb
	ldrh r1, [r6, #0xa0]
	add r1, r1, #8
	and r1, r1, #0xff
	bl WL_WriteByte
	add r0, sb, #0xc
	mov r1, #0
	bl WL_WriteByte
	add r0, sb, #0xd
	mov r1, #9
	bl WL_WriteByte
	add r0, sb, #0xe
	mov r1, #0xbf
	bl WL_WriteByte
	add r0, sb, #0xf
	mov r1, #0
	bl WL_WriteByte
	ldrh r0, [r6, #0xe]
	cmp r0, #1
	bne _027F1448
	ldrh r1, [r5, #0x20]
	add r0, sb, #0x10
	and r1, r1, #0xff
	bl WL_WriteByte
	ldrh r1, [r5, #0x20]
	add r0, sb, #0x11
	mov r1, r1, asr #8
	and r1, r1, #0xff
	add sb, sb, #0x12
	bl WL_WriteByte
	b _027F1464
_027F1448:
	add r0, sb, #0x10
	mov r1, #0xff
	bl WL_WriteByte
	add r0, sb, #0x11
	mov r1, #0xff
	add sb, sb, #0x12
	bl WL_WriteByte
_027F1464:
	ldr r1, _027F156C ; =0x0380FFF0
	mov r0, sb
	ldrh r4, [r1]
	and r1, r4, #0xff
	bl WL_WriteByte
	mov r1, r4, lsr #8
	add r0, sb, #1
	and r1, r1, #0xff
	add sb, sb, #2
	bl WL_WriteByte
	ldr r4, [r6, #0x9c]
	mov r5, #0
	b _027F14B8
_027F1498:
	mov r0, r4
	bl WL_ReadByte
	mov r1, r0
	mov r0, sb
	bl WL_WriteByte
	add sb, sb, #1
	add r4, r4, #1
	add r5, r5, #1
_027F14B8:
	ldrh r1, [r6, #0xa0]
	cmp r5, r1
	blo _027F1498
	ldrh r0, [r6, #0xa2]
	cmp r0, #0
	beq _027F1514
	ldr r0, [r6, #0x9c]
	cmp r1, #0
	add r0, r0, r1
	sub r5, r0, #1
	mov r4, #0
	bls _027F1514
	b _027F1508
_027F14EC:
	mov r0, r5
	bl WL_ReadByte
	mov r1, r0
	add r0, r5, #1
	bl WL_WriteByte
	add r4, r4, #1
	sub r5, r5, #1
_027F1508:
	ldrh r0, [r6, #0xa0]
	cmp r4, r0
	blo _027F14EC
_027F1514:
	ldr r0, _027F1560 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x600
	ldrh r0, [r0, #0x90]
	tst r0, #4
	beq _027F1544
	ldr r1, _027F1570 ; =0x0000B6B8
	add r0, sb, #3
	bic r2, r0, #3
	ldr r0, _027F1574 ; =0x00001D46
	strh r1, [r2]
	strh r0, [r2, #2]
_027F1544:
	mov r1, #0
	add r0, sb, #0x1c
	strh r1, [r6, #0xa4]
	sub r0, r0, sl
	strh r0, [r8, #0xa]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	bx lr
	.align 2, 0
_027F1560: .word 0x0380FFF4
_027F1564: .word BC_ADRS
_027F1568: .word 0x04808084
_027F156C: .word 0x0380FFF0
_027F1570: .word 0x0000B6B8
_027F1574: .word 0x00001D46
	arm_func_end MakeBeaconFrame

	arm_func_start UpdateGameInfoElement
UpdateGameInfoElement: ; 0x027F1578
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _027F1664 ; =0x0380FFF4
	ldr r0, [r0]
	add r4, r0, #0x344
	ldr r1, [r0, #0x4ac]
	ldrh r2, [r4, #0xa0]
	ldrh r0, [r4, #0x96]
	add r1, r1, #0x24
	cmp r2, #0
	add r5, r1, r0
	beq _027F15E8
	ldrh r0, [r4, #0xa2]
	ldr r1, [r4, #0x9c]
	tst r0, #1
	add r0, r5, #0xa
	beq _027F15E0
	sub r0, r0, #1
	add r2, r2, #2
	bl DMA_Write
	ldr r1, _027F1668 ; =0x0380FFF0
	add r0, r5, #9
	ldrh r1, [r1]
	mov r1, r1, asr #8
	and r1, r1, #0xff
	bl WL_WriteByte
	b _027F15E8
_027F15E0:
	add r2, r2, #1
	bl DMA_Write
_027F15E8:
	ldr r0, _027F1664 ; =0x0380FFF4
	ldrh r2, [r4, #0x96]
	ldr r0, [r0]
	ldrh r1, [r4, #0xa0]
	add r2, r2, #0x26
	ldr r0, [r0, #0x4ac]
	add r1, r2, r1
	strh r1, [r0, #0xa]
	ldrh r1, [r4, #0xa0]
	add r0, r5, #1
	add r1, r1, #8
	and r1, r1, #0xff
	bl WL_WriteByte
	ldr r0, _027F1664 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x600
	ldrh r0, [r0, #0x90]
	tst r0, #4
	beq _027F1654
	ldrh r0, [r4, #0xa0]
	add r1, r5, #0xd
	add r0, r1, r0
	ldr r1, _027F166C ; =0x0000B6B8
	bic r2, r0, #3
	ldr r0, _027F1670 ; =0x00001D46
	strh r1, [r2]
	strh r0, [r2, #2]
_027F1654:
	mov r0, #0
	strh r0, [r4, #0xa4]
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F1664: .word 0x0380FFF4
_027F1668: .word 0x0380FFF0
_027F166C: .word 0x0000B6B8
_027F1670: .word 0x00001D46
	arm_func_end UpdateGameInfoElement

	arm_func_start IsEnableManagement
IsEnableManagement: ; 0x027F1674
	ldr r0, _027F16A0 ; =0x0380FFF4
	ldr r0, [r0]
	add r1, r0, #0x500
	add r0, r0, #0x100
	ldrh r1, [r1, #0x38]
	ldrh r2, [r0, #0xa8]
	rsb r0, r1, #0x18
	cmp r2, r0
	movlt r0, #1
	movge r0, #0
	bx lr
	.align 2, 0
_027F16A0: .word 0x0380FFF4
	arm_func_end IsEnableManagement

	arm_func_start MakeDisAssFrame
MakeDisAssFrame: ; 0x027F16A4
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _027F1718 ; =0x0380FFF4
	mov r5, r1
	ldr r1, [r2]
	mov r6, r0
	add r0, r1, #0x188
	mov r1, #0x36
	bl AllocateHeapBuf
	movs r4, r0
	bne _027F16DC
	mov r0, #2
	bl SetFatalErr
	mov r0, r4
	b _027F1710
_027F16DC:
	ldr r0, _027F171C ; =0x0000FFFF
	mov r1, r6
	strh r0, [r4, #0xc]
	add r0, r4, #0x10
	bl InitManHeader
	strh r5, [r4, #0x3c]
	mov r0, #2
	strh r0, [r4, #0x16]
	add r0, r0, #0x1c
	strh r0, [r4, #0x22]
	mov r0, #0xa0
	strh r0, [r4, #0x24]
	add r0, r4, #0x10
_027F1710:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027F1718: .word 0x0380FFF4
_027F171C: .word 0x0000FFFF
	arm_func_end MakeDisAssFrame

	arm_func_start MakeAssReqFrame
MakeAssReqFrame: ; 0x027F1720
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _027F17C0 ; =0x0380FFF4
	mov r6, r0
	ldr r2, [r1]
	mov r1, #0x5e
	add r0, r2, #0x188
	add r5, r2, #0x344
	bl AllocateHeapBuf
	movs r4, r0
	bne _027F1758
	mov r0, #2
	bl SetFatalErr
	mov r0, r4
	b _027F17B8
_027F1758:
	ldr r0, _027F17C4 ; =0x0000FFFF
	mov r1, r6
	strh r0, [r4, #0xc]
	add r0, r4, #0x10
	bl InitManHeader
	ldrh r1, [r5, #0x7c]
	add r0, r4, #0x40
	strh r1, [r4, #0x3c]
	ldrh r1, [r5, #0x70]
	strh r1, [r4, #0x3e]
	bl SetSSIDElement
	mov r5, r0
	add r0, r4, #0x40
	add r0, r0, r5
	bl SetSupRateSet
	add r0, r5, r0
	add r0, r0, #4
	strh r0, [r4, #0x16]
	ldrh r1, [r4, #0x16]
	mov r0, #0
	add r1, r1, #0x1c
	strh r1, [r4, #0x22]
	strh r0, [r4, #0x24]
	add r0, r4, #0x10
_027F17B8:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027F17C0: .word 0x0380FFF4
_027F17C4: .word 0x0000FFFF
	arm_func_end MakeAssReqFrame

	arm_func_start MakeReAssReqFrame
MakeReAssReqFrame: ; 0x027F17C8
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _027F1874 ; =0x0380FFF4
	mov r6, r0
	ldr r2, [r1]
	mov r1, #0x64
	add r0, r2, #0x188
	add r5, r2, #0x344
	bl AllocateHeapBuf
	movs r4, r0
	bne _027F1800
	mov r0, #2
	bl SetFatalErr
	mov r0, r4
	b _027F186C
_027F1800:
	ldr r0, _027F1878 ; =0x0000FFFF
	mov r1, r6
	strh r0, [r4, #0xc]
	add r0, r4, #0x10
	bl InitManHeader
	ldrh r1, [r5, #0x7c]
	add r0, r4, #0x40
	strh r1, [r4, #0x3c]
	ldrh r2, [r5, #0x70]
	add r1, r5, #0x82
	strh r2, [r4, #0x3e]
	bl WSetMacAdrs1
	add r0, r4, #0x46
	bl SetSSIDElement
	mov r5, r0
	add r0, r4, #0x46
	add r0, r0, r5
	bl SetSupRateSet
	add r0, r5, r0
	add r0, r0, #0xa
	strh r0, [r4, #0x16]
	ldrh r1, [r4, #0x16]
	mov r0, #0x20
	add r1, r1, #0x1c
	strh r1, [r4, #0x22]
	strh r0, [r4, #0x24]
	add r0, r4, #0x10
_027F186C:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027F1874: .word 0x0380FFF4
_027F1878: .word 0x0000FFFF
	arm_func_end MakeReAssReqFrame

	arm_func_start MakeAssResFrame
MakeAssResFrame: ; 0x027F187C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r3, _027F19E8 ; =0x0380FFF4
	mov r7, r1
	ldr r1, [r3]
	mov r8, r0
	add r0, r1, #0x188
	mov r1, #0x60
	mov r6, r2
	bl AllocateHeapBuf
	movs r4, r0
	bne _027F18B8
	mov r0, #2
	bl SetFatalErr
	mov r0, r4
	b _027F19E0
_027F18B8:
	ldr r0, _027F19EC ; =0x0000FFFF
	cmp r7, #0
	strh r0, [r4, #0xc]
	bne _027F18DC
	mov r0, r8
	bl CAM_AllocateAID
	movs r5, r0
	moveq r7, #0x13
	b _027F18E0
_027F18DC:
	mov r5, #0
_027F18E0:
	mov r0, r8
	bl CAM_GetMacAdrs
	mov r1, r0
	add r0, r4, #0x10
	bl InitManHeader
	ldr r0, _027F19E8 ; =0x0380FFF4
	cmp r5, #0
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0xc0]
	strh r0, [r4, #0x3c]
	strh r7, [r4, #0x3e]
	strh r5, [r4, #0x40]
	ldrneh r0, [r4, #0x40]
	orrne r0, r0, #0xc000
	strneh r0, [r4, #0x40]
	add r0, r4, #0x42
	bl SetSupRateSet
	add r0, r0, #6
	strh r0, [r4, #0x16]
	ldrh r1, [r4, #0x16]
	mov r0, #0x10
	add r1, r1, #0x1c
	strh r1, [r4, #0x22]
	strh r0, [r4, #0x24]
	ldrh r0, [r4, #0x22]
	add r1, r4, #0x24
	cmp r6, #0
	add r8, r1, r0
	beq _027F19C4
	add r0, r6, #1
	bl WL_ReadByte
	mov sb, r0
	mov r0, r6
	bl WL_ReadByte
	mov r1, r0
	mov r0, r8
	bl WL_WriteByte
	add r0, r8, #1
	and r1, sb, #0xff
	add r8, r8, #2
	bl WL_WriteByte
	cmp sb, #0
	mov r7, #0
	bls _027F19DC
	add r5, r6, #2
	b _027F19B8
_027F199C:
	add r0, r5, r7
	bl WL_ReadByte
	mov r1, r0
	mov r0, r8
	bl WL_WriteByte
	add r7, r7, #1
	add r8, r8, #1
_027F19B8:
	cmp r7, sb
	blo _027F199C
	b _027F19DC
_027F19C4:
	mov r0, r8
	mov r1, #0
	bl WL_WriteByte
	add r0, r8, #1
	mov r1, #0
	bl WL_WriteByte
_027F19DC:
	add r0, r4, #0x10
_027F19E0:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_027F19E8: .word 0x0380FFF4
_027F19EC: .word 0x0000FFFF
	arm_func_end MakeAssResFrame

	arm_func_start MakeReAssResFrame
MakeReAssResFrame: ; 0x027F19F0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r3, _027F1B48 ; =0x0380FFF4
	mov r6, r1
	ldr r1, [r3]
	mov r8, r0
	add r0, r1, #0x188
	mov r1, #0x60
	mov r5, r2
	bl AllocateHeapBuf
	movs r4, r0
	bne _027F1A2C
	mov r0, #2
	bl SetFatalErr
	mov r0, r4
	b _027F1B40
_027F1A2C:
	ldr r0, _027F1B4C ; =0x0000FFFF
	cmp r6, #0
	strh r0, [r4, #0xc]
	bne _027F1A50
	mov r0, r8
	bl CAM_AllocateAID
	movs r7, r0
	moveq r6, #0x13
	b _027F1A54
_027F1A50:
	mov r7, #0
_027F1A54:
	mov r0, r8
	bl CAM_GetMacAdrs
	mov r1, r0
	add r0, r4, #0x10
	bl InitManHeader
	ldr r0, _027F1B48 ; =0x0380FFF4
	orr r2, r7, #0xc000
	ldr r1, [r0]
	add r0, r4, #0x42
	add r1, r1, #0x300
	ldrh r1, [r1, #0xc0]
	strh r1, [r4, #0x3c]
	strh r6, [r4, #0x3e]
	strh r2, [r4, #0x40]
	bl SetSupRateSet
	add r0, r0, #6
	strh r0, [r4, #0x16]
	ldrh r1, [r4, #0x16]
	mov r0, #0x30
	add r1, r1, #0x1c
	strh r1, [r4, #0x22]
	strh r0, [r4, #0x24]
	ldrh r0, [r4, #0x22]
	add r1, r4, #0x24
	cmp r5, #0
	add r7, r1, r0
	beq _027F1B24
	add r0, r5, #1
	bl WL_ReadByte
	mov r8, r0
	mov r0, r5
	bl WL_ReadByte
	mov r1, r0
	mov r0, r7
	bl WL_WriteByte
	add r0, r7, #1
	and r1, r8, #0xff
	bl WL_WriteByte
	add r7, r7, #2
	mov r6, #0
	add r5, r5, #2
	b _027F1B18
_027F1AFC:
	add r0, r5, r6
	bl WL_ReadByte
	mov r1, r0
	mov r0, r7
	bl WL_WriteByte
	add r7, r7, #1
	add r6, r6, #1
_027F1B18:
	cmp r6, r8
	blo _027F1AFC
	b _027F1B3C
_027F1B24:
	mov r0, r7
	mov r1, #0
	bl WL_WriteByte
	add r0, r7, #1
	mov r1, #0
	bl WL_WriteByte
_027F1B3C:
	add r0, r4, #0x10
_027F1B40:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_027F1B48: .word 0x0380FFF4
_027F1B4C: .word 0x0000FFFF
	arm_func_end MakeReAssResFrame

	arm_func_start MakeProbeReqFrame
MakeProbeReqFrame: ; 0x027F1B50
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _027F1BD4 ; =0x0380FFF4
	mov r4, r0
	ldr r0, [r1]
	mov r1, #0x5a
	add r0, r0, #0x188
	bl AllocateHeapBuf
	movs r5, r0
	bne _027F1B84
	mov r0, #2
	bl SetFatalErr
	mov r0, r5
	b _027F1BCC
_027F1B84:
	ldr r2, _027F1BD8 ; =0x0000FFFF
	mov r1, r4
	add r0, r5, #0x10
	strh r2, [r5, #0xc]
	bl InitManHeader
	add r0, r5, #0x3c
	bl SetSSIDElement
	mov r4, r0
	add r0, r5, #0x3c
	add r0, r0, r4
	bl SetSupRateSet
	add r0, r4, r0
	strh r0, [r5, #0x16]
	add r0, r0, #0x1c
	strh r0, [r5, #0x22]
	mov r0, #0x40
	strh r0, [r5, #0x24]
	add r0, r5, #0x10
_027F1BCC:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F1BD4: .word 0x0380FFF4
_027F1BD8: .word 0x0000FFFF
	arm_func_end MakeProbeReqFrame

	arm_func_start MakeProbeResFrame
MakeProbeResFrame: ; 0x027F1BDC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r1, _027F1DF0 ; =0x0380FFF4
	mov r5, r0
	ldr r0, [r1]
	add r4, r0, #0x344
	bl IsEnableManagement
	cmp r0, #0
	moveq r0, #0
	beq _027F1DE8
	ldr r1, _027F1DF0 ; =0x0380FFF4
	ldrh r0, [r4, #0xa0]
	ldr r2, [r1]
	add r1, r0, #0x78
	add r0, r2, #0x188
	bl AllocateHeapBuf
	movs r6, r0
	bne _027F1C30
	mov r0, #2
	bl SetFatalErr
	mov r0, r6
	b _027F1DE8
_027F1C30:
	ldr r0, _027F1DF4 ; =0x0000FFFF
	mov r1, r5
	strh r0, [r6, #0xc]
	add r0, r6, #0x10
	bl InitManHeader
	ldrh r1, [r4, #0x6e]
	add r0, r6, #0x48
	strh r1, [r6, #0x44]
	ldrh r1, [r4, #0x7c]
	strh r1, [r6, #0x46]
	bl SetSSIDElement
	mov r4, r0
	add r0, r6, #0x48
	add r0, r0, r4
	bl SetSupRateSet
	add r7, r4, r0
	add r0, r6, #0x48
	add r4, r0, r7
	mov r0, r4
	mov r1, #3
	bl WL_WriteByte
	add r0, r4, #1
	mov r1, #1
	bl WL_WriteByte
	ldr r1, _027F1DF0 ; =0x0380FFF4
	add r0, r4, #2
	ldr r1, [r1]
	add r1, r1, #0x300
	ldrh r1, [r1, #0xbe]
	and r1, r1, #0xff
	bl WL_WriteByte
	ldr r0, _027F1DF0 ; =0x0380FFF4
	add r7, r7, #3
	ldr r1, [r0]
	add r0, r6, #0x48
	add r5, r0, r7
	add r4, r1, #0x344
	add r8, r1, #0x31c
	mov r0, r5
	mov r1, #0xdd
	mov sl, #0
	bl WL_WriteByte
	ldr r1, _027F1DF0 ; =0x0380FFF4
	add r0, r5, #1
	ldr r1, [r1]
	add r1, r1, #0x300
	ldrh r1, [r1, #0xe4]
	add r1, r1, #8
	and r1, r1, #0xff
	bl WL_WriteByte
	add r0, r5, #2
	mov r1, sl
	bl WL_WriteByte
	add r0, r5, #3
	mov r1, #9
	bl WL_WriteByte
	add r0, r5, #4
	mov r1, #0xbf
	bl WL_WriteByte
	add r0, r5, #5
	mov r1, sl
	bl WL_WriteByte
	ldrh r1, [r8, #0x20]
	add r0, r5, #6
	and r1, r1, #0xff
	bl WL_WriteByte
	ldrh r1, [r8, #0x20]
	add r0, r5, #7
	mov r1, r1, asr #8
	and r1, r1, #0xff
	bl WL_WriteByte
	ldr r1, _027F1DF8 ; =0x0380FFF0
	add r0, r5, #8
	ldrh r8, [r1]
	and r1, r8, #0xff
	bl WL_WriteByte
	mov r1, r8, lsr #8
	add r0, r5, #9
	and r1, r1, #0xff
	bl WL_WriteByte
	ldrh r0, [r4, #0xa0]
	add sl, sl, #0xa
	cmp r0, #0
	beq _027F1DC4
	ldrh r0, [r4, #0xa2]
	ldr r8, [r4, #0x9c]
	tst r0, #1
	addne r8, r8, #1
	mov sb, #0
	b _027F1DB8
_027F1D98:
	mov r0, r8
	bl WL_ReadByte
	mov r1, r0
	add r0, r5, sl
	bl WL_WriteByte
	add sl, sl, #1
	add r8, r8, #1
	add sb, sb, #1
_027F1DB8:
	ldrh r0, [r4, #0xa0]
	cmp sb, r0
	blo _027F1D98
_027F1DC4:
	add r0, r7, sl
	add r0, r0, #0xc
	strh r0, [r6, #0x16]
	ldrh r1, [r6, #0x16]
	mov r0, #0x50
	add r1, r1, #0x1c
	strh r1, [r6, #0x22]
	strh r0, [r6, #0x24]
	add r0, r6, #0x10
_027F1DE8:
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	bx lr
	.align 2, 0
_027F1DF0: .word 0x0380FFF4
_027F1DF4: .word 0x0000FFFF
_027F1DF8: .word 0x0380FFF0
	arm_func_end MakeProbeResFrame

	arm_func_start MakeAuthFrame
MakeAuthFrame: ; 0x027F1DFC
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	cmp r2, #0
	beq _027F1E20
	bl IsEnableManagement
	cmp r0, #0
	moveq r0, #0
	beq _027F1EAC
_027F1E20:
	ldr r0, _027F1EB4 ; =0x0380FFF4
	add r1, r5, #0x3d
	ldr r0, [r0]
	add r0, r0, #0x188
	bl AllocateHeapBuf
	movs r4, r0
	bne _027F1E4C
	mov r0, #2
	bl SetFatalErr
	mov r0, r4
	b _027F1EAC
_027F1E4C:
	ldr r2, _027F1EB8 ; =0x0000FFFF
	mov r1, r6
	add r0, r4, #0x10
	strh r2, [r4, #0xc]
	bl InitManHeader
	cmp r5, #0
	beq _027F1E8C
	add r0, r4, #0x42
	mov r1, #0x10
	bl WL_WriteByte
	add r0, r4, #0x43
	and r1, r5, #0xff
	bl WL_WriteByte
	add r0, r5, #2
	mov r0, r0, lsl #0x10
	mov r5, r0, lsr #0x10
_027F1E8C:
	add r0, r5, #6
	strh r0, [r4, #0x16]
	ldrh r1, [r4, #0x16]
	mov r0, #0xb0
	add r1, r1, #0x1c
	strh r1, [r4, #0x22]
	strh r0, [r4, #0x24]
	add r0, r4, #0x10
_027F1EAC:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027F1EB4: .word 0x0380FFF4
_027F1EB8: .word 0x0000FFFF
	arm_func_end MakeAuthFrame

	arm_func_start MakeDeAuthFrame
MakeDeAuthFrame: ; 0x027F1EBC
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	cmp r2, #0
	beq _027F1EE0
	bl IsEnableManagement
	cmp r0, #0
	moveq r0, #0
	beq _027F1F40
_027F1EE0:
	ldr r0, _027F1F48 ; =0x0380FFF4
	mov r1, #0x36
	ldr r0, [r0]
	add r0, r0, #0x188
	bl AllocateHeapBuf
	movs r4, r0
	bne _027F1F0C
	mov r0, #2
	bl SetFatalErr
	mov r0, r4
	b _027F1F40
_027F1F0C:
	ldr r0, _027F1F4C ; =0x0000FFFF
	mov r1, r6
	strh r0, [r4, #0xc]
	add r0, r4, #0x10
	bl InitManHeader
	strh r5, [r4, #0x3c]
	mov r0, #2
	strh r0, [r4, #0x16]
	add r0, r0, #0x1c
	strh r0, [r4, #0x22]
	mov r0, #0xc0
	strh r0, [r4, #0x24]
	add r0, r4, #0x10
_027F1F40:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027F1F48: .word 0x0380FFF4
_027F1F4C: .word 0x0000FFFF
	arm_func_end MakeDeAuthFrame

	arm_func_start MakePsPollFrame
MakePsPollFrame: ; 0x027F1F50
	stmdb sp!, {r3, lr}
	ldr ip, _027F1FA4 ; =0x0380FFF4
	mov r2, #0
	ldr r3, [ip]
	mov r1, #0x14
	ldr r3, [r3, #0x45c]
	orr r0, r0, #0xc000
	strh r2, [r3]
	strh r2, [r3, #2]
	strh r2, [r3, #4]
	strh r1, [r3, #0xa]
	mov r1, #0xa4
	strh r1, [r3, #0xc]
	strh r0, [r3, #0xe]
	ldr r2, [ip]
	add r0, r3, #0x10
	add r1, r2, #0x3a8
	add r2, r2, #0x324
	bl WSetMacAdrs2
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027F1FA4: .word 0x0380FFF4
	arm_func_end MakePsPollFrame

	arm_func_start InitManHeader
InitManHeader: ; 0x027F1FA8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	mov r1, r5
	mov r0, #0
	mov r2, #0x2c
	bl MIi_CpuClear16
	bl WCalcManRate
	strh r0, [r5, #0x10]
	ldr r0, _027F1FF0 ; =0x0380FFF4
	mov r1, r4
	ldr r3, [r0]
	add r0, r5, #0x18
	add r2, r3, #0x324
	add r3, r3, #0x3a8
	bl WSetMacAdrs3
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F1FF0: .word 0x0380FFF4
	arm_func_end InitManHeader

	arm_func_start IsExistManFrame
IsExistManFrame: ; 0x027F1FF4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r2, _027F2058 ; =0x0380FFF4
	mov r7, r0
	ldr r0, [r2]
	mov r6, r1
	ldr r5, [r0, #0x1a0]
	mvn r4, #0
	b _027F2044
_027F2014:
	ldrh r0, [r5, #0x24]
	cmp r0, r6
	bne _027F2038
	mov r1, r7
	add r0, r5, #0x28
	bl MatchMacAdrs
	cmp r0, #0
	movne r0, #1
	bne _027F2050
_027F2038:
	mov r0, r5
	bl GetHeapBufNextAdrs
	mov r5, r0
_027F2044:
	cmp r5, r4
	bne _027F2014
	mov r0, #0
_027F2050:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027F2058: .word 0x0380FFF4
	arm_func_end IsExistManFrame

	arm_func_start SetSSIDElement
SetSSIDElement: ; 0x027F205C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r1, _027F20CC ; =0x0380FFF4
	mov r5, #0
	ldr r1, [r1]
	mov r8, r0
	add r4, r1, #0x344
	ldrh r6, [r4, #0x1e]
	mov r1, r5
	bl WL_WriteByte
	add r0, r8, #1
	and r1, r6, #0xff
	bl WL_WriteByte
	add r5, r5, #2
	mov r7, #0
	add r4, r4, #0x20
	b _027F20B8
_027F209C:
	add r0, r4, r7
	bl WL_ReadByte
	mov r1, r0
	add r0, r8, r5
	bl WL_WriteByte
	add r5, r5, #1
	add r7, r7, #1
_027F20B8:
	cmp r7, r6
	blo _027F209C
	mov r0, r5
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_027F20CC: .word 0x0380FFF4
	arm_func_end SetSSIDElement

	arm_func_start SetSupRateSet
SetSupRateSet: ; 0x027F20D0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r2, _027F216C ; =0x0380FFF4
	mov r1, #1
	ldr r2, [r2]
	mov sb, r0
	add r6, r2, #0x344
	mov r7, #0
	bl WL_WriteByte
	ldr r4, _027F2170 ; =RateBit2Element
	add r7, r7, #2
	mov r8, #0
	mov r5, #1
_027F2100:
	ldrh r0, [r6, #0x62]
	tst r0, r5, lsl r8
	beq _027F2144
	ldrh r0, [r6, #0x60]
	tst r0, r5, lsl r8
	mov r0, r8, lsl #1
	ldrh r1, [r4, r0]
	beq _027F2134
	orr r1, r1, #0x80
	add r0, sb, r7
	and r1, r1, #0xff
	bl WL_WriteByte
	b _027F2140
_027F2134:
	add r0, sb, r7
	and r1, r1, #0xff
	bl WL_WriteByte
_027F2140:
	add r7, r7, #1
_027F2144:
	add r8, r8, #1
	cmp r8, #0x10
	blo _027F2100
	sub r1, r7, #2
	add r0, sb, #1
	and r1, r1, #0xff
	bl WL_WriteByte
	mov r0, r7
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_027F216C: .word 0x0380FFF4
_027F2170: .word RateBit2Element
	arm_func_end SetSupRateSet
