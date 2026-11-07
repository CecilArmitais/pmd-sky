	.include "asm/macros.inc"
	.include "asm/include/snd_snd_exchannel.inc"

	.text

	arm_func_start SND_ExChannelInit
SND_ExChannelInit: ; 0x037FF164
	stmdb sp!, {r3, lr}
	ldr r3, _037FF1B8 ; =SNDi_Work
	mov lr, #0
	mov r0, #0x54
_037FF174:
	mul r1, lr, r0
	add ip, r3, r1
	strb lr, [r3, r1]
	ldrb r1, [ip, #3]
	add lr, lr, #1
	bic r2, r1, #0xf8
	and r1, r2, #0xff
	bic r1, r1, #1
	strb r1, [ip, #3]
	cmp lr, #0x10
	blt _037FF174
	ldr r0, _037FF1BC ; =_03807E48
	mov r1, #0
	str r1, [r0, #4]
	str r1, [r0]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FF1B8: .word SNDi_Work
_037FF1BC: .word _03807E48
	arm_func_end SND_ExChannelInit

	arm_func_start SND_UpdateExChannel
SND_UpdateExChannel: ; 0x037FF1C0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x18
	ldr r7, _037FF3A8 ; =SNDi_Work
	mov sb, #0
	mov r4, #2
	mov r5, #1
	mov r6, sb
	mov sl, #0x54
_037FF1E0:
	mla r8, sb, sl, r7
	ldrb r0, [r8, #3]
	mov r0, r0, lsl #0x18
	movs r0, r0, lsr #0x1b
	beq _037FF340
	tst r0, #2
	beq _037FF208
	mov r0, sb
	mov r1, r6
	bl SND_StopChannel
_037FF208:
	ldrb r0, [r8, #3]
	mov r0, r0, lsl #0x18
	mov r0, r0, lsr #0x1b
	tst r0, #1
	beq _037FF2E4
	ldrb r0, [r8, #1]
	cmp r0, #0
	beq _037FF23C
	cmp r0, #1
	beq _037FF294
	cmp r0, #2
	beq _037FF2C0
	b _037FF340
_037FF23C:
	ldrb r0, [r8, #0x39]
	ldrh ip, [r8, #0x24]
	cmp r0, #0
	ldrh r0, [r8, #0x3e]
	movne r3, r5
	str r0, [sp]
	ldr r2, [r8, #0x40]
	and r1, ip, #0xff
	str r2, [sp, #4]
	str r1, [sp, #8]
	mov r0, ip, asr #8
	str r0, [sp, #0xc]
	ldrh r1, [r8, #0x26]
	moveq r3, r4
	str r1, [sp, #0x10]
	ldrb r1, [r8, #0x23]
	mov r0, sb
	str r1, [sp, #0x14]
	ldr r1, [r8, #0x44]
	ldrb r2, [r8, #0x38]
	bl SND_SetupChannelPcm
	b _037FF340
_037FF294:
	ldrh r3, [r8, #0x24]
	ldrh r1, [r8, #0x26]
	mov r0, sb
	str r1, [sp]
	ldrb r1, [r8, #0x23]
	and r2, r3, #0xff
	str r1, [sp, #4]
	ldr r1, [r8, #0x44]
	mov r3, r3, asr #8
	bl SND_SetupChannelPsg
	b _037FF340
_037FF2C0:
	ldrh r2, [r8, #0x24]
	ldrb r1, [r8, #0x23]
	mov r0, sb
	str r1, [sp]
	ldrh r3, [r8, #0x26]
	and r1, r2, #0xff
	mov r2, r2, asr #8
	bl SND_SetupChannelNoise
	b _037FF340
_037FF2E4:
	tst r0, #4
	beq _037FF2F8
	ldrh r1, [r8, #0x26]
	mov r0, sb
	bl SND_SetChannelTimer
_037FF2F8:
	ldrb r0, [r8, #3]
	mov r0, r0, lsl #0x18
	mov r0, r0, lsr #0x1b
	tst r0, #8
	beq _037FF320
	ldrh r2, [r8, #0x24]
	mov r0, sb
	and r1, r2, #0xff
	mov r2, r2, asr #8
	bl SND_SetChannelVolume
_037FF320:
	ldrb r0, [r8, #3]
	mov r0, r0, lsl #0x18
	mov r0, r0, lsr #0x1b
	tst r0, #0x10
	beq _037FF340
	ldrb r1, [r8, #0x23]
	mov r0, sb
	bl SND_SetChannelPan
_037FF340:
	add sb, sb, #1
	cmp sb, #0x10
	blt _037FF1E0
	ldr r3, _037FF3A8 ; =SNDi_Work
	mov r4, #0
	mov r1, #0x54
_037FF358:
	mla r5, r4, r1, r3
	ldrb r0, [r5, #3]
	mov r0, r0, lsl #0x18
	movs r0, r0, lsr #0x1b
	beq _037FF390
	tst r0, #1
	movne r0, r4, lsl #4
	addne r0, r0, #0x4000000
	ldrneb r2, [r0, #0x403]
	orrne r2, r2, #0x80
	strneb r2, [r0, #0x403]
	ldrb r0, [r5, #3]
	bic r0, r0, #0xf8
	strb r0, [r5, #3]
_037FF390:
	add r4, r4, #1
	cmp r4, #0x10
	blt _037FF358
	add sp, sp, #0x18
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	bx lr
	.align 2, 0
_037FF3A8: .word SNDi_Work
	arm_func_end SND_UpdateExChannel

	arm_func_start SND_ExChannelMain
SND_ExChannelMain: ; 0x037FF3AC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov fp, #0x8000
	mov sl, r0
	mov r5, #0
	rsb fp, fp, #0
_037FF3C0:
	ldr r0, _037FF750 ; =SNDi_Work
	mov r1, #0x54
	mla r4, r5, r1, r0
	ldrb r2, [r4, #3]
	mov r6, #0
	mov r0, r2, lsl #0x1f
	mov r7, r6
	mov r8, r6
	movs r0, r0, lsr #0x1f
	beq _037FF73C
	mov r0, r2, lsl #0x1e
	movs r0, r0, lsr #0x1f
	beq _037FF424
	bic r1, r2, #0xf8
	mov r0, r2, lsl #0x18
	mov r0, r0, lsr #0x1b
	orr r0, r0, #1
	and r0, r0, #0xff
	mov r0, r0, lsl #0x1b
	orr r0, r1, r0, lsr #24
	strb r0, [r4, #3]
	and r0, r0, #0xff
	bic r0, r0, #2
	strb r0, [r4, #3]
	b _037FF474
_037FF424:
	mov r0, r5
	bl SND_IsChannelActive
	cmp r0, #0
	bne _037FF474
	ldr r3, [r4, #0x48]
	cmp r3, #0
	moveq r0, r6
	streqb r0, [r4, #0x22]
	beq _037FF45C
	ldr r2, [r4, #0x4c]
	mov r0, r4
	mov r1, #1
	mov lr, pc
	bx r3
_037FF45C:
	mov r0, #0
	strh r0, [r4, #0x24]
	ldrb r0, [r4, #3]
	bic r0, r0, #1
	strb r0, [r4, #3]
	b _037FF73C
_037FF474:
	ldrb r0, [r4, #9]
	ldrb r1, [r4, #8]
	mov r2, r0, lsl #1
	ldr r0, _037FF754 ; =SNDi_DecibelSquareTable
	ldrsh r2, [r0, r2]
	ldrb r0, [r4, #5]
	add r6, r6, r2
	sub r0, r1, r0
	add r7, r7, r0, lsl #6
	mov r0, r4
	mov r1, sl
	bl SND_UpdateExChannelEnvelope
	ldrsh r3, [r4, #0x32]
	add r6, r6, r0
	cmp r3, #0
	moveq r0, #0
	beq _037FF4FC
	ldr r0, [r4, #0x14]
	ldr r2, [r4, #0x18]
	cmp r0, r2
	movge r0, #0
	bge _037FF4FC
	sub r0, r2, r0
	smull r0, r1, r3, r0
	mov r3, r2, asr #0x1f
	bl sub_038069D0
	cmp sl, #0
	beq _037FF4FC
	ldrb r1, [r4, #3]
	mov r1, r1, lsl #0x1d
	movs r1, r1, lsr #0x1f
	ldrne r1, [r4, #0x14]
	addne r1, r1, #1
	strne r1, [r4, #0x14]
_037FF4FC:
	ldrsh r1, [r4, #0xc]
	add r2, r7, r0
	ldrsh r0, [r4, #6]
	add r1, r6, r1
	add r6, r1, r0
	ldrsh r1, [r4, #0xe]
	add r0, r4, #0x28
	add r7, r2, r1
	bl SND_GetLfoValue
	mov r1, r0, asr #0x1f
	cmp r1, #0
	mov sb, r0
	cmpeq r0, #0
	beq _037FF590
	ldrb r2, [r4, #0x28]
	cmp r2, #0
	beq _037FF57C
	cmp r2, #1
	beq _037FF55C
	cmp r2, #2
	moveq r1, r1, lsl #6
	orreq r1, r1, r0, lsr #26
	moveq sb, r0, lsl #6
	b _037FF588
_037FF55C:
	mov r2, #0x3c
	umull sb, r3, r0, r2
	mov r2, #0
	mla r3, r0, r2, r3
	mov r0, #0x3c
	mla r3, r1, r0, r3
	mov r1, r3
	b _037FF588
_037FF57C:
	mov r1, r1, lsl #6
	orr r1, r1, r0, lsr #26
	mov sb, r0, lsl #6
_037FF588:
	mov sb, sb, lsr #0xe
	orr sb, sb, r1, lsl #18
_037FF590:
	cmp sl, #0
	beq _037FF5A0
	add r0, r4, #0x28
	bl SND_UpdateLfo
_037FF5A0:
	ldrb r0, [r4, #0x28]
	cmp r0, #0
	beq _037FF5CC
	cmp r0, #1
	beq _037FF5C0
	cmp r0, #2
	addeq r8, r8, sb
	b _037FF5D0
_037FF5C0:
	cmp r6, fp
	addgt r6, r6, sb
	b _037FF5D0
_037FF5CC:
	add r7, r7, sb
_037FF5D0:
	ldrsb r1, [r4, #0xa]
	ldrb r0, [r4, #4]
	add r8, r8, r1
	cmp r0, #0x7f
	mulne r0, r8, r0
	addne r0, r0, #0x40
	movne r8, r0, asr #7
	ldrsb r1, [r4, #0xb]
	ldrb r0, [r4, #2]
	add r8, r8, r1
	cmp r0, #3
	bne _037FF65C
	ldr r0, _037FF758 ; =0xFFFFFD2D
	cmp r6, r0
	bgt _037FF65C
	ldrb r0, [r4, #3]
	bic r0, r0, #0xf8
	orr r0, r0, #0x10
	strb r0, [r4, #3]
	ldr r3, [r4, #0x48]
	cmp r3, #0
	moveq r0, #0
	streqb r0, [r4, #0x22]
	beq _037FF644
	ldr r2, [r4, #0x4c]
	mov r0, r4
	mov r1, #1
	mov lr, pc
	bx r3
_037FF644:
	mov r0, #0
	strh r0, [r4, #0x24]
	ldrb r0, [r4, #3]
	bic r0, r0, #1
	strb r0, [r4, #3]
	b _037FF73C
_037FF65C:
	mov r0, r6
	bl SND_CalcChannelVolume
	mov r6, r0
	ldrh r0, [r4, #0x3c]
	mov r1, r7
	bl SND_CalcTimer
	ldrb r1, [r4, #1]
	cmp r1, #1
	ldreq r1, _037FF75C ; =0x0000FFFC
	andeq r0, r0, r1
	moveq r0, r0, lsl #0x10
	moveq r0, r0, lsr #0x10
	adds r8, r8, #0x40
	movmi r8, #0
	bmi _037FF6A0
	cmp r8, #0x7f
	movgt r8, #0x7f
_037FF6A0:
	ldrh r1, [r4, #0x24]
	cmp r6, r1
	beq _037FF6D4
	strh r6, [r4, #0x24]
	ldrb r1, [r4, #3]
	bic r2, r1, #0xf8
	mov r1, r1, lsl #0x18
	mov r1, r1, lsr #0x1b
	orr r1, r1, #8
	and r1, r1, #0xff
	mov r1, r1, lsl #0x1b
	orr r1, r2, r1, lsr #24
	strb r1, [r4, #3]
_037FF6D4:
	ldrh r1, [r4, #0x26]
	cmp r0, r1
	beq _037FF708
	strh r0, [r4, #0x26]
	ldrb r0, [r4, #3]
	bic r1, r0, #0xf8
	mov r0, r0, lsl #0x18
	mov r0, r0, lsr #0x1b
	orr r0, r0, #4
	and r0, r0, #0xff
	mov r0, r0, lsl #0x1b
	orr r0, r1, r0, lsr #24
	strb r0, [r4, #3]
_037FF708:
	ldrb r0, [r4, #0x23]
	cmp r8, r0
	beq _037FF73C
	strb r8, [r4, #0x23]
	ldrb r0, [r4, #3]
	bic r1, r0, #0xf8
	mov r0, r0, lsl #0x18
	mov r0, r0, lsr #0x1b
	orr r0, r0, #0x10
	and r0, r0, #0xff
	mov r0, r0, lsl #0x1b
	orr r0, r1, r0, lsr #24
	strb r0, [r4, #3]
_037FF73C:
	add r5, r5, #1
	cmp r5, #0x10
	blt _037FF3C0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_037FF750: .word SNDi_Work
_037FF754: .word SNDi_DecibelSquareTable
_037FF758: .word 0xFFFFFD2D
_037FF75C: .word 0x0000FFFC
	arm_func_end SND_ExChannelMain

	arm_func_start SND_StartExChannelPcm
SND_StartExChannelPcm: ; 0x037FF760
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0
	strb r0, [r4, #1]
	mov lr, r2
	add ip, r4, #0x38
	ldmia r1, {r0, r1, r2}
	stmia ip, {r0, r1, r2}
	mov r0, r4
	mov r1, r3
	str lr, [r4, #0x44]
	bl StartExChannel
	mov r0, #1
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end SND_StartExChannelPcm

	arm_func_start SND_StartExChannelPsg
SND_StartExChannelPsg: ; 0x037FF79C
	stmdb sp!, {r3, lr}
	ldrb r3, [r0]
	cmp r3, #8
	movlo r0, #0
	blo _037FF7DC
	cmp r3, #0xd
	movhi r0, #0
	bhi _037FF7DC
	mov r3, #1
	strb r3, [r0, #1]
	str r1, [r0, #0x44]
	ldr r3, _037FF7E4 ; =0x00001F46
	mov r1, r2
	strh r3, [r0, #0x3c]
	bl StartExChannel
	mov r0, #1
_037FF7DC:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FF7E4: .word 0x00001F46
	arm_func_end SND_StartExChannelPsg

	arm_func_start SND_StartExChannelNoise
SND_StartExChannelNoise: ; 0x037FF7E8
	stmdb sp!, {r3, lr}
	ldrb r2, [r0]
	cmp r2, #0xe
	movlo r0, #0
	blo _037FF820
	cmp r2, #0xf
	movhi r0, #0
	bhi _037FF820
	ldr r2, _037FF828 ; =0x00001F46
	mov r3, #2
	strb r3, [r0, #1]
	strh r2, [r0, #0x3c]
	bl StartExChannel
	mov r0, #1
_037FF820:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FF828: .word 0x00001F46
	arm_func_end SND_StartExChannelNoise

	arm_func_start SND_UpdateExChannelEnvelope
SND_UpdateExChannelEnvelope: ; 0x037FF82C
	cmp r1, #0
	beq _037FF8C4
	ldrb r1, [r0, #2]
	cmp r1, #3
	addls pc, pc, r1, lsl #2
	b _037FF8C4
_037FF844: ; jump table
	b _037FF854 ; case 0
	b _037FF87C ; case 1
	b _037FF8C4 ; case 2
	b _037FF8B4 ; case 3
_037FF854:
	ldr r2, [r0, #0x10]
	ldrb r1, [r0, #0x1c]
	rsb r2, r2, #0
	mul r1, r2, r1
	mov r1, r1, asr #8
	rsbs r1, r1, #0
	str r1, [r0, #0x10]
	moveq r1, #1
	streqb r1, [r0, #2]
	b _037FF8C4
_037FF87C:
	ldrb r2, [r0, #0x1d]
	ldr r1, _037FF8D0 ; =SNDi_DecibelSquareTable
	mov r2, r2, lsl #1
	ldrsh r3, [r1, r2]
	ldr r2, [r0, #0x10]
	ldrh r1, [r0, #0x1e]
	mov ip, r3, lsl #7
	sub r1, r2, r1
	str r1, [r0, #0x10]
	cmp r1, r3, lsl #7
	strle ip, [r0, #0x10]
	movle r1, #2
	strleb r1, [r0, #2]
	b _037FF8C4
_037FF8B4:
	ldr r2, [r0, #0x10]
	ldrh r1, [r0, #0x20]
	sub r1, r2, r1
	str r1, [r0, #0x10]
_037FF8C4:
	ldr r0, [r0, #0x10]
	mov r0, r0, asr #7
	bx lr
	.align 2, 0
_037FF8D0: .word SNDi_DecibelSquareTable
	arm_func_end SND_UpdateExChannelEnvelope

	arm_func_start SND_SetExChannelAttack
SND_SetExChannelAttack: ; 0x037FF8D4
	cmp r1, #0x6d
	ldrge r2, _037FF8F0 ; =_038071F0
	rsblt r1, r1, #0xff
	rsbge r1, r1, #0x7f
	ldrgeb r1, [r2, r1]
	strb r1, [r0, #0x1c]
	bx lr
	.align 2, 0
_037FF8F0: .word _038071F0
	arm_func_end SND_SetExChannelAttack

	arm_func_start SND_SetExChannelDecay
SND_SetExChannelDecay: ; 0x037FF8F4
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, r1
	bl CalcRelease
	strh r0, [r4, #0x1e]
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end SND_SetExChannelDecay

	arm_func_start SND_SetExChannelSustain
SND_SetExChannelSustain: ; 0x037FF910
	strb r1, [r0, #0x1d]
	bx lr
	arm_func_end SND_SetExChannelSustain

	arm_func_start SND_SetExChannelRelease
SND_SetExChannelRelease: ; 0x037FF918
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, r1
	bl CalcRelease
	strh r0, [r4, #0x20]
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end SND_SetExChannelRelease

	arm_func_start SND_ReleaseExChannel
SND_ReleaseExChannel: ; 0x037FF934
	mov r1, #3
	strb r1, [r0, #2]
	bx lr
	arm_func_end SND_ReleaseExChannel

	arm_func_start SND_IsExChannelActive
SND_IsExChannelActive: ; 0x037FF940
	ldrb r0, [r0, #3]
	mov r0, r0, lsl #0x1f
	mov r0, r0, lsr #0x1f
	bx lr
	arm_func_end SND_IsExChannelActive

	arm_func_start SND_AllocExChannel
SND_AllocExChannel: ; 0x037FF950
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r4, _037FFB08 ; =_03807E48
	mov r6, r1
	ldr r1, [r4, #4]
	mov r5, r3
	mvn r1, r1
	cmp r2, #0
	and r0, r0, r1
	ldreq r1, [r4]
	mov r4, #0
	mvneq r1, r1
	andeq r0, r0, r1
	ldr r3, _037FFB0C ; =_038071DC
	ldr r8, _037FFB10 ; =_038071E0
	mov sb, r4
	mvn r1, #0
	mov fp, #1
_037FF994:
	ldrb ip, [r8, sb]
	tst r0, fp, lsl ip
	beq _037FFA14
	ldr r2, _037FFB14 ; =SNDi_Work
	mov r7, #0x54
	mla sl, ip, r7, r2
	cmp r4, #0
	moveq r4, sl
	beq _037FFA14
	ldrb r7, [r4, #0x22]
	ldrb r2, [sl, #0x22]
	cmp r2, r7
	bhi _037FFA14
	bne _037FFA10
	ldrh r2, [r4, #0x24]
	ldrh r7, [sl, #0x24]
	mov ip, r2, lsl #0x18
	mov ip, ip, lsr #0x14
	ldrb r2, [r3, r2, asr #8]
	mov lr, r7, lsl #0x18
	mov r2, ip, asr r2
	mov ip, lr, lsr #0x14
	ldrb r7, [r3, r7, asr #8]
	cmp r2, ip, asr r7
	beq _037FFA04
	movlt r2, fp
	movge r2, r1
	b _037FFA08
_037FFA04:
	mov r2, #0
_037FFA08:
	cmp r2, #0
	bge _037FFA14
_037FFA10:
	mov r4, sl
_037FFA14:
	add sb, sb, #1
	cmp sb, #0x10
	blt _037FF994
	cmp r4, #0
	moveq r0, #0
	beq _037FFB00
	ldrb r0, [r4, #0x22]
	cmp r6, r0
	movlt r0, #0
	blt _037FFB00
	ldr r3, [r4, #0x48]
	cmp r3, #0
	beq _037FFA5C
	ldr r2, [r4, #0x4c]
	mov r0, r4
	mov r1, #0
	mov lr, pc
	bx r3
_037FFA5C:
	ldrb r0, [r4, #3]
	mov r7, #0
	bic r0, r0, #0xf8
	orr r1, r0, #0x10
	and r0, r1, #0xff
	bic r0, r0, #1
	strb r0, [r4, #3]
	str r7, [r4, #0x50]
	ldr r0, [sp, #0x28]
	str r5, [r4, #0x48]
	str r0, [r4, #0x4c]
	str r7, [r4, #0x34]
	strb r6, [r4, #0x22]
	mov r3, #0x7f
	strh r3, [r4, #0x24]
	ldrb r1, [r4, #3]
	mov r0, #0x3c
	bic r2, r1, #2
	and r1, r2, #0xff
	orr r1, r1, #4
	strb r1, [r4, #3]
	strb r0, [r4, #8]
	strb r0, [r4, #5]
	strb r3, [r4, #9]
	strb r7, [r4, #0xa]
	strh r7, [r4, #0xc]
	strh r7, [r4, #6]
	strh r7, [r4, #0xe]
	strb r7, [r4, #0xb]
	strb r3, [r4, #4]
	strh r7, [r4, #0x32]
	str r7, [r4, #0x18]
	str r7, [r4, #0x14]
	ldr r1, _037FFB18 ; =0x0000FFFF
	strb r7, [r4, #0x1c]
	strh r1, [r4, #0x1e]
	strb r3, [r4, #0x1d]
	add r0, r4, #0x28
	strh r1, [r4, #0x20]
	bl SND_InitLfoParam
	mov r0, r4
_037FFB00:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_037FFB08: .word _03807E48
_037FFB0C: .word _038071DC
_037FFB10: .word _038071E0
_037FFB14: .word SNDi_Work
_037FFB18: .word 0x0000FFFF
	arm_func_end SND_AllocExChannel

	arm_func_start SND_FreeExChannel
SND_FreeExChannel: ; 0x037FFB1C
	cmp r0, #0
	movne r1, #0
	strne r1, [r0, #0x48]
	strne r1, [r0, #0x4c]
	bx lr
	arm_func_end SND_FreeExChannel

	arm_func_start SND_StopUnlockedChannel
SND_StopUnlockedChannel: ; 0x037FFB30
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sb, #0
	ldr r7, _037FFBD8 ; =SNDi_Work
	ldr r4, _037FFBDC ; =_03807E48
	mov sl, r0
	mov r5, sb
	mov r6, #1
	mov fp, #0x54
	b _037FFBC0
_037FFB54:
	tst sl, #1
	beq _037FFBB8
	ldr r0, [r4, #4]
	mla r8, sb, fp, r7
	tst r0, r6, lsl sb
	bne _037FFBB8
	ldr r3, [r8, #0x48]
	cmp r3, #0
	beq _037FFB8C
	ldr r2, [r8, #0x4c]
	mov r0, r8
	mov r1, #0
	mov lr, pc
	bx r3
_037FFB8C:
	mov r0, sb
	mov r1, #0
	bl SND_StopChannel
	strb r5, [r8, #0x22]
	mov r0, r8
	bl SND_FreeExChannel
	ldrb r0, [r8, #3]
	bic r1, r0, #0xf8
	and r0, r1, #0xff
	bic r0, r0, #1
	strb r0, [r8, #3]
_037FFBB8:
	add sb, sb, #1
	mov sl, sl, lsr #1
_037FFBC0:
	cmp sb, #0x10
	bge _037FFBD0
	cmp sl, #0
	bne _037FFB54
_037FFBD0:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_037FFBD8: .word SNDi_Work
_037FFBDC: .word _03807E48
	arm_func_end SND_StopUnlockedChannel

	arm_func_start SND_LockChannel
SND_LockChannel: ; 0x037FFBE0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	mov r8, #0
	ldr r5, _037FFCB8 ; =SNDi_Work
	mov sb, r1
	mov r7, sl
	mov fp, r8
	mov r4, #1
	b _037FFC7C
_037FFC04:
	tst r7, #1
	beq _037FFC74
	ldr r0, _037FFCBC ; =_03807E48
	ldr r1, [r0, #4]
	mov r0, #0x54
	mla r6, r8, r0, r5
	tst r1, r4, lsl r8
	bne _037FFC74
	ldr r3, [r6, #0x48]
	cmp r3, #0
	beq _037FFC44
	ldr r2, [r6, #0x4c]
	mov r0, r6
	mov r1, #0
	mov lr, pc
	bx r3
_037FFC44:
	mov r0, r8
	mov r1, #0
	bl SND_StopChannel
	strb fp, [r6, #0x22]
	mov r0, r6
	bl SND_FreeExChannel
	ldrb r0, [r6, #3]
	bic r0, r0, #0xf8
	strb r0, [r6, #3]
	and r0, r0, #0xff
	bic r0, r0, #1
	strb r0, [r6, #3]
_037FFC74:
	add r8, r8, #1
	mov r7, r7, lsr #1
_037FFC7C:
	cmp r8, #0x10
	bge _037FFC8C
	cmp r7, #0
	bne _037FFC04
_037FFC8C:
	tst sb, #1
	ldrne r0, _037FFCBC ; =_03807E48
	ldrne r1, [r0]
	orrne r1, r1, sl
	strne r1, [r0]
	ldreq r0, _037FFCBC ; =_03807E48
	ldreq r1, [r0, #4]
	orreq r1, r1, sl
	streq r1, [r0, #4]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_037FFCB8: .word SNDi_Work
_037FFCBC: .word _03807E48
	arm_func_end SND_LockChannel

	arm_func_start SND_UnlockChannel
SND_UnlockChannel: ; 0x037FFCC0
	tst r1, #1
	ldreq r1, _037FFCF4 ; =_03807E48
	mvneq r0, r0
	ldreq r2, [r1, #4]
	andeq r0, r2, r0
	streq r0, [r1, #4]
	bxeq lr
	ldr r1, _037FFCF4 ; =_03807E48
	mvn r0, r0
	ldr r2, [r1]
	and r0, r2, r0
	str r0, [r1]
	bx lr
	.align 2, 0
_037FFCF4: .word _03807E48
	arm_func_end SND_UnlockChannel

	arm_func_start SND_GetLockedChannel
SND_GetLockedChannel: ; 0x037FFCF8
	tst r0, #1
	ldrne r0, _037FFD10 ; =_03807E48
	ldrne r0, [r0]
	ldreq r0, _037FFD10 ; =_03807E48
	ldreq r0, [r0, #4]
	bx lr
	.align 2, 0
_037FFD10: .word _03807E48
	arm_func_end SND_GetLockedChannel

	arm_func_start SND_InvalidateWave
SND_InvalidateWave: ; 0x037FFD14
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r5, _037FFD8C ; =SNDi_Work
	mov r6, #0
	mov r8, r0
	mov r7, r1
	mov r4, r6
	mov sb, #0x54
_037FFD30:
	mla r2, r6, sb, r5
	ldrb r1, [r2, #3]
	mov r0, r1, lsl #0x1f
	movs r0, r0, lsr #0x1f
	beq _037FFD74
	ldrb r0, [r2, #1]
	cmp r0, #0
	bne _037FFD74
	ldr r0, [r2, #0x44]
	cmp r8, r0
	cmpls r0, r7
	bhi _037FFD74
	bic r3, r1, #2
	mov r0, r6
	mov r1, r4
	strb r3, [r2, #3]
	bl SND_StopChannel
_037FFD74:
	add r0, r6, #1
	and r6, r0, #0xff
	cmp r6, #0x10
	blo _037FFD30
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_037FFD8C: .word SNDi_Work
	arm_func_end SND_InvalidateWave

	arm_func_start SND_InitLfoParam
SND_InitLfoParam: ; 0x037FFD90
	mov r2, #0
	strb r2, [r0]
	strb r2, [r0, #2]
	mov r1, #1
	strb r1, [r0, #3]
	mov r1, #0x10
	strb r1, [r0, #1]
	strh r2, [r0, #4]
	bx lr
	arm_func_end SND_InitLfoParam

	arm_func_start SND_UpdateLfo
SND_UpdateLfo: ; 0x037FFDB4
	ldrh r2, [r0, #6]
	ldrh r1, [r0, #4]
	cmp r2, r1
	addlo r1, r2, #1
	strloh r1, [r0, #6]
	bxlo lr
	ldrh r1, [r0, #8]
	ldrb r2, [r0, #1]
	add r1, r1, r2, lsl #6
	mov r3, r1, lsr #8
	b _037FFDE4
_037FFDE0:
	sub r3, r3, #0x80
_037FFDE4:
	cmp r3, #0x80
	bhs _037FFDE0
	ldrh r1, [r0, #8]
	add r1, r1, r2, lsl #6
	strh r1, [r0, #8]
	ldrh r1, [r0, #8]
	and r1, r1, #0xff
	strh r1, [r0, #8]
	ldrh r1, [r0, #8]
	orr r1, r1, r3, lsl #8
	strh r1, [r0, #8]
	bx lr
	arm_func_end SND_UpdateLfo

	arm_func_start SND_GetLfoValue
SND_GetLfoValue: ; 0x037FFE14
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldrb r0, [r4, #2]
	cmp r0, #0
	moveq r0, #0
	beq _037FFE5C
	ldrh r1, [r4, #6]
	ldrh r0, [r4, #4]
	cmp r1, r0
	movlo r0, #0
	blo _037FFE5C
	ldrh r0, [r4, #8]
	mov r0, r0, lsr #8
	bl SND_SinIdx
	ldrb r1, [r4, #2]
	ldrb r2, [r4, #3]
	mul r0, r1, r0
	mul r0, r2, r0
_037FFE5C:
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end SND_GetLfoValue

	arm_func_start CalcRelease
CalcRelease: ; 0x037FFE64
	stmdb sp!, {r3, lr}
	cmp r0, #0x7f
	ldreq r0, _037FFEB4 ; =0x0000FFFF
	beq _037FFEAC
	cmp r0, #0x7e
	moveq r0, #0x3c00
	beq _037FFEAC
	cmp r0, #0x32
	movlt r0, r0, lsl #1
	addlt r0, r0, #1
	movlt r0, r0, lsl #0x10
	movlt r0, r0, lsr #0x10
	blt _037FFEAC
	rsb r1, r0, #0x7e
	mov r0, #0x1e00
	bl _s32_div_f
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
_037FFEAC:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FFEB4: .word 0x0000FFFF
	arm_func_end CalcRelease

	arm_func_start StartExChannel
StartExChannel: ; 0x037FFEB8
	ldr r3, _037FFEEC ; =0xFFFE9680
	mov r2, #0
	str r3, [r0, #0x10]
	strb r2, [r0, #2]
	str r1, [r0, #0x34]
	strh r2, [r0, #0x30]
	strh r2, [r0, #0x2e]
	ldrb r1, [r0, #3]
	orr r2, r1, #2
	bic r1, r2, #1
	orr r1, r1, #1
	strb r1, [r0, #3]
	bx lr
	.align 2, 0
_037FFEEC: .word 0xFFFE9680
	arm_func_end StartExChannel
