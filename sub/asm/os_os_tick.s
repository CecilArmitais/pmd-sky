	.include "asm/macros.inc"
	.include "asm/include/os_os_tick.inc"

	.text

	arm_func_start OS_InitTick
OS_InitTick: ; 0x037FD128
	stmdb sp!, {r3, lr}
	ldr r1, _037FD198 ; =_03807828
	ldrh r0, [r1]
	cmp r0, #0
	bne _037FD190
	mov r2, #1
	mov r0, #0
	strh r2, [r1]
	bl sub_037FD10C
	ldr r0, _037FD198 ; =_03807828
	mov r2, #0
	str r2, [r0, #8]
	ldr r3, _037FD19C ; =0x04000102
	str r2, [r0, #0xc]
	strh r2, [r3]
	ldr r1, _037FD1A0 ; =OSi_CountUpTick
	strh r2, [r3, #-2]
	mov r2, #0xc1
	mov r0, #8
	strh r2, [r3]
	bl OS_SetIrqFunction
	mov r0, #8
	bl OS_EnableIrqMask
	ldr r0, _037FD198 ; =_03807828
	mov r1, #0
	str r1, [r0, #4]
_037FD190:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FD198: .word _03807828
_037FD19C: .word 0x04000102
_037FD1A0: .word OSi_CountUpTick
	arm_func_end OS_InitTick

	arm_func_start OS_IsTickAvailable
OS_IsTickAvailable: ; 0x037FD1A4
	ldr r0, _037FD1B0 ; =_03807828
	ldrh r0, [r0]
	bx lr
	.align 2, 0
_037FD1B0: .word _03807828
	arm_func_end OS_IsTickAvailable

	arm_func_start OSi_CountUpTick
OSi_CountUpTick: ; 0x037FD1B4
	ldr r0, _037FD20C ; =_03807828
	mov r3, #0
	ldr r2, [r0, #8]
	ldr r1, [r0, #0xc]
	adds r2, r2, #1
	str r2, [r0, #8]
	adc r1, r1, #0
	str r1, [r0, #0xc]
	ldr r1, [r0, #4]
	cmp r1, #0
	beq _037FD1F8
	ldr r2, _037FD210 ; =0x04000102
	mov r1, #0xc1
	strh r3, [r2]
	strh r3, [r2, #-2]
	strh r1, [r2]
	str r3, [r0, #4]
_037FD1F8:
	ldr ip, _037FD214 ; =OSi_EnterTimerCallback
	mov r0, #0
	ldr r1, _037FD218 ; =OSi_CountUpTick
	mov r2, r0
	bx ip
	.align 2, 0
_037FD20C: .word _03807828
_037FD210: .word 0x04000102
_037FD214: .word OSi_EnterTimerCallback
_037FD218: .word OSi_CountUpTick
	arm_func_end OSi_CountUpTick

	arm_func_start OS_GetTick
OS_GetTick: ; 0x037FD21C
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	bl OS_DisableInterrupts
	ldr lr, _037FD2B4 ; =0x04000100
	ldr r1, _037FD2B8 ; =_03807828
	ldrh r3, [lr]
	ldr r2, _037FD2BC ; =0x0000FFFF
	strh r3, [sp]
	ldr ip, [r1, #8]
	ldr r3, [r1, #0xc]
	sub r1, r2, #0x10000
	and ip, ip, r1
	and r1, r3, r2
	str ip, [sp, #4]
	str r1, [sp, #8]
	ldr r1, [lr, #0x114]
	tst r1, #8
	beq _037FD288
	ldrh r1, [sp]
	tst r1, #0x8000
	bne _037FD288
	ldr r2, [sp, #4]
	ldr r1, [sp, #8]
	adds r2, r2, #1
	adc r1, r1, #0
	str r2, [sp, #4]
	str r1, [sp, #8]
_037FD288:
	bl OS_RestoreInterrupts
	ldr r2, [sp, #4]
	ldr r1, [sp, #8]
	ldrh r0, [sp]
	mov r1, r1, lsl #0x10
	orr r1, r1, r2, lsr #16
	orr r1, r1, r0, asr #31
	orr r0, r0, r2, lsl #16
	add sp, sp, #0xc
	ldmia sp!, {lr}
	bx lr
	.align 2, 0
_037FD2B4: .word 0x04000100
_037FD2B8: .word _03807828
_037FD2BC: .word 0x0000FFFF
	arm_func_end OS_GetTick
