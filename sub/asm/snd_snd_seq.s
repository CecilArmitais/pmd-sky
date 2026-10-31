	.include "asm/macros.inc"
	.include "asm/include/snd_snd_seq.inc"

	.text

	arm_func_start SND_SeqInit
SND_SeqInit: ; 0x037FFEF0
	stmdb sp!, {r3, lr}
	ldr r3, _037FFF4C ; =_038083B0
	mov lr, #0
	mov r0, #0x24
_037FFF00:
	mul r2, lr, r0
	ldrb r1, [r3, r2]
	add ip, r3, r2
	bic r1, r1, #1
	strb r1, [r3, r2]
	strb lr, [ip, #1]
	add lr, lr, #1
	cmp lr, #0x10
	blt _037FFF00
	ldr r1, _037FFF50 ; =_038085F0
	mov r2, #0
_037FFF2C:
	ldrb r0, [r1, r2, lsl #6]
	bic r0, r0, #1
	strb r0, [r1, r2, lsl #6]
	add r2, r2, #1
	cmp r2, #0x20
	blt _037FFF2C
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FFF4C: .word _038083B0
_037FFF50: .word _038085F0
	arm_func_end SND_SeqInit

	arm_func_start SND_SeqMain
SND_SeqMain: ; 0x037FFF54
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov r6, #0
	mov sb, r0
	mov r5, r6
_037FFF64:
	mov r0, #0x24
	mul r0, r5, r0
	ldr r2, _038000AC ; =_038083B0
	ldrb r1, [r2, r0]
	add r4, r2, r0
	mov r0, r1, lsl #0x1f
	movs r0, r0, lsr #0x1f
	beq _03800088
	mov r0, r1, lsl #0x1e
	movs r0, r0, lsr #0x1f
	beq _03800074
	cmp sb, #0
	beq _03800040
	mov r0, r1, lsl #0x1d
	movs r0, r0, lsr #0x1f
	bne _03800040
	mov r8, #0
	b _037FFFBC
_037FFFAC:
	ldrh r0, [r4, #0x1c]
	add r8, r8, #1
	sub r0, r0, #0xf0
	strh r0, [r4, #0x1c]
_037FFFBC:
	ldrh r0, [r4, #0x1c]
	cmp r0, #0xf0
	bhs _037FFFAC
	mov r7, #0
	mov sl, #1
	b _037FFFF8
_037FFFD4:
	mov r0, r4
	mov r1, sl
	bl PlayerSeqMain
	cmp r0, #0
	beq _037FFFF4
	mov r0, r4
	bl FinishPlayer
	b _03800000
_037FFFF4:
	add r7, r7, #1
_037FFFF8:
	cmp r7, r8
	blt _037FFFD4
_03800000:
	ldr r0, _038000B0 ; =_03807E6C
	ldr r2, [r0]
	cmp r2, #0
	beq _03800028
	ldrb r1, [r4, #1]
	mov r0, #0x24
	mla r2, r1, r0, r2
	ldr r0, [r2, #0x40]
	add r0, r0, r7
	str r0, [r2, #0x40]
_03800028:
	ldrh r2, [r4, #0x18]
	ldrh r1, [r4, #0x1a]
	ldrh r0, [r4, #0x1c]
	mul r1, r2, r1
	add r0, r0, r1, asr #8
	strh r0, [r4, #0x1c]
_03800040:
	mov r8, #0
	mov r7, #1
_03800048:
	mov r0, r4
	mov r1, r8
	bl GetPlayerTrack
	cmp r0, #0
	beq _03800068
	mov r1, r4
	mov r2, r7
	bl UpdateTrackChannel
_03800068:
	add r8, r8, #1
	cmp r8, #0x10
	blt _03800048
_03800074:
	ldrb r0, [r4]
	mov r0, r0, lsl #0x1f
	movs r0, r0, lsr #0x1f
	movne r0, #1
	orrne r6, r6, r0, lsl r5
_03800088:
	add r5, r5, #1
	cmp r5, #0x10
	blt _037FFF64
	ldr r0, _038000B0 ; =_03807E6C
	ldr r0, [r0]
	cmp r0, #0
	strne r6, [r0, #4]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	bx lr
	.align 2, 0
_038000AC: .word _038083B0
_038000B0: .word _03807E6C
	arm_func_end SND_SeqMain

	arm_func_start SND_PrepareSeq
SND_PrepareSeq: ; 0x038000B4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov sb, r0
	mov r0, #0x24
	mul r5, sb, r0
	ldr r6, _03800284 ; =_038083B0
	mov r8, r1
	ldrb r0, [r6, r5]
	mov r7, r2
	mov r0, r0, lsl #0x1f
	mov r4, r3
	add r5, r6, r5
	movs r0, r0, lsr #0x1f
	beq _038000F0
	mov r0, r5
	bl FinishPlayer
_038000F0:
	ldrb r1, [r5]
	mov r0, #0x78
	bic r1, r1, #4
	strb r1, [r5]
	str r4, [r5, #0x20]
	strh r0, [r5, #0x18]
	mov r0, #0x100
	strh r0, [r5, #0x1a]
	mov r0, #0xf0
	strh r0, [r5, #0x1c]
	mov r0, #0x7f
	strb r0, [r5, #5]
	mov r2, #0
	strh r2, [r5, #6]
	mov r0, #0x40
	strb r0, [r5, #4]
	mov r1, #0xff
_03800134:
	add r0, r5, r2
	add r2, r2, #1
	strb r1, [r0, #8]
	cmp r2, #0x10
	blt _03800134
	ldr r1, _03800288 ; =_03807E6C
	ldr r3, [r1]
	cmp r3, #0
	beq _03800194
	ldrb r2, [r5, #1]
	mov r0, #0x24
	mla r0, r2, r0, r3
	mov r6, #0
	str r6, [r0, #0x40]
	mvn r4, #0
	mov r0, #0x24
_03800174:
	ldr r2, [r1]
	ldrb r3, [r5, #1]
	mla r2, r3, r0, r2
	add r2, r2, r6, lsl #1
	add r6, r6, #1
	strh r4, [r2, #0x20]
	cmp r6, #0x10
	blt _03800174
_03800194:
	bl AllocTrack
	movs r4, r0
	bmi _0380027C
	ldr r0, _0380028C ; =_038085F0
	add r6, r0, r4, lsl #6
	mov r0, r6
	bl InitTrack
	str r8, [r6, #0x24]
	add r0, r8, r7
	str r0, [r6, #0x28]
	strb r4, [r5, #8]
	ldr r0, [r6, #0x28]
	bl InitCache
	mov r0, r6
	bl ReadByte
	cmp r0, #0xfe
	ldrne r0, [r6, #0x28]
	subne r0, r0, #1
	strne r0, [r6, #0x28]
	bne _03800248
	mov r0, r6
	bl ReadByte
	mov r4, r0
	mov r0, r6
	bl ReadByte
	orr r0, r4, r0, lsl #8
	mov r0, r0, lsl #0x10
	ldr r4, _0380028C ; =_038085F0
	mov r8, r0, lsr #0x11
	mov r7, #1
	b _03800240
_03800210:
	tst r8, #1
	beq _03800234
	bl AllocTrack
	movs r6, r0
	bmi _03800248
	add r0, r4, r6, lsl #6
	bl InitTrack
	add r0, r5, r7
	strb r6, [r0, #8]
_03800234:
	mov r0, r8, lsl #0xf
	add r7, r7, #1
	mov r8, r0, lsr #0x10
_03800240:
	cmp r8, #0
	bne _03800210
_03800248:
	ldrb r1, [r5]
	ldr r0, _03800288 ; =_03807E6C
	bic r1, r1, #1
	ldr r2, [r0]
	orr r1, r1, #1
	and r0, r1, #0xff
	bic r0, r0, #2
	strb r0, [r5]
	cmp r2, #0
	ldrne r1, [r2, #4]
	movne r0, #1
	orrne r0, r1, r0, lsl sb
	strne r0, [r2, #4]
_0380027C:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_03800284: .word _038083B0
_03800288: .word _03807E6C
_0380028C: .word _038085F0
	arm_func_end SND_PrepareSeq

	arm_func_start ReadByte
ReadByte: ; 0x03800290
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _038002E8 ; =_03807E50
	mov r5, r0
	ldr r4, [r5, #0x28]
	ldr r0, [r1, #4]
	cmp r4, r0
	blo _038002B8
	ldr r0, [r1, #8]
	cmp r4, r0
	blo _038002C0
_038002B8:
	mov r0, r4
	bl InitCache
_038002C0:
	ldr r0, _038002E8 ; =_03807E50
	ldr r1, [r5, #0x28]
	ldr r2, [r0, #4]
	ldr r0, _038002EC ; =_03807E5C
	sub r2, r4, r2
	ldrb r0, [r0, r2]
	add r1, r1, #1
	str r1, [r5, #0x28]
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_038002E8: .word _03807E50
_038002EC: .word _03807E5C
	arm_func_end ReadByte

	arm_func_start SND_StartPreparedSeq
SND_StartPreparedSeq: ; 0x038002F0
	mov r1, #0x24
	mul r1, r0, r1
	ldr r2, _0380030C ; =_038083B0
	ldrb r0, [r2, r1]
	orr r0, r0, #2
	strb r0, [r2, r1]
	bx lr
	.align 2, 0
_0380030C: .word _038083B0
	arm_func_end SND_StartPreparedSeq

	arm_func_start SND_StartSeq
SND_StartSeq: ; 0x03800310
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl SND_PrepareSeq
	mov r0, #0x24
	mul r1, r4, r0
	ldr r2, _0380033C ; =_038083B0
	ldrb r0, [r2, r1]
	orr r0, r0, #2
	strb r0, [r2, r1]
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_0380033C: .word _038083B0
	arm_func_end SND_StartSeq

	arm_func_start SND_StopSeq
SND_StopSeq: ; 0x03800340
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x24
	mul r1, r4, r0
	ldr r2, _03800394 ; =_038083B0
	ldrb r0, [r2, r1]
	mov r0, r0, lsl #0x1f
	movs r0, r0, lsr #0x1f
	beq _0380038C
	add r0, r2, r1
	bl FinishPlayer
	ldr r0, _03800398 ; =_03807E6C
	ldr r2, [r0]
	cmp r2, #0
	movne r0, #1
	ldrne r1, [r2, #4]
	mvnne r0, r0, lsl r4
	andne r0, r1, r0
	strne r0, [r2, #4]
_0380038C:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_03800394: .word _038083B0
_03800398: .word _03807E6C
	arm_func_end SND_StopSeq

	arm_func_start SND_PauseSeq
SND_PauseSeq: ; 0x0380039C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r2, #0x24
	mul r4, r0, r2
	ldr r5, _03800410 ; =_038083B0
	and r0, r1, #0xff
	ldrb r2, [r5, r4]
	mov r0, r0, lsl #0x1f
	bic r2, r2, #4
	orr r0, r2, r0, lsr #29
	strb r0, [r5, r4]
	cmp r1, #0
	beq _03800408
	mov r8, #0
	mov r6, #0x7f
_038003D4:
	mov r1, r8
	add r0, r5, r4
	bl GetPlayerTrack
	movs r7, r0
	beq _038003FC
	mov r2, r6
	add r1, r5, r4
	bl ReleaseTrackChannelAll
	mov r0, r7
	bl FreeTrackChannelAll
_038003FC:
	add r8, r8, #1
	cmp r8, #0x10
	blt _038003D4
_03800408:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_03800410: .word _038083B0
	arm_func_end SND_PauseSeq

	arm_func_start SND_SkipSeq
SND_SkipSeq: ; 0x03800414
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r3, _038004D8 ; =_038083B0
	mov r2, #0x24
	mla r6, r0, r2, r3
	mov r8, r1
	mov r7, #0
	mov r4, #0x7f
_03800430:
	mov r0, r6
	mov r1, r7
	bl GetPlayerTrack
	movs r5, r0
	beq _03800458
	mov r1, r6
	mov r2, r4
	bl ReleaseTrackChannelAll
	mov r0, r5
	bl FreeTrackChannelAll
_03800458:
	add r7, r7, #1
	cmp r7, #0x10
	blt _03800430
	bl sub_037FEFB4
	mov r4, #0
	mov r5, r4
	b _03800498
_03800474:
	mov r0, r6
	mov r1, r5
	bl PlayerSeqMain
	cmp r0, #0
	beq _03800494
	mov r0, r6
	bl FinishPlayer
	b _038004A0
_03800494:
	add r4, r4, #1
_03800498:
	cmp r4, r8
	blo _03800474
_038004A0:
	bl SND_StartIntervalTimer
	ldr r0, _038004DC ; =_03807E6C
	ldr r3, [r0]
	cmp r3, #0
	beq _038004D0
	ldrb r1, [r6, #1]
	mov r0, #0x24
	mul r2, r1, r0
	add r1, r3, #0x40
	ldr r0, [r1, r2]
	add r0, r0, r4
	str r0, [r1, r2]
_038004D0:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_038004D8: .word _038083B0
_038004DC: .word _03807E6C
	arm_func_end SND_SkipSeq

	arm_func_start SND_SetTrackMute
SND_SetTrackMute: ; 0x038004E0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r3, #0x24
	mul r4, r0, r3
	ldr r5, _03800548 ; =_038083B0
	mov r8, r1
	mov r7, r2
	mov r6, #0
	b _03800530
_03800500:
	tst r8, #1
	beq _03800528
	mov r1, r6
	add r0, r5, r4
	bl GetPlayerTrack
	cmp r0, #0
	beq _03800528
	mov r2, r7
	add r1, r5, r4
	bl SetTrackMute
_03800528:
	add r6, r6, #1
	mov r8, r8, lsr #1
_03800530:
	cmp r6, #0x10
	bge _03800540
	cmp r8, #0
	bne _03800500
_03800540:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_03800548: .word _038083B0
	arm_func_end SND_SetTrackMute

	arm_func_start SND_SetTrackAllocatableChannel
SND_SetTrackAllocatableChannel: ; 0x0380054C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r3, #0x24
	mul r4, r0, r3
	mov r0, r2, lsl #0x10
	ldr r5, _038005B8 ; =_038083B0
	mov r7, r1
	mov r6, #0
	mov r8, r0, lsr #0x10
	b _038005A0
_03800570:
	tst r7, #1
	beq _03800598
	mov r1, r6
	add r0, r5, r4
	bl GetPlayerTrack
	cmp r0, #0
	strneh r8, [r0, #0x1e]
	ldrneb r1, [r0]
	orrne r1, r1, #0x80
	strneb r1, [r0]
_03800598:
	add r6, r6, #1
	mov r7, r7, lsr #1
_038005A0:
	cmp r6, #0x10
	bge _038005B0
	cmp r7, #0
	bne _03800570
_038005B0:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_038005B8: .word _038083B0
	arm_func_end SND_SetTrackAllocatableChannel

	arm_func_start SND_InvalidateSeq
SND_InvalidateSeq: ; 0x038005BC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r6, _03800644 ; =_038083B0
	mov r7, #0
	mov sl, r0
	mov sb, r1
	mov fp, r7
	mov r4, #0x24
_038005D8:
	mul r5, r7, r4
	ldrb r0, [r6, r5]
	mov r0, r0, lsl #0x1f
	movs r0, r0, lsr #0x1f
	beq _03800630
	mov r8, fp
	b _03800628
_038005F4:
	mov r1, r8
	add r0, r6, r5
	bl GetPlayerTrack
	cmp r0, #0
	beq _03800624
	ldr r0, [r0, #0x28]
	cmp sl, r0
	cmpls r0, sb
	bhi _03800624
	add r0, r6, r5
	bl FinishPlayer
	b _03800630
_03800624:
	add r8, r8, #1
_03800628:
	cmp r8, #0x10
	blt _038005F4
_03800630:
	add r7, r7, #1
	cmp r7, #0x10
	blt _038005D8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_03800644: .word _038083B0
	arm_func_end SND_InvalidateSeq

	arm_func_start SND_InvalidateBank
SND_InvalidateBank: ; 0x03800648
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r4, _038006A0 ; =_038083B0
	mov r7, r0
	mov r6, r1
	mov r5, #0
	mov r8, #0x24
_03800660:
	mul r0, r5, r8
	ldrb r1, [r4, r0]
	add r0, r4, r0
	mov r1, r1, lsl #0x1f
	movs r1, r1, lsr #0x1f
	beq _0380068C
	ldr r1, [r0, #0x20]
	cmp r7, r1
	cmpls r1, r6
	bhi _0380068C
	bl FinishPlayer
_0380068C:
	add r5, r5, #1
	cmp r5, #0x10
	blt _03800660
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_038006A0: .word _038083B0
	arm_func_end SND_InvalidateBank

	arm_func_start SNDi_SetPlayerParam
SNDi_SetPlayerParam: ; 0x038006A4
	stmdb sp!, {r3, lr}
	ldr lr, _038006E4 ; =_038083B0
	mov ip, #0x24
	mla ip, r0, ip, lr
	cmp r3, #1
	beq _038006D0
	cmp r3, #2
	beq _038006D8
	cmp r3, #4
	streq r2, [ip, r1]
	b _038006DC
_038006D0:
	strb r2, [ip, r1]
	b _038006DC
_038006D8:
	strh r2, [ip, r1]
_038006DC:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_038006E4: .word _038083B0
	arm_func_end SNDi_SetPlayerParam

	arm_func_start SNDi_SetTrackParam
SNDi_SetTrackParam: ; 0x038006E8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r4, #0x24
	mul r5, r0, r4
	mov r8, r3
	mov r0, r8, lsl #0x10
	ldr r7, [sp, #0x28]
	mov sl, r1
	mov sb, r2
	mov r6, #0
	mov fp, r0, lsr #0x10
	and r4, r8, #0xff
	b _03800768
_03800718:
	tst sl, #1
	beq _03800760
	ldr r0, _03800780 ; =_038083B0
	mov r1, r6
	add r0, r0, r5
	bl GetPlayerTrack
	cmp r0, #0
	beq _03800760
	cmp r7, #1
	beq _03800754
	cmp r7, #2
	beq _0380075C
	cmp r7, #4
	streq r8, [r0, sb]
	b _03800760
_03800754:
	strb r4, [r0, sb]
	b _03800760
_0380075C:
	strh fp, [r0, sb]
_03800760:
	add r6, r6, #1
	mov sl, sl, lsr #1
_03800768:
	cmp r6, #0x10
	bge _03800778
	cmp sl, #0
	bne _03800718
_03800778:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_03800780: .word _038083B0
	arm_func_end SNDi_SetTrackParam

	arm_func_start InitCache
InitCache: ; 0x03800784
	ldr r1, _038007BC ; =_03807E50
	bic r2, r0, #3
	str r2, [r1, #4]
	add r0, r2, #0x10
	str r0, [r1, #8]
	ldr r0, [r2]
	str r0, [r1, #0xc]
	ldr r0, [r2, #4]
	str r0, [r1, #0x10]
	ldr r0, [r2, #8]
	str r0, [r1, #0x14]
	ldr r0, [r2, #0xc]
	str r0, [r1, #0x18]
	bx lr
	.align 2, 0
_038007BC: .word _03807E50
	arm_func_end InitCache

	arm_func_start Read24
Read24: ; 0x038007C0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl ReadByte
	mov r4, r0
	mov r0, r5
	bl ReadByte
	orr r4, r4, r0, lsl #8
	mov r0, r5
	bl ReadByte
	orr r0, r4, r0, lsl #16
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end Read24

	arm_func_start ReadArg
ReadArg: ; 0x038007F0
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r0
	mov r6, r1
	cmp r2, #4
	addls pc, pc, r2, lsl #2
	b _038008E4
_03800808: ; jump table
	b _0380081C ; case 0
	b _03800828 ; case 1
	b _03800848 ; case 2
	b _03800884 ; case 3
	b _03800868 ; case 4
_0380081C:
	bl ReadByte
	mov r5, r0
	b _038008E4
_03800828:
	bl ReadByte
	mov r5, r0
	mov r0, r4
	bl ReadByte
	orr r0, r5, r0, lsl #8
	mov r0, r0, lsl #0x10
	mov r5, r0, lsr #0x10
	b _038008E4
_03800848:
	mov r5, #0
_0380084C:
	mov r0, r4
	bl ReadByte
	and r1, r0, #0x7f
	tst r0, #0x80
	orr r5, r1, r5, lsl #7
	bne _0380084C
	b _038008E4
_03800868:
	bl ReadByte
	mov r1, r0
	mov r0, r6
	bl GetVariablePtr
	cmp r0, #0
	ldrnesh r5, [r0]
	b _038008E4
_03800884:
	bl ReadByte
	mov r5, r0
	mov r0, r4
	bl ReadByte
	orr r0, r5, r0, lsl #8
	mov r0, r0, lsl #0x10
	mov r1, r0, lsr #0x10
	mov r0, r4
	mov r5, r1, lsl #0x10
	bl ReadByte
	mov r6, r0
	mov r0, r4
	bl ReadByte
	orr r0, r6, r0, lsl #8
	mov r0, r0, lsl #0x10
	mov r4, r0, lsr #0x10
	bl SND_CalcRandom
	mov r1, r4, lsl #0x10
	mov r1, r1, asr #0x10
	sub r1, r1, r5, asr #16
	add r1, r1, #1
	mul r1, r0, r1
	mov r0, r1, asr #0x10
	add r5, r0, r5, asr #16
_038008E4:
	mov r0, r5
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	arm_func_end ReadArg

	arm_func_start InitTrack
InitTrack: ; 0x038008F0
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0
	str r0, [r4, #0x24]
	str r0, [r4, #0x28]
	ldrb r1, [r4]
	mov r2, #0xff
	orr r1, r1, #2
	bic ip, r1, #4
	strb r1, [r4]
	and r1, ip, #0xff
	bic r3, r1, #8
	strb ip, [r4]
	and r1, r3, #0xff
	bic ip, r1, #0x10
	strb r3, [r4]
	and r1, ip, #0xff
	bic r3, r1, #0x20
	and r1, r3, #0xff
	orr r1, r1, #0x40
	strb ip, [r4]
	bic r1, r1, #0x80
	strb r1, [r4]
	strb r0, [r4, #0x3b]
	strh r0, [r4, #2]
	mov r1, #0x40
	strb r1, [r4, #0x12]
	mov r1, #0x7f
	strb r1, [r4, #4]
	strb r1, [r4, #5]
	strh r0, [r4, #0xa]
	strb r0, [r4, #8]
	strb r0, [r4, #9]
	strb r0, [r4, #6]
	strh r0, [r4, #0xc]
	strb r2, [r4, #0xe]
	strb r2, [r4, #0xf]
	strb r2, [r4, #0x10]
	strb r2, [r4, #0x11]
	strb r1, [r4, #1]
	mov r1, #2
	strb r1, [r4, #7]
	mov r1, #0x3c
	strb r1, [r4, #0x14]
	strb r0, [r4, #0x15]
	strh r0, [r4, #0x16]
	strb r0, [r4, #0x13]
	add r0, r2, #0xff00
	strh r0, [r4, #0x1e]
	add r0, r4, #0x18
	bl SND_InitLfoParam
	mov r0, #0
	str r0, [r4, #0x20]
	str r0, [r4, #0x3c]
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end InitTrack

	arm_func_start StartTrack
StartTrack: ; 0x038009D0
	str r1, [r0, #0x24]
	add r1, r1, r2
	str r1, [r0, #0x28]
	bx lr
	arm_func_end StartTrack

	arm_func_start ReleaseTrackChannelAll
ReleaseTrackChannelAll: ; 0x038009E0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r2
	mov r4, r0
	mov r2, #0
	bl UpdateTrackChannel
	ldr r5, [r4, #0x3c]
	and r6, r7, #0xff
	mov r4, #1
	b _03800A38
_03800A04:
	mov r0, r5
	bl SND_IsExChannelActive
	cmp r0, #0
	beq _03800A34
	cmp r7, #0
	blt _03800A28
	mov r0, r5
	mov r1, r6
	bl SND_SetExChannelRelease
_03800A28:
	mov r0, r5
	strb r4, [r5, #0x22]
	bl SND_ReleaseExChannel
_03800A34:
	ldr r5, [r5, #0x50]
_03800A38:
	cmp r5, #0
	bne _03800A04
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	arm_func_end ReleaseTrackChannelAll

	arm_func_start FreeTrackChannelAll
FreeTrackChannelAll: ; 0x03800A48
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r4, [r5, #0x3c]
	b _03800A64
_03800A58:
	mov r0, r4
	bl SND_FreeExChannel
	ldr r4, [r4, #0x50]
_03800A64:
	cmp r4, #0
	bne _03800A58
	mov r0, #0
	str r0, [r5, #0x3c]
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end FreeTrackChannelAll

	arm_func_start GetPlayerTrack
GetPlayerTrack: ; 0x03800A7C
	cmp r1, #0xf
	movgt r0, #0
	bxgt lr
	add r0, r0, r1
	ldrb r1, [r0, #8]
	cmp r1, #0xff
	moveq r0, #0
	ldrne r0, _03800AA4 ; =_038085F0
	addne r0, r0, r1, lsl #6
	bx lr
	.align 2, 0
_03800AA4: .word _038085F0
	arm_func_end GetPlayerTrack

	arm_func_start ClosePlayerTrack
ClosePlayerTrack: ; 0x03800AA8
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r4, r1
	bl GetPlayerTrack
	movs r5, r0
	beq _03800AF4
	mov r1, r6
	mvn r2, #0
	bl ReleaseTrackChannelAll
	mov r0, r5
	bl FreeTrackChannelAll
	add ip, r6, #8
	ldrb r2, [ip, r4]
	ldr r3, _03800AFC ; =_038085F0
	mov r0, #0xff
	ldrb r1, [r3, r2, lsl #6]
	bic r1, r1, #1
	strb r1, [r3, r2, lsl #6]
	strb r0, [ip, r4]
_03800AF4:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_03800AFC: .word _038085F0
	arm_func_end ClosePlayerTrack

	arm_func_start FinishPlayer
FinishPlayer: ; 0x03800B00
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, #0
_03800B0C:
	mov r0, r5
	mov r1, r4
	bl ClosePlayerTrack
	add r4, r4, #1
	cmp r4, #0x10
	blt _03800B0C
	ldrb r0, [r5]
	bic r0, r0, #1
	strb r0, [r5]
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end FinishPlayer

	arm_func_start ChannelCallback
ChannelCallback: ; 0x03800B38
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r2
	cmp r1, #1
	bne _03800B58
	mov r1, #0
	strb r1, [r5, #0x22]
	bl SND_FreeExChannel
_03800B58:
	ldr r1, [r4, #0x3c]
	cmp r1, r5
	ldreq r0, [r5, #0x50]
	streq r0, [r4, #0x3c]
	beq _03800B90
	b _03800B84
_03800B70:
	cmp r0, r5
	ldreq r0, [r5, #0x50]
	streq r0, [r1, #0x50]
	beq _03800B90
	mov r1, r0
_03800B84:
	ldr r0, [r1, #0x50]
	cmp r0, #0
	bne _03800B70
_03800B90:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end ChannelCallback

	arm_func_start UpdateTrackChannel
UpdateTrackChannel: ; 0x03800B98
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	ldrb r0, [sl, #7]
	ldrb r6, [sl, #4]
	ldrb r3, [sl, #5]
	ldrb fp, [r1, #5]
	mov r5, r0, lsl #6
	mov r8, r3, lsl #1
	ldrb r4, [sl, #1]
	ldrsb r7, [sl, #6]
	mov sb, r6, lsl #1
	ldr r0, _03800CEC ; =_03806FDC
	mul r6, r7, r5
	mov r3, fp, lsl #1
	ldrsh sb, [r0, sb]
	ldrsh r7, [r0, r8]
	ldrsh r0, [r0, r3]
	add r8, sb, r7
	ldrsb r3, [sl, #8]
	cmp r4, #0x7f
	mulne r4, r3, r4
	addne r3, r4, #0x40
	mov r4, #0x8000
	ldrsh r5, [sl, #0xc]
	mov sb, r2
	add r2, r5, r6, asr #7
	ldrsh r7, [sl, #0xa]
	ldrsh r1, [r1, #6]
	ldrsb r5, [sl, #9]
	movne r3, r3, asr #7
	add r0, r0, r8
	rsb r4, r4, #0
	cmp r0, r4
	movlt r0, r4
	mov r4, #0x8000
	add r1, r7, r1
	rsb r4, r4, #0
	cmp r1, r4
	movlt r1, r4
	add r3, r3, r5
	mvn r4, #0x7f
	cmp r3, r4
	movlt r3, r4
	blt _03800C50
	cmp r3, #0x7f
	movgt r3, #0x7f
_03800C50:
	mov r0, r0, lsl #0x10
	mov r2, r2, lsl #0x10
	mov r3, r3, lsl #0x18
	mov r1, r1, lsl #0x10
	ldr r8, [sl, #0x3c]
	mov r6, r0, asr #0x10
	mov r5, r2, asr #0x10
	mov r4, r3, asr #0x18
	mov r7, r1, asr #0x10
	mov fp, #1
	b _03800CDC
_03800C7C:
	strh r7, [r8, #6]
	ldrb r0, [r8, #2]
	cmp r0, #3
	beq _03800CD8
	strh r6, [r8, #0xc]
	strh r5, [r8, #0xe]
	strb r4, [r8, #0xb]
	ldrb r0, [sl, #1]
	strb r0, [r8, #4]
	ldrh r0, [sl, #0x18]
	strh r0, [r8, #0x28]
	ldrh r0, [sl, #0x1a]
	strh r0, [r8, #0x2a]
	ldrh r0, [sl, #0x1c]
	strh r0, [r8, #0x2c]
	ldr r0, [r8, #0x34]
	cmp r0, #0
	bne _03800CD8
	cmp sb, #0
	beq _03800CD8
	mov r0, r8
	strb fp, [r8, #0x22]
	bl SND_ReleaseExChannel
_03800CD8:
	ldr r8, [r8, #0x50]
_03800CDC:
	cmp r8, #0
	bne _03800C7C
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_03800CEC: .word _03806FDC
	arm_func_end UpdateTrackChannel

	arm_func_start PlayerSeqMain
PlayerSeqMain: ; 0x03800CF0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x24
	mov r2, #0
	str r2, [sp, #0x10]
	str r1, [sp, #8]
	mov r7, r0
	mov sl, r2
_03800D0C:
	mov r0, r7
	mov r1, sl
	bl GetPlayerTrack
	movs r8, r0
	ldrne r0, [r8, #0x28]
	cmpne r0, #0
	beq _0380180C
	ldr r0, [r8, #0x3c]
	b _03800D68
_03800D30:
	ldr r1, [r0, #0x34]
	cmp r1, #0
	subgt r1, r1, #1
	strgt r1, [r0, #0x34]
	ldrb r1, [r0, #3]
	mov r1, r1, lsl #0x1d
	movs r1, r1, lsr #0x1f
	bne _03800D64
	ldr r2, [r0, #0x14]
	ldr r1, [r0, #0x18]
	cmp r2, r1
	addlt r1, r2, #1
	strlt r1, [r0, #0x14]
_03800D64:
	ldr r0, [r0, #0x50]
_03800D68:
	cmp r0, #0
	bne _03800D30
	ldrb r1, [r8]
	mov r0, r1, lsl #0x1b
	movs r0, r0, lsr #0x1f
	beq _03800D98
	ldr r0, [r8, #0x3c]
	cmp r0, #0
	movne r0, #0
	bne _038017F0
	bic r0, r1, #0x10
	strb r0, [r8]
_03800D98:
	ldr r0, [r8, #0x20]
	cmp r0, #0
	subgt r0, r0, #1
	strgt r0, [r8, #0x20]
	cmpgt r0, #0
	movgt r0, #0
	bgt _038017F0
	ldr r0, [r8, #0x28]
	bl InitCache
	ldr r0, _03801834 ; =0x0000FFFF
	sub fp, r0, #0x10000
	b _038017D0
_03800DC8:
	mov r0, r8
	mov sb, #0
	mov r4, #1
	bl ReadByte
	mov r6, r0
	cmp r6, #0xa2
	bne _03800DFC
	mov r0, r8
	bl ReadByte
	mov r6, r0
	ldrb r0, [r8]
	mov r0, r0, lsl #0x19
	mov r4, r0, lsr #0x1f
_03800DFC:
	cmp r6, #0xa0
	bne _03800E18
	mov r0, r8
	bl ReadByte
	mov r6, r0
	mov r5, #3
	mov sb, #1
_03800E18:
	cmp r6, #0xa1
	bne _03800E34
	mov r0, r8
	bl ReadByte
	mov r6, r0
	mov r5, #4
	mov sb, #1
_03800E34:
	tst r6, #0x80
	bne _038010B8
	mov r0, r8
	bl ReadByte
	cmp sb, #0
	str r0, [sp, #0xc]
	movne r2, r5
	moveq r2, #2
	mov r0, r8
	mov r1, r7
	bl ReadArg
	cmp r4, #0
	mov r4, r0
	ldrsb r0, [r8, #0x13]
	add sb, r6, r0
	beq _038017D0
	cmp sb, #0
	movlt sb, #0
	blt _03800E88
	cmp sb, #0x7f
	movgt sb, #0x7f
_03800E88:
	ldrb r1, [r8]
	mov r0, r1, lsl #0x1d
	movs r0, r0, lsr #0x1f
	bne _0380108C
	ldr r0, [sp, #8]
	cmp r0, #0
	beq _0380108C
	mov r0, r1, lsl #0x1c
	mov r6, #0
	movs r0, r0, lsr #0x1f
	ldrne r6, [r8, #0x3c]
	cmpne r6, #0
	strneb sb, [r6, #8]
	ldrne r0, [sp, #0xc]
	strneb r0, [r6, #9]
	cmp r6, #0
	bne _03800FBC
	ldr r0, [r7, #0x20]
	ldrh r1, [r8, #2]
	mov r2, sb
	add r3, sp, #0x16
	bl SND_ReadInstData
	cmp r0, #0
	beq _0380108C
	ldrb r0, [sp, #0x16]
	cmp r0, #4
	addls pc, pc, r0, lsl #2
	b _0380108C
_03800EF8: ; jump table
	b _0380108C ; case 0
	b _03800F0C ; case 1
	b _03800F14 ; case 2
	b _03800F1C ; case 3
	b _03800F0C ; case 4
_03800F0C:
	ldr r1, _03801834 ; =0x0000FFFF
	b _03800F20
_03800F14:
	mov r1, #0x3f00
	b _03800F20
_03800F1C:
	mov r1, #0xc000
_03800F20:
	ldrh r0, [r8, #0x1e]
	ldr r3, _03801838 ; =ChannelCallback
	str r8, [sp]
	ldrb r2, [r8]
	and r0, r1, r0
	mov r2, r2, lsl #0x18
	ldrb r6, [r7, #4]
	ldrb r1, [r8, #0x12]
	mov r2, r2, lsr #0x1f
	add r1, r6, r1
	bl SND_AllocExChannel
	movs r6, r0
	beq _0380108C
	ldrb r0, [r8]
	mov r0, r0, lsl #0x1c
	movs r0, r0, lsr #0x1f
	movne r3, fp
	bne _03800F74
	cmp r4, #0
	movgt r3, r4
	movle r3, fp
_03800F74:
	ldr r2, [sp, #0xc]
	ldr r1, [r7, #0x20]
	mov r0, r6
	str r1, [sp]
	add r1, sp, #0x16
	str r1, [sp, #4]
	mov r1, sb
	bl SND_NoteOn
	cmp r0, #0
	bne _03800FB0
	mov r0, #0
	strb r0, [r6, #0x22]
	mov r0, r6
	bl SND_FreeExChannel
	b _0380108C
_03800FB0:
	ldr r0, [r8, #0x3c]
	str r0, [r6, #0x50]
	str r6, [r8, #0x3c]
_03800FBC:
	ldrb r1, [r8, #0xe]
	cmp r1, #0xff
	beq _03800FD0
	mov r0, r6
	bl SND_SetExChannelAttack
_03800FD0:
	ldrb r1, [r8, #0xf]
	cmp r1, #0xff
	beq _03800FE4
	mov r0, r6
	bl SND_SetExChannelDecay
_03800FE4:
	ldrb r1, [r8, #0x10]
	cmp r1, #0xff
	beq _03800FF8
	mov r0, r6
	bl SND_SetExChannelSustain
_03800FF8:
	ldrb r1, [r8, #0x11]
	cmp r1, #0xff
	beq _0380100C
	mov r0, r6
	bl SND_SetExChannelRelease
_0380100C:
	ldrsh r0, [r8, #0x16]
	strh r0, [r6, #0x32]
	ldrb r0, [r8]
	mov r0, r0, lsl #0x1a
	movs r0, r0, lsr #0x1f
	beq _0380103C
	ldrsh r1, [r6, #0x32]
	ldrb r0, [r8, #0x14]
	sub r0, r0, sb
	mov r0, r0, lsl #0x16
	add r0, r1, r0, asr #16
	strh r0, [r6, #0x32]
_0380103C:
	ldrb r0, [r8, #0x15]
	cmp r0, #0
	bne _03801068
	cmp r4, #0
	movgt r0, r4
	movle r0, fp
	str r0, [r6, #0x18]
	ldrb r0, [r6, #3]
	bic r0, r0, #4
	strb r0, [r6, #3]
	b _03801084
_03801068:
	mul r1, r0, r0
	ldrsh r0, [r6, #0x32]
	cmp r0, #0
	rsblt r0, r0, #0
	mul r0, r1, r0
	mov r0, r0, asr #0xb
	str r0, [r6, #0x18]
_03801084:
	mov r0, #0
	str r0, [r6, #0x14]
_0380108C:
	strb sb, [r8, #0x14]
	ldrb r0, [r8]
	mov r0, r0, lsl #0x1e
	movs r0, r0, lsr #0x1f
	beq _038017D0
	str r4, [r8, #0x20]
	cmp r4, #0
	ldreqb r0, [r8]
	orreq r0, r0, #0x10
	streqb r0, [r8]
	b _038017D0
_038010B8:
	and r0, r6, #0xf0
	cmp r0, #0xc0
	bgt _038010EC
	bge _03801234
	cmp r0, #0x90
	bgt _038010E0
	bge _03801158
	cmp r0, #0x80
	beq _03801110
	b _038017D0
_038010E0:
	cmp r0, #0xb0
	beq _038014E4
	b _038017D0
_038010EC:
	cmp r0, #0xe0
	bgt _03801104
	bge _03801490
	cmp r0, #0xd0
	beq _03801234
	b _038017D0
_03801104:
	cmp r0, #0xf0
	beq _0380172C
	b _038017D0
_03801110:
	cmp sb, #0
	movne r2, r5
	moveq r2, #2
	mov r0, r8
	mov r1, r7
	bl ReadArg
	cmp r4, #0
	beq _038017D0
	cmp r6, #0x80
	beq _03801144
	cmp r6, #0x81
	beq _0380114C
	b _038017D0
_03801144:
	str r0, [r8, #0x20]
	b _038017D0
_0380114C:
	cmp r0, #0x10000
	strlth r0, [r8, #2]
	b _038017D0
_03801158:
	cmp r6, #0x93
	beq _03801174
	cmp r6, #0x94
	beq _038011D4
	cmp r6, #0x95
	beq _038011F0
	b _038017D0
_03801174:
	mov r0, r8
	bl ReadByte
	mov r6, r0
	mov r0, r8
	bl Read24
	cmp r4, #0
	mov sb, r0
	beq _038017D0
	mov r1, r6
	mov r0, r7
	bl GetPlayerTrack
	movs r4, r0
	cmpne r4, r8
	beq _038017D0
	mov r1, r7
	mov r2, fp
	bl ReleaseTrackChannelAll
	mov r0, r4
	bl FreeTrackChannelAll
	mov r0, r4
	mov r2, sb
	ldr r1, [r8, #0x24]
	bl StartTrack
	b _038017D0
_038011D4:
	mov r0, r8
	bl Read24
	cmp r4, #0
	ldrne r1, [r8, #0x24]
	addne r0, r1, r0
	strne r0, [r8, #0x28]
	b _038017D0
_038011F0:
	mov r0, r8
	bl Read24
	cmp r4, #0
	beq _038017D0
	ldrb r1, [r8, #0x3b]
	cmp r1, #3
	bhs _038017D0
	add r1, r8, r1, lsl #2
	ldr r2, [r8, #0x28]
	str r2, [r1, #0x2c]
	ldrb r1, [r8, #0x3b]
	add r1, r1, #1
	strb r1, [r8, #0x3b]
	ldr r1, [r8, #0x24]
	add r0, r1, r0
	str r0, [r8, #0x28]
	b _038017D0
_03801234:
	cmp sb, #0
	movne r2, r5
	moveq r2, #0
	mov r0, r8
	mov r1, r7
	bl ReadArg
	cmp r4, #0
	strb r0, [sp, #0x14]
	beq _038017D0
	sub r1, r6, #0xc0
	cmp r1, #0x17
	addls pc, pc, r1, lsl #2
	b _038017D0
_03801268: ; jump table
	b _03801460 ; case 0
	b _038012C8 ; case 1
	b _038012E0 ; case 2
	b _03801448 ; case 3
	b _03801454 ; case 4
	b _038012EC ; case 5
	b _038012F8 ; case 6
	b _03801304 ; case 7
	b _038013C4 ; case 8
	b _0380140C ; case 9
	b _0380132C ; case 10
	b _03801338 ; case 11
	b _03801344 ; case 12
	b _03801350 ; case 13
	b _0380142C ; case 14
	b _03801320 ; case 15
	b _0380135C ; case 16
	b _03801368 ; case 17
	b _03801374 ; case 18
	b _03801380 ; case 19
	b _0380138C ; case 20
	b _038012D4 ; case 21
	b _03801470 ; case 22
	b _038013F8 ; case 23
_038012C8:
	and r0, r0, #0xff
	strb r0, [r8, #4]
	b _038017D0
_038012D4:
	and r0, r0, #0xff
	strb r0, [r8, #5]
	b _038017D0
_038012E0:
	and r0, r0, #0xff
	strb r0, [r7, #5]
	b _038017D0
_038012EC:
	and r0, r0, #0xff
	strb r0, [r8, #7]
	b _038017D0
_038012F8:
	and r0, r0, #0xff
	strb r0, [r8, #0x12]
	b _038017D0
_03801304:
	and r0, r0, #0xff
	mov r0, r0, lsl #0x1f
	ldrb r1, [r8]
	bic r1, r1, #2
	orr r0, r1, r0, lsr #30
	strb r0, [r8]
	b _038017D0
_03801320:
	and r0, r0, #0xff
	strb r0, [r8, #0x15]
	b _038017D0
_0380132C:
	and r0, r0, #0xff
	strb r0, [r8, #0x1a]
	b _038017D0
_03801338:
	and r0, r0, #0xff
	strb r0, [r8, #0x19]
	b _038017D0
_03801344:
	and r0, r0, #0xff
	strb r0, [r8, #0x18]
	b _038017D0
_03801350:
	and r0, r0, #0xff
	strb r0, [r8, #0x1b]
	b _038017D0
_0380135C:
	and r0, r0, #0xff
	strb r0, [r8, #0xe]
	b _038017D0
_03801368:
	and r0, r0, #0xff
	strb r0, [r8, #0xf]
	b _038017D0
_03801374:
	and r0, r0, #0xff
	strb r0, [r8, #0x10]
	b _038017D0
_03801380:
	and r0, r0, #0xff
	strb r0, [r8, #0x11]
	b _038017D0
_0380138C:
	ldrb r1, [r8, #0x3b]
	cmp r1, #3
	bhs _038017D0
	add r2, r8, r1, lsl #2
	and r1, r0, #0xff
	ldr r0, [r8, #0x28]
	str r0, [r2, #0x2c]
	ldrb r0, [r8, #0x3b]
	add r0, r8, r0
	strb r1, [r0, #0x38]
	ldrb r0, [r8, #0x3b]
	add r0, r0, #1
	strb r0, [r8, #0x3b]
	b _038017D0
_038013C4:
	and r0, r0, #0xff
	mov r1, r0, lsl #0x1f
	ldrb r2, [r8]
	mov r0, r8
	bic r2, r2, #8
	orr r1, r2, r1, lsr #28
	strb r1, [r8]
	mov r1, r7
	mov r2, fp
	bl ReleaseTrackChannelAll
	mov r0, r8
	bl FreeTrackChannelAll
	b _038017D0
_038013F8:
	and r2, r0, #0xff
	mov r0, r8
	mov r1, r7
	bl SetTrackMute
	b _038017D0
_0380140C:
	and r1, r0, #0xff
	ldrsb r0, [r8, #0x13]
	add r0, r1, r0
	strb r0, [r8, #0x14]
	ldrb r0, [r8]
	orr r0, r0, #0x20
	strb r0, [r8]
	b _038017D0
_0380142C:
	and r0, r0, #0xff
	mov r0, r0, lsl #0x1f
	ldrb r1, [r8]
	bic r1, r1, #0x20
	orr r0, r1, r0, lsr #26
	strb r0, [r8]
	b _038017D0
_03801448:
	ldrsb r0, [sp, #0x14]
	strb r0, [r8, #0x13]
	b _038017D0
_03801454:
	ldrsb r0, [sp, #0x14]
	strb r0, [r8, #6]
	b _038017D0
_03801460:
	and r0, r0, #0xff
	sub r0, r0, #0x40
	strb r0, [r8, #8]
	b _038017D0
_03801470:
	ldr r1, _0380183C ; =_03807E50
	ldr r1, [r1]
	cmp r1, #0
	beq _038017D0
	and r1, r0, #0xff
	mov r0, r7
	bl GetVariablePtr
	b _038017D0
_03801490:
	cmp sb, #0
	movne r2, r5
	moveq r2, #1
	mov r0, r8
	mov r1, r7
	bl ReadArg
	mov r0, r0, lsl #0x10
	cmp r4, #0
	mov r0, r0, asr #0x10
	beq _038017D0
	cmp r6, #0xe0
	beq _038014DC
	cmp r6, #0xe1
	beq _038014D4
	cmp r6, #0xe3
	streqh r0, [r8, #0x16]
	b _038017D0
_038014D4:
	strh r0, [r7, #0x18]
	b _038017D0
_038014DC:
	strh r0, [r8, #0x1c]
	b _038017D0
_038014E4:
	mov r0, r8
	bl ReadByte
	cmp sb, #0
	movne r2, r5
	mov sb, r0
	moveq r2, #1
	mov r0, r8
	mov r1, r7
	bl ReadArg
	mov r0, r0, lsl #0x10
	mov r1, sb
	mov sb, r0, asr #0x10
	mov r0, r7
	bl GetVariablePtr
	cmp r4, #0
	mov r4, r0
	cmpne r4, #0
	beq _038017D0
	sub r0, r6, #0xb0
	cmp r0, #0xd
	addls pc, pc, r0, lsl #2
	b _038017D0
_0380153C: ; jump table
	b _03801574 ; case 0
	b _0380157C ; case 1
	b _0380158C ; case 2
	b _0380159C ; case 3
	b _038015AC ; case 4
	b _038015C8 ; case 5
	b _038015EC ; case 6
	b _038017D0 ; case 7
	b _03801624 ; case 8
	b _03801650 ; case 9
	b _0380167C ; case 10
	b _038016A8 ; case 11
	b _038016D4 ; case 12
	b _03801700 ; case 13
_03801574:
	strh sb, [r4]
	b _038017D0
_0380157C:
	ldrsh r0, [r4]
	add r0, r0, sb
	strh r0, [r4]
	b _038017D0
_0380158C:
	ldrsh r0, [r4]
	sub r0, r0, sb
	strh r0, [r4]
	b _038017D0
_0380159C:
	ldrsh r0, [r4]
	mul r1, r0, sb
	strh r1, [r4]
	b _038017D0
_038015AC:
	cmp sb, #0
	beq _038017D0
	mov r1, sb
	ldrsh r0, [r4]
	bl _s32_div_f
	strh r0, [r4]
	b _038017D0
_038015C8:
	cmp sb, #0
	ldrgesh r0, [r4]
	movge r0, r0, lsl sb
	strgeh r0, [r4]
	ldrltsh r1, [r4]
	rsblt r0, sb, #0
	movlt r0, r1, asr r0
	strlth r0, [r4]
	b _038017D0
_038015EC:
	cmp sb, #0
	rsblt r0, sb, #0
	movlt r0, r0, lsl #0x10
	mov r6, #0
	movlt sb, r0, asr #0x10
	movlt r6, #1
	bl SND_CalcRandom
	add r1, sb, #1
	mul r1, r0, r1
	mov r0, r1, asr #0x10
	cmp r6, #0
	rsbne r0, r0, #0
	strh r0, [r4]
	b _038017D0
_03801624:
	ldrsh r0, [r4]
	ldrb r1, [r8]
	cmp r0, sb
	moveq r0, #1
	movne r0, #0
	and r0, r0, #0xff
	mov r0, r0, lsl #0x1f
	bic r1, r1, #0x40
	orr r0, r1, r0, lsr #25
	strb r0, [r8]
	b _038017D0
_03801650:
	ldrsh r0, [r4]
	ldrb r1, [r8]
	cmp r0, sb
	movge r0, #1
	movlt r0, #0
	and r0, r0, #0xff
	mov r0, r0, lsl #0x1f
	bic r1, r1, #0x40
	orr r0, r1, r0, lsr #25
	strb r0, [r8]
	b _038017D0
_0380167C:
	ldrsh r0, [r4]
	ldrb r1, [r8]
	cmp r0, sb
	movgt r0, #1
	movle r0, #0
	and r0, r0, #0xff
	mov r0, r0, lsl #0x1f
	bic r1, r1, #0x40
	orr r0, r1, r0, lsr #25
	strb r0, [r8]
	b _038017D0
_038016A8:
	ldrsh r0, [r4]
	ldrb r1, [r8]
	cmp r0, sb
	movle r0, #1
	movgt r0, #0
	and r0, r0, #0xff
	mov r0, r0, lsl #0x1f
	bic r1, r1, #0x40
	orr r0, r1, r0, lsr #25
	strb r0, [r8]
	b _038017D0
_038016D4:
	ldrsh r0, [r4]
	ldrb r1, [r8]
	cmp r0, sb
	movlt r0, #1
	movge r0, #0
	and r0, r0, #0xff
	mov r0, r0, lsl #0x1f
	bic r1, r1, #0x40
	orr r0, r1, r0, lsr #25
	strb r0, [r8]
	b _038017D0
_03801700:
	ldrsh r0, [r4]
	ldrb r1, [r8]
	cmp r0, sb
	movne r0, #1
	moveq r0, #0
	and r0, r0, #0xff
	mov r0, r0, lsl #0x1f
	bic r1, r1, #0x40
	orr r0, r1, r0, lsr #25
	strb r0, [r8]
	b _038017D0
_0380172C:
	cmp r4, #0
	beq _038017D0
	sub r0, r6, #0xfc
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _038017D0
_03801744: ; jump table
	b _0380177C ; case 0
	b _03801754 ; case 1
	b _038017D0 ; case 2
	b _038017C8 ; case 3
_03801754:
	ldrb r0, [r8, #0x3b]
	cmp r0, #0
	beq _038017D0
	sub r0, r0, #1
	strb r0, [r8, #0x3b]
	and r0, r0, #0xff
	add r0, r8, r0, lsl #2
	ldr r0, [r0, #0x2c]
	str r0, [r8, #0x28]
	b _038017D0
_0380177C:
	ldrb r0, [r8, #0x3b]
	cmp r0, #0
	beq _038017D0
	add r1, r8, r0
	ldrb r0, [r1, #0x37]
	cmp r0, #0
	beq _038017B0
	sub r0, r0, #1
	ands r0, r0, #0xff
	ldreqb r0, [r8, #0x3b]
	subeq r0, r0, #1
	streqb r0, [r8, #0x3b]
	beq _038017D0
_038017B0:
	strb r0, [r1, #0x37]
	ldrb r0, [r8, #0x3b]
	add r0, r8, r0, lsl #2
	ldr r0, [r0, #0x28]
	str r0, [r8, #0x28]
	b _038017D0
_038017C8:
	mvn r0, #0
	b _038017F0
_038017D0:
	ldr r0, [r8, #0x20]
	cmp r0, #0
	bne _038017EC
	ldrb r0, [r8]
	mov r0, r0, lsl #0x1b
	movs r0, r0, lsr #0x1f
	beq _03800DC8
_038017EC:
	mov r0, #0
_038017F0:
	cmp r0, #0
	moveq r0, #1
	streq r0, [sp, #0x10]
	beq _0380180C
	mov r0, r7
	mov r1, sl
	bl ClosePlayerTrack
_0380180C:
	add sl, sl, #1
	cmp sl, #0x10
	blt _03800D0C
	ldr r0, [sp, #0x10]
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_03801834: .word 0x0000FFFF
_03801838: .word ChannelCallback
_0380183C: .word _03807E50
	arm_func_end PlayerSeqMain

	arm_func_start GetVariablePtr
GetVariablePtr: ; 0x03801840
	ldr r2, _03801880 ; =_03807E6C
	ldr r3, [r2]
	cmp r3, #0
	moveq r0, #0
	bxeq lr
	cmp r1, #0x10
	addge r2, r3, #0x260
	subge r0, r1, #0x10
	addge r0, r2, r0, lsl #1
	bxge lr
	ldrb r2, [r0, #1]
	add r3, r3, #0x20
	mov r0, #0x24
	mla r0, r2, r0, r3
	add r0, r0, r1, lsl #1
	bx lr
	.align 2, 0
_03801880: .word _03807E6C
	arm_func_end GetVariablePtr

	arm_func_start AllocTrack
AllocTrack: ; 0x03801884
	ldr ip, _038018C4 ; =_038085F0
	mov r0, #0
	b _038018B4
_03801890:
	ldrb r1, [ip, r0, lsl #6]
	mov r3, r0, lsl #6
	mov r2, r1, lsl #0x1f
	movs r2, r2, lsr #0x1f
	biceq r1, r1, #1
	orreq r1, r1, #1
	streqb r1, [ip, r3]
	bxeq lr
	add r0, r0, #1
_038018B4:
	cmp r0, #0x20
	blt _03801890
	mvn r0, #0
	bx lr
	.align 2, 0
_038018C4: .word _038085F0
	arm_func_end AllocTrack

	arm_func_start SetTrackMute
SetTrackMute: ; 0x038018C8
	stmdb sp!, {r4, lr}
	mov r4, r0
	cmp r2, #3
	addls pc, pc, r2, lsl #2
	b _03801940
_038018DC: ; jump table
	b _038018EC ; case 0
	b _038018FC ; case 1
	b _0380190C ; case 2
	b _03801924 ; case 3
_038018EC:
	ldrb r0, [r4]
	bic r0, r0, #4
	strb r0, [r4]
	b _03801940
_038018FC:
	ldrb r0, [r4]
	orr r0, r0, #4
	strb r0, [r4]
	b _03801940
_0380190C:
	ldrb r3, [r4]
	mvn r2, #0
	orr r3, r3, #4
	strb r3, [r4]
	bl ReleaseTrackChannelAll
	b _03801940
_03801924:
	ldrb r3, [r4]
	mov r2, #0x7f
	orr r3, r3, #4
	strb r3, [r4]
	bl ReleaseTrackChannelAll
	mov r0, r4
	bl FreeTrackChannelAll
_03801940:
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end SetTrackMute
