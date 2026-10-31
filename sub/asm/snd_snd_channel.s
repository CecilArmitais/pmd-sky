	.include "asm/macros.inc"
	.include "asm/include/snd_snd_channel.inc"

	.text

	arm_func_start SND_SetupChannelPcm
SND_SetupChannelPcm: ; 0x037FE804
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r4, _037FE8BC ; =_03807558
	mov r8, r1
	ldr lr, [r4]
	ldr r1, _037FE8C0 ; =_03807910
	mov r7, r2
	ldr r5, [sp, #0x2c]
	ldr r4, _037FE8C4 ; =_03807914
	ldr ip, [sp, #0x20]
	ldr r2, _037FE8C8 ; =_03807924
	strb r5, [r4, r0]
	cmp lr, #0
	ldr r1, [r1]
	movge r5, lr
	mov r6, r3
	mov r4, r0, lsl #4
	strb ip, [r2, r0]
	cmp r1, #0
	ble _037FE870
	ldr r1, _037FE8CC ; =0x0000FFF5
	mov r2, #1
	tst r1, r2, lsl r0
	beq _037FE870
	mov r0, ip
	mov r1, r5
	bl CalcSurroundDecay
	mov ip, r0
_037FE870:
	ldr r2, [sp, #0x24]
	mov r0, r6, lsl #0x1b
	orr r0, r0, r7, lsl #29
	orr r1, r0, r5, lsl #16
	ldr r0, [sp, #0x28]
	orr r2, r1, r2, lsl #8
	add r1, r4, #0x4000000
	orr r2, ip, r2
	str r2, [r1, #0x400]
	ldr r3, [sp, #0x18]
	rsb r2, r0, #0x10000
	add r0, r1, #0x400
	strh r2, [r0, #8]
	ldr r2, [sp, #0x1c]
	strh r3, [r0, #0xa]
	str r2, [r1, #0x40c]
	str r8, [r1, #0x404]
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_037FE8BC: .word _03807558
_037FE8C0: .word _03807910
_037FE8C4: .word _03807914
_037FE8C8: .word _03807924
_037FE8CC: .word 0x0000FFF5
	arm_func_end SND_SetupChannelPcm

	arm_func_start SND_SetupChannelPsg
SND_SetupChannelPsg: ; 0x037FE8D0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r4, _037FE968 ; =_03807558
	mov r7, r1
	ldr ip, [r4]
	ldr r1, _037FE96C ; =_03807910
	mov r6, r3
	ldr r3, _037FE970 ; =_03807924
	ldr r5, [sp, #0x1c]
	ldr r4, _037FE974 ; =_03807914
	ldr r1, [r1]
	strb r5, [r4, r0]
	cmp ip, #0
	movge r5, ip
	mov r4, r0, lsl #4
	strb r2, [r3, r0]
	cmp r1, #0
	ble _037FE934
	ldr r1, _037FE978 ; =0x0000FFF5
	mov r3, #1
	tst r1, r3, lsl r0
	beq _037FE934
	mov r0, r2
	mov r1, r5
	bl CalcSurroundDecay
	mov r2, r0
_037FE934:
	mov r0, r7, lsl #0x18
	orr r0, r0, #0x60000000
	orr r0, r0, r5, lsl #16
	ldr r1, [sp, #0x18]
	orr r3, r0, r6, lsl #8
	add r0, r4, #0x4000000
	orr r2, r2, r3
	str r2, [r0, #0x400]
	rsb r1, r1, #0x10000
	add r0, r0, #0x400
	strh r1, [r0, #8]
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_037FE968: .word _03807558
_037FE96C: .word _03807910
_037FE970: .word _03807924
_037FE974: .word _03807914
_037FE978: .word 0x0000FFF5
	arm_func_end SND_SetupChannelPsg

	arm_func_start SND_SetupChannelNoise
SND_SetupChannelNoise: ; 0x037FE97C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r4, _037FEA0C ; =_03807558
	mov r7, r2
	ldr ip, [r4]
	ldr r2, _037FEA10 ; =_03807910
	mov r6, r3
	ldr r3, _037FEA14 ; =_03807924
	ldr r5, [sp, #0x18]
	ldr r4, _037FEA18 ; =_03807914
	ldr r2, [r2]
	strb r5, [r4, r0]
	cmp ip, #0
	movge r5, ip
	mov r4, r0, lsl #4
	strb r1, [r3, r0]
	cmp r2, #0
	ble _037FE9E0
	ldr r2, _037FEA1C ; =0x0000FFF5
	mov r3, #1
	tst r2, r3, lsl r0
	beq _037FE9E0
	mov r0, r1
	mov r1, r5
	bl CalcSurroundDecay
	mov r1, r0
_037FE9E0:
	mov r0, r5, lsl #0x10
	orr r0, r0, #0x60000000
	orr r2, r0, r7, lsl #8
	add r0, r4, #0x4000000
	orr r1, r1, r2
	str r1, [r0, #0x400]
	rsb r1, r6, #0x10000
	add r0, r0, #0x400
	strh r1, [r0, #8]
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_037FEA0C: .word _03807558
_037FEA10: .word _03807910
_037FEA14: .word _03807924
_037FEA18: .word _03807914
_037FEA1C: .word 0x0000FFF5
	arm_func_end SND_SetupChannelNoise

	arm_func_start SND_StopChannel
SND_StopChannel: ; 0x037FEA20
	mov r3, r0, lsl #4
	add r0, r3, #0x4000000
	ldr r2, [r0, #0x400]
	add r0, r3, #0x400
	tst r1, #1
	bic r1, r2, #0x80000000
	add r0, r0, #0x4000000
	orrne r1, r1, #0x8000
	str r1, [r0]
	bx lr
	arm_func_end SND_StopChannel

	arm_func_start SND_SetChannelVolume
SND_SetChannelVolume: ; 0x037FEA48
	stmdb sp!, {r3, r4, r5, lr}
	ldr r3, _037FEAB4 ; =_03807910
	ldr ip, _037FEAB8 ; =_03807924
	ldr r3, [r3]
	mov r5, r0
	mov r4, r2
	strb r1, [ip, r5]
	cmp r3, #0
	ble _037FEA98
	ldr r0, _037FEABC ; =0x0000FFF5
	mov r2, #1
	tst r0, r2, lsl r5
	beq _037FEA98
	mov r0, r5, lsl #4
	add r0, r0, #0x4000000
	ldrb r2, [r0, #0x402]
	mov r0, r1
	mov r1, r2
	bl CalcSurroundDecay
	mov r1, r0
_037FEA98:
	mov r0, r5, lsl #4
	add r0, r0, #0x4000000
	orr r1, r1, r4, lsl #8
	add r0, r0, #0x400
	strh r1, [r0]
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FEAB4: .word _03807910
_037FEAB8: .word _03807924
_037FEABC: .word 0x0000FFF5
	arm_func_end SND_SetChannelVolume

	arm_func_start SND_SetChannelTimer
SND_SetChannelTimer: ; 0x037FEAC0
	mov r0, r0, lsl #4
	add r0, r0, #0x4000000
	rsb r1, r1, #0x10000
	add r0, r0, #0x400
	strh r1, [r0, #8]
	bx lr
	arm_func_end SND_SetChannelTimer

	arm_func_start SND_SetChannelPan
SND_SetChannelPan: ; 0x037FEAD8
	stmdb sp!, {r4, lr}
	ldr r2, _037FEB3C ; =_03807558
	ldr r3, _037FEB40 ; =_03807914
	ldr r2, [r2]
	strb r1, [r3, r0]
	cmp r2, #0
	ldr r3, _037FEB44 ; =_03807910
	mov r4, r0, lsl #4
	movge r1, r2
	add r2, r4, #0x4000000
	strb r1, [r2, #0x402]
	ldr r2, [r3]
	cmp r2, #0
	ble _037FEB34
	ldr r2, _037FEB48 ; =0x0000FFF5
	mov r3, #1
	tst r2, r3, lsl r0
	beq _037FEB34
	ldr r2, _037FEB4C ; =_03807924
	ldrb r0, [r2, r0]
	bl CalcSurroundDecay
	add r1, r4, #0x4000000
	strb r0, [r1, #0x400]
_037FEB34:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FEB3C: .word _03807558
_037FEB40: .word _03807914
_037FEB44: .word _03807910
_037FEB48: .word 0x0000FFF5
_037FEB4C: .word _03807924
	arm_func_end SND_SetChannelPan

	arm_func_start SND_IsChannelActive
SND_IsChannelActive: ; 0x037FEB50
	mov r0, r0, lsl #4
	add r0, r0, #0x4000000
	ldrb r0, [r0, #0x403]
	tst r0, #0x80
	movne r0, #1
	moveq r0, #0
	bx lr
	arm_func_end SND_IsChannelActive

	arm_func_start SND_SetMasterPan
SND_SetMasterPan: ; 0x037FEB6C
	ldr r1, _037FEBC8 ; =_03807558
	cmp r0, #0
	str r0, [r1]
	blt _037FEBA0
	mov r2, #0
	and r1, r0, #0xff
_037FEB84:
	mov r0, r2, lsl #4
	add r0, r0, #0x4000000
	add r2, r2, #1
	strb r1, [r0, #0x402]
	cmp r2, #0x10
	blt _037FEB84
	bx lr
_037FEBA0:
	ldr r2, _037FEBCC ; =_03807914
	mov r3, #0
_037FEBA8:
	ldrb r1, [r2, r3]
	mov r0, r3, lsl #4
	add r0, r0, #0x4000000
	add r3, r3, #1
	strb r1, [r0, #0x402]
	cmp r3, #0x10
	blt _037FEBA8
	bx lr
	.align 2, 0
_037FEBC8: .word _03807558
_037FEBCC: .word _03807914
	arm_func_end SND_SetMasterPan

	arm_func_start SND_GetChannelControl
SND_GetChannelControl: ; 0x037FEBD0
	mov r0, r0, lsl #4
	add r0, r0, #0x4000000
	ldr r0, [r0, #0x400]
	bx lr
	arm_func_end SND_GetChannelControl

	arm_func_start SNDi_SetSurroundDecay
SNDi_SetSurroundDecay: ; 0x037FEBE0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r1, _037FEC34 ; =_03807910
	ldr r5, _037FEC38 ; =_03807924
	ldr r4, _037FEC3C ; =0x0000FFF5
	str r0, [r1]
	mov r7, #0
	mov r6, #1
_037FEBFC:
	tst r4, r6, lsl r7
	beq _037FEC20
	mov r8, r7, lsl #4
	add r0, r8, #0x4000000
	ldrb r1, [r0, #0x402]
	ldrb r0, [r5, r7]
	bl CalcSurroundDecay
	add r1, r8, #0x4000000
	strb r0, [r1, #0x400]
_037FEC20:
	add r7, r7, #1
	cmp r7, #0x10
	blt _037FEBFC
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_037FEC34: .word _03807910
_037FEC38: .word _03807924
_037FEC3C: .word 0x0000FFF5
	arm_func_end SNDi_SetSurroundDecay

	arm_func_start CalcSurroundDecay
CalcSurroundDecay: ; 0x037FEC40
	cmp r1, #0x18
	bge _037FEC70
	ldr r2, _037FECA4 ; =_03807910
	add r3, r1, #0x28
	ldr ip, [r2]
	ldr r1, _037FECA8 ; =0x00007FFF
	mul r2, ip, r3
	sub r1, r1, ip
	add r1, r2, r1, lsl #6
	mul r1, r0, r1
	mov r0, r1, asr #0x15
	bx lr
_037FEC70:
	cmp r1, #0x68
	bxle lr
	ldr r2, _037FECA4 ; =_03807910
	sub r1, r1, #0x28
	ldr ip, [r2]
	rsb r2, ip, #0
	mul r3, r2, r1
	add r1, ip, #0xff
	add r1, r1, #0x7f00
	add r1, r3, r1, lsl #6
	mul r1, r0, r1
	mov r0, r1, asr #0x15
	bx lr
	.align 2, 0
_037FECA4: .word _03807910
_037FECA8: .word 0x00007FFF
	arm_func_end CalcSurroundDecay
