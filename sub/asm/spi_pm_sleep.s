	.include "asm/macros.inc"
	.include "asm/include/spi_pm_sleep.inc"

	.text

	arm_func_start PMi_DoSleep
PMi_DoSleep: ; 0x03804F1C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r0, _038050D8 ; =0x04000208
	mov r8, #0
	ldrh sb, [r0]
	strh r8, [r0]
	bl OS_DisableInterrupts
	mov r4, r0
	mvn r0, #0xfe000000
	bl OS_DisableIrqMask
	mov r5, r0
	mov r0, r8
	bl PMi_GetRegister
	mov r6, r0
	mov r0, #2
	bl PM_SetLEDPattern
	mov r0, #2
	bl PMi_SetLED
	mov r0, #2
	bl PMi_SetLED
	bl SND_BeginSleep
	mov r0, #1
	bl PMi_ResetControl
	ldr r0, _038050DC ; =PMi_TriggerBL
	ldrh r0, [r0]
	tst r0, #1
	beq _03804FA0
	ldr r0, _038050E0 ; =PMi_KeyPattern
	ldr r1, _038050E4 ; =0x04000132
	ldrh r2, [r0]
	mov r0, #0x1000
	orr r2, r2, #0x4000
	strh r2, [r1]
	bl OS_EnableIrqMask
_03804FA0:
	ldr r0, _038050DC ; =PMi_TriggerBL
	ldrh r0, [r0]
	tst r0, #4
	beq _03804FB8
	mov r0, #0x400000
	bl OS_EnableIrqMask
_03804FB8:
	ldr r0, _038050DC ; =PMi_TriggerBL
	ldrh r0, [r0]
	tst r0, #2
	beq _03804FFC
	ldr r1, _038050E8 ; =0x04000134
	mov r0, #0x8000
	ldrh r7, [r1]
	mov r8, #1
	bl EXIi_SelectRcnt
	mov r0, #0x40
	mov r1, #0
	bl EXIi_SetBitRcnt0L
	mov r0, #0x100
	mov r1, r0
	bl EXIi_SetBitRcnt0L
	mov r0, #0x80
	bl OS_EnableIrqMask
_03804FFC:
	ldr r0, _038050DC ; =PMi_TriggerBL
	ldrh r0, [r0]
	tst r0, #8
	beq _03805014
	mov r0, #0x100000
	bl OS_EnableIrqMask
_03805014:
	ldr r0, _038050DC ; =PMi_TriggerBL
	ldrh r0, [r0]
	tst r0, #0x10
	beq _0380502C
	mov r0, #0x2000
	bl OS_EnableIrqMask
_0380502C:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldr r2, _038050D8 ; =0x04000208
	mov r0, #1
	ldrh r1, [r2]
	strh r0, [r2]
	bl sub_038050F0
	mov r1, r6
	mov r0, #0
	bl PMi_SetRegister
	ldr r0, _038050DC ; =PMi_TriggerBL
	ldrh r1, [r0]
	tst r1, #0x20
	movne r0, #6
	moveq r0, #7
	tst r1, #0x40
	movne r6, #4
	moveq r6, #5
	bl PMi_SwitchUtilityProc
	mov r0, r6
	bl PMi_SwitchUtilityProc
	cmp r8, #0
	ldrne r0, _038050E8 ; =0x04000134
	strneh r7, [r0]
	mov r0, #1
	bl PMi_SetControl
	bl SND_EndSleep
	mov r1, #0
	ldr r3, _038050EC ; =PMi_Work
	mov r2, r1
	mov r0, #0x62
	str r1, [r3, #0x20]
	bl PMi_SendPxiCommand
	bl OS_DisableInterrupts
	mov r0, r5
	bl OS_SetIrqMask
	mov r0, r4
	bl OS_RestoreInterrupts
	ldr r1, _038050D8 ; =0x04000208
	ldrh r0, [r1]
	strh sb, [r1]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_038050D8: .word 0x04000208
_038050DC: .word PMi_TriggerBL
_038050E0: .word PMi_KeyPattern
_038050E4: .word 0x04000132
_038050E8: .word 0x04000134
_038050EC: .word PMi_Work
	arm_func_end PMi_DoSleep
