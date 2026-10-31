	.include "asm/macros.inc"
	.include "asm/include/snd_snd_bank.inc"

	.text

	arm_func_start SND_ReadInstData
SND_ReadInstData: ; 0x03801948
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r7, r1
	mov r6, r0
	mov r5, r2
	mov r4, r3
	movmi r0, #0
	bmi _03801AC0
	bl sub_037FEFE4
	ldr r0, [r6, #0x38]
	cmp r7, r0
	blo _03801980
	bl sub_037FEFE8
	mov r0, #0
	b _03801AC0
_03801980:
	add r0, r6, r7, lsl #2
	ldr r1, [r0, #0x3c]
	and r0, r1, #0xff
	strb r1, [r4]
	cmp r0, #0x11
	mov r1, r1, lsr #8
	addls pc, pc, r0, lsl #2
	b _03801AAC
_038019A0: ; jump table
	b _03801AAC ; case 0
	b _038019E8 ; case 1
	b _038019E8 ; case 2
	b _038019E8 ; case 3
	b _038019E8 ; case 4
	b _038019E8 ; case 5
	b _03801AAC ; case 6
	b _03801AAC ; case 7
	b _03801AAC ; case 8
	b _03801AAC ; case 9
	b _03801AAC ; case 10
	b _03801AAC ; case 11
	b _03801AAC ; case 12
	b _03801AAC ; case 13
	b _03801AAC ; case 14
	b _03801AAC ; case 15
	b _03801A08 ; case 16
	b _03801A58 ; case 17
_038019E8:
	add r3, r6, r1
	add r2, r4, #2
	mov r1, #5
_038019F4:
	ldrh r0, [r3], #2
	subs r1, r1, #1
	strh r0, [r2], #2
	bne _038019F4
	b _03801AB8
_03801A08:
	ldrb r0, [r6, r1]
	add r2, r6, r1
	ldrb r1, [r2, #1]
	cmp r5, r0
	blt _03801A24
	cmp r5, r1
	ble _03801A30
_03801A24:
	bl sub_037FEFE8
	mov r0, #0
	b _03801AC0
_03801A30:
	sub r1, r5, r0
	mov r0, #0xc
	mla r0, r1, r0, r2
	add r2, r0, #2
	mov r1, #6
_03801A44:
	ldrh r0, [r2], #2
	subs r1, r1, #1
	strh r0, [r4], #2
	bne _03801A44
	b _03801AB8
_03801A58:
	add r2, r6, r1
	mov r1, #0
	b _03801A7C
_03801A64:
	add r1, r1, #1
	cmp r1, #8
	blt _03801A7C
	bl sub_037FEFE8
	mov r0, #0
	b _03801AC0
_03801A7C:
	ldrb r0, [r2, r1]
	cmp r5, r0
	bgt _03801A64
	mov r0, #0xc
	mla r0, r1, r0, r2
	add r2, r0, #8
	mov r1, #6
_03801A98:
	ldrh r0, [r2], #2
	subs r1, r1, #1
	strh r0, [r4], #2
	bne _03801A98
	b _03801AB8
_03801AAC:
	bl sub_037FEFE8
	mov r0, #0
	b _03801AC0
_03801AB8:
	bl sub_037FEFE8
	mov r0, #1
_03801AC0:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	arm_func_end SND_ReadInstData

	arm_func_start SND_GetWaveDataAddress
SND_GetWaveDataAddress: ; 0x03801AC8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl sub_037FEFE4
	add r0, r5, r4, lsl #2
	ldr r4, [r0, #0x3c]
	cmp r4, #0
	beq _03801AF4
	cmp r4, #0x2000000
	addlo r4, r5, r4
	b _03801AF8
_03801AF4:
	mov r4, #0
_03801AF8:
	bl sub_037FEFE8
	mov r0, r4
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end SND_GetWaveDataAddress

	arm_func_start SND_NoteOn
SND_NoteOn: ; 0x03801B08
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r5, [sp, #0x24]
	mov sb, r0
	ldrb r4, [r5, #0xa]
	ldrb r0, [r5]
	cmp r4, #0xff
	mov r6, r3
	mov r8, r1
	mov r7, r2
	mvneq r6, #0
	moveq r4, #0
	cmp r0, #4
	addls pc, pc, r0, lsl #2
	b _03801BE8
_03801B40: ; jump table
	b _03801BE8 ; case 0
	b _03801B54 ; case 1
	b _03801BC4 ; case 2
	b _03801BD8 ; case 3
	b _03801B54 ; case 4
_03801B54:
	cmp r0, #1
	bne _03801B98
	ldr r2, [sp, #0x20]
	ldrh r0, [r5, #4]
	ldrh r1, [r5, #2]
	add r0, r2, r0, lsl #3
	ldr r0, [r0, #0x18]
	cmp r0, #0
	moveq r1, #0
	beq _03801BA4
	ldr r2, [r0, #0x38]
	cmp r1, r2
	movhs r1, #0
	bhs _03801BA4
	bl SND_GetWaveDataAddress
	mov r1, r0
	b _03801BA4
_03801B98:
	ldrh r1, [r5, #4]
	ldrh r0, [r5, #2]
	orr r1, r0, r1, lsl #16
_03801BA4:
	cmp r1, #0
	moveq r0, #0
	beq _03801BEC
	mov r0, sb
	mov r3, r6
	add r2, r1, #0xc
	bl SND_StartExChannelPcm
	b _03801BEC
_03801BC4:
	ldrh r1, [r5, #2]
	mov r0, sb
	mov r2, r6
	bl SND_StartExChannelPsg
	b _03801BEC
_03801BD8:
	mov r0, sb
	mov r1, r6
	bl SND_StartExChannelNoise
	b _03801BEC
_03801BE8:
	mov r0, #0
_03801BEC:
	cmp r0, #0
	moveq r0, #0
	beq _03801C48
	strb r8, [sb, #8]
	ldrb r1, [r5, #6]
	mov r0, sb
	strb r1, [sb, #5]
	strb r7, [sb, #9]
	ldrb r1, [r5, #7]
	bl SND_SetExChannelAttack
	ldrb r1, [r5, #8]
	mov r0, sb
	bl SND_SetExChannelDecay
	ldrb r1, [r5, #9]
	mov r0, sb
	bl SND_SetExChannelSustain
	mov r0, sb
	mov r1, r4
	bl SND_SetExChannelRelease
	ldrb r1, [r5, #0xb]
	mov r0, #1
	sub r1, r1, #0x40
	strb r1, [sb, #0xa]
_03801C48:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	arm_func_end SND_NoteOn
