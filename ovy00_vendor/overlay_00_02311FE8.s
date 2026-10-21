	.include "asm/macros.inc"
	.include "include/overlay_00_02311FE8.inc"

	.text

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

	arm_func_start qr2_init_socketA
qr2_init_socketA: ; 0x023127EC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x40
	movs r5, r0
	mov r8, r1
	mov r4, r2
	mov r7, r3
	ldreq r6, _02312998 ; =ov00_0231BF8C
	beq _0231281C
	ldr r0, _0231299C ; =0x00000D94
	bl gsimalloc__cfg
	mov r6, r0
	str r0, [r5]
_0231281C:
	bl current_time
	bl srand
	mov r1, r7
	add r0, r6, #4
	bl strcpy
	ldr r1, [sp, #0x58]
	add r0, r6, #0x44
	bl strcpy
	str r4, [r6, #0xc0]
	mov r5, #0
	str r5, [r6, #0xac]
	str r5, [r6, #0xb0]
	str r8, [r6]
	mov r1, #1
	str r1, [r6, #0xb8]
	ldr r0, [sp, #0x7c]
	ldr r1, [sp, #0x64]
	str r0, [r6, #0x10c]
	str r1, [r6, #0x88]
	ldr r0, [sp, #0x68]
	ldr r1, [sp, #0x6c]
	str r0, [r6, #0x8c]
	str r1, [r6, #0x90]
	ldr r0, [sp, #0x70]
	ldr r1, [sp, #0x74]
	str r0, [r6, #0x94]
	ldr r0, [sp, #0x78]
	str r1, [r6, #0x98]
	str r0, [r6, #0x9c]
	str r5, [r6, #0xa0]
	str r5, [r6, #0xa4]
	ldr r0, [sp, #0x5c]
	str r5, [r6, #0xd4]
	str r0, [r6, #0xbc]
	ldr r0, [sp, #0x60]
	str r5, [r6, #0xc4]
	str r0, [r6, #0xc8]
	str r5, [r6, #0x104]
	add r0, r6, #0x100
	strh r5, [r0, #8]
	str r5, [r6, #0xa8]
	str r5, [r6, #0xb4]
	ldr r4, _023129A0 ; =0x80808081
	strb r5, [r6, #0x110]
	mov r8, #0xff
_023128D0:
	bl rand
	smull r1, r2, r4, r0
	add r3, r6, r5
	add r5, r5, #1
	add r2, r0, r2
	mov r1, r0, lsr #0x1f
	add r2, r1, r2, asr #7
	smull r1, r2, r8, r2
	sub r2, r0, r1
	strb r2, [r3, #0x84]
	cmp r5, #4
	blt _023128D0
	mov r2, #0
	mvn r1, #0
_02312908:
	add r0, r6, r2, lsl #2
	add r2, r2, #1
	str r1, [r0, #0xd8]
	cmp r2, #0xa
	blt _02312908
	mov r1, #0
	add r0, r6, #0x114
	mov r2, #0xc80
	str r1, [r6, #0x100]
	bl memset
	bl enum_local_ips
	ldr r0, [sp, #0x5c]
	cmp r0, #0
	beq _02312980
	ldr r0, _023129A4 ; =ov00_023293B4
	ldrsb r4, [r0]
	cmp r4, #0
	bne _02312960
	ldr r1, _023129A8 ; =ov00_0231CD20
	add r0, sp, #0
	mov r2, r7
	bl OS_SPrintf
_02312960:
	cmp r4, #0
	ldrne r0, _023129A4 ; =ov00_023293B4
	ldr r1, _023129AC ; =0x00006CFC
	addeq r0, sp, #0
	add r2, r6, #0xcc
	mov r3, #0
	bl get_sockaddrin__02313638
	b _02312984
_02312980:
	mov r0, #1
_02312984:
	cmp r0, #0
	moveq r0, #3
	movne r0, #0
	add sp, sp, #0x40
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02312998: .word ov00_0231BF8C
_0231299C: .word 0x00000D94
_023129A0: .word 0x80808081
_023129A4: .word ov00_023293B4
_023129A8: .word ov00_0231CD20
_023129AC: .word 0x00006CFC
	arm_func_end qr2_init_socketA

