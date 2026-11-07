	.include "asm/macros.inc"
	.include "asm/include/os_os_alarm.inc"

	.text

	arm_func_start OSi_SetTimer
OSi_SetTimer: ; 0x037FD2C0
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	bl OS_GetTick
	ldr r3, _037FD33C ; =0x04000106
	mov r2, #0
	strh r2, [r3]
	ldr ip, [r4, #0xc]
	ldr r3, [r4, #0x10]
	subs r5, ip, r0
	sbc r4, r3, r1
	ldr r1, _037FD340 ; =OSi_AlarmHandler
	mov r0, #1
	bl OSi_EnterTimerCallback
	subs r0, r5, #0
	mov r3, #0
	sbcs r0, r4, #0
	ldrlt r3, _037FD344 ; =0x0000FFFE
	blt _037FD31C
	subs r0, r5, #0x10000
	sbcs r0, r4, r3
	mvnlt r0, r5
	movlt r0, r0, lsl #0x10
	movlt r3, r0, lsr #0x10
_037FD31C:
	ldr r2, _037FD348 ; =0x04000104
	mov r1, #0xc1
	strh r3, [r2]
	mov r0, #0x10
	strh r1, [r2, #2]
	bl OS_EnableIrqMask
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FD33C: .word 0x04000106
_037FD340: .word OSi_AlarmHandler
_037FD344: .word 0x0000FFFE
_037FD348: .word 0x04000104
	arm_func_end OSi_SetTimer

	arm_func_start OS_InitAlarm
OS_InitAlarm: ; 0x037FD34C
	stmdb sp!, {r3, lr}
	ldr r1, _037FD38C ; =_03807838
	ldrh r0, [r1]
	cmp r0, #0
	bne _037FD384
	mov r0, #1
	strh r0, [r1]
	bl OSi_SetTimerReserved
	ldr r1, _037FD38C ; =_03807838
	mov r2, #0
	str r2, [r1, #4]
	mov r0, #0x10
	str r2, [r1, #8]
	bl OS_DisableIrqMask
_037FD384:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FD38C: .word _03807838
	arm_func_end OS_InitAlarm

	arm_func_start OS_IsAlarmAvailable
OS_IsAlarmAvailable: ; 0x037FD390
	ldr r0, _037FD39C ; =_03807838
	ldrh r0, [r0]
	bx lr
	.align 2, 0
_037FD39C: .word _03807838
	arm_func_end OS_IsAlarmAvailable

	arm_func_start OS_CreateAlarm
OS_CreateAlarm: ; 0x037FD3A0
	mov r1, #0
	str r1, [r0]
	str r1, [r0, #8]
	bx lr
	arm_func_end OS_CreateAlarm

	arm_func_start OSi_InsertAlarm
OSi_InsertAlarm: ; 0x037FD3B0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	ldr r0, [r8, #0x20]
	ldr r3, [r8, #0x1c]
	cmp r0, #0
	mov r7, r1
	mov r6, r2
	cmpeq r3, #0
	beq _037FD424
	bl OS_GetTick
	ldr r6, [r8, #0x28]
	ldr r7, [r8, #0x24]
	cmp r6, r1
	cmpeq r7, r0
	bhs _037FD424
	ldr r5, [r8, #0x1c]
	ldr r4, [r8, #0x20]
	subs r0, r0, r7
	mov r2, r5
	mov r3, r4
	sbc r1, r1, r6
	bl sub_03806B80
	adds r2, r0, #1
	adc r0, r1, #0
	umull r3, r1, r5, r2
	mla r1, r5, r0, r1
	mla r1, r4, r2, r1
	adds r7, r7, r3
	adc r6, r6, r1
_037FD424:
	str r7, [r8, #0xc]
	ldr r0, _037FD4D8 ; =_03807838
	str r6, [r8, #0x10]
	mov r2, #0
	ldr r5, [r0, #4]
	mov r1, r2
	b _037FD494
_037FD440:
	ldr r3, [r5, #0xc]
	ldr r0, [r5, #0x10]
	subs r4, r7, r3
	sbc r3, r6, r0
	subs r0, r4, r1
	sbcs r0, r3, r2
	bge _037FD490
	ldr r0, [r5, #0x14]
	str r0, [r8, #0x14]
	str r8, [r5, #0x14]
	str r5, [r8, #0x18]
	ldr r0, [r8, #0x14]
	cmp r0, #0
	strne r8, [r0, #0x18]
	bne _037FD4D0
	ldr r1, _037FD4D8 ; =_03807838
	mov r0, r8
	str r8, [r1, #4]
	bl OSi_SetTimer
	b _037FD4D0
_037FD490:
	ldr r5, [r5, #0x18]
_037FD494:
	cmp r5, #0
	bne _037FD440
	ldr r1, _037FD4D8 ; =_03807838
	mov r0, #0
	str r0, [r8, #0x18]
	ldr r0, [r1, #8]
	str r8, [r1, #8]
	str r0, [r8, #0x14]
	cmp r0, #0
	strne r8, [r0, #0x18]
	bne _037FD4D0
	str r8, [r1, #8]
	mov r0, r8
	str r8, [r1, #4]
	bl OSi_SetTimer
_037FD4D0:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_037FD4D8: .word _03807838
	arm_func_end OSi_InsertAlarm

	arm_func_start OS_SetAlarm
OS_SetAlarm: ; 0x037FD4DC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r6, r0
	mov r5, r1
	mov r4, r2
	mov r7, r3
	beq _037FD500
	ldr r0, [r6]
	cmp r0, #0
	beq _037FD504
_037FD500:
	bl OS_Terminate
_037FD504:
	bl OS_DisableInterrupts
	mov r1, #0
	str r1, [r6, #0x1c]
	str r1, [r6, #0x20]
	str r7, [r6]
	ldr r1, [sp, #0x18]
	mov r7, r0
	str r1, [r6, #4]
	bl OS_GetTick
	adds r3, r5, r0
	adc r2, r4, r1
	mov r0, r6
	mov r1, r3
	bl OSi_InsertAlarm
	mov r0, r7
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	arm_func_end OS_SetAlarm

	arm_func_start OS_SetPeriodicAlarm
OS_SetPeriodicAlarm: ; 0x037FD54C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r5, [sp, #0x18]
	movs r4, r0
	mov r8, r1
	mov r7, r2
	mov r6, r3
	beq _037FD574
	ldr r0, [r4]
	cmp r0, #0
	beq _037FD578
_037FD574:
	bl OS_Terminate
_037FD578:
	bl OS_DisableInterrupts
	str r6, [r4, #0x1c]
	str r5, [r4, #0x20]
	str r8, [r4, #0x24]
	mov r1, #0
	mov r5, r0
	ldr r0, [sp, #0x1c]
	str r7, [r4, #0x28]
	ldr r3, [sp, #0x20]
	str r0, [r4]
	mov r0, r4
	mov r2, r1
	str r3, [r4, #4]
	bl OSi_InsertAlarm
	mov r0, r5
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	arm_func_end OS_SetPeriodicAlarm

	arm_func_start OS_CancelAlarm
OS_CancelAlarm: ; 0x037FD5C0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	ldr r1, [r5]
	mov r4, r0
	cmp r1, #0
	bne _037FD5E4
	bl OS_RestoreInterrupts
	b _037FD63C
_037FD5E4:
	ldr r0, [r5, #0x18]
	cmp r0, #0
	ldreq r2, [r5, #0x14]
	ldreq r1, _037FD644 ; =_03807838
	streq r2, [r1, #8]
	ldrne r1, [r5, #0x14]
	strne r1, [r0, #0x14]
	ldr r1, [r5, #0x14]
	cmp r1, #0
	strne r0, [r1, #0x18]
	bne _037FD624
	ldr r1, _037FD644 ; =_03807838
	cmp r0, #0
	str r0, [r1, #4]
	beq _037FD624
	bl OSi_SetTimer
_037FD624:
	mov r1, #0
	str r1, [r5]
	str r1, [r5, #0x1c]
	mov r0, r4
	str r1, [r5, #0x20]
	bl OS_RestoreInterrupts
_037FD63C:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FD644: .word _03807838
	arm_func_end OS_CancelAlarm

	arm_func_start OSi_AlarmHandler
OSi_AlarmHandler: ; 0x037FD648
	stmdb sp!, {r0, lr}
	bl OSi_ArrangeTimer
	ldmia sp!, {r0, lr}
	bx lr
	arm_func_end OSi_AlarmHandler

	arm_func_start OSi_ArrangeTimer
OSi_ArrangeTimer: ; 0x037FD658
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _037FD740 ; =0x04000106
	mov r2, #0
	mov r0, #0x10
	strh r2, [r1]
	bl OS_DisableIrqMask
	ldr r1, _037FD744 ; =0x0380FFF8
	ldr r0, [r1]
	orr r0, r0, #0x10
	str r0, [r1]
	bl OS_GetTick
	ldr r2, _037FD748 ; =_03807838
	ldr r4, [r2, #4]
	cmp r4, #0
	beq _037FD738
	ldr r3, [r4, #0x10]
	ldr ip, [r4, #0xc]
	cmp r1, r3
	cmpeq r0, ip
	bhs _037FD6B4
	mov r0, r4
	bl OSi_SetTimer
	b _037FD738
_037FD6B4:
	ldr r1, [r4, #0x18]
	mov r0, #0
	str r1, [r2, #4]
	cmp r1, #0
	streq r0, [r2, #8]
	strne r0, [r1, #0x14]
	ldr r0, [r4, #0x20]
	ldr r1, [r4, #0x1c]
	cmp r0, #0
	ldr r5, [r4]
	mov r0, #0
	cmpeq r1, #0
	streq r0, [r4]
	cmp r5, #0
	beq _037FD6FC
	ldr r0, [r4, #4]
	mov lr, pc
	bx r5
_037FD6FC:
	ldr r0, [r4, #0x20]
	ldr r1, [r4, #0x1c]
	cmp r0, #0
	cmpeq r1, #0
	mov r1, #0
	beq _037FD724
	mov r0, r4
	mov r2, r1
	str r5, [r4]
	bl OSi_InsertAlarm
_037FD724:
	ldr r0, _037FD748 ; =_03807838
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _037FD738
	bl OSi_SetTimer
_037FD738:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FD740: .word 0x04000106
_037FD744: .word 0x0380FFF8
_037FD748: .word _03807838
	arm_func_end OSi_ArrangeTimer
