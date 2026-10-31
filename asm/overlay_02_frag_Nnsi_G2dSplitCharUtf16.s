	.include "asm/macros.inc"
	.include "overlay_02_frag_Nnsi_G2dSplitCharUtf16.inc"

	.text

	arm_func_start Nnsi_G2dSplitCharUtf16
Nnsi_G2dSplitCharUtf16: ; 0x0232BD04
	ldr r1, [r0]
	ldrh r2, [r1], #2
	str r1, [r0]
	mov r0, r2
	bx lr
	arm_func_end Nnsi_G2dSplitCharUtf16

	arm_func_start NNS_SndInit
NNS_SndInit: ; 0x0232BD18
	stmdb sp!, {r3, lr}
	ldr r0, _0232BD8C ; =ov02_023544E0
	ldr r1, [r0, #0xc]
	cmp r1, #0
	ldmneia sp!, {r3, pc}
	mov r1, #1
	str r1, [r0, #0xc]
	bl SND_Init
	ldr r0, _0232BD90 ; =BeginSleep
	ldr r1, _0232BD8C ; =ov02_023544E0
	mov r2, #0
	str r0, [r1, #0x10]
	ldr r0, _0232BD94 ; =EndSleep
	str r2, [r1, #0x14]
	str r0, [r1, #0x1c]
	ldr r0, _0232BD98 ; =ov02_023544F0
	str r2, [r1, #0x20]
	bl PM_PrependPreSleepCallback
	ldr r0, _0232BD9C ; =ov02_023544FC
	bl PM_AppendPostSleepCallback
	bl Nnsi_SndInitResourceMgr
	bl Nnsi_SndCaptureInit
	bl NNSi_SndPlayerInit
	ldr r0, _0232BD8C ; =ov02_023544E0
	mvn r1, #0
	strb r1, [r0]
	mov r1, #1
	str r1, [r0, #4]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0232BD8C: .word ov02_023544E0
_0232BD90: .word BeginSleep
_0232BD94: .word EndSleep
_0232BD98: .word ov02_023544F0
_0232BD9C: .word ov02_023544FC
	arm_func_end NNS_SndInit

	arm_func_start NNS_SndMain
NNS_SndMain: ; 0x0232BDA0
	stmdb sp!, {r4, lr}
	mov r4, #0
_0232BDA8:
	mov r0, r4
	bl SND_RecvCommandReply
	cmp r0, #0
	bne _0232BDA8
	bl NNSi_SndPlayerMain
	bl NNSi_SndCaptureMain
	bl NNSi_SndArcStrmMain
	mov r0, #0
	bl SND_FlushCommand
	ldmia sp!, {r4, pc}
	arm_func_end NNS_SndMain

	arm_func_start BeginSleep
BeginSleep: ; 0x0232BDD0
	stmdb sp!, {r4, lr}
	bl NNSi_SndCaptureBeginSleep
	mov r0, #0
	mov r1, r0
	mov r2, r0
	mov r3, r0
	bl SND_StopTimer
	bl SND_GetCurrentCommandTag
	mov r4, r0
	mov r0, #1
	bl SND_FlushCommand
	mov r0, r4
	bl SND_WaitForCommandProc
	ldmia sp!, {r4, pc}
	arm_func_end BeginSleep

	arm_func_start EndSleep
EndSleep: ; 0x0232BE08
	ldr ip, _0232BE10 ; =NNSi_SndCaptureEndSleep
	bx ip
	.align 2, 0
_0232BE10: .word NNSi_SndCaptureEndSleep
	arm_func_end EndSleep
