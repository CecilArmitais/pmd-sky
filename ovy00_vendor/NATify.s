	.include "asm/macros.inc"
	.include "include/NATify.inc"

	.text

	arm_func_start GetLocalIP_Gsi
GetLocalIP_Gsi: ; 0x02310E50
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, #0
	bl getlocalhost
	movs r6, r0
	moveq r0, r7
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r4, _02310EB0 ; =0x0100007F
	mov r5, r7
_02310E70:
	ldr r0, [r6, #0xc]
	ldr r0, [r0, r5, lsl #2]
	cmp r0, #0
	beq _02310EA8
	ldr r1, [r0]
	cmp r1, r4
	beq _02310EA0
	mov r7, r1
	bl IsPrivateIP
	cmp r0, #0
	movne r0, r7
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
_02310EA0:
	add r5, r5, #1
	b _02310E70
_02310EA8:
	mov r0, r7
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02310EB0: .word 0x0100007F
	arm_func_end GetLocalIP_Gsi

	arm_func_start GetLocalPort_Gsi
GetLocalPort_Gsi: ; 0x02310EB4
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	mov r3, #8
	add r1, sp, #4
	add r2, sp, #0
	str r3, [sp]
	bl getsockname
	mvn r1, #0
	cmp r0, r1
	moveq r0, #0
	ldrneh r0, [sp, #6]
	add sp, sp, #0xc
	ldmia sp!, {pc}
	arm_func_end GetLocalPort_Gsi

	arm_func_start OutputMapping
OutputMapping: ; 0x02310EE8
	bx lr
	arm_func_end OutputMapping

	arm_func_start Think_NN
Think_NN: ; 0x02310EEC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x68
	ldr r2, _02311220 ; =ov00_02328E4C
	mov r6, #8
	ldr r3, [r2, #0xc]
	str r6, [sp, #0x10]
	mov r5, r0
	cmp r3, #0
	ldrne r0, [r2, #8]
	mov r4, r1
	cmpne r0, #0
	ldrne r0, [r2, #4]
	cmpne r0, #0
	ldrne r0, [r2, #0x18]
	cmpne r0, #0
	ldrne r0, [r2]
	cmpne r0, #0
	ldrne r0, [r2, #0x10]
	cmpne r0, #0
	ldrne r0, [r2, #0x14]
	cmpne r0, #0
	addne sp, sp, #0x68
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	mvn r0, #0
	cmp r5, r0
	beq _02311214
	mov r0, r5
	bl CanReceiveOnSocket
	cmp r0, #0
	beq _02311214
_02310F68:
	add r0, sp, #0x14
	str r0, [sp]
	add r6, sp, #0x10
	ldr r1, _02311224 ; =ov00_02328E98
	mov r0, r5
	mov r2, #0x200
	mov r3, #0
	str r6, [sp, #4]
	bl recvfrom
	mov r7, r0
	mvn r0, #0
	cmp r7, r0
	beq _02311214
	ldr r0, _02311224 ; =ov00_02328E98
	ldr r1, _02311228 ; =NNMagicData
	mov r2, #6
	bl memcmp
	cmp r0, #0
	addne sp, sp, #0x68
	movne r0, #1
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r6, _02311224 ; =ov00_02328E98
	cmp r7, #0x15
	ldrb r0, [r6, #7]
	addlt sp, sp, #0x68
	movlt r0, #1
	ldmltia sp!, {r4, r5, r6, r7, r8, pc}
	cmp r0, #2
	bne _0231106C
	add r3, sp, #0x1c
	mov r2, #0xa
_02310FE4:
	ldrb r1, [r6]
	ldrb r0, [r6, #1]
	add r6, r6, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _02310FE4
	ldrb r0, [r6]
	strb r0, [r3]
	ldrb r0, [sp, #0x28]
	cmp r0, #1
	beq _0231102C
	cmp r0, #2
	beq _0231103C
	cmp r0, #3
	beq _02311054
	b _023111F8
_0231102C:
	ldr r0, _02311220 ; =ov00_02328E4C
	mov r1, #1
	str r1, [r0, #0xc]
	b _023111F8
_0231103C:
	mov r1, #0
	ldr r0, _02311220 ; =ov00_02328E4C
	str r1, [r4, #0x80]
	mov r1, #1
	str r1, [r0, #8]
	b _023111F8
_02311054:
	mov r1, #0
	ldr r0, _02311220 ; =ov00_02328E4C
	str r1, [r4, #0x84]
	mov r1, #1
	str r1, [r0, #4]
	b _023111F8
_0231106C:
	cmp r0, #0xb
	bne _023111F8
	add r3, sp, #0x1c
	mov r2, #0xa
_0231107C:
	ldrb r1, [r6]
	ldrb r0, [r6, #1]
	add r6, r6, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _0231107C
	ldrb r0, [r6]
	strb r0, [r3]
	ldr r3, [sp, #0x24]
	mov r1, r3, lsr #0x18
	mov r0, r3, lsr #8
	mov r2, r3, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	mov r3, r3, lsl #0x18
	orr r0, r1, r0
	and r2, r2, #0xff0000
	and r1, r3, #0xff000000
	orr r0, r2, r0
	orr r0, r1, r0
	str r0, [sp, #0x24]
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _02311130
_023110E4: ; jump table
	b _023110F4 ; case 0
	b _02311114 ; case 1
	b _02311124 ; case 2
	b _02311104 ; case 3
_023110F4:
	ldr r0, _02311220 ; =ov00_02328E4C
	mov r1, #1
	str r1, [r0, #0x18]
	b _02311130
_02311104:
	ldr r0, _02311220 ; =ov00_02328E4C
	mov r1, #1
	str r1, [r0]
	b _02311130
_02311114:
	ldr r0, _02311220 ; =ov00_02328E4C
	mov r1, #1
	str r1, [r0, #0x10]
	b _02311130
_02311124:
	ldr r0, _02311220 ; =ov00_02328E4C
	mov r1, #1
	str r1, [r0, #0x14]
_02311130:
	bl GetLocalIP_Gsi
	ldr r1, [sp, #0x24]
	add r1, r4, r1, lsl #4
	str r0, [r1, #0x94]
	mov r0, r5
	bl GetLocalPort_Gsi
	mov r6, r0
	mov r0, r5
	bl GetLocalPort_Gsi
	mov r2, r6, asr #8
	mov r1, r0, lsl #8
	ldr r0, [sp, #0x24]
	and r2, r2, #0xff
	and r1, r1, #0xff00
	orr r1, r2, r1
	add r0, r4, r0, lsl #4
	strh r1, [r0, #0x98]
	add r6, sp, #0x2b
	add r2, sp, #0x2f
	ldrb r3, [r6]
	add r0, sp, #0xc
	ldrb r8, [r6, #1]
	ldrb r7, [r6, #2]
	ldrb r6, [r6, #3]
	strb r3, [r0]
	ldrb ip, [r2]
	add lr, sp, #8
	ldrb r3, [r2, #1]
	ldr r1, [sp, #0x24]
	strb r8, [r0, #1]
	strb r7, [r0, #2]
	strb r6, [r0, #3]
	add r0, r4, r1, lsl #4
	ldr r2, [sp, #0xc]
	strb ip, [lr]
	strb r3, [lr, #1]
	str r2, [r0, #0x9c]
	ldrh r2, [sp, #8]
	ldr r0, [sp, #0x24]
	add r1, r4, #0x94
	mov r3, r2, asr #8
	mov r2, r2, lsl #8
	and r3, r3, #0xff
	and r2, r2, #0xff00
	orr r2, r3, r2
	add r0, r4, r0, lsl #4
	strh r2, [r0, #0xa0]
	ldr r0, [sp, #0x24]
	add r0, r1, r0, lsl #4
	bl OutputMapping
_023111F8:
	mvn r0, #0
	cmp r5, r0
	beq _02311214
	mov r0, r5
	bl CanReceiveOnSocket
	cmp r0, #0
	bne _02310F68
_02311214:
	mov r0, #1
	add sp, sp, #0x68
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02311220: .word ov00_02328E4C
_02311224: .word ov00_02328E98
_02311228: .word NNMagicData
	arm_func_end Think_NN

	arm_func_start NatifyThink
NatifyThink: ; 0x0231122C
	ldr ip, _02311234 ; =Think_NN
	bx ip
	.align 2, 0
_02311234: .word Think_NN
	arm_func_end NatifyThink

	arm_func_start DetermineNatType
DetermineNatType: ; 0x02311238
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r0, #6
	str r0, [r6, #0x8c]
	mov r0, #4
	str r0, [r6, #0x88]
	mov r0, #1
	str r0, [r6, #0xd4]
	ldr r1, [r6, #0x9c]
	cmp r1, #0
	ldrne r0, [r6, #0xac]
	cmpne r0, #0
	ldrne r0, [r6, #0xbc]
	cmpne r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r4, [r6, #0x84]
	cmp r4, #0
	ldreq r0, [r6, #0x80]
	cmpeq r0, #0
	ldreq r0, [r6, #0x94]
	cmpeq r1, r0
	moveq r0, #0
	streq r0, [r6, #0x8c]
	beq _023113DC
	ldr r0, [r6, #0x94]
	cmp r1, r0
	moveq r0, #1
	streq r0, [r6, #0x8c]
	beq _023113DC
	ldr r5, [r6, #0x80]
	cmp r5, #0
	cmpeq r4, #0
	bne _023112EC
	ldrh r1, [r6, #0xc0]
	ldrh r0, [r6, #0xb0]
	sub r0, r1, r0
	bl abs
	cmp r0, #1
	blt _023112EC
	mov r0, #5
	str r0, [r6, #0x8c]
	mov r0, #0
	str r0, [r6, #0x88]
	b _023113DC
_023112EC:
	cmp r5, #0
	beq _02311328
	cmp r4, #0
	bne _02311328
	ldrh r1, [r6, #0xc0]
	ldrh r0, [r6, #0xb0]
	sub r0, r1, r0
	bl abs
	cmp r0, #1
	blt _02311328
	mov r0, #5
	str r0, [r6, #0x8c]
	mov r0, #2
	str r0, [r6, #0x88]
	b _023113DC
_02311328:
	cmp r5, #0
	bne _02311364
	cmp r4, #0
	beq _02311364
	ldrh r1, [r6, #0xc0]
	ldrh r0, [r6, #0xb0]
	sub r0, r1, r0
	bl abs
	cmp r0, #1
	blt _02311364
	mov r0, #5
	str r0, [r6, #0x8c]
	mov r0, #3
	str r0, [r6, #0x88]
	b _023113DC
_02311364:
	cmp r5, #0
	cmpne r4, #0
	beq _0231139C
	ldrh r1, [r6, #0xc0]
	ldrh r0, [r6, #0xb0]
	sub r0, r1, r0
	bl abs
	cmp r0, #1
	blt _0231139C
	mov r0, #5
	str r0, [r6, #0x8c]
	mov r0, #1
	str r0, [r6, #0x88]
	b _023113DC
_0231139C:
	cmp r4, #0
	movne r0, #4
	strne r0, [r6, #0x8c]
	bne _023113DC
	cmp r5, #0
	beq _023113C4
	cmp r4, #0
	moveq r0, #3
	streq r0, [r6, #0x8c]
	beq _023113DC
_023113C4:
	cmp r5, #0
	cmpeq r4, #0
	moveq r0, #2
	streq r0, [r6, #0x8c]
	movne r0, #6
	strne r0, [r6, #0x8c]
_023113DC:
	ldrh r3, [r6, #0x98]
	ldrh r2, [r6, #0xa0]
	cmp r2, r3
	ldreqh r1, [r6, #0xb0]
	ldreqh r0, [r6, #0xa8]
	cmpeq r1, r0
	ldreqh r1, [r6, #0xc0]
	ldreqh r0, [r6, #0xb8]
	cmpeq r1, r0
	moveq r0, #1
	streq r0, [r6, #0x90]
	beq _02311460
	ldrh r1, [r6, #0xb0]
	cmp r2, r1
	ldreqh r0, [r6, #0xc0]
	cmpeq r1, r0
	moveq r0, #2
	streq r0, [r6, #0x90]
	beq _02311460
	cmp r2, r3
	ldreqh r0, [r6, #0xc0]
	subeq r0, r0, r1
	cmpeq r0, #1
	moveq r0, #4
	streq r0, [r6, #0x90]
	beq _02311460
	ldrh r0, [r6, #0xc0]
	sub r0, r0, r1
	cmp r0, #1
	moveq r0, #3
	streq r0, [r6, #0x90]
	movne r0, #0
	strne r0, [r6, #0x90]
_02311460:
	ldrh r1, [r6, #0xd0]
	cmp r1, #0
	ldrneh r0, [r6, #0xa0]
	cmpne r0, r1
	movne r0, #0
	strne r0, [r6, #0xd4]
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DetermineNatType
