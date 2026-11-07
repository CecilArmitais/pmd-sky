	.include "asm/macros.inc"
	.include "asm/include/snd_snd_util.inc"

	.text

	arm_func_start SND_CalcTimer
SND_CalcTimer: ; 0x037FECAC
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	rsb r0, r1, #0
	mov r4, #0
	b _037FECC8
_037FECC0:
	sub r4, r4, #1
	add r0, r0, #0x300
_037FECC8:
	cmp r0, #0
	blt _037FECC0
	b _037FECDC
_037FECD4:
	add r4, r4, #1
	sub r0, r0, #0x300
_037FECDC:
	cmp r0, #0x300
	bge _037FECD4
	bl sub_037FEDCC
	adds r3, r0, #0x10000
	mov r0, r5, asr #0x1f
	umull r2, r1, r3, r5
	mov ip, #0
	mla r1, r3, r0, r1
	adc r3, ip, #0
	sub r0, r4, #0x10
	mla r1, r3, r5, r1
	cmp r0, #0
	mov r4, #0x10000
	bgt _037FED34
	rsb r3, r0, #0
	mov r4, r2, lsr r3
	rsb r0, r3, #0x20
	orr r4, r4, r1, lsl r0
	sub r0, r3, #0x20
	mov r3, r1, lsr r3
	orr r4, r4, r1, lsr r0
	b _037FED90
_037FED34:
	cmp r0, #0x20
	bge _037FED88
	rsb r5, r0, #0x20
	sub lr, ip, #1
	mov r6, lr, lsl r5
	rsb r3, r5, #0x20
	orr r6, r6, lr, lsr r3
	sub r3, r5, #0x20
	orr r6, r6, lr, lsl r3
	and r3, r1, r6
	and r6, r2, lr, lsl r5
	cmp r3, ip
	cmpeq r6, ip
	subne r0, r4, #1
	bne _037FEDC0
	mov r3, r1, lsl r0
	orr r3, r3, r2, lsr r5
	sub r1, r0, #0x20
	mov r4, r2, lsl r0
	orr r3, r3, r2, lsl r1
	b _037FED90
_037FED88:
	sub r0, r4, #1
	b _037FEDC0
_037FED90:
	mov r0, #0x10
	cmp r3, #0
	cmpeq r4, #0x10
	mov r1, #0
	movlo r4, r0
	blo _037FEDB8
	ldr r0, _037FEDC8 ; =0x0000FFFF
	cmp r3, r1
	cmpeq r4, r0
	movhi r4, r0
_037FEDB8:
	mov r0, r4, lsl #0x10
	mov r0, r0, lsr #0x10
_037FEDC0:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_037FEDC8: .word 0x0000FFFF
	arm_func_end SND_CalcTimer

	arm_func_start sub_037FEDCC
sub_037FEDCC: ; 0x037FEDCC
	ldr ip, _037FEDD4 ; =SVC_GetPitchTable
	bx ip
	.align 2, 0
_037FEDD4: .word SVC_GetPitchTable
	arm_func_end sub_037FEDCC

	arm_func_start SND_CalcChannelVolume
SND_CalcChannelVolume: ; 0x037FEDD8
	stmdb sp!, {r4, lr}
	ldr r1, _037FEE48 ; =0xFFFFFD2D
	mov r4, r0
	cmp r4, r1
	movlt r4, r1
	blt _037FEDF8
	cmp r4, #0
	movgt r4, #0
_037FEDF8:
	add r0, r4, #0xd3
	add r0, r0, #0x200
	bl sub_037FEE4C
	mvn r2, #0xef
	cmp r4, r2
	movlt r1, #3
	blt _037FEE34
	add r1, r2, #0x78
	cmp r4, r1
	movlt r1, #2
	blt _037FEE34
	add r1, r2, #0xb4
	cmp r4, r1
	movlt r1, #1
	movge r1, #0
_037FEE34:
	orr r0, r0, r1, lsl #8
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FEE48: .word 0xFFFFFD2D
	arm_func_end SND_CalcChannelVolume

	arm_func_start sub_037FEE4C
sub_037FEE4C: ; 0x037FEE4C
	ldr ip, _037FEE54 ; =SVC_GetVolumeTable
	bx ip
	.align 2, 0
_037FEE54: .word SVC_GetVolumeTable
	arm_func_end sub_037FEE4C

	arm_func_start SND_SinIdx
SND_SinIdx: ; 0x037FEE58
	cmp r0, #0x20
	ldrlt r1, _037FEEC0 ; =_03806FB8
	ldrltsb r0, [r1, r0]
	bxlt lr
	cmp r0, #0x40
	ldrlt r1, _037FEEC0 ; =_03806FB8
	rsblt r0, r0, #0x40
	ldrltsb r0, [r1, r0]
	bxlt lr
	cmp r0, #0x60
	bge _037FEEA0
	ldr r1, _037FEEC0 ; =_03806FB8
	sub r0, r0, #0x40
	ldrsb r0, [r1, r0]
	rsb r0, r0, #0
	mov r0, r0, lsl #0x18
	mov r0, r0, asr #0x18
	bx lr
_037FEEA0:
	ldr r1, _037FEEC0 ; =_03806FB8
	sub r0, r0, #0x60
	rsb r0, r0, #0x20
	ldrsb r0, [r1, r0]
	rsb r0, r0, #0
	mov r0, r0, lsl #0x18
	mov r0, r0, asr #0x18
	bx lr
	.align 2, 0
_037FEEC0: .word _03806FB8
	arm_func_end SND_SinIdx

	arm_func_start SND_CalcRandom
SND_CalcRandom: ; 0x037FEEC4
	ldr r2, _037FEEEC ; =_0380755C
	ldr r0, _037FEEF0 ; =0x0019660D
	ldr r3, [r2]
	ldr r1, _037FEEF4 ; =0x3C6EF35F
	mla r1, r3, r0, r1
	mov r0, r1, lsr #0x10
	mov r0, r0, lsl #0x10
	str r1, [r2]
	mov r0, r0, lsr #0x10
	bx lr
	.align 2, 0
_037FEEEC: .word _0380755C
_037FEEF0: .word 0x0019660D
_037FEEF4: .word 0x3C6EF35F
	arm_func_end SND_CalcRandom
