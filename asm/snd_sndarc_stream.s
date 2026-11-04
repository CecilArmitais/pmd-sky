	.include "asm/macros.inc"
	.include "snd_sndarc_stream.inc"

	.text

	arm_func_start NNSi_SndArcStrmMain
NNSi_SndArcStrmMain: ; 0x0232D990
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r7, _0232DA98 ; =ov02_02357F6C
	ldr r4, _0232DA9C ; =SNDi_DecibelTable
	mov r5, #0
_0232D9A0:
	ldr r1, [r7, #0x110]
	mov r0, r1, lsl #0x1f
	movs r0, r0, asr #0x1f
	beq _0232DA84
	ldr r0, [r7, #0x114]
	cmp r0, #0
	bne _0232D9C8
	mov r0, r7
	bl ForceStopStrm_Arc
	b _0232DA84
_0232D9C8:
	mov r0, r1, lsl #0x1d
	movs r0, r0, asr #0x1f
	ldrne r0, [r7, #0x118]
	cmpne r0, #0
	beq _0232D9F4
	mov r0, r7
	bl NNS_SndStrmStart
	ldr r0, [r7, #0x110]
	orr r0, r0, #2
	bic r0, r0, #4
	str r0, [r7, #0x110]
_0232D9F4:
	ldr r0, [r7, #0x110]
	mov r0, r0, lsl #0x1e
	movs r0, r0, asr #0x1f
	beq _0232DA84
	add r0, r7, #0xe8
	bl NNSi_SndFaderUpdate
	ldr r1, [r7, #0x154]
	add r0, r7, #0xe8
	mov r1, r1, lsl #1
	ldrsh r6, [r4, r1]
	bl NNSi_SndFaderGet
	mov r0, r0, asr #8
	ldr r1, [r7, #0x158]
	mov r0, r0, lsl #1
	mov r2, r1, lsl #1
	ldrsh r1, [r4, r0]
	ldrsh r2, [r4, r2]
	ldr r0, [r7, #0x15c]
	add r1, r1, r6
	add r6, r2, r1
	cmp r6, r0
	beq _0232DA5C
	mov r0, r7
	mov r1, r6
	bl NNS_SndStrmSetVolume
	str r6, [r7, #0x15c]
_0232DA5C:
	ldr r0, [r7, #0x110]
	mov r0, r0, lsl #0x1c
	movs r0, r0, asr #0x1f
	beq _0232DA84
	add r0, r7, #0xe8
	bl NNSi_SndFaderIsFinished
	cmp r0, #0
	beq _0232DA84
	mov r0, r7
	bl ForceStopStrm_Arc
_0232DA84:
	add r5, r5, #1
	cmp r5, #4
	add r7, r7, #0x174
	blt _0232D9A0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0232DA98: .word ov02_02357F6C
_0232DA9C: .word SNDi_DecibelTable
	arm_func_end NNSi_SndArcStrmMain

	arm_func_start FreePlayer
FreePlayer: ; 0x0232DAA0
	ldr r2, [r0, #0x14c]
	cmp r2, #0
	movne r1, #0
	strne r1, [r2]
	strne r1, [r0, #0x14c]
	ldr r1, [r0, #0x110]
	bic r2, r1, #1
	bic r1, r2, #4
	bic r1, r1, #2
	str r1, [r0, #0x110]
	bx lr
	arm_func_end FreePlayer

	arm_func_start ForceStopStrm_Arc
ForceStopStrm_Arc: ; 0x0232DACC
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, _0232DB5C ; =ov02_02357F48
	bl OS_LockMutex
	ldr r0, _0232DB60 ; =ov02_023578D0
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _0232DAF8
	add r0, r0, #0xc8
	add r0, r0, #0x400
	bl OS_LockMutex
_0232DAF8:
	ldr r0, [r4, #0x110]
	mov r0, r0, lsl #0x1e
	movs r0, r0, asr #0x1f
	beq _0232DB10
	mov r0, r4
	bl NNS_SndStrmStop
_0232DB10:
	ldr r0, [r4, #0x110]
	mov r0, r0, lsl #0x1f
	movs r0, r0, asr #0x1f
	beq _0232DB2C
	ldr r1, [r4, #0x170]
	mov r0, r4
	blx r1
_0232DB2C:
	mov r0, r4
	bl ShutdownPlayer__0232E390
	ldr r0, _0232DB5C ; =ov02_02357F48
	bl OS_UnlockMutex
	ldr r0, _0232DB60 ; =ov02_023578D0
	ldr r0, [r0, #4]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	add r0, r0, #0xc8
	add r0, r0, #0x400
	bl OS_UnlockMutex
	ldmia sp!, {r4, pc}
	.align 2, 0
_0232DB5C: .word ov02_02357F48
_0232DB60: .word ov02_023578D0
	arm_func_end ForceStopStrm_Arc

	arm_func_start ShutdownPlayer__0232E390
ShutdownPlayer__0232E390: ; 0x0232DB64
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r1, [r4, #0x110]
	mov r1, r1, lsl #0x1f
	movs r1, r1, asr #0x1f
	ldmeqia sp!, {r4, pc}
	bl FreeChannel
	ldr r1, [r4, #0x168]
	mov r0, r4
	blx r1
	ldr r0, _0232DBC0 ; =ov02_02357F60
	mov r1, r4
	bl RemoveCommandByPlayer
	ldr r0, _0232DBC4 ; =ov02_023578D0
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _0232DBB4
	mov r1, r4
	add r0, r0, #0x4e0
	bl RemoveCommandByPlayer
_0232DBB4:
	mov r0, r4
	bl FreePlayer
	ldmia sp!, {r4, pc}
	.align 2, 0
_0232DBC0: .word ov02_02357F60
_0232DBC4: .word ov02_023578D0
	arm_func_end ShutdownPlayer__0232E390

	arm_func_start FreeChannel
FreeChannel: ; 0x0232DBC8
	stmdb sp!, {r3, lr}
	ldr r1, [r0, #0x120]
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	subs r1, r1, #1
	str r1, [r0, #0x120]
	ldmneia sp!, {r3, pc}
	bl NNS_SndStrmFreeChannel
	ldmia sp!, {r3, pc}
	arm_func_end FreeChannel

	arm_func_start RemoveCommandByPlayer
RemoveCommandByPlayer: ; 0x0232DBEC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	mov r7, r1
	bl OS_DisableInterrupts
	mov r4, r0
	mov r0, r8
	mov r1, #0
	bl NNS_FndGetNextListObject
	movs r5, r0
	beq _0232DC50
_0232DC14:
	mov r0, r8
	mov r1, r5
	bl NNS_FndGetNextListObject
	ldr r1, [r5, #8]
	mov r6, r0
	cmp r1, r7
	bne _0232DC44
	mov r0, r8
	mov r1, r5
	bl NNS_FndRemoveListObject
	mov r0, r5
	bl FreeCommandBuffer
_0232DC44:
	mov r5, r6
	cmp r6, #0
	bne _0232DC14
_0232DC50:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end RemoveCommandByPlayer

	arm_func_start FreeCommandBuffer
FreeCommandBuffer: ; 0x0232DC5C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	mov r4, r0
	ldr r0, _0232DC84 ; =ov02_023578DC
	mov r1, r5
	bl NNS_FndAppendListObject
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0232DC84: .word ov02_023578DC
	arm_func_end FreeCommandBuffer
