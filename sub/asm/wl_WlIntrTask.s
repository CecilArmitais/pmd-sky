	.include "asm/macros.inc"
	.include "asm/include/wl_WlIntrTask.inc"

	.text

	arm_func_start WlIntrTxBeaconTask
WlIntrTxBeaconTask: ; 0x037FA728
	stmdb sp!, {r3, lr}
	ldr r0, _037FA770 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0xe8]
	cmp r0, #0
	beq _037FA748
	bl UpdateGameInfoElement
_037FA748:
	ldr r0, _037FA770 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x3a]
	mov r0, r0, lsl #0x19
	movs r0, r0, lsr #0x1f
	beq _037FA768
	bl MLME_IssueBeaconSendIndication
_037FA768:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FA770: .word 0x0380FFF4
	arm_func_end WlIntrTxBeaconTask

	arm_func_start WlIntrTxEndTask
WlIntrTxEndTask: ; 0x037FA774
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r7, _037FA940 ; =0x0380FFF4
	mov sl, #2
	ldr r1, [r7]
	mov fp, #0
	add r0, r1, #0x2c
	add r8, r0, #0x400
	ldr r0, _037FA944 ; =0x04808032
	add r6, r1, #0x344
	add r4, r0, #0x6e
_037FA79C:
	mov r0, #0x14
	mov r5, sl, lsl #2
	mla sb, sl, r0, r8
	add r0, r5, #0x4800000
	add r0, r0, #0x8000
	ldrh r0, [r0, #0xa0]
	tst r0, #0x8000
	bne _037FA930
	ldrh r0, [sb]
	cmp r0, #0
	beq _037FA930
	ldr r1, [sb, #0xc]
	cmp r1, #0
	beq _037FA910
	ldr r0, [sb, #8]
	ldrh r0, [r0]
	strh r0, [r1, #8]
	ldr r1, [sb, #8]
	ldr r0, [sb, #0xc]
	ldrh r1, [r1, #0xc]
	strh r1, [r0, #0x14]
	ldr r0, [sb, #8]
	ldrh r1, [r0, #0xc]
	tst r1, #0x4000
	beq _037FA8DC
	ldr r1, [r7]
	add r1, r1, #0x600
	ldrh r1, [r1, #0x90]
	tst r1, #8
	beq _037FA8C0
	ldrh r1, [r0, #0xa]
	add r2, r0, #0xc
	add r1, r2, r1
	sub r1, r1, #7
	bic r2, r1, #1
	ldrh r1, [r2]
	cmp r1, #0
	ldreqh r1, [r2, #2]
	cmpeq r1, #0
	bne _037FA8C0
	ldr r0, _037FA944 ; =0x04808032
	mov r1, #0x8000
	strh fp, [r0]
	strh r1, [r0]
	ldrh r0, [r6, #0xba]
	add r0, r0, #1
	strh r0, [r6, #0xba]
	ldr r0, [sb, #0xc]
	bl CheckFrameTimeout
	cmp r0, #0
	beq _037FA8A4
	ldr r2, [sb, #0xc]
	mov r0, #2
	strh r0, [r2, #8]
	ldrh r0, [sb, #4]
	mov r1, #1
	add r0, r0, #1
	strh r0, [sb, #4]
	ldrh r0, [r8, #0xae]
	add r0, r0, #1
	strh r0, [r8, #0xae]
	ldr r0, [sb, #0xc]
	ldr r2, [sb, #0x10]
	mov lr, pc
	bx r2
_037FA8A0:
	b _037FA930
_037FA8A4:
	ldr r1, [sb, #0xc]
	mov r0, #0
	strh r0, [r1, #0xc]
	ldrh r0, [r5, r4]
	orr r0, r0, #0x8000
	strh r0, [r5, r4]
	b _037FA930
_037FA8C0:
	ldrh r0, [r0, #4]
	ldr r2, [sb, #0xc]
	and r0, r0, #0xff
	ldrh r1, [r2, #0xc]
	add r0, r1, r0
	strh r0, [r2, #0xc]
	b _037FA8EC
_037FA8DC:
	ldrh r1, [r0, #4]
	ldr r0, [sb, #0xc]
	and r1, r1, #0xff
	strh r1, [r0, #0xc]
_037FA8EC:
	ldrh r0, [sb, #4]
	mov r1, #2
	add r0, r0, #1
	strh r0, [sb, #4]
	ldr r0, [sb, #0xc]
	ldr r2, [sb, #0x10]
	mov lr, pc
	bx r2
_037FA90C:
	b _037FA930
_037FA910:
	ldrh r0, [sb, #4]
	mov r1, #3
	add r0, r0, #1
	strh r0, [sb, #4]
	ldr r0, [sb, #8]
	ldr r2, [sb, #0x10]
	mov lr, pc
	bx r2
_037FA930:
	subs sl, sl, #1
	bpl _037FA79C
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_037FA940: .word 0x0380FFF4
_037FA944: .word 0x04808032
	arm_func_end WlIntrTxEndTask

	arm_func_start WlIntrRxEndTask
WlIntrRxEndTask: ; 0x037FA948
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r0, _037FAC98 ; =0x0380FFF4
	ldr r4, [r0]
	add r0, r4, #0xdc
	add r5, r0, #0x400
_037FA95C:
	ldr r1, _037FAC9C ; =0x0480805A
	ldrh r0, [r5, #4]
	ldrh r6, [r1]
	cmp r6, r0
	beq _037FAC90
	ldr r0, _037FACA0 ; =0x000008C6
	cmp r6, r0
	blo _037FA980
	bl WUpdateCounter
_037FA980:
	mov r6, r6, lsl #1
	add r0, r6, #0x4000
	add r7, r0, #0x4800000
	add r0, r7, #2
	bl AdjustRingPointer
	add r1, r6, #0x4800000
	add r1, r1, #0x4000
	ldrh r2, [r1]
	ldr r1, _037FACA4 ; =0x0000FFFF
	ldrh r6, [r0]
	cmp r2, r1
	ldreq r0, _037FAC9C ; =0x0480805A
	streqh r6, [r0]
	beq _037FA95C
	add r0, r7, #8
	bl AdjustRingPointer
	ldrh r1, [r0]
	mov r0, r7
	bl TakeoutRxFrame
	ldr r1, _037FAC9C ; =0x0480805A
	movs r8, r0
	strh r6, [r1]
	bne _037FAA04
	ldrh r0, [r7]
	and r0, r0, #0xf
	cmp r0, #0xc
	bne _037FA9F8
	mov r0, #0x10
	bl SetFatalErr
	b _037FA95C
_037FA9F8:
	mov r0, #8
	bl SetFatalErr
	b _037FA95C
_037FAA04:
	ldr r0, _037FAC98 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x600
	ldrh r0, [r0, #0x90]
	tst r0, #8
	beq _037FAA2C
	ldrh r0, [r8, #0x14]
	tst r0, #0x4000
	movne r0, #0
	strneh r0, [r5, #2]
_037FAA2C:
	ldrh r0, [r8, #8]
	mov r6, #1
	tst r0, #0x200
	beq _037FAA84
	ldrh r0, [r8, #0x14]
	mov r0, r0, lsl #0x15
	mov r0, r0, lsr #0x1f
	cmp r0, #1
	beq _037FAA60
	ldrh r0, [r8, #0x2a]
	mov r0, r0, lsl #0x1c
	movs r0, r0, lsr #0x1c
	beq _037FAC30
_037FAA60:
	add r0, r4, #0x188
	add r1, r4, #0x1e8
	sub r2, r8, #0x10
	mov r6, #0
	bl MoveHeapBuf
	mov r0, #2
	mov r1, #9
	bl AddTask
	b _037FAC30
_037FAA84:
	and r0, r0, #0xf
	cmp r0, #0xf
	addls pc, pc, r0, lsl #2
	b _037FAC30
_037FAA94: ; jump table
	b _037FAB20 ; case 0
	b _037FAB08 ; case 1
	b _037FAC30 ; case 2
	b _037FAC30 ; case 3
	b _037FAC30 ; case 4
	b _037FAB50 ; case 5
	b _037FAC30 ; case 6
	b _037FAC30 ; case 7
	b _037FAAD4 ; case 8
	b _037FAC30 ; case 9
	b _037FAC30 ; case 10
	b _037FAC30 ; case 11
	b _037FABA8 ; case 12
	b _037FABFC ; case 13
	b _037FAB88 ; case 14
	b _037FAB88 ; case 15
_037FAAD4:
	ldrh r0, [r8, #0x14]
	and r0, r0, #0xf
	cmp r0, #8
	bne _037FAC30
	add r0, r4, #0x188
	add r1, r4, #0x1c4
	sub r2, r8, #0x10
	mov r6, #0
	bl MoveHeapBuf
	mov r0, #2
	mov r1, #6
	bl AddTask
	b _037FAC30
_037FAB08:
	ldrh r0, [r8, #0x14]
	cmp r0, #0x80
	bne _037FAC30
	mov r0, r8
	bl RxBeaconFrame
	b _037FAC30
_037FAB20:
	ldrh r0, [r8, #0x14]
	tst r0, #0xf
	bne _037FAC30
	add r0, r4, #0x188
	add r1, r4, #0x1dc
	sub r2, r8, #0x10
	mov r6, #0
	bl MoveHeapBuf
	mov r0, #1
	mov r1, #7
	bl AddTask
	b _037FAC30
_037FAB50:
	ldrh r1, [r8, #0x14]
	rsb r0, r6, #0xe800
	and r0, r1, r0
	cmp r0, #0xa4
	bne _037FAC30
	add r0, r4, #0x188
	add r1, r4, #0x1dc
	sub r2, r8, #0x10
	mov r6, #0
	bl MoveHeapBuf
	mov r0, #1
	mov r1, #7
	bl AddTask
	b _037FAC30
_037FAB88:
	ldrh r1, [r8, #0x14]
	ldr r0, _037FACA8 ; =0x0000E7BF
	and r0, r1, r0
	cmp r0, #0x118
	bne _037FAC30
	mov r0, r8
	bl RxKeyDataFrame
	b _037FAC30
_037FABA8:
	ldrh r1, [r8, #0x14]
	rsb r0, r6, #0xe800
	and r0, r1, r0
	cmp r0, #0x228
	bne _037FAC30
	ldr r0, _037FAC98 ; =0x0380FFF4
	ldr r1, _037FAC98 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x54]
	cmp r0, #0
	ldreq r0, _037FACAC ; =0x0480803C
	streqh r6, [r0]
	ldr r2, [r1]
	mov r0, r8
	ldr r1, [r2, #0x5ac]
	add r1, r1, #1
	str r1, [r2, #0x5ac]
	bl RxMpFrame
	mov r6, r0
	b _037FAC30
_037FABFC:
	ldrh r1, [r8, #0x14]
	rsb r0, r6, #0xe800
	and r0, r1, r0
	cmp r0, #0x218
	bne _037FAC30
	ldr r1, _037FAC98 ; =0x0380FFF4
	mov r0, r8
	ldr r2, [r1]
	ldr r1, [r2, #0x5b0]
	add r1, r1, #1
	str r1, [r2, #0x5b0]
	bl RxMpAckFrame
	mov r6, r0
_037FAC30:
	cmp r6, #0
	beq _037FAC44
	add r0, r4, #0x188
	sub r1, r8, #0x10
	bl ReleaseHeapBuf
_037FAC44:
	ldr r3, _037FAC98 ; =0x0380FFF4
	ldr r0, [r3]
	add r0, r0, #0x600
	ldrh r0, [r0, #0x90]
	tst r0, #1
	beq _037FA95C
	ldr r2, _037FACA4 ; =0x0000FFFF
	ldr r1, _037FACB0 ; =0x04805F60
	mov r6, #0
_037FAC68:
	cmp r7, r1
	ldrhs r0, [r3]
	add r6, r6, #1
	addhs r0, r0, #0x300
	ldrhsh r0, [r0, #0xde]
	subhs r7, r7, r0
	cmp r6, #7
	strh r2, [r7], #2
	blo _037FAC68
	b _037FA95C
_037FAC90:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_037FAC98: .word 0x0380FFF4
_037FAC9C: .word 0x0480805A
_037FACA0: .word 0x000008C6
_037FACA4: .word 0x0000FFFF
_037FACA8: .word 0x0000E7BF
_037FACAC: .word 0x0480803C
_037FACB0: .word 0x04805F60
	arm_func_end WlIntrRxEndTask

	arm_func_start WlIntrMpEndTask
WlIntrMpEndTask: ; 0x037FACB4
	stmdb sp!, {r4, lr}
	ldr r0, _037FAD8C ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x2c
	add r4, r0, #0x400
	ldrh r0, [r4, #0x3c]
	cmp r0, #0
	beq _037FAD84
	ldr r1, [r4, #0x90]
	ldr r0, [r4, #0x44]
	ldrh r1, [r1, #0x10]
	ldrh r0, [r0, #2]
	cmp r1, r0
	beq _037FACF0
	bl WlIntrRxEndTask
_037FACF0:
	ldr r0, [r4, #0x44]
	ldrh r0, [r0, #4]
	ands r2, r0, #0xff
	ldr r0, _037FAD8C ; =0x0380FFF4
	ldrne r1, [r0]
	ldrne r0, [r1, #0x5a0]
	addne r0, r0, r2
	ldreq r1, [r0]
	ldreq r0, [r1, #0x5a0]
	addeq r0, r0, #1
	str r0, [r1, #0x5a0]
	ldrh r1, [r4, #0x40]
	ldr r0, _037FAD8C ; =0x0380FFF4
	add r1, r1, #1
	strh r1, [r4, #0x40]
	ldr ip, [r4, #0x90]
	ldr r1, [r4, #0x44]
	ldrh r3, [ip, #0x10]
	ldrh r2, [r1, #2]
	mov r1, #0
	eor r2, r3, r2
	strh r2, [ip, #0x12]
	ldr r2, [r4, #0x90]
	ldrh r2, [r2, #0x10]
	strh r2, [r4, #0xa0]
	strh r1, [r4, #0x3c]
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0xea]
	cmp r0, #0
	beq _037FAD70
	bl WDisableTmpttPowerSave
_037FAD70:
	ldr r0, _037FAD8C ; =0x0380FFF4
	ldr r1, [r4, #0x90]
	ldr r0, [r0]
	add r0, r0, #0x188
	bl SendMessageToWmDirect
_037FAD84:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FAD8C: .word 0x0380FFF4
	arm_func_end WlIntrMpEndTask

	arm_func_start SetParentTbttTxqTask
SetParentTbttTxqTask: ; 0x037FAD90
	stmdb sp!, {r4, lr}
	ldr r0, _037FAE44 ; =0x0380FFF4
	ldr r2, _037FAE48 ; =0x04808088
	ldr r1, [r0]
	ldrh r0, [r2]
	add r4, r1, #0x17c
	cmp r0, #0
	bne _037FADD0
	ldrh r0, [r4, #0x38]
	cmp r0, #0
	beq _037FADD0
	mov r1, #8
	mov r0, #2
	strh r1, [r2, #0x26]
	bl TxqPri
	b _037FAE3C
_037FADD0:
	add r0, r1, #0x500
	ldrh r1, [r0, #0x32]
	ldrh r2, [r0, #0x2e]
	mvn r0, r1
	tst r2, r0
	bne _037FAE08
	ldr r0, _037FAE4C ; =0x048080AE
	mov r1, #8
	strh r1, [r0]
	ldrh r0, [r4, #0x38]
	cmp r0, #0
	beq _037FAE08
	mov r0, #2
	bl TxqPri
_037FAE08:
	ldr r0, _037FAE4C ; =0x048080AE
	mov r1, #5
	strh r1, [r0]
	ldrh r0, [r4, #0x2c]
	cmp r0, #0
	beq _037FAE28
	mov r0, #1
	bl TxqPri
_037FAE28:
	ldrh r0, [r4, #0x20]
	cmp r0, #0
	beq _037FAE3C
	mov r0, #0
	bl TxqPri
_037FAE3C:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FAE44: .word 0x0380FFF4
_037FAE48: .word 0x04808088
_037FAE4C: .word 0x048080AE
	arm_func_end SetParentTbttTxqTask

	arm_func_start TakeoutRxFrame
TakeoutRxFrame: ; 0x037FAE50
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _037FAEBC ; =0x0380FFF4
	mov r5, r1
	ldr r1, [r2]
	mov r6, r0
	add r0, r1, #0x188
	add r1, r5, #0x22
	bl AllocateHeapBuf
	movs r4, r0
	moveq r0, #0
	beq _037FAEB4
	mov r1, r6
	add r0, r4, #0x18
	add r2, r5, #0xc
	bl DMA_Read
	sub r0, r5, #0x18
	strh r0, [r4, #0x16]
	ldrh r0, [r4, #0x22]
	ldrh r1, [r4, #0x1e]
	and r0, r0, #0xff
	and r1, r1, #0xff
	mov r0, r0, lsl #0x10
	orr r0, r1, r0, lsr #8
	strh r0, [r4, #0x1e]
	add r0, r4, #0x10
_037FAEB4:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_037FAEBC: .word 0x0380FFF4
	arm_func_end TakeoutRxFrame
