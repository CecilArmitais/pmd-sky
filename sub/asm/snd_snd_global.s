	.include "asm/macros.inc"
	.include "asm/include/snd_snd_global.inc"

	.text

	arm_func_start sub_037FE69C
sub_037FE69C: ; 0x037FE69C
	ldr r1, _037FE6B0 ; =0x04000501
	ldrb r0, [r1]
	orr r0, r0, #0x80
	strb r0, [r1]
	bx lr
	.align 2, 0
_037FE6B0: .word 0x04000501
	arm_func_end sub_037FE69C

	arm_func_start SND_Shutdown
SND_Shutdown: ; 0x037FE6B4
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _037FE700 ; =0x04000501
	mov r5, #0
	ldrb r0, [r1]
	bic r0, r0, #0x80
	strb r0, [r1]
	mov r4, #1
_037FE6D0:
	mov r0, r5
	mov r1, r4
	bl SND_StopChannel
	add r5, r5, #1
	cmp r5, #0x10
	blt _037FE6D0
	ldr r0, _037FE704 ; =0x04000508
	mov r1, #0
	strb r1, [r0]
	strb r1, [r0, #1]
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FE700: .word 0x04000501
_037FE704: .word 0x04000508
	arm_func_end SND_Shutdown

	arm_func_start SND_BeginSleep
SND_BeginSleep: ; 0x037FE708
	stmdb sp!, {r3, lr}
	ldr r2, _037FE74C ; =0x04000501
	mov r0, #0x80
	ldrb r1, [r2]
	bic r1, r1, #0x80
	strb r1, [r2]
	bl sub_037FE754
	mov r0, #0x40000
	bl sub_037FDD64
	mov r0, #1
	bl PMi_ResetControl
	ldr r1, _037FE750 ; =0x04000304
	ldrh r0, [r1]
	bic r0, r0, #1
	strh r0, [r1]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FE74C: .word 0x04000501
_037FE750: .word 0x04000304
	arm_func_end SND_BeginSleep

	arm_func_start sub_037FE754
sub_037FE754: ; 0x037FE754
	ldr ip, _037FE75C ; =sub_038037E6
	bx ip
	.align 2, 0
_037FE75C: .word sub_038037E6
	arm_func_end sub_037FE754

	arm_func_start SND_EndSleep
SND_EndSleep: ; 0x037FE760
	stmdb sp!, {r3, lr}
	ldr r2, _037FE7A4 ; =0x04000304
	mov r0, #1
	ldrh r1, [r2]
	orr r1, r1, #1
	strh r1, [r2]
	bl PMi_SetControl
	mov r0, #0x100
	bl sub_037FE7B0
	ldr r0, _037FE7A8 ; =0x0007AB80
	bl sub_037FDD64
	ldr r1, _037FE7AC ; =0x04000501
	ldrb r0, [r1]
	orr r0, r0, #0x80
	strb r0, [r1]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FE7A4: .word 0x04000304
_037FE7A8: .word 0x0007AB80
_037FE7AC: .word 0x04000501
	arm_func_end SND_EndSleep

	arm_func_start sub_037FE7B0
sub_037FE7B0: ; 0x037FE7B0
	ldr ip, _037FE7B8 ; =sub_038037DE
	bx ip
	.align 2, 0
_037FE7B8: .word sub_038037DE
	arm_func_end sub_037FE7B0

	arm_func_start sub_037FE7BC
sub_037FE7BC: ; 0x037FE7BC
	ldr r1, _037FE7C8 ; =0x04000500
	strb r0, [r1]
	bx lr
	.align 2, 0
_037FE7C8: .word 0x04000500
	arm_func_end sub_037FE7BC

	arm_func_start SND_SetOutputSelector
SND_SetOutputSelector: ; 0x037FE7CC
	ldr ip, _037FE800 ; =0x04000501
	mov r3, r3, lsl #5
	ldrb ip, [ip]
	tst ip, #0x80
	movne ip, #1
	moveq ip, #0
	orr r3, r3, ip, lsl #7
	orr r2, r3, r2, lsl #4
	orr r2, r2, r1, lsl #2
	ldr r1, _037FE800 ; =0x04000501
	orr r0, r0, r2
	strb r0, [r1]
	bx lr
	.align 2, 0
_037FE800: .word 0x04000501
	arm_func_end SND_SetOutputSelector
