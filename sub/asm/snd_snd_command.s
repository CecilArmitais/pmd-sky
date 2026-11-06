	.include "asm/macros.inc"
	.include "asm/include/snd_snd_command.inc"

	.text

	arm_func_start SND_CommandInit
SND_CommandInit: ; 0x03801ED8
	stmdb sp!, {r3, lr}
	ldr r0, _03801F0C ; =_03808FF0
	ldr r1, _03801F10 ; =_03809010
	mov r2, #8
	bl OS_InitMessageQueue
	ldr r1, _03801F14 ; =PxiFifoCallback
	mov r0, #7
	bl PXI_SetFifoRecvCallback
	ldr r0, _03801F18 ; =SNDi_SharedWork
	mov r1, #0
	str r1, [r0]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03801F0C: .word _03808FF0
_03801F10: .word _03809010
_03801F14: .word PxiFifoCallback
_03801F18: .word SNDi_SharedWork
	arm_func_end SND_CommandInit

	arm_func_start SND_CommandProc
SND_CommandProc: ; 0x03801F1C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x34
	b _03802594
_03801F28:
	ldr sl, _038025B8 ; =0x04000509
	ldr r6, [sp, #0x18]
	sub r4, sl, #1
	b _03802578
_03801F38:
	add r5, sp, #0x1c
	ldmia r6!, {r0, r1, r2, r3}
	stmia r5!, {r0, r1, r2, r3}
	ldmia r6, {r0, r1}
	stmia r5, {r0, r1}
	ldr r0, [sp, #0x20]
	cmp r0, #0x21
	addls pc, pc, r0, lsl #2
	b _03802574
_03801F5C: ; jump table
	b _03801FE4 ; case 0
	b _03801FFC ; case 1
	b _03802008 ; case 2
	b _03802020 ; case 3
	b _0380202C ; case 4
	b _0380203C ; case 5
	b _0380204C ; case 6
	b _03802064 ; case 7
	b _0380208C ; case 8
	b _038020A0 ; case 9
	b _038020B4 ; case 10
	b _038020D0 ; case 11
	b _038020E8 ; case 12
	b _038021B0 ; case 13
	b _0380238C ; case 14
	b _0380240C ; case 15
	b _03802444 ; case 16
	b _03802254 ; case 17
	b _0380229C ; case 18
	b _038022C4 ; case 19
	b _03802304 ; case 20
	b _0380234C ; case 21
	b _03802474 ; case 22
	b _03802480 ; case 23
	b _0380248C ; case 24
	b _03802498 ; case 25
	b _038024B0 ; case 26
	b _038024C0 ; case 27
	b _038024D0 ; case 28
	b _03802510 ; case 29
	b _038024E0 ; case 30
	b _038024F0 ; case 31
	b _03802500 ; case 32
	b _03802520 ; case 33
_03801FE4:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	ldr r2, [sp, #0x2c]
	ldr r3, [sp, #0x30]
	bl SND_StartSeq
	b _03802574
_03801FFC:
	ldr r0, [sp, #0x24]
	bl SND_StopSeq
	b _03802574
_03802008:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	ldr r2, [sp, #0x2c]
	ldr r3, [sp, #0x30]
	bl SND_PrepareSeq
	b _03802574
_03802020:
	ldr r0, [sp, #0x24]
	bl SND_StartPreparedSeq
	b _03802574
_0380202C:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	bl SND_PauseSeq
	b _03802574
_0380203C:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	bl SND_SkipSeq
	b _03802574
_0380204C:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	ldr r2, [sp, #0x2c]
	ldr r3, [sp, #0x30]
	bl SNDi_SetPlayerParam
	b _03802574
_03802064:
	ldr r1, [sp, #0x24]
	mov r0, r1, lsr #0x18
	and r0, r0, #0xff
	str r0, [sp]
	bic r0, r1, #0xff000000
	ldr r1, [sp, #0x28]
	ldr r2, [sp, #0x2c]
	ldr r3, [sp, #0x30]
	bl SNDi_SetTrackParam
	b _03802574
_0380208C:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	ldr r2, [sp, #0x2c]
	bl SND_SetTrackMute
	b _03802574
_038020A0:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	ldr r2, [sp, #0x2c]
	bl SND_SetTrackAllocatableChannel
	b _03802574
_038020B4:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	ldr r2, [sp, #0x2c]
	mov r2, r2, lsl #0x10
	mov r2, r2, asr #0x10
	bl SND_SetPlayerLocalVariable
	b _03802574
_038020D0:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	mov r1, r1, lsl #0x10
	mov r1, r1, asr #0x10
	bl SND_SetPlayerGlobalVariable
	b _03802574
_038020E8:
	ldr r7, [sp, #0x2c]
	ldr r6, [sp, #0x28]
	ldr r5, [sp, #0x24]
	bl OS_DisableInterrupts
	mov r8, r0
	mov r2, #0
	b _03802124
_03802104:
	tst r5, #1
	movne r0, r2, lsl #4
	addne r0, r0, #0x4000000
	ldrneb r1, [r0, #0x403]
	add r2, r2, #1
	orrne r1, r1, #0x80
	strneb r1, [r0, #0x403]
	mov r5, r5, lsr #1
_03802124:
	cmp r2, #0x10
	bge _03802134
	cmp r5, #0
	bne _03802104
_03802134:
	tst r6, #1
	beq _03802160
	tst r6, #2
	ldrneh r1, [r4]
	orrne r0, r1, #0x80
	orrne r0, r0, #0x8000
	strneh r0, [r4]
	ldreqb r0, [r4]
	orreq r0, r0, #0x80
	streqb r0, [r4]
	b _03802170
_03802160:
	tst r6, #2
	ldrneb r0, [sl]
	orrne r0, r0, #0x80
	strneb r0, [sl]
_03802170:
	mov r5, #0
	b _03802190
_03802178:
	tst r7, #1
	beq _03802188
	mov r0, r5
	bl SND_StartAlarm
_03802188:
	add r5, r5, #1
	mov r7, r7, lsr #1
_03802190:
	cmp r5, #8
	bge _038021A0
	cmp r7, #0
	bne _03802178
_038021A0:
	mov r0, r8
	bl OS_RestoreInterrupts
	bl SND_UpdateSharedWork
	b _03802574
_038021B0:
	ldr sb, [sp, #0x30]
	ldr r7, [sp, #0x2c]
	ldr r6, [sp, #0x28]
	ldr r5, [sp, #0x24]
	bl OS_DisableInterrupts
	mov fp, r0
	mov r8, #0
	b _038021E8
_038021D0:
	tst r7, #1
	beq _038021E0
	mov r0, r8
	bl SND_StopAlarm
_038021E0:
	add r8, r8, #1
	mov r7, r7, lsr #1
_038021E8:
	cmp r8, #8
	bge _038021F8
	cmp r7, #0
	bne _038021D0
_038021F8:
	mov r7, #0
	b _0380221C
_03802200:
	tst r5, #1
	beq _03802214
	mov r0, r7
	mov r1, sb
	bl SND_StopChannel
_03802214:
	add r7, r7, #1
	mov r5, r5, lsr #1
_0380221C:
	cmp r7, #0x10
	bge _0380222C
	cmp r5, #0
	bne _03802200
_0380222C:
	tst r6, #1
	movne r0, #0
	strneb r0, [r4]
	tst r6, #2
	movne r0, #0
	strneb r0, [sl]
	mov r0, fp
	bl OS_RestoreInterrupts
	bl SND_UpdateSharedWork
	b _03802574
_03802254:
	ldr r1, [sp, #0x2c]
	mov r0, r1, lsr #0x1d
	and r0, r0, #1
	str r0, [sp]
	mov r0, r1, lsr #0x1c
	and r0, r0, #1
	str r0, [sp, #4]
	mov r0, r1, lsr #0x1b
	and r0, r0, #1
	str r0, [sp, #8]
	mov r0, r1, lsr #0x1f
	and r0, r0, #1
	mov r1, r1, lsr #0x1e
	and r1, r1, #1
	ldr r2, [sp, #0x24]
	ldr r3, [sp, #0x28]
	bl SND_SetupCapture
	b _03802574
_0380229C:
	ldr r0, [sp, #0x30]
	mov r2, #0
	str r0, [sp, #4]
	ldr r3, [sp, #0x2c]
	mov r0, #0
	str r0, [sp]
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	bl SND_SetupAlarm
	b _03802574
_038022C4:
	ldr r6, [sp, #0x28]
	ldr r5, [sp, #0x24]
	mov r7, #0
	b _038022F0
_038022D4:
	tst r5, #1
	beq _038022E8
	mov r0, r7
	mov r1, r6
	bl SND_SetChannelTimer
_038022E8:
	add r7, r7, #1
	mov r5, r5, lsr #1
_038022F0:
	cmp r7, #0x10
	bge _03802574
	cmp r5, #0
	bne _038022D4
	b _03802574
_03802304:
	ldr r7, [sp, #0x2c]
	ldr r6, [sp, #0x28]
	ldr r5, [sp, #0x24]
	mov r8, #0
	b _03802338
_03802318:
	tst r5, #1
	beq _03802330
	mov r0, r8
	mov r1, r6
	mov r2, r7
	bl SND_SetChannelVolume
_03802330:
	add r8, r8, #1
	mov r5, r5, lsr #1
_03802338:
	cmp r8, #0x10
	bge _03802574
	cmp r5, #0
	bne _03802318
	b _03802574
_0380234C:
	ldr r6, [sp, #0x28]
	ldr r5, [sp, #0x24]
	mov r7, #0
	b _03802378
_0380235C:
	tst r5, #1
	beq _03802370
	mov r0, r7
	mov r1, r6
	bl SND_SetChannelPan
_03802370:
	add r7, r7, #1
	mov r5, r5, lsr #1
_03802378:
	cmp r7, #0x10
	bge _03802574
	cmp r5, #0
	bne _0380235C
	b _03802574
_0380238C:
	ldr r3, [sp, #0x30]
	ldr r0, [sp, #0x24]
	mov r1, r3, lsl #0x10
	ldr r2, [sp, #0x2c]
	mov r1, r1, lsr #0x10
	str r1, [sp]
	ldr r1, _038025BC ; =0x003FFFFF
	and r1, r2, r1
	str r1, [sp, #4]
	mov r1, r2, lsr #0x18
	and r1, r1, #0x7f
	str r1, [sp, #8]
	mov r1, r2, lsr #0x16
	and r1, r1, #3
	str r1, [sp, #0xc]
	mov r1, r0, lsr #0x10
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	str r1, [sp, #0x10]
	mov r1, r3, lsr #0x10
	mov r2, r3, lsr #0x18
	and r1, r1, #0x7f
	str r1, [sp, #0x14]
	ldr r1, [sp, #0x28]
	mov r0, r0, lsl #0x10
	mov r3, r3, lsr #0x1a
	mov r0, r0, lsr #0x10
	bic r1, r1, #0xf8000000
	and r2, r2, #3
	and r3, r3, #3
	bl SND_SetupChannelPcm
	b _03802574
_0380240C:
	ldr r1, [sp, #0x2c]
	ldr r3, [sp, #0x28]
	mov r0, r1, lsl #8
	mov r0, r0, lsr #0x10
	str r0, [sp]
	and r0, r1, #0x7f
	str r0, [sp, #4]
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x30]
	and r2, r3, #0x7f
	mov r3, r3, lsr #8
	and r3, r3, #3
	bl SND_SetupChannelPsg
	b _03802574
_03802444:
	ldr r1, [sp, #0x2c]
	ldr r2, [sp, #0x28]
	and r0, r1, #0x7f
	str r0, [sp]
	mov r0, r1, lsl #8
	mov r3, r0, lsr #0x10
	ldr r0, [sp, #0x24]
	and r1, r2, #0x7f
	mov r2, r2, lsr #8
	and r2, r2, #3
	bl SND_SetupChannelNoise
	b _03802574
_03802474:
	ldr r0, [sp, #0x24]
	bl SNDi_SetSurroundDecay
	b _03802574
_03802480:
	ldr r0, [sp, #0x24]
	bl sub_037FE7BC
	b _03802574
_0380248C:
	ldr r0, [sp, #0x24]
	bl SND_SetMasterPan
	b _03802574
_03802498:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	ldr r2, [sp, #0x2c]
	ldr r3, [sp, #0x30]
	bl SND_SetOutputSelector
	b _03802574
_038024B0:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	bl SND_LockChannel
	b _03802574
_038024C0:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	bl SND_UnlockChannel
	b _03802574
_038024D0:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	bl SND_StopUnlockedChannel
	b _03802574
_038024E0:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	bl SND_InvalidateSeq
	b _03802574
_038024F0:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	bl SND_InvalidateBank
	b _03802574
_03802500:
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	bl SND_InvalidateWave
	b _03802574
_03802510:
	ldr r1, [sp, #0x24]
	ldr r0, _038025C0 ; =SNDi_SharedWork
	str r1, [r0]
	b _03802574
_03802520:
	ldr r5, [sp, #0x24]
	ldr r0, _038025C4 ; =SNDi_Work
	mov r1, r5
	mov r2, #0x1180
	bl MIi_CpuCopy32
	ldr r0, _038025C4 ; =SNDi_Work
	add r1, r5, #0x1000
	str r0, [r1, #0x1c0]
	mov r6, #0
_03802544:
	mov r0, r6
	bl SND_GetChannelControl
	add r1, r5, r6, lsl #2
	add r1, r1, #0x1000
	str r0, [r1, #0x180]
	add r6, r6, #1
	cmp r6, #0x10
	blt _03802544
	mov r0, #0
	bl SND_GetLockedChannel
	add r1, r5, #0x1000
	str r0, [r1, #0x1c4]
_03802574:
	ldr r6, [sp, #0x1c]
_03802578:
	cmp r6, #0
	bne _03801F38
	ldr r0, _038025C0 ; =SNDi_SharedWork
	ldr r1, [r0]
	ldr r0, [r1]
	add r0, r0, #1
	str r0, [r1]
_03802594:
	ldr r0, _038025C8 ; =_03808FF0
	add r1, sp, #0x18
	mov r2, #0
	bl OS_ReceiveMessage
	cmp r0, #0
	bne _03801F28
	add sp, sp, #0x34
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_038025B8: .word 0x04000509
_038025BC: .word 0x003FFFFF
_038025C0: .word SNDi_SharedWork
_038025C4: .word SNDi_Work
_038025C8: .word _03808FF0
	arm_func_end SND_CommandProc

	arm_func_start PxiFifoCallback
PxiFifoCallback: ; 0x038025CC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r1
	bl OS_DisableInterrupts
	mov r4, r0
	cmp r5, #0x2000000
	blo _038025F8
	ldr r0, _03802614 ; =_03808FF0
	mov r1, r5
	mov r2, #0
	bl OS_SendMessage
	b _03802604
_038025F8:
	cmp r5, #0
	bne _03802604
	bl sub_037FEFC8
_03802604:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_03802614: .word _03808FF0
	arm_func_end PxiFifoCallback
