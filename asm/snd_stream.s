	.include "asm/macros.inc"
	.include "snd_stream.inc"

	.text

	arm_func_start Nns_SndStrmFreeChannel
Nns_SndStrmFreeChannel: ; 0x0232C6A4
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x44]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	bl NNS_SndUnlockChannel
	mov r0, #0
	str r0, [r4, #0x44]
	str r0, [r4, #0x48]
	ldmia sp!, {r4, pc}
	arm_func_end Nns_SndStrmFreeChannel

	arm_func_start NNS_SndStrmStart
NNS_SndStrmStart: ; 0x0232C6CC
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x40]
	mov r2, #1
	mov r1, #0
	mov r2, r2, lsl r0
	ldr r0, [r4, #0x44]
	mov r3, r1
	bl SND_StartTimer
	ldr r0, [r4, #0x24]
	mov r0, r0, lsl #0x1e
	movs r0, r0, asr #0x1f
	ldmneia sp!, {r4, pc}
	add r0, r4, #8
	bl PM_PrependPreSleepCallback
	add r0, r4, #0x14
	bl PM_AppendPostSleepCallback
	ldr r0, [r4, #0x24]
	orr r0, r0, #2
	str r0, [r4, #0x24]
	ldmia sp!, {r4, pc}
	arm_func_end NNS_SndStrmStart

	arm_func_start NNS_SndStrmStop
NNS_SndStrmStop: ; 0x0232C720
	stmdb sp!, {r3, lr}
	ldr r1, [r0, #0x24]
	mov r1, r1, lsl #0x1f
	movs r1, r1, asr #0x1f
	ldmeqia sp!, {r3, pc}
	bl ForceStopStrm
	ldmia sp!, {r3, pc}
	arm_func_end NNS_SndStrmStop

	arm_func_start NNS_SndStrmSetVolume
NNS_SndStrmSetVolume: ; 0x0232C73C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r0
	str r1, [r7, #0x3c]
	ldr r0, [r7, #0x48]
	mov r6, #0
	cmp r0, #0
	ldmleia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r4, _0232C7A4 ; =ov02_02357214
	mov r8, #1
_0232C760:
	add r0, r7, r6
	ldrb r5, [r0, #0x4c]
	ldr r1, [r7, #0x3c]
	add r0, r4, r5, lsl #3
	ldr r0, [r0, #4]
	add r0, r1, r0
	bl SND_CalcChannelVolume
	mov r2, r0
	mov r0, r8, lsl r5
	and r1, r2, #0xff
	mov r2, r2, asr #8
	bl SND_SetChannelVolume
	ldr r0, [r7, #0x48]
	add r6, r6, #1
	cmp r6, r0
	blt _0232C760
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0232C7A4: .word ov02_02357214
	arm_func_end NNS_SndStrmSetVolume

	arm_func_start ForceStopStrm
ForceStopStrm: ; 0x0232C7A8
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	ldr r0, [r4, #0x24]
	mov r0, r0, lsl #0x1e
	movs r0, r0, asr #0x1f
	beq _0232C810
	ldr r0, [r4, #0x40]
	mov r2, #1
	mov r1, #0
	mov r2, r2, lsl r0
	ldr r0, [r4, #0x44]
	mov r3, r1
	bl SND_StopTimer
	add r0, r4, #8
	bl PM_DeletePreSleepCallback
	add r0, r4, #0x14
	bl PM_DeletePostSleepCallback
	ldr r0, [r4, #0x24]
	bic r0, r0, #2
	str r0, [r4, #0x24]
	bl SND_GetCurrentCommandTag
	mov r5, r0
	mov r0, #1
	bl SND_FlushCommand
	mov r0, r5
	bl SND_WaitForCommandProc
_0232C810:
	mov r0, r4
	bl ShutdownStrm
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end ForceStopStrm

	arm_func_start ShutdownStrm
ShutdownStrm: ; 0x0232C81C
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x40]
	bl Nns_SndFreeAlarm
	ldr r0, _0232C848 ; =ov02_023571C8
	mov r1, r4
	bl NNS_FndRemoveListObject
	ldr r0, [r4, #0x24]
	bic r0, r0, #1
	str r0, [r4, #0x24]
	ldmia sp!, {r4, pc}
	.align 2, 0
_0232C848: .word ov02_023571C8
	arm_func_end ShutdownStrm
