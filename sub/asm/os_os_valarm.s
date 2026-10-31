	.include "asm/macros.inc"
	.include "asm/include/os_os_valarm.inc"

	.text

	arm_func_start OS_InitVAlarm
OS_InitVAlarm: ; 0x037FD74C
	stmdb sp!, {r3, lr}
	ldr r1, _037FD794 ; =_03807844
	ldrh r0, [r1]
	cmp r0, #0
	bne _037FD78C
	mov r0, #1
	strh r0, [r1]
	mov r2, #0
	str r2, [r1, #0xc]
	mov r0, #4
	str r2, [r1, #0x10]
	bl OS_DisableIrqMask
	ldr r0, _037FD794 ; =_03807844
	mov r1, #0
	str r1, [r0, #8]
	str r1, [r0, #4]
_037FD78C:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FD794: .word _03807844
	arm_func_end OS_InitVAlarm

	arm_func_start sub_037FD798
sub_037FD798: ; 0x037FD798
	ldr r0, _037FD7A4 ; =_03807844
	ldrh r0, [r0]
	bx lr
	.align 2, 0
_037FD7A4: .word _03807844
	arm_func_end sub_037FD798

	arm_func_start OSi_InsertVAlarm
OSi_InsertVAlarm: ; 0x037FD7A8
	stmdb sp!, {r3, lr}
	ldr r1, _037FD848 ; =_03807844
	ldr r3, [r1, #0xc]
	b _037FD80C
_037FD7B8:
	ldr r2, [r0, #0xc]
	ldr r1, [r3, #0xc]
	cmp r1, r2
	blo _037FD808
	bne _037FD7DC
	ldrsh r2, [r3, #0x10]
	ldrsh r1, [r0, #0x10]
	cmp r2, r1
	ble _037FD808
_037FD7DC:
	ldr r1, [r3, #0x14]
	str r1, [r0, #0x14]
	str r3, [r0, #0x18]
	str r0, [r3, #0x14]
	cmp r1, #0
	strne r0, [r1, #0x18]
	bne _037FD840
	ldr r1, _037FD848 ; =_03807844
	str r0, [r1, #0xc]
	bl OSi_SetNextVAlarm
	b _037FD840
_037FD808:
	ldr r3, [r3, #0x18]
_037FD80C:
	cmp r3, #0
	bne _037FD7B8
	ldr r1, _037FD848 ; =_03807844
	mov r2, #0
	ldr r3, [r1, #0x10]
	str r3, [r0, #0x14]
	str r2, [r0, #0x18]
	str r0, [r1, #0x10]
	cmp r3, #0
	strne r0, [r3, #0x18]
	bne _037FD840
	str r0, [r1, #0xc]
	bl OSi_SetNextVAlarm
_037FD840:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FD848: .word _03807844
	arm_func_end OSi_InsertVAlarm

	arm_func_start OSi_DetachVAlarm
OSi_DetachVAlarm: ; 0x037FD84C
	cmp r0, #0
	bxeq lr
	ldr r2, [r0, #0x18]
	ldr r1, [r0, #0x14]
	cmp r2, #0
	ldreq r0, _037FD880 ; =_03807844
	strne r1, [r2, #0x14]
	streq r1, [r0, #0x10]
	cmp r1, #0
	ldreq r0, _037FD880 ; =_03807844
	strne r2, [r1, #0x18]
	streq r2, [r0, #0xc]
	bx lr
	.align 2, 0
_037FD880: .word _03807844
	arm_func_end OSi_DetachVAlarm

	arm_func_start OS_CreateVAlarm
OS_CreateVAlarm: ; 0x037FD884
	mov r1, #0
	str r1, [r0]
	str r1, [r0, #8]
	str r1, [r0, #0x20]
	bx lr
	arm_func_end OS_CreateVAlarm

	arm_func_start OS_SetVAlarm
OS_SetVAlarm: ; 0x037FD898
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl OS_DisableInterrupts
	mov r4, r0
	cmp r8, #0
	beq _037FD8C8
	ldr r0, [r8]
	cmp r0, #0
	beq _037FD8CC
_037FD8C8:
	bl sub_037FDE70
_037FD8CC:
	ldr r0, _037FD924 ; =0x04000006
	ldrh sb, [r0]
	mov r0, sb
	bl OSi_GetVFrame
	mov r1, #0
	str r1, [r8, #0x1c]
	cmp r7, sb
	strh r7, [r8, #0x10]
	addle r0, r0, #1
	str r0, [r8, #0xc]
	strh r6, [r8, #0x12]
	ldr r0, [sp, #0x20]
	str r5, [r8]
	str r0, [r8, #4]
	mov r1, #0
	mov r0, r8
	str r1, [r8, #0x24]
	bl OSi_InsertVAlarm
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_037FD924: .word 0x04000006
	arm_func_end OS_SetVAlarm

	arm_func_start OS_SetPeriodicVAlarm
OS_SetPeriodicVAlarm: ; 0x037FD928
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl OS_DisableInterrupts
	mov r4, r0
	cmp r8, #0
	beq _037FD958
	ldr r0, [r8]
	cmp r0, #0
	beq _037FD95C
_037FD958:
	bl sub_037FDE70
_037FD95C:
	ldr r0, _037FD9B4 ; =0x04000006
	ldrh sb, [r0]
	mov r0, sb
	bl OSi_GetVFrame
	mov r1, #1
	str r1, [r8, #0x1c]
	cmp r7, sb
	strh r7, [r8, #0x10]
	addle r0, r0, #1
	str r0, [r8, #0xc]
	strh r6, [r8, #0x12]
	ldr r0, [sp, #0x20]
	str r5, [r8]
	str r0, [r8, #4]
	mov r1, #0
	mov r0, r8
	str r1, [r8, #0x24]
	bl OSi_InsertVAlarm
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_037FD9B4: .word 0x04000006
	arm_func_end OS_SetPeriodicVAlarm

	arm_func_start OSi_SetNextVAlarm
OSi_SetNextVAlarm: ; 0x037FD9B8
	stmdb sp!, {r4, lr}
	ldr r1, _037FDA0C ; =OSi_VAlarmHandler
	mov r4, r0
	mov r0, #4
	bl OS_SetIrqFunction
	ldrsh r3, [r4, #0x10]
	ldr r2, _037FDA10 ; =0x04000004
	mov r0, r3, lsl #0x18
	ldrh r1, [r2]
	and r3, r3, #0x100
	and r1, r1, #0x3f
	orr r0, r1, r0, lsr #16
	orr r0, r0, r3, asr #1
	strh r0, [r2]
	ldrh r1, [r2]
	mov r0, #4
	orr r1, r1, #0x20
	strh r1, [r2]
	bl OS_EnableIrqMask
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FDA0C: .word OSi_VAlarmHandler
_037FDA10: .word 0x04000004
	arm_func_end OSi_SetNextVAlarm

	arm_func_start OS_SetVAlarmTag
OS_SetVAlarmTag: ; 0x037FDA14
	stmdb sp!, {r3, r4, r5, lr}
	movs r4, r1
	mov r5, r0
	bne _037FDA28
	bl sub_037FDE70
_037FDA28:
	cmp r5, #0
	strne r4, [r5, #8]
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end OS_SetVAlarmTag

	arm_func_start OS_CancelVAlarm
OS_CancelVAlarm: ; 0x037FDA38
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	mov r1, #1
	str r1, [r5, #0x24]
	ldr r1, [r5]
	mov r4, r0
	cmp r1, #0
	bne _037FDA64
	bl OS_RestoreInterrupts
	b _037FDA7C
_037FDA64:
	mov r0, r5
	bl OSi_DetachVAlarm
	mov r1, #0
	mov r0, r4
	str r1, [r5]
	bl OS_RestoreInterrupts
_037FDA7C:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end OS_CancelVAlarm

	arm_func_start OS_CancelVAlarms
OS_CancelVAlarms: ; 0x037FDA84
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	bl OS_DisableInterrupts
	mov r5, r0
	cmp r7, #0
	bne _037FDAA0
	bl sub_037FDE70
_037FDAA0:
	ldr r0, _037FDAF4 ; =_03807844
	mov r4, #0
	ldr r0, [r0, #0xc]
	cmp r0, #0
	ldrne r6, [r0, #0x18]
	moveq r6, #0
	b _037FDADC
_037FDABC:
	ldr r1, [r0, #8]
	cmp r1, r7
	bne _037FDACC
	bl OS_CancelVAlarm
_037FDACC:
	mov r0, r6
	cmp r6, #0
	ldrne r6, [r6, #0x18]
	moveq r6, r4
_037FDADC:
	cmp r0, #0
	bne _037FDABC
	mov r0, r5
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_037FDAF4: .word _03807844
	arm_func_end OS_CancelVAlarms

	arm_func_start OSi_VAlarmHandler
OSi_VAlarmHandler: ; 0x037FDAF8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r0, #4
	bl OS_DisableIrqMask
	ldr r2, _037FDC98 ; =0x04000004
	ldr r1, _037FDC9C ; =0x0380FFF8
	ldrh r0, [r2]
	bic r0, r0, #0x20
	strh r0, [r2]
	ldr r0, [r1]
	orr r0, r0, #4
	str r0, [r1]
	ldrh r0, [r2]
	mov r1, r0, asr #8
	mov r0, r0, lsl #1
	and r1, r1, #0xff
	and r0, r0, #0x100
	orr r0, r1, r0
	sub r0, r0, #1
	bl OSi_GetVFrame
	ldr sl, _037FDCA0 ; =0x04000006
	mov r6, #0
	ldr r5, _037FDCA4 ; =_03807844
	sub r7, sl, #2
	mov fp, #1
	mov r8, r6
	b _037FDC84
_037FDB60:
	ldrh sb, [sl]
	mov r0, sb
	bl OSi_GetVFrame
	ldrsh r1, [r4, #0x10]
	ldr r2, [r4, #0xc]
	sub r1, sb, r1
	mov sb, r0
	subs r0, sb, r2
	bmi _037FDB94
	cmp r0, #0
	bne _037FDB9C
	cmp r1, #0
	bge _037FDB9C
_037FDB94:
	mov r0, r8
	b _037FDBB8
_037FDB9C:
	cmp r1, #0
	addlt r0, r1, #7
	addlt r1, r0, #0x100
	ldrsh r0, [r4, #0x12]
	cmp r1, r0
	movle r0, fp
	movgt r0, #2
_037FDBB8:
	cmp r0, #0
	beq _037FDBD4
	cmp r0, #1
	beq _037FDC10
	cmp r0, #2
	beq _037FDC68
	b _037FDC84
_037FDBD4:
	mov r0, r4
	bl OSi_SetNextVAlarm
	ldrh r1, [sl]
	ldrsh r0, [r4, #0x10]
	cmp r0, r1
	ldreq r0, [r4, #0xc]
	cmpeq r0, sb
	bne _037FDC90
	mov r0, #4
	bl OS_DisableIrqMask
	ldrh r1, [r7]
	mov r0, #4
	bic r1, r1, #0x20
	strh r1, [r7]
	bl OS_ResetRequestIrqMask
_037FDC10:
	ldr sb, [r4]
	mov r0, r4
	bl OSi_DetachVAlarm
	str r6, [r4]
	cmp sb, #0
	beq _037FDC34
	ldr r0, [r4, #4]
	mov lr, pc
	bx sb
_037FDC34:
	ldr r0, [r4, #0x1c]
	cmp r0, #0
	beq _037FDC84
	ldr r0, [r4, #0x24]
	cmp r0, #0
	bne _037FDC84
	str sb, [r4]
	ldr r1, [r5, #8]
	mov r0, r4
	add r1, r1, #1
	str r1, [r4, #0xc]
	bl OSi_InsertVAlarm
	b _037FDC84
_037FDC68:
	mov r0, r4
	bl OSi_DetachVAlarm
	ldr r1, [r5, #8]
	mov r0, r4
	add r1, r1, #1
	str r1, [r4, #0xc]
	bl OSi_InsertVAlarm
_037FDC84:
	ldr r4, [r5, #0xc]
	cmp r4, #0
	bne _037FDB60
_037FDC90:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_037FDC98: .word 0x04000004
_037FDC9C: .word 0x0380FFF8
_037FDCA0: .word 0x04000006
_037FDCA4: .word _03807844
	arm_func_end OSi_VAlarmHandler

	arm_func_start OSi_GetVFrame
OSi_GetVFrame: ; 0x037FDCA8
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_DisableInterrupts
	ldr r1, _037FDCE8 ; =_03807844
	ldr r2, [r1, #4]
	cmp r4, r2
	ldrlt r2, [r1, #8]
	addlt r2, r2, #1
	strlt r2, [r1, #8]
	ldr r1, _037FDCE8 ; =_03807844
	str r4, [r1, #4]
	bl OS_RestoreInterrupts
	ldr r0, _037FDCE8 ; =_03807844
	ldr r0, [r0, #8]
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FDCE8: .word _03807844
	arm_func_end OSi_GetVFrame
