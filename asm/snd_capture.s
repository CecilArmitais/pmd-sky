	.include "asm/macros.inc"
	.include "snd_capture.inc"

	.text

	arm_func_start NNSi_SndCaptureInit
NNSi_SndCaptureInit: ; 0x0232C84C
	ldr r0, _0232C860 ; =ov02_02357294
	mov r1, #0
	str r1, [r0]
	str r1, [r0, #0x48]
	bx lr
	.align 2, 0
_0232C860: .word ov02_02357294
	arm_func_end NNSi_SndCaptureInit

	arm_func_start NNSi_SndCaptureMain
NNSi_SndCaptureMain: ; 0x0232C864
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _0232C8E4 ; =ov02_02357294
	ldr r4, _0232C8E8 ; =ov02_023572DC
	ldr r0, [r0, #0x48]
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r4, #4]
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	add r0, r4, #0x3c
	bl NNSi_SndFaderUpdate
	ldr r0, [r4, #0x4c]
	cmp r0, #0
	beq _0232C8B4
	add r0, r4, #0x3c
	bl NNSi_SndFaderIsFinished
	cmp r0, #0
	beq _0232C8B4
	bl NNSi_SndCaptureStop
	ldmia sp!, {r3, r4, r5, pc}
_0232C8B4:
	add r0, r4, #0x3c
	bl NNSi_SndFaderGet
	ldr r1, [r4, #0x50]
	mov r5, r0, asr #8
	cmp r5, r1
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r4, #0x24]
	mov r1, r5
	mov r2, #0
	bl SND_SetChannelVolume
	str r5, [r4, #0x50]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0232C8E4: .word ov02_02357294
_0232C8E8: .word ov02_023572DC
	arm_func_end NNSi_SndCaptureMain

	arm_func_start NNSi_SndCaptureStop
NNSi_SndCaptureStop: ; 0x0232C8EC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r0, _0232C9D0 ; =ov02_02357294
	ldr r4, _0232C9D4 ; =ov02_023572DC
	ldr r0, [r0, #0x48]
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r4, #0x2c]
	mov r3, #0
	cmp r1, #0
	movge r7, #1
	movlt r7, #0
	cmp r7, #0
	movne r0, #1
	movne r2, r0, lsl r1
	ldr r0, [r4, #0x24]
	ldr r1, [r4, #0x28]
	moveq r2, #0
	bl SND_StopTimer
	cmp r7, #0
	beq _0232C974
	bl SND_GetCurrentCommandTag
	mov r5, r0
	mov r0, #1
	bl SND_FlushCommand
	mov r0, r5
	bl SND_WaitForCommandProc
	ldr r6, _0232C9D8 ; =ov02_0235729C
	mov r5, #0
_0232C95C:
	mov r0, r6
	mov r1, r5
	mov r2, r5
	bl OS_ReceiveMessage
	cmp r0, #0
	bne _0232C95C
_0232C974:
	ldr r0, [r4, #0x28]
	cmp r0, #0
	beq _0232C984
	bl NNS_SndUnlockCapture
_0232C984:
	ldr r0, [r4, #0x20]
	cmp r0, #0
	beq _0232C994
	bl NNS_SndUnlockChannel
_0232C994:
	cmp r7, #0
	beq _0232C9A4
	ldr r0, [r4, #0x2c]
	bl NNS_SndFreeAlarm
_0232C9A4:
	ldr r0, [r4, #4]
	cmp r0, #1
	bne _0232C9C4
	mov r0, #0
	mov r1, r0
	mov r2, r0
	mov r3, r0
	bl SND_SetOutputSelector
_0232C9C4:
	mov r0, #0
	str r0, [r4]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0232C9D0: .word ov02_02357294
_0232C9D4: .word ov02_023572DC
_0232C9D8: .word ov02_0235729C
	arm_func_end NNSi_SndCaptureStop

	arm_func_start NNSi_SndCaptureBeginSleep
NNSi_SndCaptureBeginSleep: ; 0x0232C9DC
	stmdb sp!, {r4, lr}
	ldr r0, _0232CA34 ; =ov02_02357294
	ldr r3, _0232CA38 ; =ov02_023572DC
	ldr r0, [r0, #0x48]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r3, #0x2c]
	cmp r1, #0
	movge r0, #1
	movge r2, r0, lsl r1
	ldr r0, [r3, #0x24]
	ldr r1, [r3, #0x28]
	movlt r2, #0
	mov r3, #0
	bl SND_StopTimer
	bl SND_GetCurrentCommandTag
	mov r4, r0
	mov r0, #1
	bl SND_FlushCommand
	mov r0, r4
	bl SND_WaitForCommandProc
	ldmia sp!, {r4, pc}
	.align 2, 0
_0232CA34: .word ov02_02357294
_0232CA38: .word ov02_023572DC
	arm_func_end NNSi_SndCaptureBeginSleep

	arm_func_start NNSi_SndCaptureEndSleep
NNSi_SndCaptureEndSleep: ; 0x0232CA3C
	stmdb sp!, {r4, lr}
	ldr r0, _0232CAB8 ; =ov02_02357294
	ldr r4, _0232CABC ; =ov02_023572DC
	ldr r0, [r0, #0x48]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r4, #0xc]
	mov r0, #0
	ldr r2, [r4, #0x14]
	str r0, [r4, #0x1c]
	bl MIi_CpuClear32
	ldr r1, [r4, #0x10]
	ldr r2, [r4, #0x14]
	mov r0, #0
	bl MIi_CpuClear32
	ldr r0, [r4, #0xc]
	ldr r1, [r4, #0x14]
	bl DC_FlushRange
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x14]
	bl DC_FlushRange
	ldr r1, [r4, #0x2c]
	mov r3, #0
	cmp r1, #0
	movge r0, #1
	movge r2, r0, lsl r1
	ldr r0, [r4, #0x24]
	ldr r1, [r4, #0x28]
	movlt r2, #0
	bl SND_StartTimer
	ldmia sp!, {r4, pc}
	.align 2, 0
_0232CAB8: .word ov02_02357294
_0232CABC: .word ov02_023572DC
	arm_func_end NNSi_SndCaptureEndSleep
