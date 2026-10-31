	.include "asm/macros.inc"
	.include "asm/include/snd_snd_util.inc"

	.text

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
