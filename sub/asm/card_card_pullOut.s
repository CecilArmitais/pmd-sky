	.include "asm/macros.inc"
	.include "asm/include/card_card_pullOut.inc"

	.text

	arm_func_start CARD_InitPulledOutCallback
CARD_InitPulledOutCallback: ; 0x038034EC
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _0380353C ; =_038098C0
	ldr r1, [r0, #8]
	cmp r1, #0
	bne _03803534
	mov r1, #1
	str r1, [r0, #8]
	bl PXI_Init
	mov r5, #0xe
	mov r4, #0
_03803514:
	mov r0, r5
	mov r1, r4
	bl PXI_IsCallbackReady
	cmp r0, #0
	beq _03803514
	ldr r1, _03803540 ; =CARDi_CallbackForPulledOut
	mov r0, #0xe
	bl PXI_SetFifoRecvCallback
_03803534:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_0380353C: .word _038098C0
_03803540: .word CARDi_CallbackForPulledOut
	arm_func_end CARD_InitPulledOutCallback

	arm_func_start CARDi_CallbackForPulledOut
CARDi_CallbackForPulledOut: ; 0x03803544
	stmdb sp!, {r4, lr}
	and r0, r1, #0x3f
	cmp r0, #1
	bne _0380359C
	mov r0, #0
	bl MI_StopDma
	mov r0, #1
	bl MI_StopDma
	mov r0, #2
	bl MI_StopDma
	mov r0, #3
	bl MI_StopDma
	mov r0, #0
	bl CTRDG_VibPulseEdgeUpdate
	bl OS_DisableInterrupts
	mov r4, r0
	bl SND_BeginSleep
	bl WVR_Shutdown
	mov r0, r4
	bl OS_RestoreInterrupts
	bl OS_Terminate
	b _038035A0
_0380359C:
	bl OS_Terminate
_038035A0:
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end CARDi_CallbackForPulledOut

	arm_func_start CARD_IsPulledOut
CARD_IsPulledOut: ; 0x038035A8
	stmdb sp!, {r3, lr}
	ldr r0, _038035E8 ; =_038098C0
	ldr r0, [r0, #0xc]
	cmp r0, #0
	bne _038035D8
	ldr r0, _038035EC ; =0x027FFE1F
	ldrb r0, [r0]
	tst r0, #0x80
	beq _038035D4
	bl CARD_CompareCardID
	b _038035D8
_038035D4:
	bl CARD_IsCardIreqLo
_038035D8:
	ldr r0, _038035E8 ; =_038098C0
	ldr r0, [r0, #0xc]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_038035E8: .word _038098C0
_038035EC: .word 0x027FFE1F
	arm_func_end CARD_IsPulledOut

	arm_func_start CARD_CompareCardID
CARD_CompareCardID: ; 0x038035F0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, #1
	bl OS_GetLockID
	mov r4, r0
	mvn r0, #2
	cmp r4, r0
	beq _03803668
	mov r0, r4, lsl #0x10
	mov r0, r0, lsr #0x10
	bl OS_TryLockCard
	cmp r0, #0
	bne _0380365C
	ldr r1, _03803688 ; =0x027FFC10
	ldrh r0, [r1]
	cmp r0, #0
	subeq r0, r1, #0x410
	subne r0, r1, #0x10
	ldr r0, [r0]
	str r0, [sp]
	bl CARDi_ReadRomID
	ldr r1, [sp]
	cmp r0, r1
	mov r0, r4, lsl #0x10
	moveq r5, #1
	mov r0, r0, lsr #0x10
	movne r5, #0
	bl OS_UnlockCard
_0380365C:
	mov r0, r4, lsl #0x10
	mov r0, r0, lsr #0x10
	bl OS_ReleaseLockID
_03803668:
	ldr r1, _0380368C ; =_038098C0
	cmp r5, #0
	moveq r2, #1
	movne r2, #0
	str r2, [r1, #0xc]
	mov r0, r5
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_03803688: .word 0x027FFC10
_0380368C: .word _038098C0
	arm_func_end CARD_CompareCardID

	arm_func_start CARD_IsCardIreqLo
CARD_IsCardIreqLo: ; 0x03803690
	ldr r0, _038036B4 ; =0x04000214
	mov r2, #1
	ldr r1, [r0]
	mov r0, r2
	tst r1, #0x100000
	ldrne r1, _038036B8 ; =_038098C0
	movne r0, #0
	strne r2, [r1, #0xc]
	bx lr
	.align 2, 0
_038036B4: .word 0x04000214
_038036B8: .word _038098C0
	arm_func_end CARD_IsCardIreqLo

	arm_func_start CARD_CheckPullOut_Polling
CARD_CheckPullOut_Polling: ; 0x038036BC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r0, _038037A8 ; =_038098C0
	ldr r0, [r0, #4]
	cmp r0, #0
	bne _038037A0
	ldr r2, _038037AC ; =0x027FFC40
	ldrh r0, [r2]
	cmp r0, #2
	beq _038037A0
	ldr r1, _038037B0 ; =_03807564
	mvn r0, #0
	ldr r3, [r1]
	cmp r3, r0
	ldreq r0, [r2, #-4]
	addeq r0, r0, #0xa
	streq r0, [r1]
	beq _038037A0
	ldr r0, [r2, #-4]!
	cmp r0, r3
	blo _038037A0
	ldr r0, [r2]
	add r0, r0, #0xa
	str r0, [r1]
	bl CARD_IsPulledOut
	cmp r0, #0
	beq _03803750
	ldr r0, _038037A8 ; =_038098C0
	mov r1, #1
	str r1, [r0, #4]
	bl CARD_GetRomHeader
	ldr r0, [r0, #0xc]
	cmp r0, #0
	bne _03803750
	ldr r0, _038037B0 ; =_03807564
	ldr r0, [r0, #4]
	cmp r0, #0
	bne _038037A0
_03803750:
	ldr r0, _038037A8 ; =_038098C0
	ldr r1, _038037B0 ; =_03807564
	ldr r0, [r0, #4]
	mov r2, #0
	str r2, [r1, #4]
	cmp r0, #0
	beq _038037A0
	mov r7, #0x64
	mov r6, #0xe
	mov r5, #0x11
	mov r4, r2
	b _03803788
_03803780:
	mov r0, r7
	bl SVC_WaitByLoop
_03803788:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl PXI_SendWordByFifo
	cmp r0, #0
	bne _03803780
_038037A0:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_038037A8: .word _038098C0
_038037AC: .word 0x027FFC40
_038037B0: .word _03807564
	arm_func_end CARD_CheckPullOut_Polling
