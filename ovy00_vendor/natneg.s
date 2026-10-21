	.include "asm/macros.inc"
	.include "include/natneg.inc"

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
	ldr r1, _02311228 ; =ov00_0231BF24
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
_02311228: .word ov00_0231BF24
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

	arm_func_start FindNegotiatorForCookie
FindNegotiatorForCookie: ; 0x02311480
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _023114E4 ; =ov00_02329098
	mov r6, r0
	ldr r0, [r1]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r5, #0
	bl ArrayLength
	cmp r0, #0
	ble _023114DC
	ldr r4, _023114E4 ; =ov00_02329098
_023114B0:
	ldr r0, [r4]
	mov r1, r5
	bl ArrayNth
	ldr r1, [r0, #8]
	cmp r1, r6
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, [r4]
	add r5, r5, #1
	bl ArrayLength
	cmp r5, r0
	blt _023114B0
_023114DC:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_023114E4: .word ov00_02329098
	arm_func_end FindNegotiatorForCookie

	arm_func_start AddNegotiator
AddNegotiator: ; 0x023114E8
	stmdb sp!, {lr}
	sub sp, sp, #0x54
	mov r0, #0
	add ip, sp, #0
	mov r1, r0
	mov r2, r0
	mov r3, r0
	stmia ip!, {r0, r1, r2, r3}
	stmia ip!, {r0, r1, r2, r3}
	stmia ip!, {r0, r1, r2, r3}
	stmia ip!, {r0, r1, r2, r3}
	stmia ip!, {r0, r1, r2, r3}
	ldr r1, _02311574 ; =ov00_02329098
	str r0, [ip]
	ldr r0, [r1]
	cmp r0, #0
	bne _02311540
	mov r0, #0x54
	mov r1, #4
	bl ArrayNew
	ldr r1, _02311574 ; =ov00_02329098
	str r0, [r1]
_02311540:
	ldr r0, _02311574 ; =ov00_02329098
	add r1, sp, #0
	ldr r0, [r0]
	bl ArrayAppend
	ldr r0, _02311574 ; =ov00_02329098
	ldr r0, [r0]
	bl ArrayLength
	ldr r2, _02311574 ; =ov00_02329098
	sub r1, r0, #1
	ldr r0, [r2]
	bl ArrayNth
	add sp, sp, #0x54
	ldmia sp!, {pc}
	.align 2, 0
_02311574: .word ov00_02329098
	arm_func_end AddNegotiator

	arm_func_start RemoveNegotiator
RemoveNegotiator: ; 0x02311578
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _023115DC ; =ov00_02329098
	mov r6, r0
	ldr r0, [r1]
	mov r5, #0
	bl ArrayLength
	cmp r0, #0
	ldmleia sp!, {r4, r5, r6, pc}
	ldr r4, _023115DC ; =ov00_02329098
_0231159C:
	ldr r0, [r4]
	mov r1, r5
	bl ArrayNth
	cmp r6, r0
	bne _023115C4
	ldr r0, _023115DC ; =ov00_02329098
	mov r1, r5
	ldr r0, [r0]
	bl ArrayRemoveAt_Gsi
	ldmia sp!, {r4, r5, r6, pc}
_023115C4:
	ldr r0, [r4]
	add r5, r5, #1
	bl ArrayLength
	cmp r5, r0
	blt _0231159C
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_023115DC: .word ov00_02329098
	arm_func_end RemoveNegotiator

	arm_func_start NNFreeNegotiateList
NNFreeNegotiateList: ; 0x023115E0
	stmdb sp!, {r3, lr}
	ldr r0, _02311608 ; =ov00_02329098
	ldr r0, [r0]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl ArrayFree
	ldr r0, _02311608 ; =ov00_02329098
	mov r1, #0
	str r1, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02311608: .word ov00_02329098
	arm_func_end NNFreeNegotiateList

	arm_func_start CheckMagic
CheckMagic: ; 0x0231160C
	stmdb sp!, {r3, lr}
	ldr r1, _0231162C ; =ov00_0231BF24
	mov r2, #6
	bl memcmp
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_0231162C: .word ov00_0231BF24
	arm_func_end CheckMagic

	arm_func_start SendPacket
SendPacket: ; 0x02311630
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x10
	mov ip, r2, asr #8
	mov r2, r2, lsl #8
	str r1, [sp, #0xc]
	mov r1, r3
	and r3, ip, #0xff
	and r2, r2, #0xff00
	orr r2, r3, r2
	mov lr, #2
	strh r2, [sp, #0xa]
	add r3, sp, #8
	strb lr, [sp, #9]
	str r3, [sp]
	mov ip, #8
	ldr r2, [sp, #0x18]
	mov r3, #0
	str ip, [sp, #4]
	bl sendto
	add sp, sp, #0x10
	ldmia sp!, {r3, pc}
	arm_func_end SendPacket

	arm_func_start GetLocalIP_NN
GetLocalIP_NN: ; 0x02311684
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, #0
	bl getlocalhost
	movs r6, r0
	moveq r0, r7
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r4, _023116E4 ; =0x0100007F
	mov r5, r7
_023116A4:
	ldr r0, [r6, #0xc]
	ldr r0, [r0, r5, lsl #2]
	cmp r0, #0
	beq _023116DC
	ldr r1, [r0]
	cmp r1, r4
	beq _023116D4
	mov r7, r1
	bl IsPrivateIP
	cmp r0, #0
	movne r0, r7
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
_023116D4:
	add r5, r5, #1
	b _023116A4
_023116DC:
	mov r0, r7
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_023116E4: .word 0x0100007F
	arm_func_end GetLocalIP_NN

	arm_func_start GetLocalPort_NN
GetLocalPort_NN: ; 0x023116E8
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
	arm_func_end GetLocalPort_NN

	arm_func_start SendReportPacket
SendReportPacket: ; 0x0231171C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x50
	ldr r1, _02311858 ; =ov00_0231BF24
	mov r2, #3
	ldrb sb, [r1]
	ldrb r8, [r1, #1]
	add sl, sp, #4
	ldrb r7, [r1, #2]
	ldrb r6, [r1, #3]
	ldrb r5, [r1, #4]
	ldrb r3, [r1, #5]
	mov r1, #0xd
	strb r5, [sl, #4]
	mov r4, r0
	strb sb, [sl]
	strb r8, [sl, #1]
	strb r7, [sl, #2]
	strb r6, [sl, #3]
	strb r2, [sp, #0xa]
	strb r1, [sp, #0xb]
	strb r3, [sl, #5]
	ldr r3, [r4, #8]
	add r5, sp, #0x13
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
	ldr r1, _0231185C ; =ov00_0231BF18
	str r0, [sp, #0xc]
	ldr r0, [r4, #0xc]
	ldrb lr, [r1]
	strb r0, [sp, #0x11]
	ldr r0, [r4, #0x44]
	ldrb ip, [r1, #1]
	cmp r0, #0
	ldr r0, _02311860 ; =ov00_023290A0
	ldrb r3, [r1, #2]
	ldrb r2, [r1, #3]
	moveq r6, #1
	movne r6, #0
	ldrb sl, [r0]
	add r1, sp, #0x17
	ldrb sb, [r0, #1]
	ldrb r8, [r0, #2]
	ldrb r7, [r0, #3]
	ldr r0, _02311864 ; =ov00_02328804
	strb r6, [sp, #0x12]
	strb lr, [r5]
	strb ip, [r5, #1]
	strb r3, [r5, #2]
	strb r2, [r5, #3]
	strb sl, [r1]
	strb sb, [r1, #1]
	strb r8, [r1, #2]
	strb r7, [r1, #3]
	bl strlen
	cmp r0, #0
	beq _02311830
	ldr r1, _02311864 ; =ov00_02328804
	add r0, sp, #0x1b
	mov r2, #0x32
	bl memcpy
_02311830:
	mov r0, #0x49
	str r0, [sp]
	ldr r1, _02311868 ; =ov00_02329098
	ldr r0, [r4]
	ldr r1, [r1, #0x28]
	ldr r2, _0231186C ; =0x00006CFD
	add r3, sp, #4
	bl SendPacket
	add sp, sp, #0x50
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_02311858: .word ov00_0231BF24
_0231185C: .word ov00_0231BF18
_02311860: .word ov00_023290A0
_02311864: .word ov00_02328804
_02311868: .word ov00_02329098
_0231186C: .word 0x00006CFD
	arm_func_end SendReportPacket

	arm_func_start StartReport
StartReport: ; 0x02311870
	stmdb sp!, {r4, lr}
	mov r4, r0
	str r1, [r4, #0x44]
	str r2, [r4, #0x48]
	cmp r3, #0
	beq _023118B0
	add lr, r4, #0x4c
	mov ip, #4
_02311890:
	ldrb r2, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs ip, ip, #1
	strb r2, [lr]
	strb r0, [lr, #1]
	add lr, lr, #2
	bne _02311890
_023118B0:
	sub r0, r1, #1
	cmp r0, #1
	bhi _023118E8
	mov r0, #3
	str r0, [r4, #0x10]
	ldr r0, [r4, #0x44]
	ldr r1, [r4, #0x48]
	ldr r3, [r4, #0x40]
	ldr ip, [r4, #0x3c]
	add r2, r4, #0x4c
	blx ip
	ldr r0, [r4, #8]
	bl NNCancel
	ldmia sp!, {r4, pc}
_023118E8:
	mov r0, r4
	bl SendReportPacket
	mov r0, #5
	str r0, [r4, #0x10]
	bl current_time
	add r0, r0, #0x3e8
	str r0, [r4, #0x2c]
	mov r0, #0
	str r0, [r4, #0x24]
	mov r0, #5
	str r0, [r4, #0x28]
	ldmia sp!, {r4, pc}
	arm_func_end StartReport

	arm_func_start SendInitPackets
SendInitPackets: ; 0x02311918
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x5c
	ldr r2, _02311B80 ; =ov00_0231BF24
	mov r1, #0
	ldrb lr, [r2]
	ldrb ip, [r2, #1]
	add r5, sp, #4
	ldrb r8, [r2, #2]
	ldrb r4, [r2, #4]
	ldrb r3, [r2, #5]
	ldrb r7, [r2, #3]
	mov r2, #3
	mov r6, r0
	strb lr, [r5]
	strb ip, [r5, #1]
	strb r8, [r5, #2]
	strb r4, [r5, #4]
	strb r3, [r5, #5]
	strb r2, [r5, #6]
	strb r1, [r5, #7]
	strb r7, [r5, #3]
	ldr r7, [r6, #8]
	sub r0, r1, #1
	mov r3, r7, lsr #0x18
	mov r2, r7, lsr #8
	mov r4, r7, lsl #8
	and r3, r3, #0xff
	and r2, r2, #0xff00
	mov r7, r7, lsl #0x18
	orr r2, r3, r2
	and r4, r4, #0xff0000
	and r3, r7, #0xff000000
	orr r2, r4, r2
	orr r2, r3, r2
	str r2, [r5, #8]
	ldr r2, [r6, #0xc]
	strb r2, [r5, #0xd]
	ldr r2, [r6, #4]
	cmp r2, r0
	movne r1, #1
	strb r1, [r5, #0xe]
	bl GetLocalIP_NN
	mov r7, r0
	bl GetLocalIP_NN
	mov r8, r0
	bl GetLocalIP_NN
	mov r4, r0
	bl GetLocalIP_NN
	mov r2, #0
	mov r1, r7, lsl #0x18
	and r7, r1, #0xff000000
	mov r1, r8, lsl #8
	mov r0, r0, lsr #8
	and r3, r1, #0xff0000
	mov r1, r4, lsr #0x18
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	orr r0, r3, r0
	orr r3, r7, r0
	mov r1, r3, lsr #0x18
	strb r1, [sp, #0x13]
	mov r1, r3, lsr #8
	mov r0, r3, lsr #0x10
	strb r1, [sp, #0x15]
	strb r0, [sp, #0x14]
	ldr r1, _02311B84 ; =ov00_02328804
	add r0, sp, #0x19
	strb r3, [sp, #0x16]
	strb r2, [sp, #0x17]
	strb r2, [sp, #0x18]
	bl strcpy
	ldr r0, _02311B84 ; =ov00_02328804
	bl strlen
	ldrb r1, [r5, #0xe]
	add r4, r0, #0x16
	cmp r1, #0
	beq _02311A80
	ldr r0, [r6, #0x14]
	cmp r0, #0
	bne _02311A80
	mov r0, #0
	strb r0, [r5, #0xc]
	str r4, [sp]
	ldr r1, _02311B88 ; =ov00_02329098
	ldr r0, [r6, #4]
	ldr r1, [r1, #0x28]
	ldr r2, _02311B8C ; =0x00006CFD
	mov r3, r5
	bl SendPacket
_02311A80:
	ldr r0, [r6, #0x18]
	cmp r0, #0
	bne _02311AB0
	mov r0, #1
	strb r0, [r5, #0xc]
	str r4, [sp]
	ldr r1, _02311B88 ; =ov00_02329098
	ldr r0, [r6]
	ldr r1, [r1, #0x28]
	ldr r2, _02311B8C ; =0x00006CFD
	mov r3, r5
	bl SendPacket
_02311AB0:
	ldrb r0, [r5, #0xe]
	cmp r0, #0
	ldrne r8, [r6, #4]
	ldreq r8, [r6]
	cmp r0, #0
	ldrne r0, [r6, #4]
	ldreq r0, [r6]
	bl GetLocalPort_NN
	mov r7, r0
	mov r0, r8
	bl GetLocalPort_NN
	mov r1, r7, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	mov r0, r0, lsl #0x10
	mov r1, r0, lsr #0x10
	mov r0, r1, asr #8
	strb r1, [sp, #0x18]
	strb r0, [sp, #0x17]
	ldr r0, [r6, #0x1c]
	cmp r0, #0
	bne _02311B34
	mov r0, #2
	strb r0, [r5, #0xc]
	str r4, [sp]
	ldr r1, _02311B88 ; =ov00_02329098
	ldr r0, [r6]
	ldr r1, [r1, #0x24]
	ldr r2, _02311B8C ; =0x00006CFD
	mov r3, r5
	bl SendPacket
_02311B34:
	ldr r0, [r6, #0x20]
	cmp r0, #0
	bne _02311B64
	mov r2, #3
	strb r2, [r5, #0xc]
	str r4, [sp]
	ldr r1, _02311B88 ; =ov00_02329098
	ldr r0, [r6]
	ldr r1, [r1, #0x20]
	mov r3, r5
	rsb r2, r2, #0x6d00
	bl SendPacket
_02311B64:
	bl current_time
	add r0, r0, #0x1f4
	str r0, [r6, #0x2c]
	mov r0, #0xa
	str r0, [r6, #0x28]
	add sp, sp, #0x5c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02311B80: .word ov00_0231BF24
_02311B84: .word ov00_02328804
_02311B88: .word ov00_02329098
_02311B8C: .word 0x00006CFD
	arm_func_end SendInitPackets

	arm_func_start SendPingPacket
SendPingPacket: ; 0x02311B90
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x50
	ldr r1, _02311CAC ; =ov00_0231BF24
	mov r2, #3
	ldrb r7, [r1]
	ldrb r6, [r1, #1]
	add r8, sp, #4
	ldrb r5, [r1, #2]
	ldrb lr, [r1, #3]
	ldrb ip, [r1, #4]
	ldrb r3, [r1, #5]
	mov r1, #7
	mov r4, r0
	strb r7, [r8]
	strb r6, [r8, #1]
	strb r5, [r8, #2]
	strb lr, [r8, #3]
	strb ip, [r8, #4]
	strb r2, [sp, #0xa]
	strb r1, [sp, #0xb]
	strb r3, [r8, #5]
	ldr r3, [r4, #8]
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
	str r0, [sp, #0xc]
	ldr r0, [r4, #0x30]
	add r3, sp, #4
	str r0, [sp, #0x10]
	ldrh r0, [r4, #0x34]
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp, #0x14]
	ldrb r0, [r4, #0x36]
	mvn r1, #0
	strb r0, [sp, #0x16]
	ldr r0, [r4, #0x10]
	cmp r0, #2
	movne r0, #1
	moveq r0, #0
	strb r0, [sp, #0x17]
	ldr r0, [r4, #4]
	cmp r0, r1
	ldreq r0, [r4]
	mov r1, #0x14
	str r1, [sp]
	ldrh r2, [r4, #0x34]
	ldr r1, [r4, #0x30]
	bl SendPacket
	bl current_time
	add r0, r0, #0x2bc
	str r0, [r4, #0x2c]
	mov r0, #0xc
	str r0, [r4, #0x28]
	ldrb r0, [r4, #0x36]
	cmp r0, #0
	movne r0, #1
	strneb r0, [r4, #0x37]
	add sp, sp, #0x50
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02311CAC: .word ov00_0231BF24
	arm_func_end SendPingPacket

	arm_func_start CheckNatifyStatus
CheckNatifyStatus: ; 0x02311CB0
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0xcc
	mov r4, #1
	mov r5, r0
	sub r0, r4, #2
	cmp r5, r0
	beq _02311DA4
	bl current_time
	ldr r2, _02311DB0 ; =ov00_02329098
	ldr r1, _02311DB4 ; =0x00002710
	ldr r2, [r2, #0x10]
	sub r0, r0, r2
	cmp r0, r1
	movhs r4, #0
	bhs _02311CFC
	ldr r1, _02311DB8 ; =ov00_023290C4
	mov r0, r5
	bl NatifyThink
	mov r4, r0
_02311CFC:
	cmp r4, #0
	bne _02311DA4
	ldr r0, _02311DB8 ; =ov00_023290C4
	bl DetermineNatType
	sub r6, sp, #0xc
	ldr r5, _02311DB8 ; =ov00_023290C4
	mov r7, r0
	mov lr, r6
	mov ip, #0xd
_02311D20:
	ldmia r5!, {r0, r1, r2, r3}
	stmia lr!, {r0, r1, r2, r3}
	subs ip, ip, #1
	bne _02311D20
	ldmia r5, {r0, r1}
	stmia lr, {r0, r1}
	ldr r1, _02311DB0 ; =ov00_02329098
	mov r0, r7
	ldr ip, [r1, #0xc]
	ldmia r6, {r1, r2, r3}
	blx ip
	ldr r1, _02311DB8 ; =ov00_023290C4
	ldr r2, _02311DBC ; =ov00_0231BF18
	ldr r3, [r1, #0x8c]
	ldr r0, _02311DB0 ; =ov00_02329098
	str r3, [r2]
	ldr r3, [r1, #0x90]
	mvn r1, #0
	str r3, [r0, #8]
	ldr r0, [r2, #8]
	cmp r0, r1
	beq _02311D7C
	bl closesocket
_02311D7C:
	ldr r0, _02311DBC ; =ov00_0231BF18
	mvn r1, #0
	str r1, [r0, #8]
	ldr r0, [r0, #4]
	cmp r0, r1
	beq _02311D98
	bl closesocket
_02311D98:
	ldr r0, _02311DBC ; =ov00_0231BF18
	mvn r1, #0
	str r1, [r0, #4]
_02311DA4:
	mov r0, r4
	add sp, sp, #0xcc
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_02311DB0: .word ov00_02329098
_02311DB4: .word 0x00002710
_02311DB8: .word ov00_023290C4
_02311DBC: .word ov00_0231BF18
	arm_func_end CheckNatifyStatus

	arm_func_start NameToIp
NameToIp: ; 0x02311DC0
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl inet_addr
	mvn r1, #0
	cmp r0, r1
	ldmneia sp!, {r4, pc}
	mov r0, r4
	bl SOC_GetHostByName
	cmp r0, #0
	moveq r0, #0
	ldrne r0, [r0, #0xc]
	ldrne r0, [r0]
	ldrne r0, [r0]
	ldmia sp!, {r4, pc}
	arm_func_end NameToIp

	arm_func_start ResolveServer_NN
ResolveServer_NN: ; 0x02311DF8
	stmdb sp!, {lr}
	sub sp, sp, #0x44
	cmp r0, #0
	bne _02311E24
	ldr r2, _02311E30 ; =ov00_0231BF2C
	str r1, [sp]
	ldr r3, _02311E34 ; =ov00_02328804
	add r0, sp, #4
	mov r1, #0x40
	bl OS_SNPrintf
	add r0, sp, #4
_02311E24:
	bl NameToIp
	add sp, sp, #0x44
	ldmia sp!, {pc}
	.align 2, 0
_02311E30: .word ov00_0231BF2C
_02311E34: .word ov00_02328804
	arm_func_end ResolveServer_NN

	arm_func_start ResolveServers_NN
ResolveServers_NN: ; 0x02311E38
	stmdb sp!, {r3, lr}
	ldr r0, _02311ED0 ; =ov00_02329098
	ldr r1, [r0, #0x28]
	cmp r1, #0
	bne _02311E60
	ldr r0, [r0, #4]
	ldr r1, _02311ED4 ; =ov00_0231BF34
	bl ResolveServer_NN
	ldr r1, _02311ED0 ; =ov00_02329098
	str r0, [r1, #0x28]
_02311E60:
	ldr r0, _02311ED0 ; =ov00_02329098
	ldr r1, [r0, #0x24]
	cmp r1, #0
	bne _02311E84
	ldr r0, [r0, #0x18]
	ldr r1, _02311ED8 ; =ov00_0231BF50
	bl ResolveServer_NN
	ldr r1, _02311ED0 ; =ov00_02329098
	str r0, [r1, #0x24]
_02311E84:
	ldr r0, _02311ED0 ; =ov00_02329098
	ldr r1, [r0, #0x20]
	cmp r1, #0
	bne _02311EA8
	ldr r0, [r0, #0x14]
	ldr r1, _02311EDC ; =ov00_0231BF6C
	bl ResolveServer_NN
	ldr r1, _02311ED0 ; =ov00_02329098
	str r0, [r1, #0x20]
_02311EA8:
	ldr r0, _02311ED0 ; =ov00_02329098
	ldr r1, [r0, #0x28]
	cmp r1, #0
	ldrne r1, [r0, #0x24]
	cmpne r1, #0
	ldrne r0, [r0, #0x20]
	cmpne r0, #0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_02311ED0: .word ov00_02329098
_02311ED4: .word ov00_0231BF34
_02311ED8: .word ov00_0231BF50
_02311EDC: .word ov00_0231BF6C
	arm_func_end ResolveServers_NN

	arm_func_start NNBeginNegotiationWithSocket
NNBeginNegotiationWithSocket: ; 0x02311EE0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr ip, _02311FAC ; =ov00_02328800
	mov r8, r0
	ldr r0, [ip]
	mov r7, r1
	cmp r0, #1
	mov r6, r2
	mov r5, r3
	movne r0, #2
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	bl ResolveServers_NN
	cmp r0, #0
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	bl AddNegotiator
	movs r4, r0
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	str r8, [r4, #4]
	str r6, [r4, #0xc]
	str r7, [r4, #8]
	ldr r1, [sp, #0x18]
	str r5, [r4, #0x38]
	ldr r2, [sp, #0x1c]
	str r1, [r4, #0x3c]
	mov r0, #2
	str r2, [r4, #0x40]
	mov r1, r0
	mov r2, #0
	bl SocketCreate
	str r0, [r4]
	mov r0, #0
	str r0, [r4, #0x24]
	strb r0, [r4, #0x36]
	strb r0, [r4, #0x37]
	str r0, [r4, #0x30]
	strh r0, [r4, #0x34]
	mov r2, #5
	str r0, [r4, #0x28]
	str r2, [r4, #0x44]
	ldr r1, [r4]
	sub r0, r2, #6
	cmp r1, r0
	mov r0, r4
	bne _02311FA0
	bl RemoveNegotiator
	mov r0, #2
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_02311FA0:
	bl SendInitPackets
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02311FAC: .word ov00_02328800
	arm_func_end NNBeginNegotiationWithSocket

	arm_func_start NNCancel
NNCancel: ; 0x02311FB0
	stmdb sp!, {r4, lr}
	bl FindNegotiatorForCookie
	movs r4, r0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4]
	mvn r1, #0
	cmp r0, r1
	beq _02311FD4
	bl closesocket
_02311FD4:
	mvn r0, #0
	str r0, [r4]
	mov r0, #4
	str r0, [r4, #0x10]
	ldmia sp!, {r4, pc}
	arm_func_end NNCancel

	arm_func_start NegotiateThink
NegotiateThink: ; 0x02311FE8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x1c
	ldr r1, _023122AC ; =ov00_02329098
	mov r2, #8
	ldr r1, [r1, #0x1c]
	mov sb, r0
	str r2, [sp, #0x10]
	cmp r1, #0
	beq _02312034
	ldr r0, _023122B0 ; =ov00_0231BF18
	ldr r0, [r0, #8]
	bl CheckNatifyStatus
	ldr r2, _023122AC ; =ov00_02329098
	ldr r1, _023122B0 ; =ov00_0231BF18
	str r0, [r2, #0x1c]
	ldr r0, [r1, #4]
	bl CheckNatifyStatus
	ldr r1, _023122AC ; =ov00_02329098
	str r0, [r1, #0x1c]
_02312034:
	cmp sb, #0
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, [sb, #0x10]
	cmp r0, #4
	bne _0231205C
	mov r0, sb
	bl RemoveNegotiator
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_0231205C:
	ldr r0, [sb]
	mvn r1, #0
	cmp r0, r1
	beq _023120E4
	bl CanReceiveOnSocket
	cmp r0, #0
	beq _023120E4
	ldr r6, _023122B4 ; =ov00_0232919C
	add r8, sp, #0x14
	add r7, sp, #0x10
	mov r5, #0x200
	mov r4, #0
	mvn sl, #0
_02312090:
	str r8, [sp]
	str r7, [sp, #4]
	ldr r0, [sb]
	mov r1, r6
	mov r2, r5
	mov r3, r4
	bl recvfrom
	mov r1, r0
	cmp r1, sl
	beq _023120E4
	mov r0, r6
	mov r2, r8
	bl NnProcessData
	ldr r0, [sb, #0x10]
	cmp r0, #4
	ldrne r0, [sb]
	cmpne r0, sl
	beq _023120E4
	bl CanReceiveOnSocket
	cmp r0, #0
	bne _02312090
_023120E4:
	ldr r0, [sb, #0x10]
	cmp r0, #0
	cmpne r0, #2
	bne _02312170
	bl current_time
	ldr r1, [sb, #0x2c]
	cmp r0, r1
	bls _02312170
	ldr r1, [sb, #0x24]
	ldr r0, [sb, #0x28]
	cmp r1, r0
	ble _0231214C
	ldr r0, [sb, #0x10]
	mov r3, #0
	cmp r0, #0
	bne _02312138
	mov r1, #2
	mov r0, sb
	sub r2, r1, #3
	bl StartReport
	b _02312170
_02312138:
	mov r1, #3
	mov r0, sb
	sub r2, r1, #4
	bl StartReport
	b _02312170
_0231214C:
	add r0, r1, #1
	str r0, [sb, #0x24]
	ldr r0, [sb, #0x10]
	cmp r0, #0
	mov r0, sb
	bne _0231216C
	bl SendInitPackets
	b _02312170
_0231216C:
	bl SendPingPacket
_02312170:
	ldr r0, [sb, #0x10]
	cmp r0, #3
	bne _023121E8
	bl current_time
	ldr r1, [sb, #0x2c]
	cmp r0, r1
	bls _023121E8
	mov r0, #2
	strb r0, [sp, #9]
	ldrh r1, [sb, #0x34]
	sub r0, r0, #3
	add r3, sp, #8
	mov r2, r1, asr #8
	mov r1, r1, lsl #8
	and r2, r2, #0xff
	and r1, r1, #0xff00
	orr r1, r2, r1
	strh r1, [sp, #0xa]
	ldr r1, [sb, #0x30]
	str r1, [sp, #0xc]
	ldr r2, [sb, #4]
	mov r1, #0
	cmp r2, r0
	bne _023121E0
	ldr r2, [sb]
	mov r0, sb
	bl StartReport
	b _023121E8
_023121E0:
	mov r0, sb
	bl StartReport
_023121E8:
	ldr r0, [sb, #0x10]
	cmp r0, #1
	bne _02312218
	bl current_time
	ldr r1, [sb, #0x2c]
	cmp r0, r1
	bls _02312218
	mov r1, #1
	mov r0, sb
	sub r2, r1, #2
	mov r3, #0
	bl StartReport
_02312218:
	ldr r0, [sb, #0x10]
	cmp r0, #5
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	bl current_time
	ldr r1, [sb, #0x2c]
	cmp r0, r1
	addls sp, sp, #0x1c
	ldmlsia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, [sb, #0x24]
	ldr r0, [sb, #0x28]
	cmp r1, r0
	ble _02312284
	ldr r0, [sb, #0x44]
	ldr r1, [sb, #0x48]
	ldr r3, [sb, #0x40]
	ldr r4, [sb, #0x3c]
	add r2, sb, #0x4c
	blx r4
	ldr r1, [sb, #4]
	mvn r0, #0
	cmp r1, r0
	streq r0, [sb]
	ldr r0, [sb, #8]
	bl NNCancel
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_02312284:
	mov r0, sb
	bl SendReportPacket
	ldr r0, [sb, #0x24]
	add r0, r0, #1
	str r0, [sb, #0x24]
	bl current_time
	add r0, r0, #0x3e8
	str r0, [sb, #0x2c]
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_023122AC: .word ov00_02329098
_023122B0: .word ov00_0231BF18
_023122B4: .word ov00_0232919C
	arm_func_end NegotiateThink

	arm_func_start NNThink
NNThink: ; 0x023122B8
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _02312318 ; =ov00_02329098
	ldr r0, [r0]
	cmp r0, #0
	beq _023122D8
	bl ArrayLength
	cmp r0, #0
	bne _023122E4
_023122D8:
	mov r0, #0
	bl NegotiateThink
	ldmia sp!, {r3, r4, r5, pc}
_023122E4:
	ldr r0, _02312318 ; =ov00_02329098
	ldr r0, [r0]
	bl ArrayLength
	subs r5, r0, #1
	ldmmiia sp!, {r3, r4, r5, pc}
	ldr r4, _02312318 ; =ov00_02329098
_023122FC:
	ldr r0, [r4]
	mov r1, r5
	bl ArrayNth
	bl NegotiateThink
	subs r5, r5, #1
	bpl _023122FC
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02312318: .word ov00_02329098
	arm_func_end NNThink

	arm_func_start SendConnectAck
SendConnectAck: ; 0x0231231C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x50
	ldr r2, _023123E4 ; =ov00_0231BF24
	mov r4, #3
	ldrb r8, [r2]
	ldrb r7, [r2, #1]
	add r3, sp, #4
	ldrb r6, [r2, #2]
	ldrb lr, [r2, #3]
	ldrb ip, [r2, #4]
	ldrb r5, [r2, #5]
	mov r2, #6
	strb r2, [sp, #0xb]
	strb r8, [r3]
	strb r7, [r3, #1]
	strb r6, [r3, #2]
	strb lr, [r3, #3]
	strb ip, [r3, #4]
	strb r4, [sp, #0xa]
	strb r5, [r3, #5]
	ldr r5, [r0, #8]
	mov r2, #0x15
	mov lr, r5, lsr #0x18
	mov ip, r5, lsr #8
	mov r4, r5, lsl #8
	mov r5, r5, lsl #0x18
	and lr, lr, #0xff
	and ip, ip, #0xff00
	and r4, r4, #0xff0000
	orr ip, lr, ip
	and r5, r5, #0xff000000
	orr r4, r4, ip
	orr r4, r5, r4
	str r4, [sp, #0xc]
	ldr ip, [r0, #0xc]
	strb ip, [sp, #0x11]
	ldrh lr, [r1, #2]
	str r2, [sp]
	mov ip, lr, asr #8
	mov r2, lr, lsl #8
	and ip, ip, #0xff
	and r2, r2, #0xff00
	orr r2, ip, r2
	mov r2, r2, lsl #0x10
	ldr r0, [r0]
	ldr r1, [r1, #4]
	mov r2, r2, lsr #0x10
	bl SendPacket
	add sp, sp, #0x50
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_023123E4: .word ov00_0231BF24
	arm_func_end SendConnectAck

	arm_func_start ProcessConnectPacket
ProcessConnectPacket: ; 0x023123E8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r1
	ldrb r1, [r5, #0x13]
	mov r4, r0
	cmp r1, #0
	bne _02312408
	mov r1, r2
	bl SendConnectAck
_02312408:
	ldr r0, [r4, #0x10]
	cmp r0, #2
	ldmgeia sp!, {r3, r4, r5, pc}
	ldrb r0, [r5, #0x13]
	cmp r0, #0
	beq _0231244C
	mov r1, #4
	cmp r0, #1
	moveq r1, #1
	beq _02312438
	cmp r0, #2
	moveq r1, #2
_02312438:
	mov r0, r4
	mvn r2, #0
	mov r3, #0
	bl StartReport
	ldmia sp!, {r3, r4, r5, pc}
_0231244C:
	ldr r1, [r5, #0xc]
	mov r0, #2
	str r1, [r4, #0x30]
	ldrh r2, [r5, #0x10]
	mov r1, #0
	mov r3, r2, asr #8
	mov r2, r2, lsl #8
	and r3, r3, #0xff
	and r2, r2, #0xff00
	orr r2, r3, r2
	strh r2, [r4, #0x34]
	str r1, [r4, #0x24]
	str r0, [r4, #0x10]
	ldr r1, [r4, #0x40]
	ldr r2, [r4, #0x38]
	blx r2
	mov r0, r4
	bl SendPingPacket
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end ProcessConnectPacket

	arm_func_start ProcessPingPacket
ProcessPingPacket: ; 0x02312498
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r3, [r4, #0x10]
	cmp r3, #2
	ldmltia sp!, {r4, pc}
	ldr ip, [r2, #4]
	mov r3, #1
	str ip, [r4, #0x30]
	ldrh r2, [r2, #2]
	mov ip, r2, asr #8
	mov r2, r2, lsl #8
	and ip, ip, #0xff
	and r2, r2, #0xff00
	orr r2, ip, r2
	strh r2, [r4, #0x34]
	strb r3, [r4, #0x36]
	ldrb r2, [r1, #0x12]
	cmp r2, #0
	bne _023124EC
	bl SendPingPacket
	ldmia sp!, {r4, pc}
_023124EC:
	ldr r2, [r4, #0x10]
	cmp r2, #2
	bne _02312524
	ldrb r1, [r4, #0x37]
	cmp r1, #0
	bne _02312508
	bl SendPingPacket
_02312508:
	mov r0, #3
	str r0, [r4, #0x10]
	bl current_time
	add r0, r0, #0x388
	add r0, r0, #0x1000
	str r0, [r4, #0x2c]
	ldmia sp!, {r4, pc}
_02312524:
	ldrb r1, [r1, #0x13]
	cmp r1, #0
	ldmneia sp!, {r4, pc}
	bl SendPingPacket
	ldmia sp!, {r4, pc}
	arm_func_end ProcessPingPacket

	arm_func_start ProcessInitPacket
ProcessInitPacket: ; 0x02312538
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r3, r1
	ldrb r1, [r3, #7]
	mov r4, r0
	cmp r1, #1
	beq _0231256C
	cmp r1, #2
	beq _02312608
	cmp r1, #0xe
	beq _0231264C
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_0231256C:
	ldrb r0, [r3, #0xc]
	cmp r0, #3
	addhi sp, sp, #4
	ldmhiia sp!, {r3, r4, pc}
	add r0, r4, r0, lsl #2
	mov r2, #1
	str r2, [r0, #0x14]
	ldr r0, [r4, #0x10]
	cmp r0, #0
	addne sp, sp, #4
	ldmneia sp!, {r3, r4, pc}
	ldr r0, [r4, #0x18]
	cmp r0, #0
	ldrne r0, [r4, #0x1c]
	cmpne r0, #0
	ldrne r0, [r4, #0x20]
	cmpne r0, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	ldr r1, [r4, #4]
	sub r0, r2, #2
	cmp r1, r0
	beq _023125D8
	ldr r0, [r4, #0x14]
	cmp r0, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
_023125D8:
	mov r0, #1
	str r0, [r4, #0x10]
	bl current_time
	add r0, r0, #0x710
	add r0, r0, #0x2000
	str r0, [r4, #0x2c]
	ldr r0, [r4, #0x10]
	ldr r1, [r4, #0x40]
	ldr r2, [r4, #0x38]
	blx r2
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_02312608:
	mov r0, #3
	strb r0, [r3, #7]
	ldrh r0, [r2, #2]
	mov ip, #0x15
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	str ip, [sp]
	orr r0, r1, r0
	mov ip, r0, lsl #0x10
	ldr r1, [r2, #4]
	ldr r0, [r4]
	mov r2, ip, lsr #0x10
	bl SendPacket
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_0231264C:
	mov r0, #6
	str r0, [r4, #0x10]
	ldr r0, [r4, #0x44]
	ldr r1, [r4, #0x48]
	ldr r3, [r4, #0x40]
	ldr ip, [r4, #0x3c]
	add r2, r4, #0x4c
	blx ip
	ldr r1, [r4, #4]
	mvn r0, #0
	cmp r1, r0
	streq r0, [r4]
	ldr r0, [r4, #8]
	bl NNCancel
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end ProcessInitPacket

	arm_func_start NnProcessData
NnProcessData: ; 0x0231268C
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x4c
	mov r6, r0
	mov r7, r1
	mov r5, r2
	bl CheckMagic
	cmp r0, #0
	addeq sp, sp, #0x4c
	ldmeqia sp!, {r4, r5, r6, r7, pc}
	ldrb r4, [r6, #7]
	cmp r4, #5
	cmpne r4, #7
	bne _0231275C
	cmp r7, #0x14
	addlt sp, sp, #0x4c
	ldmltia sp!, {r4, r5, r6, r7, pc}
	add r3, sp, #0
	mov r2, #0xa
_023126D4:
	ldrb r1, [r6]
	ldrb r0, [r6, #1]
	add r6, r6, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _023126D4
	ldr r3, [sp, #8]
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
	bl FindNegotiatorForCookie
	cmp r0, #0
	addeq sp, sp, #0x4c
	ldmeqia sp!, {r4, r5, r6, r7, pc}
	cmp r4, #5
	add r1, sp, #0
	mov r2, r5
	bne _02312750
	bl ProcessConnectPacket
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, r6, r7, pc}
_02312750:
	bl ProcessPingPacket
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, r6, r7, pc}
_0231275C:
	cmp r7, #0x15
	addlt sp, sp, #0x4c
	ldmltia sp!, {r4, r5, r6, r7, pc}
	add r3, sp, #0
	mov r2, #0xa
_02312770:
	ldrb r1, [r6]
	ldrb r0, [r6, #1]
	add r6, r6, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _02312770
	ldrb r0, [r6]
	strb r0, [r3]
	ldr r3, [sp, #8]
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
	bl FindNegotiatorForCookie
	cmp r0, #0
	addeq sp, sp, #0x4c
	ldmeqia sp!, {r4, r5, r6, r7, pc}
	add r1, sp, #0
	mov r2, r5
	bl ProcessInitPacket
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, r6, r7, pc}
	arm_func_end NnProcessData

