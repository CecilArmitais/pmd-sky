	.include "asm/macros.inc"
	.include "asm/include/os_os_interrupt.inc"

	.text

	arm_func_start OS_InitIrqTable
OS_InitIrqTable: ; 0x037FB798
	ldr r0, _037FB7B4 ; =OSi_IrqThreadQueue
	mov r2, #0
	str r2, [r0, #4]
	ldr r1, _037FB7B8 ; =0x027FFC3C
	str r2, [r0]
	str r2, [r1]
	bx lr
	.align 2, 0
_037FB7B4: .word OSi_IrqThreadQueue
_037FB7B8: .word 0x027FFC3C
	arm_func_end OS_InitIrqTable

	arm_func_start OS_SetIrqFunction
OS_SetIrqFunction: ; 0x037FB7BC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r4, _037FB84C ; =OS_IRQTable
	mov sb, #0
	mov r2, #0xc
	ldr r5, _037FB850 ; =OSi_IrqCallbackInfo + 0x60
	ldr r7, _037FB854 ; =OSi_IrqCallbackInfo + 0x0
	mov r8, sb
	mov lr, sb
	mov ip, #1
	mov r3, r2
_037FB7E4:
	tst r0, #1
	beq _037FB834
	mov sl, r8
	cmp sb, #8
	blt _037FB808
	cmp sb, #0xb
	suble r6, sb, #8
	mlale sl, r6, r3, r7
	ble _037FB82C
_037FB808:
	cmp sb, #3
	blt _037FB820
	cmp sb, #6
	addle r6, sb, #1
	mlale sl, r6, r2, r7
	ble _037FB82C
_037FB820:
	cmp sb, #0
	strne r1, [r4, sb, lsl #2]
	moveq sl, r5
_037FB82C:
	cmp sl, #0
	stmneia sl, {r1, ip, lr}
_037FB834:
	add sb, sb, #1
	cmp sb, #0x19
	mov r0, r0, lsr #1
	blt _037FB7E4
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	bx lr
	.align 2, 0
_037FB84C: .word OS_IRQTable
_037FB850: .word OSi_IrqCallbackInfo + 0x60
_037FB854: .word OSi_IrqCallbackInfo + 0x0
	arm_func_end OS_SetIrqFunction

	arm_func_start OSi_EnterTimerCallback
OSi_EnterTimerCallback: ; 0x037FB858
	stmdb sp!, {r4, lr}
	mov r3, #0xc
	mul r4, r0, r3
	ldr ip, _037FB898 ; =OSi_IrqCallbackInfo + 0x30
	ldr r3, _037FB89C ; =OSi_IrqCallbackInfo + 0x38
	str r1, [ip, r4]
	add r0, r0, #3
	mov r1, #1
	mov r0, r1, lsl r0
	str r2, [r3, r4]
	bl OS_EnableIrqMask
	ldr r0, _037FB8A0 ; =OSi_IrqCallbackInfo + 0x34
	mov r1, #1
	str r1, [r0, r4]
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FB898: .word OSi_IrqCallbackInfo + 0x30
_037FB89C: .word OSi_IrqCallbackInfo + 0x38
_037FB8A0: .word OSi_IrqCallbackInfo + 0x34
	arm_func_end OSi_EnterTimerCallback

	arm_func_start OS_SetIrqMask
OS_SetIrqMask: ; 0x037FB8A4
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_DisableIrq
	ldr r1, _037FB8D4 ; =0x04000210
	ldr r3, [r1]
	sub r2, r1, #8
	str r4, [r1]
	ldrh r1, [r2]
	strh r0, [r2]
	mov r0, r3
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FB8D4: .word 0x04000210
	arm_func_end OS_SetIrqMask

	arm_func_start OS_DisableIrq
OS_DisableIrq: ; 0x037FB8D8
	ldr r2, _037FB8EC ; =0x04000208
	mov r1, #0
	ldrh r0, [r2]
	strh r1, [r2]
	bx lr
	.align 2, 0
_037FB8EC: .word 0x04000208
	arm_func_end OS_DisableIrq

	arm_func_start OS_EnableIrqMask
OS_EnableIrqMask: ; 0x037FB8F0
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_DisableIrq
	ldr ip, _037FB924 ; =0x04000210
	ldr r3, [ip]
	sub r2, ip, #8
	orr r1, r3, r4
	str r1, [ip]
	ldrh r1, [r2]
	strh r0, [r2]
	mov r0, r3
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FB924: .word 0x04000210
	arm_func_end OS_EnableIrqMask

	arm_func_start OS_DisableIrqMask
OS_DisableIrqMask: ; 0x037FB928
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_DisableIrq
	ldr ip, _037FB960 ; =0x04000210
	mvn r1, r4
	ldr r3, [ip]
	sub r2, ip, #8
	and r1, r3, r1
	str r1, [ip]
	ldrh r1, [r2]
	strh r0, [r2]
	mov r0, r3
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FB960: .word 0x04000210
	arm_func_end OS_DisableIrqMask

	arm_func_start OS_ResetRequestIrqMask
OS_ResetRequestIrqMask: ; 0x037FB964
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_DisableIrq
	ldr r1, _037FB994 ; =0x04000214
	ldr r3, [r1]
	sub r2, r1, #0xc
	str r4, [r1]
	ldrh r1, [r2]
	strh r0, [r2]
	mov r0, r3
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FB994: .word 0x04000214
	arm_func_end OS_ResetRequestIrqMask
