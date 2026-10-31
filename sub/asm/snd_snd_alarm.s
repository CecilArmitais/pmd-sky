	.include "asm/macros.inc"
	.include "asm/include/snd_snd_alarm.inc"

	.text

	arm_func_start SND_AlarmInit
SND_AlarmInit: ; 0x03801D24
	ldr r1, _03801D4C ; =_03807E70
	mov r3, #0
	mov r2, r3
_03801D30:
	add r0, r1, r3, lsl #6
	strb r2, [r0, #0xf80]
	add r3, r3, #1
	strb r2, [r0, #0xf81]
	cmp r3, #8
	blt _03801D30
	bx lr
	.align 2, 0
_03801D4C: .word _03807E70
	arm_func_end SND_AlarmInit

	arm_func_start SND_SetupAlarm
SND_SetupAlarm: ; 0x03801D50
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr lr, _03801DA8 ; =_03808DF0
	ldr r4, [sp, #0x18]
	ldrb ip, [lr, r0, lsl #6]
	mov r7, r1
	mov r6, r2
	mov r5, r3
	cmp ip, #0
	add r8, lr, r0, lsl #6
	beq _03801D88
	add r0, r8, #0x14
	bl OS_CancelAlarm
	mov r0, #0
	strb r0, [r8]
_03801D88:
	str r7, [r8, #4]
	str r6, [r8, #8]
	str r5, [r8, #0xc]
	ldr r0, [sp, #0x1c]
	str r4, [r8, #0x10]
	strb r0, [r8, #1]
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_03801DA8: .word _03808DF0
	arm_func_end SND_SetupAlarm

	arm_func_start SND_StartAlarm
SND_StartAlarm: ; 0x03801DAC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0xc
	ldr r1, _03801E60 ; =_03808DF0
	mov sb, r0
	ldrb r0, [r1, sb, lsl #6]
	add r8, r1, sb, lsl #6
	cmp r0, #0
	beq _03801DDC
	add r0, r8, #0x14
	bl OS_CancelAlarm
	mov r0, #0
	strb r0, [r8]
_03801DDC:
	ldrb r1, [r8, #1]
	ldr r7, [r8, #0xc]
	ldr r6, [r8, #0x10]
	add r0, r8, #0x14
	ldr r5, [r8, #4]
	ldr r4, [r8, #8]
	orr sb, sb, r1, lsl #8
	bl sub_037FD3A0
	cmp r6, #0
	cmpeq r7, #0
	bne _03801E24
	ldr r3, _03801E64 ; =AlarmHandler
	mov r1, r5
	mov r2, r4
	add r0, r8, #0x14
	str sb, [sp]
	bl OS_SetAlarm
	b _03801E4C
_03801E24:
	bl OS_GetTick
	ldr r2, _03801E64 ; =AlarmHandler
	adds r0, r5, r0
	stmib sp, {r2, sb}
	adc r2, r4, r1
	mov r1, r0
	mov r3, r7
	add r0, r8, #0x14
	str r6, [sp]
	bl OS_SetPeriodicAlarm
_03801E4C:
	mov r0, #1
	strb r0, [r8]
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_03801E60: .word _03808DF0
_03801E64: .word AlarmHandler
	arm_func_end SND_StartAlarm

	arm_func_start SND_StopAlarm
SND_StopAlarm: ; 0x03801E68
	stmdb sp!, {r4, lr}
	ldr r2, _03801EA4 ; =_03808DF0
	ldrb r1, [r2, r0, lsl #6]
	add r4, r2, r0, lsl #6
	cmp r1, #0
	beq _03801E9C
	add r0, r4, #0x14
	bl OS_CancelAlarm
	ldrb r1, [r4, #1]
	mov r0, #0
	add r1, r1, #1
	strb r1, [r4, #1]
	strb r0, [r4]
_03801E9C:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_03801EA4: .word _03808DF0
	arm_func_end SND_StopAlarm

	arm_func_start AlarmHandler
AlarmHandler: ; 0x03801EA8
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, #7
	mov r4, #0
_03801EB8:
	mov r0, r5
	mov r1, r6
	mov r2, r4
	bl PXI_SendWordByFifo
	cmp r0, #0
	blt _03801EB8
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	arm_func_end AlarmHandler
