	.include "asm/macros.inc"
	.include "snd_player.inc"

	.text

	arm_func_start Nns_SndPlayerSetPlayableSeqCount
Nns_SndPlayerSetPlayableSeqCount: ; 0x0232BE9C
	mov r2, #0x24
	mul r2, r0, r2
	mov r0, r1, lsl #0x10
	ldr r1, _0232BEB8 ; =ov02_02356D5C
	mov r0, r0, lsr #0x10
	str r0, [r1, r2]
	bx lr
	.align 2, 0
_0232BEB8: .word ov02_02356D5C
	arm_func_end Nns_SndPlayerSetPlayableSeqCount

	arm_func_start Nns_SndPlayerSetAllocatableChannel
Nns_SndPlayerSetAllocatableChannel: ; 0x0232BEBC
	mov r2, #0x24
	mul r2, r0, r2
	ldr r0, _0232BED0 ; =ov02_02356D60
	str r1, [r0, r2]
	bx lr
	.align 2, 0
_0232BED0: .word ov02_02356D60
	arm_func_end Nns_SndPlayerSetAllocatableChannel

	arm_func_start NNS_SndPlayerCreateHeap
NNS_SndPlayerCreateHeap: ; 0x0232BED4
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r5, r2
	mov r6, r0
	mov r0, r1
	mov r3, #0
	ldr r2, _0232BF60 ; =PlayerHeapDisposeCallback
	add r1, r5, #0x14
	str r3, [sp]
	bl NNS_SndHeapAlloc
	movs r4, r0
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	mov r2, #0
	str r2, [r4, #0xc]
	str r6, [r4, #0x10]
	mov r1, r5
	add r0, r4, #0x14
	str r2, [r4, #8]
	bl NNS_SndHeapCreate
	cmp r0, #0
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r2, _0232BF64 ; =ov02_02356D44
	mov r1, #0x24
	mla r2, r6, r1, r2
	str r0, [r4, #8]
	mov r1, r4
	add r0, r2, #0xc
	bl NNS_FndAppendListObject
	mov r0, #1
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_0232BF60: .word PlayerHeapDisposeCallback
_0232BF64: .word ov02_02356D44
	arm_func_end NNS_SndPlayerCreateHeap

	arm_func_start Nns_SndPlayerStopSeq
Nns_SndPlayerStopSeq: ; 0x0232BF68
	ldr ip, _0232BF74 ; =NNSi_SndPlayerStopSeq
	ldr r0, [r0]
	bx ip
	.align 2, 0
_0232BF74: .word NNSi_SndPlayerStopSeq
	arm_func_end Nns_SndPlayerStopSeq

	arm_func_start Nns_SndHandleInit
Nns_SndHandleInit: ; 0x0232BF78
	mov r1, #0
	str r1, [r0]
	bx lr
	arm_func_end Nns_SndHandleInit

	arm_func_start Nns_SndHandleReleaseSeq
Nns_SndHandleReleaseSeq: ; 0x0232BF84
	ldr r1, [r0]
	cmp r1, #0
	bxeq lr
	ldr r1, [r0]
	mov r2, #0
	str r2, [r1]
	str r2, [r0]
	bx lr
	arm_func_end Nns_SndHandleReleaseSeq

	arm_func_start ov02_0232BFA4
ov02_0232BFA4: ; 0x0232BFA4
	ldr r2, [r0]
	cmp r2, #0
	ldrne r0, [r0]
	strneb r1, [r0, #0x41]
	bx lr
	arm_func_end ov02_0232BFA4

	arm_func_start Nns_SndPlayerSetInitialVolume
Nns_SndPlayerSetInitialVolume: ; 0x0232BFB8
	ldr r2, [r0]
	cmp r2, #0
	ldrne r0, [r0]
	strneb r1, [r0, #0x40]
	bx lr
	arm_func_end Nns_SndPlayerSetInitialVolume

	arm_func_start Nns_SndPlayerSetChannelPriority
Nns_SndPlayerSetChannelPriority: ; 0x0232BFCC
	stmdb sp!, {r3, lr}
	ldr r2, [r0]
	cmp r2, #0
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0]
	ldrb r0, [r0, #0x3c]
	bl SND_SetPlayerChannelPriority
	ldmia sp!, {r3, pc}
	arm_func_end Nns_SndPlayerSetChannelPriority

	arm_func_start Nns_SndPlayerSetTrackPitch
Nns_SndPlayerSetTrackPitch: ; 0x0232BFEC
	stmdb sp!, {r3, lr}
	ldr r3, [r0]
	cmp r3, #0
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0]
	ldrb r0, [r0, #0x3c]
	bl SND_SetTrackPitch
	ldmia sp!, {r3, pc}
	arm_func_end Nns_SndPlayerSetTrackPitch

	arm_func_start Nns_SndPlayerSetSeqArcNo
Nns_SndPlayerSetSeqArcNo: ; 0x0232C00C
	ldr r3, [r0]
	cmp r3, #0
	bxeq lr
	ldr r3, [r0]
	mov ip, #2
	strh ip, [r3, #0x34]
	ldr r3, [r0]
	strh r1, [r3, #0x38]
	ldr r0, [r0]
	strh r2, [r0, #0x3a]
	bx lr
	arm_func_end Nns_SndPlayerSetSeqArcNo

	arm_func_start NNSi_SndPlayerInit
NNSi_SndPlayerInit: ; 0x0232C038
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r0, _0232C0DC ; =ov02_023568F8
	mov r1, #0x14
	bl NNS_FndInitList
	ldr r0, _0232C0E0 ; =ov02_023568EC
	mov r1, #0x14
	bl NNS_FndInitList
	mov r6, #0
	ldr r7, _0232C0E4 ; =ov02_02356904
	ldr r4, _0232C0E0 ; =ov02_023568EC
	mov r5, r6
_0232C064:
	strb r5, [r7, #0x2c]
	mov r0, r4
	mov r1, r7
	strb r6, [r7, #0x3c]
	bl NNS_FndAppendListObject
	add r6, r6, #1
	cmp r6, #0x10
	add r7, r7, #0x44
	blt _0232C064
	mov sl, #0
	ldr sb, _0232C0E8 ; =ov02_02356D44
	mov r8, #0xc
	mov r7, sl
	mov r6, #0x7f
	mov r5, #1
	mov r4, sl
_0232C0A4:
	mov r0, sb
	mov r1, r8
	bl NNS_FndInitList
	mov r1, r7
	add r0, sb, #0xc
	bl NNS_FndInitList
	strb r6, [sb, #0x20]
	str r5, [sb, #0x18]
	add sl, sl, #1
	str r4, [sb, #0x1c]
	cmp sl, #0x20
	add sb, sb, #0x24
	blt _0232C0A4
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_0232C0DC: .word ov02_023568F8
_0232C0E0: .word ov02_023568EC
_0232C0E4: .word ov02_02356904
_0232C0E8: .word ov02_02356D44
	arm_func_end NNSi_SndPlayerInit

	arm_func_start NNSi_SndPlayerMain
NNSi_SndPlayerMain: ; 0x0232C0EC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bl SND_GetPlayerStatus
	mov fp, r0
	ldr r0, _0232C244 ; =ov02_023568F8
	mov r1, #0
	bl NNS_FndGetNextListObject
	movs r6, r0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r4, #0x8000
	ldr r5, _0232C248 ; =_020AE224
	rsb r4, r4, #0
_0232C118:
	ldr r0, _0232C244 ; =ov02_023568F8
	mov r1, r6
	bl NNS_FndGetNextListObject
	ldrb r1, [r6, #0x2d]
	mov r7, r0
	cmp r1, #0
	bne _0232C148
	ldr r0, [r6, #0x30]
	bl SND_IsFinishedCommandTag
	cmp r0, #0
	movne r0, #1
	strneb r0, [r6, #0x2d]
_0232C148:
	ldrb r0, [r6, #0x2d]
	cmp r0, #0
	beq _0232C170
	ldrb r1, [r6, #0x3c]
	mov r0, #1
	tst fp, r0, lsl r1
	bne _0232C170
	mov r0, r6
	bl ShutdownPlayer__0232CD9C
	b _0232C234
_0232C170:
	add r0, r6, #0x1c
	bl Nnsi_SndFaderUpdate
	ldr r0, [r6, #4]
	ldrb r2, [r6, #0x41]
	ldrb r0, [r0, #0x20]
	ldrb r1, [r6, #0x40]
	mov r2, r2, lsl #1
	mov r0, r0, lsl #1
	mov r1, r1, lsl #1
	ldrsh sl, [r5, r0]
	add r0, r6, #0x1c
	ldrsh r8, [r5, r2]
	ldrsh sb, [r5, r1]
	bl NNSi_SndFaderGet
	mov r0, r0, asr #8
	mov r0, r0, lsl #1
	add r1, sb, r8
	ldrsh r0, [r5, r0]
	add r1, sl, r1
	add r8, r0, r1
	cmp r8, r4
	movlt r8, r4
	blt _0232C1D8
	ldr r0, _0232C24C ; =0x00007FFF
	cmp r8, r0
	movgt r8, r0
_0232C1D8:
	ldrsh r0, [r6, #0x3e]
	cmp r8, r0
	beq _0232C1F4
	ldrb r0, [r6, #0x3c]
	mov r1, r8
	bl SND_SetPlayerVolume
	strh r8, [r6, #0x3e]
_0232C1F4:
	ldrb r0, [r6, #0x2c]
	cmp r0, #2
	bne _0232C218
	add r0, r6, #0x1c
	bl Nnsi_SndFaderIsFinished
	cmp r0, #0
	beq _0232C218
	mov r0, r6
	bl ForceStopSeq
_0232C218:
	ldrb r0, [r6, #0x2f]
	cmp r0, #0
	beq _0232C234
	ldrb r0, [r6, #0x3c]
	bl SND_StartPreparedSeq
	mov r0, #0
	strb r0, [r6, #0x2f]
_0232C234:
	mov r6, r7
	cmp r7, #0
	bne _0232C118
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
	arm_func_end NNSi_SndPlayerMain
_0232C244: .word ov02_023568F8
_0232C248: .word _020AE224
_0232C24C: .word 0x00007FFF

	arm_func_start NNSi_SndPlayerAllocSeqPlayer
NNSi_SndPlayerAllocSeqPlayer: ; 0x0232C250
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr ip, _0232C2E4 ; =ov02_02356D44
	mov r3, #0x24
	mov r4, r0
	ldr r5, [r4]
	mla r6, r1, r3, ip
	mov r7, r2
	cmp r5, #0
	beq _0232C278
	bl Nns_SndHandleReleaseSeq
_0232C278:
	ldrh r1, [r6, #8]
	ldr r0, [r6, #0x18]
	cmp r1, r0
	blo _0232C2B4
	mov r0, r6
	mov r1, #0
	bl NNS_FndGetNextListObject
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldrb r1, [r0, #0x3d]
	cmp r7, r1
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, r6, r7, pc}
	bl ForceStopSeq
_0232C2B4:
	mov r0, r7
	bl AllocSeqPlayer
	movs r5, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, r6
	mov r1, r5
	bl InsertPlayerList
	str r4, [r5]
	mov r0, r5
	str r5, [r4]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0232C2E4: .word ov02_02356D44
	arm_func_end NNSi_SndPlayerAllocSeqPlayer

	arm_func_start NNSi_SndPlayerFreeSeqPlayer__0232CB14
NNSi_SndPlayerFreeSeqPlayer__0232CB14: ; 0x0232C2E8
	ldr ip, _0232C2F0 ; =ShutdownPlayer__0232CD9C
	bx ip
	.align 2, 0
_0232C2F0: .word ShutdownPlayer__0232CD9C
	arm_func_end NNSi_SndPlayerFreeSeqPlayer__0232CB14

	arm_func_start NNSi_SndPlayerStartSeq
NNSi_SndPlayerStartSeq: ; 0x0232C2F4
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldrb r0, [r5, #0x3c]
	ldr r4, [r5, #4]
	bl SND_PrepareSeq
	ldr r2, [r4, #0x1c]
	cmp r2, #0
	beq _0232C320
	ldrb r0, [r5, #0x3c]
	ldr r1, _0232C340 ; =0x0000FFFF
	bl SND_SetTrackAllocatableChannel
_0232C320:
	mov r0, r5
	bl InitPlayer
	bl SND_GetCurrentCommandTag
	str r0, [r5, #0x30]
	mov r0, #1
	strb r0, [r5, #0x2f]
	strb r0, [r5, #0x2c]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0232C340: .word 0x0000FFFF
	arm_func_end NNSi_SndPlayerStartSeq

	arm_func_start NNSi_SndPlayerStopSeq
NNSi_SndPlayerStopSeq: ; 0x0232C344
	stmdb sp!, {r4, lr}
	movs r4, r0
	mov r2, r1
	ldrneb r1, [r4, #0x2c]
	cmpne r1, #0
	ldmeqia sp!, {r4, pc}
	cmp r2, #0
	bne _0232C36C
	bl ForceStopSeq
	ldmia sp!, {r4, pc}
_0232C36C:
	add r0, r4, #0x1c
	mov r1, #0
	bl Nnsi_SndFaderSet
	mov r0, r4
	mov r1, #0
	bl SetPlayerPriority
	mov r0, #2
	strb r0, [r4, #0x2c]
	ldmia sp!, {r4, pc}
	arm_func_end NNSi_SndPlayerStopSeq

	arm_func_start NNSi_SndPlayerAllocHeap
NNSi_SndPlayerAllocHeap: ; 0x0232C390
	stmdb sp!, {r4, r5, r6, lr}
	ldr r3, _0232C3E0 ; =ov02_02356D44
	mov r2, #0x24
	mla r5, r0, r2, r3
	mov r6, r1
	add r0, r5, #0xc
	mov r1, #0
	bl NNS_FndGetNextListObject
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r1, r4
	add r0, r5, #0xc
	bl NNS_FndRemoveListObject
	str r6, [r4, #0xc]
	str r4, [r6, #8]
	ldr r0, [r4, #8]
	bl NNS_SndHeapClear
	ldr r0, [r4, #8]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0232C3E0: .word ov02_02356D44
	arm_func_end NNSi_SndPlayerAllocHeap

	arm_func_start InitPlayer
InitPlayer: ; 0x0232C3E4
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0
	strb r0, [r4, #0x2e]
	strb r0, [r4, #0x2d]
	strb r0, [r4, #0x2f]
	strh r0, [r4, #0x34]
	strh r0, [r4, #0x3e]
	mov r1, #0x7f
	strb r1, [r4, #0x40]
	add r0, r4, #0x1c
	strb r1, [r4, #0x41]
	bl Nnsi_SndFaderInit
	add r0, r4, #0x1c
	mov r1, #0x7f00
	mov r2, #1
	bl Nnsi_SndFaderSet
	ldmia sp!, {r4, pc}
	arm_func_end InitPlayer

	arm_func_start InsertPlayerList
InsertPlayerList: ; 0x0232C42C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r1, #0
	mov r5, r0
	bl NNS_FndGetNextListObject
	movs r1, r0
	beq _0232C468
_0232C448:
	ldrb r2, [r4, #0x3d]
	ldrb r0, [r1, #0x3d]
	cmp r2, r0
	blo _0232C468
	mov r0, r5
	bl NNS_FndGetNextListObject
	movs r1, r0
	bne _0232C448
_0232C468:
	mov r0, r5
	mov r2, r4
	bl NNS_FndInsertListObject
	str r5, [r4, #4]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end InsertPlayerList

	arm_func_start InsertPrioList
InsertPrioList: ; 0x0232C47C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r0, _0232C4CC ; =ov02_023568F8
	mov r1, #0
	bl NNS_FndGetNextListObject
	movs r1, r0
	beq _0232C4BC
	ldr r4, _0232C4CC ; =ov02_023568F8
_0232C49C:
	ldrb r2, [r5, #0x3d]
	ldrb r0, [r1, #0x3d]
	cmp r2, r0
	blo _0232C4BC
	mov r0, r4
	bl NNS_FndGetNextListObject
	movs r1, r0
	bne _0232C49C
_0232C4BC:
	ldr r0, _0232C4CC ; =ov02_023568F8
	mov r2, r5
	bl NNS_FndInsertListObject
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0232C4CC: .word ov02_023568F8
	arm_func_end InsertPrioList

	arm_func_start ForceStopSeq
ForceStopSeq: ; 0x0232C4D0
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldrb r0, [r4, #0x2c]
	cmp r0, #2
	bne _0232C4F0
	ldrb r0, [r4, #0x3c]
	ldr r1, _0232C504 ; =0xFFFFFD2D
	bl SND_SetPlayerVolume
_0232C4F0:
	ldrb r0, [r4, #0x3c]
	bl SND_StopSeq
	mov r0, r4
	bl ShutdownPlayer__0232CD9C
	ldmia sp!, {r4, pc}
	.align 2, 0
_0232C504: .word 0xFFFFFD2D
	arm_func_end ForceStopSeq

	arm_func_start AllocSeqPlayer
AllocSeqPlayer: ; 0x0232C508
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r0, _0232C568 ; =ov02_023568EC
	mov r1, #0
	bl NNS_FndGetNextListObject
	movs r4, r0
	bne _0232C548
	ldr r0, _0232C56C ; =ov02_023568F8
	mov r1, #0
	bl NNS_FndGetNextListObject
	mov r4, r0
	ldrb r1, [r4, #0x3d]
	cmp r5, r1
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, pc}
	bl ForceStopSeq
_0232C548:
	ldr r0, _0232C568 ; =ov02_023568EC
	mov r1, r4
	bl NNS_FndRemoveListObject
	mov r0, r4
	strb r5, [r4, #0x3d]
	bl InsertPrioList
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0232C568: .word ov02_023568EC
_0232C56C: .word ov02_023568F8
	arm_func_end AllocSeqPlayer

	arm_func_start ShutdownPlayer__0232CD9C
ShutdownPlayer__0232CD9C: ; 0x0232C570
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	ldr r1, [r4]
	cmp r1, #0
	movne r0, #0
	strne r0, [r1]
	strne r0, [r4]
	ldr r5, [r4, #4]
	mov r1, r4
	mov r0, r5
	bl NNS_FndRemoveListObject
	mov r0, #0
	str r0, [r4, #4]
	ldr r1, [r4, #8]
	cmp r1, #0
	beq _0232C5C8
	add r0, r5, #0xc
	bl NNS_FndAppendListObject
	ldr r0, [r4, #8]
	mov r1, #0
	str r1, [r0, #0xc]
	str r1, [r4, #8]
_0232C5C8:
	ldr r0, _0232C5EC ; =ov02_023568F8
	mov r1, r4
	bl NNS_FndRemoveListObject
	ldr r0, _0232C5F0 ; =ov02_023568EC
	mov r1, r4
	bl NNS_FndAppendListObject
	mov r0, #0
	strb r0, [r4, #0x2c]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0232C5EC: .word ov02_023568F8
_0232C5F0: .word ov02_023568EC
	arm_func_end ShutdownPlayer__0232CD9C

	arm_func_start PlayerHeapDisposeCallback
PlayerHeapDisposeCallback: ; 0x0232C5F4
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #8]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	bl NNS_SndHeapDestroy
	ldr r1, [r4, #0xc]
	cmp r1, #0
	movne r0, #0
	strne r0, [r1, #8]
	ldmneia sp!, {r4, pc}
	ldr r1, [r4, #0x10]
	ldr r2, _0232C640 ; =ov02_02356D44
	mov r0, #0x24
	mla r0, r1, r0, r2
	mov r1, r4
	add r0, r0, #0xc
	bl NNS_FndRemoveListObject
	ldmia sp!, {r4, pc}
	.align 2, 0
_0232C640: .word ov02_02356D44
	arm_func_end PlayerHeapDisposeCallback

	arm_func_start SetPlayerPriority
SetPlayerPriority: ; 0x0232C644
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r4, [r6, #4]
	mov r5, r1
	cmp r4, #0
	beq _0232C670
	mov r0, r4
	mov r1, r6
	bl NNS_FndRemoveListObject
	mov r0, #0
	str r0, [r6, #4]
_0232C670:
	ldr r0, _0232C6A0 ; =ov02_023568F8
	mov r1, r6
	bl NNS_FndRemoveListObject
	strb r5, [r6, #0x3d]
	cmp r4, #0
	beq _0232C694
	mov r0, r4
	mov r1, r6
	bl InsertPlayerList
_0232C694:
	mov r0, r6
	bl InsertPrioList
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0232C6A0: .word ov02_023568F8
	arm_func_end SetPlayerPriority
