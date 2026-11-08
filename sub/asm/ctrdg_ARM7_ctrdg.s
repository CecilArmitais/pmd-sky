	.include "asm/macros.inc"
	.include "asm/include/ctrdg_ARM7_ctrdg.inc"

	.text

	arm_func_start CTRDG_Init
CTRDG_Init: ; 0x03806388
	stmdb sp!, {r3, lr}
	bl OS_InitTick
	bl OS_InitAlarm
	ldr r0, _03806410 ; =_0380B294
	bl OS_CreateAlarm
	ldr r0, _03806414 ; =_0380B264
	ldr r1, [r0, #0x14]
	cmp r1, #0
	bne _03806408
	mov r1, #1
	str r1, [r0, #0x14]
	bl CTRDGi_InitCommon
	bl OS_GetLockID
	mvn r1, #2
	cmp r0, r1
	beq _03806408
	ldr r1, _03806414 ; =_0380B264
	strh r0, [r1]
	bl PXI_Init
	ldr r1, _03806418 ; =CTRDGi_CallbackForInitModuleInfo
	mov r0, #0xd
	bl PXI_SetFifoRecvCallback
	bl CTRDGi_InitModuleInfo
	ldr r1, _0380641C ; =CTRDGi_CallbackForPulledOut
	mov r0, #0xd
	bl PXI_SetFifoRecvCallback
	ldr r1, _03806420 ; =CTRDGi_CallbackForCTREx
	mov r0, #0x10
	bl PXI_SetFifoRecvCallback
	ldr r1, _03806424 ; =CTRDGi_CallbackForSetPhi
	mov r0, #0x11
	bl PXI_SetFifoRecvCallback
_03806408:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03806410: .word _0380B294
_03806414: .word _0380B264
_03806418: .word CTRDGi_CallbackForInitModuleInfo
_0380641C: .word CTRDGi_CallbackForPulledOut
_03806420: .word CTRDGi_CallbackForCTREx
_03806424: .word CTRDGi_CallbackForSetPhi
	arm_func_end CTRDG_Init

	arm_func_start CTRDGi_InitModuleInfo
CTRDGi_InitModuleInfo: ; 0x03806428
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r0, _03806584 ; =_0380B264
	ldr r1, [r0, #8]
	cmp r1, #0
	bne _0380657C
	ldr r1, _03806588 ; =0x04000300
	mov r2, #1
	ldrh r1, [r1]
	str r2, [r0, #8]
	tst r1, #1
	beq _0380657C
	mov r0, #0x40000
	bl OS_SetIrqMask
	ldr r2, _0380658C ; =0x04000208
	mov r1, #1
	ldrh sb, [r2]
	ldr r5, _03806584 ; =_0380B264
	mov r4, r0
	strh r1, [r2]
	mov r6, #0x100
	b _03806484
_0380647C:
	mov r0, r6
	bl SVC_WaitByLoop
_03806484:
	ldr r0, [r5, #0x28]
	cmp r0, #1
	bne _0380647C
	ldr r0, _03806584 ; =_0380B264
	mov r1, #0x8000000
	ldr r2, [r0, #0x18]
	ldr r0, _03806590 ; =0x01FFFFC0
	add r8, r1, #4
	and r0, r2, r0
	mov r0, r0, lsr #6
	mov r0, r0, lsl #5
	add r5, r0, #0x2000000
	mov r6, #1
	bl OS_GetLockID
	mov r0, r0, lsl #0x10
	mov r7, r0, lsr #0x10
	mov r0, r7
	bl OS_LockCartridge
	ldr ip, _03806594 ; =0x0000FFFF
	mov sl, #0
	eor r0, ip, #3
	eor r1, ip, #0x84
	mov r0, r0, lsl #0x10
	mov r1, r1, lsl #0x10
	mov r2, r0, lsr #0x10
	mov r3, r1, lsr #0x10
	b _0380652C
_038064F0:
	mov lr, ip
	cmp sl, #0x4c
	moveq lr, r3
	beq _03806508
	cmp sl, #0x4d
	moveq lr, r2
_03806508:
	add r0, r5, sl, lsl #1
	mov r1, sl, lsl #1
	ldrh r0, [r0, #4]
	ldrh r1, [r8, r1]
	and r0, lr, r0
	cmp r0, r1
	movne r6, #0
	bne _03806534
	add sl, sl, #1
_0380652C:
	cmp sl, #0x4e
	blt _038064F0
_03806534:
	mov r0, r7
	bl OS_UnLockCartridge
	mov r0, r7
	bl OS_ReleaseLockID
	ldr r2, _03806598 ; =0x027FFC30
	and r0, r6, #0xff
	ldrb r1, [r2, #5]
	and r0, r0, #1
	bic r1, r1, #1
	orr r1, r1, r0
	mov r0, #1
	strb r1, [r2, #5]
	bl CTRDGi_SendtoPxi
	ldr r2, _0380658C ; =0x04000208
	mov r0, r4
	ldrh r1, [r2]
	strh sb, [r2]
	bl OS_SetIrqMask
_0380657C:
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	bx lr
	.align 2, 0
_03806584: .word _0380B264
_03806588: .word 0x04000300
_0380658C: .word 0x04000208
_03806590: .word 0x01FFFFC0
_03806594: .word 0x0000FFFF
_03806598: .word 0x027FFC30
	arm_func_end CTRDGi_InitModuleInfo

	arm_func_start CTRDGi_CallbackForInitModuleInfo
CTRDGi_CallbackForInitModuleInfo: ; 0x0380659C
	stmdb sp!, {r3, lr}
	and r0, r1, #0x3f
	cmp r0, #1
	ldreq r0, _038065C8 ; =_0380B264
	moveq r2, #1
	streq r1, [r0, #0x18]
	streq r2, [r0, #0x28]
	beq _038065C0
	bl OS_Terminate
_038065C0:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_038065C8: .word _0380B264
	arm_func_end CTRDGi_CallbackForInitModuleInfo

	arm_func_start CTRDGi_CallbackForPulledOut
CTRDGi_CallbackForPulledOut: ; 0x038065CC
	stmdb sp!, {r3, lr}
	and r0, r1, #0x3f
	cmp r0, #2
	bne _038065F4
	mov r0, #0
	bl CTRDG_VibPulseEdgeUpdate
	bl SND_BeginSleep
	bl WVR_Shutdown
	bl OS_Terminate
	b _038065F8
_038065F4:
	bl OS_Terminate
_038065F8:
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end CTRDGi_CallbackForPulledOut

	arm_func_start CTRDGi_CallbackForCTREx
CTRDGi_CallbackForCTREx: ; 0x03806600
	ldr ip, _0380660C ; =CTRDG_VibPulseEdgeUpdate
	mov r0, r1
	bx ip
	.align 2, 0
_0380660C: .word CTRDG_VibPulseEdgeUpdate
	arm_func_end CTRDGi_CallbackForCTREx

	arm_func_start CTRDG_VibPulseEdgeUpdate
CTRDG_VibPulseEdgeUpdate: ; 0x03806610
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	movs r5, r0
	beq _0380664C
	ldr r0, [r5]
	cmp r0, #0
	bne _0380664C
	ldr r0, [r5, #0x44]
	add r0, r0, #1
	str r0, [r5, #0x44]
	ldr r1, [r5, #0x40]
	cmp r1, #0
	beq _0380664C
	ldr r0, [r5, #0x44]
	cmp r0, r1
	movhi r5, #0
_0380664C:
	cmp r5, #0
	ldrne r0, [r5, #0x3c]
	cmpne r0, #0
	bne _038066F0
	bl OS_DisableInterrupts
	ldr r4, _0380682C ; =_0380B264
	mov sb, r0
	ldr r0, [r4, #4]
	cmp r0, #2
	bne _038066DC
	mov sl, #0
	ldr r7, _03806830 ; =0x027FFFE8
	ldr r5, _03806834 ; =0x08001000
	mov r6, sl
	mov fp, #1
	b _038066D4
_0380668C:
	mov r0, r7
	bl OS_ReadOwnerOfLockWord
	ands r8, r0, #0x80
	bne _038066AC
	ldrh r0, [r4]
	bl OS_TryLockCartridge
	cmp r0, #0
	bne _038066CC
_038066AC:
	str r6, [r4, #4]
	mov sl, fp
	strh r6, [r5]
	cmp r8, #0
	bne _038066D4
	ldrh r0, [r4]
	bl OS_UnlockCartridge
	b _038066D4
_038066CC:
	ldr r0, _03806838 ; =0x000080E8
	bl OS_SpinWait
_038066D4:
	cmp sl, #0
	beq _0380668C
_038066DC:
	ldr r0, _0380683C ; =_0380B294
	bl OS_CancelAlarm
	mov r0, sb
	bl OS_RestoreInterrupts
	b _03806824
_038066F0:
	cmp r5, #0
	beq _03806824
	ldr r0, _03806830 ; =0x027FFFE8
	bl OS_ReadOwnerOfLockWord
	ands r4, r0, #0x80
	bne _0380671C
	ldr r0, _0380682C ; =_0380B264
	ldrh r0, [r0]
	bl OS_TryLockCartridge
	cmp r0, #0
	bne _0380680C
_0380671C:
	ldr r1, [r5]
	ldr r0, [r5, #4]
	cmp r1, r0
	bne _03806764
	ldr r0, _0380682C ; =_0380B264
	mov r2, #0
	ldr r1, _03806834 ; =0x08001000
	str r2, [r0, #4]
	strh r2, [r1]
	str r5, [sp]
	ldr r1, [r5, #8]
	ldr r0, _0380683C ; =_0380B294
	ldr r3, _03806840 ; =CTRDG_VibPulseEdgeUpdate
	mov r2, #0
	bl OS_SetAlarm
	mov r0, #0
	str r0, [r5]
	b _038067F4
_03806764:
	tst r1, #1
	ldr r1, _03806834 ; =0x08001000
	beq _038067B4
	ldr r0, _0380682C ; =_0380B264
	mov r2, #0
	str r2, [r0, #4]
	strh r2, [r1]
	str r5, [sp]
	ldr r1, [r5]
	ldr r0, _0380683C ; =_0380B294
	mov r1, r1, lsr #1
	add r1, r5, r1, lsl #2
	ldr r1, [r1, #0x24]
	ldr r3, _03806840 ; =CTRDG_VibPulseEdgeUpdate
	mov r2, #0
	bl OS_SetAlarm
	ldr r0, [r5]
	add r0, r0, #1
	str r0, [r5]
	b _038067F4
_038067B4:
	ldr r0, _0380682C ; =_0380B264
	mov r2, #2
	str r2, [r0, #4]
	strh r2, [r1]
	str r5, [sp]
	ldr r1, [r5]
	ldr r0, _0380683C ; =_0380B294
	mov r1, r1, lsr #1
	add r1, r5, r1, lsl #2
	ldr r1, [r1, #0xc]
	ldr r3, _03806840 ; =CTRDG_VibPulseEdgeUpdate
	mov r2, #0
	bl OS_SetAlarm
	ldr r0, [r5]
	add r0, r0, #1
	str r0, [r5]
_038067F4:
	cmp r4, #0
	bne _03806824
	ldr r0, _0380682C ; =_0380B264
	ldrh r0, [r0]
	bl OS_UnlockCartridge
	b _03806824
_0380680C:
	ldr r0, _0380683C ; =_0380B294
	ldr r1, _03806844 ; =0x0000020B
	ldr r3, _03806840 ; =CTRDG_VibPulseEdgeUpdate
	mov r2, #0
	str r5, [sp]
	bl OS_SetAlarm
_03806824:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_0380682C: .word _0380B264
_03806830: .word 0x027FFFE8
_03806834: .word 0x08001000
_03806838: .word 0x000080E8
_0380683C: .word _0380B294
_03806840: .word CTRDG_VibPulseEdgeUpdate
_03806844: .word 0x0000020B
	arm_func_end CTRDG_VibPulseEdgeUpdate

	arm_func_start CTRDG_CheckPullOut_Polling
CTRDG_CheckPullOut_Polling: ; 0x03806848
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _03806938 ; =_03807600
	mvn r0, #0
	ldr r3, [r1, #4]
	cmp r3, r0
	ldreq r0, _0380693C ; =0x027FFC3C
	ldreq r0, [r0]
	addeq r0, r0, #0xa
	streq r0, [r1, #4]
	beq _03806930
	ldr r0, _03806940 ; =_0380B264
	ldr r2, [r0, #0x10]
	cmp r2, #0
	ldreq r0, [r0, #0xc]
	cmpeq r0, #0
	bne _03806930
	ldr r2, _0380693C ; =0x027FFC3C
	ldr r0, [r2]
	cmp r0, r3
	blo _03806930
	ldr r0, [r2]
	add r0, r0, #0xa
	str r0, [r1, #4]
	bl CTRDG_IsPulledOut
	ldr r1, _03806940 ; =_0380B264
	str r0, [r1, #0xc]
	bl CTRDG_IsExisting
	cmp r0, #0
	bne _038068E0
	ldr r0, _03806938 ; =_03807600
	mov r1, #1
	ldr r0, [r0]
	cmp r0, #0
	ldrne r0, _03806940 ; =_0380B264
	strne r1, [r0, #0x10]
	bne _03806930
	ldr r0, _03806940 ; =_0380B264
	str r1, [r0, #0xc]
_038068E0:
	ldr r0, _03806940 ; =_0380B264
	ldr r1, _03806938 ; =_03807600
	ldr r0, [r0, #0xc]
	mov r2, #0
	str r2, [r1]
	cmp r0, #0
	beq _03806930
	mov r7, #0x64
	mov r6, #0xd
	mov r5, #0x11
	mov r4, r2
	b _03806918
_03806910:
	mov r0, r7
	bl OS_Sleep
_03806918:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl PXI_SendWordByFifo
	cmp r0, #0
	bne _03806910
_03806930:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_03806938: .word _03807600
_0380693C: .word 0x027FFC3C
_03806940: .word _0380B264
	arm_func_end CTRDG_CheckPullOut_Polling
