	.include "asm/macros.inc"
	.include "asm/include/wram_frag_PAD_InitXYButton.inc"

	.text

	arm_func_start PAD_InitXYButton
PAD_InitXYButton: ; 0x037FE5C0
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	bl OS_IsTickAvailable
	cmp r0, #0
	beq _037FE5E0
	bl sub_037FD390
	cmp r0, #0
	bne _037FE5E8
_037FE5E0:
	mov r0, #0
	b _037FE640
_037FE5E8:
	ldr r0, _037FE64C ; =_038078E0
	ldr r0, [r0]
	cmp r0, #0
	movne r0, #0
	bne _037FE640
	ldr r0, _037FE650 ; =_038078E4
	bl sub_037FD3A0
	bl OS_GetTick
	ldr r2, _037FE654 ; =PADi_XYButton_Callback
	ldr r3, _037FE658 ; =0x0000082E
	str r2, [sp, #4]
	adds ip, r0, r3
	mov lr, #0
	str lr, [sp, #8]
	adc r2, r1, #0
	ldr r0, _037FE650 ; =_038078E4
	mov r1, ip
	str lr, [sp]
	bl OS_SetPeriodicAlarm
	ldr r1, _037FE64C ; =_038078E0
	mov r0, #1
	str r0, [r1]
_037FE640:
	add sp, sp, #0xc
	ldmia sp!, {lr}
	bx lr
	.align 2, 0
_037FE64C: .word _038078E0
_037FE650: .word _038078E4
_037FE654: .word PADi_XYButton_Callback
_037FE658: .word 0x0000082E
	arm_func_end PAD_InitXYButton

	arm_func_start PADi_XYButton_Callback
PADi_XYButton_Callback: ; 0x037FE65C
	stmdb sp!, {r4, lr}
	mov r0, #0x8000
	mov r4, #0
	bl sub_037FE5A8
	ldr r0, _037FE694 ; =0x04000136
	ldrh r1, [r0]
	ldr r0, _037FE698 ; =0x027FFFA8
	tst r1, #0x80
	movne r4, #0x8000
	and r1, r1, #0xb
	orr r1, r4, r1, lsl #10
	strh r1, [r0]
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FE694: .word 0x04000136
_037FE698: .word 0x027FFFA8
	arm_func_end PADi_XYButton_Callback
