	.include "asm/macros.inc"
	.include "include/overlay_00_02307208.inc"

	.text

	arm_func_start GpiOperationsAreBlocking
GpiOperationsAreBlocking: ; 0x02307208
	ldr r0, [r0]
	ldr r1, [r0, #0x5c4]
	cmp r1, #0
	beq _0230723C
_02307218:
	ldr r0, [r1, #8]
	cmp r0, #0
	ldrne r0, [r1]
	cmpne r0, #3
	movne r0, #1
	bxne lr
	ldr r1, [r1, #0x20]
	cmp r1, #0
	bne _02307218
_0230723C:
	mov r0, #0
	bx lr
	arm_func_end GpiOperationsAreBlocking

	arm_func_start GpiProcessOperation
GpiProcessOperation: ; 0x02307244
	stmdb sp!, {r4, lr}
	mov r4, r1
	ldr r3, [r4]
	mov ip, #0
	cmp r3, #6
	addls pc, pc, r3, lsl #2
	b _023072C0
_02307260: ; jump table
	b _0230727C ; case 0
	b _02307288 ; case 1
	b _023072A0 ; case 2
	b _023072C0 ; case 3
	b _023072AC ; case 4
	b _02307294 ; case 5
	b _023072B8 ; case 6
_0230727C:
	bl GpiProcessConnect
	mov ip, r0
	b _023072C0
_02307288:
	bl gpiProcessNewProfile
	mov ip, r0
	b _023072C0
_02307294:
	bl GpiProcessDeleteProfle
	mov ip, r0
	b _023072C0
_023072A0:
	bl GpiProcessGetInfo
	mov ip, r0
	b _023072C0
_023072AC:
	bl GpiProcessRegisterUniqueNick
	mov ip, r0
	b _023072C0
_023072B8:
	bl GpiProcessRegisterCdKey
	mov ip, r0
_023072C0:
	cmp ip, #0
	strne ip, [r4, #0x1c]
	mov r0, ip
	ldmia sp!, {r4, pc}
	arm_func_end GpiProcessOperation

	arm_func_start GpiProcessPeerInitiatingConnection
GpiProcessPeerInitiatingConnection: ; 0x023072D0
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x14
	mov r7, r0
	ldr r4, [r7]
	movs r6, r1
	addeq sp, sp, #0x14
	mov r3, #0
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, pc}
	ldr r2, [r6]
	cmp r2, #0x6a
	cmpne r2, #0x64
	addeq sp, sp, #0x14
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, pc}
	sub r2, r2, #0x65
	cmp r2, #3
	addls pc, pc, r2, lsl #2
	b _02307568
_0230731C: ; jump table
	b _02307568 ; case 0
	b _0230732C ; case 1
	b _02307340 ; case 2
	b _0230749C ; case 3
_0230732C:
	bl GpiPeerStartConnect
	cmp r0, #0
	beq _02307568
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307340:
	ldrh r1, [r6, #0xc]
	ldr r0, [r6, #8]
	add r2, sp, #8
	bl GsUdpEngineGetPeerState
	ldr r0, [sp, #8]
	cmp r0, #1
	bne _02307568
	ldr r1, [r6, #0x10]
	add r2, sp, #0xc
	mov r0, r7
	mov r5, #1
	bl GpiGetProfile
	cmp r0, #0
	bne _02307390
	ldr r1, _023075B8 ; =ov00_0231B798
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307390:
	ldr r2, _023075BC ; =ov00_0231B7B4
	mov r0, r7
	add r1, r6, #0x2c
	bl gpiAppendStringToBuffer
	ldr r2, _023075C0 ; =ov00_0231B7BC
	mov r0, r7
	add r1, r6, #0x2c
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x1a0]
	mov r0, r7
	add r1, r6, #0x2c
	bl gpiAppendIntToBuffer
	ldr r2, _023075C4 ; =ov00_0231B7C4
	mov r0, r7
	add r1, r6, #0x2c
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r6, #0x2c
	add r2, r4, #0x110
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r6, #0x2c
	ldr r2, _023075C8 ; =ov00_0231B7CC
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r6, #0x2c
	ldr r2, [sp, #0xc]
	ldr r2, [r2, #0x1c]
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r6, #0x2c
	ldr r2, _023075CC ; =ov00_0231B7D4
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x5d4]
	cmp r2, #0
	beq _02307454
	ldr r3, [r6, #0x10]
	mov r0, #0
_02307428:
	ldr r1, [r2, #0x10]
	cmp r1, r3
	bne _02307448
	cmp r2, r6
	beq _02307448
	ldr r1, [r2]
	cmp r1, #0x67
	movle r5, r0
_02307448:
	ldr r2, [r2, #0x4c]
	cmp r2, #0
	bne _02307428
_02307454:
	cmp r5, #0
	beq _02307490
	ldr r0, [sp, #0xc]
	ldr r0, [r0, #0x1c]
	bl gsifree__cfg
	ldr r0, [sp, #0xc]
	mov r1, #0
	str r1, [r0, #0x1c]
	ldr r0, [sp, #0xc]
	bl GpiCanFreeProfile
	cmp r0, #0
	beq _02307490
	ldr r1, [sp, #0xc]
	mov r0, r7
	bl GpiRemoveProfile
_02307490:
	mov r0, #0x68
	str r0, [r6]
	b _02307568
_0230749C:
	ldr r0, [r6, #0x1c]
	cmp r0, #0
	beq _023074B4
	ldr r1, _023075CC ; =ov00_0231B7D4
	bl strstr
	mov r3, r0
_023074B4:
	cmp r3, #0
	beq _02307568
	mov r0, #0
	strb r0, [r3]
	ldr r4, [r6, #0x1c]
	ldr r1, _023075D0 ; =ov00_0231B7DC
	mov r0, r4
	mov r2, #7
	bl strncmp
	cmp r0, #0
	bne _02307528
	ldr r0, [r6, #0x18]
	add r0, r0, #1
	str r0, [r6, #0x18]
	cmp r0, #1
	ble _0230750C
	ldr r1, _023075D4 ; =ov00_0231B7E4
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, pc}
_0230750C:
	mov r0, r7
	mov r1, r6
	bl GpiPeerGetSig
	cmp r0, #0
	beq _02307558
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307528:
	ldr r1, _023075D8 ; =ov00_0231B808
	mov r0, r4
	mov r2, #6
	bl strncmp
	cmp r0, #0
	beq _02307558
	ldr r1, _023075DC ; =ov00_0231B810
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307558:
	mov r0, #0x69
	str r0, [r6]
	mov r0, #0
	str r0, [r6, #0x24]
_02307568:
	ldr r0, [r6, #0x34]
	cmp r0, #0
	ble _023075AC
	add r1, sp, #0x10
	mov r0, #1
	str r1, [sp]
	str r0, [sp, #4]
	ldrh r2, [r6, #0xc]
	ldr r1, [r6, #8]
	mov r0, r7
	add r3, r6, #0x2c
	bl GpiSendBufferToPeer
	ldr r1, [sp, #0x10]
	cmp r1, #0
	cmpeq r0, #0
	movne r0, #0x6a
	strne r0, [r6]
_023075AC:
	mov r0, #0
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_023075B8: .word ov00_0231B798
_023075BC: .word ov00_0231B7B4
_023075C0: .word ov00_0231B7BC
_023075C4: .word ov00_0231B7C4
_023075C8: .word ov00_0231B7CC
_023075CC: .word ov00_0231B7D4
_023075D0: .word ov00_0231B7DC
_023075D4: .word ov00_0231B7E4
_023075D8: .word ov00_0231B808
_023075DC: .word ov00_0231B810
	arm_func_end GpiProcessPeerInitiatingConnection

	arm_func_start GpiProcessPeerAcceptingConnection
GpiProcessPeerAcceptingConnection: ; 0x023075E0
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x184
	mov r4, r1
	ldr r1, [r4]
	mov r5, r0
	cmp r1, #0x68
	ldr r7, [r5]
	addne sp, sp, #0x184
	movne r0, #3
	ldmneia sp!, {r4, r5, r6, r7, pc}
	ldrh r1, [r4, #0xc]
	ldr r0, [r4, #8]
	add r2, sp, #0xc
	bl GsUdpEngineGetPeerState
	ldr r0, [sp, #0xc]
	cmp r0, #3
	bne _02307638
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307638:
	ldr r0, [r4, #0x1c]
	ldr r1, _02307804 ; =ov00_0231B7D4
	bl strstr
	cmp r0, #0
	beq _023077F8
	mov r1, #0
	strb r1, [r0]
	ldr r6, [r4, #0x1c]
	ldr r1, _02307808 ; =ov00_0231B7B4
	mov r0, r6
	mov r2, #6
	bl strncmp
	cmp r0, #0
	bne _023077DC
	ldr r1, _0230780C ; =ov00_0231B7BC
	add r2, sp, #0x71
	mov r0, r6
	mov r3, #0x10
	bl gpiValueForKey
	cmp r0, #0
	bne _023076A0
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_023076A0:
	add r0, sp, #0x71
	bl atoi
	mov r6, r0
	ldr r0, [r4, #0x1c]
	ldr r1, _02307810 ; =ov00_0231B7C4
	add r2, sp, #0x52
	mov r3, #0x1f
	bl gpiValueForKey
	cmp r0, #0
	bne _023076DC
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_023076DC:
	ldr r0, [r4, #0x1c]
	ldr r1, _02307814 ; =ov00_0231B7CC
	add r2, sp, #0x31
	mov r3, #0x21
	bl gpiValueForKey
	cmp r0, #0
	bne _0230770C
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_0230770C:
	str r6, [sp]
	add r2, r7, #0x77
	ldr r3, [r7, #0x1a0]
	ldr r1, _02307818 ; =ov00_0231B830
	add r0, sp, #0x81
	add r2, r2, #0x100
	bl OS_SPrintf
	add r0, sp, #0x81
	bl strlen
	mov r1, r0
	add r0, sp, #0x81
	add r2, sp, #0x10
	bl MD5Digest
	add r0, sp, #0x31
	add r1, sp, #0x10
	bl strcmp
	cmp r0, #0
	beq _023077AC
	ldr r2, _0230781C ; =ov00_0231B7DC
	mov r0, r5
	add r1, r4, #0x2c
	bl gpiAppendStringToBuffer
	ldr r2, _02307804 ; =ov00_0231B7D4
	mov r0, r5
	add r1, r4, #0x2c
	bl gpiAppendStringToBuffer
	add r1, sp, #8
	mov r0, #1
	str r1, [sp]
	str r0, [sp, #4]
	ldrh r2, [r4, #0xc]
	ldr r1, [r4, #8]
	mov r0, r5
	add r3, r4, #0x2c
	bl GpiSendBufferToPeer
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_023077AC:
	ldr r2, _02307820 ; =ov00_0231B808
	mov r0, r5
	add r1, r4, #0x2c
	bl gpiAppendStringToBuffer
	ldr r2, _02307804 ; =ov00_0231B7D4
	mov r0, r5
	add r1, r4, #0x2c
	bl gpiAppendStringToBuffer
	mov r0, #0x69
	str r0, [r4]
	str r6, [r4, #0x10]
	b _023077F0
_023077DC:
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_023077F0:
	mov r0, #0
	str r0, [r4, #0x24]
_023077F8:
	mov r0, #0
	add sp, sp, #0x184
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_02307804: .word ov00_0231B7D4
_02307808: .word ov00_0231B7B4
_0230780C: .word ov00_0231B7BC
_02307810: .word ov00_0231B7C4
_02307814: .word ov00_0231B7CC
_02307818: .word ov00_0231B830
_0230781C: .word ov00_0231B7DC
_02307820: .word ov00_0231B808
	arm_func_end GpiProcessPeerAcceptingConnection

	arm_func_start GpiPeerSendMessages
GpiPeerSendMessages: ; 0x02307824
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0xc
	movs r8, r1
	mov sb, r0
	addeq sp, sp, #0xc
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, [r8, #0x34]
	cmp r0, #0
	addne sp, sp, #0xc
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, [r8, #0x3c]
	bl ArrayLength
	cmp r0, #0
	beq _023078F0
	mov sl, #0
	mov r7, sl
	add r5, sp, #8
	mov r4, sl
_02307874:
	ldr r0, [r8, #0x3c]
	mov r1, r7
	bl ArrayNth
	mov r6, r0
	str r5, [sp]
	str r4, [sp, #4]
	ldrh r2, [r8, #0xc]
	ldr r1, [r8, #8]
	mov r0, sb
	mov r3, r6
	bl GpiSendBufferToPeer
	ldr r1, [sp, #8]
	cmp r1, #0
	cmpeq r0, #0
	beq _023078C4
	mov r0, #0x6a
	str r0, [r8]
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_023078C4:
	ldr r1, [r6, #0xc]
	ldr r0, [r6, #8]
	cmp r1, r0
	bne _023078F0
	ldr r0, [r8, #0x3c]
	mov r1, sl
	bl ArrayDeleteAt
	ldr r0, [r8, #0x3c]
	bl ArrayLength
	cmp r0, #0
	bne _02307874
_023078F0:
	mov r0, #0
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end GpiPeerSendMessages

	arm_func_start GpiProcessPeerConnected
GpiProcessPeerConnected: ; 0x023078FC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x2c
	mov r7, r0
	ldr r5, [r7]
	movs r6, r1
	addeq sp, sp, #0x2c
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r6, #0x34]
	cmp r1, #0
	beq _0230796C
	add r2, sp, #0x24
	mov r1, #1
	str r2, [sp]
	str r1, [sp, #4]
	ldrh r2, [r6, #0xc]
	ldr r1, [r6, #8]
	add r3, r6, #0x2c
	bl GpiSendBufferToPeer
	ldr r1, [sp, #0x24]
	cmp r1, #0
	cmpeq r0, #0
	beq _0230796C
	mov r0, #0x6a
	str r0, [r6]
	add sp, sp, #0x2c
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230796C:
	ldr r0, [r6, #0x34]
	cmp r0, #0
	bne _023079A4
	mov r0, r7
	mov r1, r6
	bl GpiPeerSendMessages
	cmp r0, #0
	addne sp, sp, #0x2c
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r6]
	cmp r0, #0x6a
	addeq sp, sp, #0x2c
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023079A4:
	ldr r0, [r6, #0x24]
	cmp r0, #0
	ble _023079C4
	mov r0, #0
	bl time_gsi
	add r0, r0, #0x710
	add r0, r0, #0x2000
	str r0, [r6, #0x14]
_023079C4:
	mov sb, #0
	mov sl, #2
	add fp, sp, #0x1c
	add r4, sp, #0x10
_023079D4:
	mov r0, r7
	add r1, r6, #0x1c
	add r2, sp, #0x18
	add r3, sp, #0x14
	str r4, [sp]
	bl gpiReadMessageFromBuffer
	cmp r0, #0
	addne sp, sp, #0x2c
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [sp, #0x18]
	cmp r2, #0
	beq _02307C38
	ldr r1, [sp, #0x14]
	cmp r1, #0x69
	bgt _02307A54
	cmp r1, #0x68
	blt _02307A28
	beq _02307BD4
	cmp r1, #0x69
	beq _02307BF0
	b _02307C2C
_02307A28:
	cmp r1, #5
	bgt _02307A48
	cmp r1, #1
	blt _02307C2C
	beq _02307A98
	cmp r1, #5
	beq _02307B1C
	b _02307C2C
_02307A48:
	cmp r1, #0x66
	beq _02307BB0
	b _02307C2C
_02307A54:
	cmp r1, #0xc9
	bgt _02307A6C
	bge _02307C0C
	cmp r1, #0xc8
	beq _02307C0C
	b _02307C2C
_02307A6C:
	sub r0, r1, #0xca
	cmp r0, #6
	addls pc, pc, r0, lsl #2
	b _02307C2C
_02307A7C: ; jump table
	b _02307C0C ; case 0
	b _02307C0C ; case 1
	b _02307C0C ; case 2
	b _02307C0C ; case 3
	b _02307C0C ; case 4
	b _02307C0C ; case 5
	b _02307C0C ; case 6
_02307A98:
	ldr r1, [r5, #0x1c0]
	ldr r0, [r5, #0x1c4]
	str r1, [sp, #0x1c]
	str r0, [sp, #0x20]
	cmp r1, #0
	beq _02307C2C
	mov r0, #0xc
	bl gsimalloc__cfg
	movs r8, r0
	bne _02307AD8
	ldr r1, _02307C70 ; =ov00_0231B838
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x2c
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307AD8:
	ldr r0, [r6, #0x10]
	str r0, [r8]
	ldr r0, [sp, #0x18]
	bl goastrdup
	str r0, [r8, #8]
	mov r0, #0
	bl time_gsi
	str r0, [r8, #4]
	mov r3, r8
	mov r0, r7
	stmia sp, {sb, sl}
	ldmia fp, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307C2C
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307B1C:
	ldr r1, [r5, #0x1c8]
	ldr r0, [r5, #0x1cc]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	beq _02307C2C
	mov r0, #0xc
	bl gsimalloc__cfg
	movs r8, r0
	bne _02307B5C
	ldr r1, _02307C70 ; =ov00_0231B838
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x2c
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307B5C:
	ldr r0, [r6, #0x10]
	str r0, [r8]
	ldr r0, [sp, #0x18]
	bl goastrdup
	str r0, [r8, #8]
	mov r0, #0
	bl time_gsi
	str r0, [r8, #4]
	mov r0, #0
	str r0, [sp]
	mov r0, #2
	str r0, [sp, #4]
	add r1, sp, #8
	mov r3, r8
	mov r0, r7
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307C2C
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307BB0:
	mov r0, #0
	str r0, [sp]
	str r0, [sp, #4]
	ldr r1, [r6, #0x10]
	ldr r3, _02307C74 ; =ov00_0231B848
	mov r0, r7
	mov r2, #0x67
	bl GpiSendBuddyMessage
	b _02307C2C
_02307BD4:
	mov r0, r7
	mov r1, r6
	bl GpiBuddyHandleKeyRequest
	cmp r0, #0
	beq _02307C2C
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307BF0:
	mov r0, r7
	mov r1, r6
	bl GpiBuddyHandleKeyReply
	cmp r0, #0
	beq _02307C2C
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307C0C:
	str r2, [sp]
	mov r2, r1
	ldr r1, [sp, #0x10]
	mov r0, r7
	str r1, [sp, #4]
	mov r1, r6
	ldr r3, [r6, #0x1c]
	bl gpiHandleTransferMessage
_02307C2C:
	mov r0, r7
	add r1, r6, #0x1c
	bl gpiClipBufferToPosition
_02307C38:
	ldr r0, [sp, #0x18]
	cmp r0, #0
	bne _023079D4
	ldrh r1, [r6, #0xc]
	ldr r0, [r6, #8]
	add r2, sp, #0x28
	bl GsUdpEngineGetPeerState
	ldr r0, [sp, #0x28]
	cmp r0, #3
	moveq r0, #0x6a
	streq r0, [r6]
	mov r0, #0
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02307C70: .word ov00_0231B838
_02307C74: .word ov00_0231B848
	arm_func_end GpiProcessPeerConnected

	arm_func_start GpiCheckTimedOutPeerOperations
GpiCheckTimedOutPeerOperations: ; 0x02307C78
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x10
	movs r7, r1
	ldr r6, [r7, #0x44]
	mov r8, r0
	addeq sp, sp, #0x10
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	mov r5, #0x10
	mov r4, #0
	add sb, sp, #8
	b _02307D28
_02307CA4:
	ldr r0, [r6]
	cmp r0, #2
	beq _02307D24
	bl current_time
	ldr r1, [r6, #0x14]
	cmp r0, r1
	bls _02307D24
	ldr r0, [r6, #8]
	cmp r0, #0
	beq _02307D24
	ldr r0, [r6, #0x10]
	cmp r0, #0x68
	bne _02307D18
	mov r0, r5
	bl gsimalloc__cfg
	ldmib r6, {r1, r2}
	mov r3, r0
	str r4, [r3, #4]
	str r4, [r3, #0xc]
	str r4, [r3, #8]
	ldr r0, [r7, #0x10]
	str r2, [sp, #8]
	str r0, [r3]
	str r4, [sp]
	str r1, [sp, #0xc]
	mov r0, r8
	str r4, [sp, #4]
	ldmia sb, {r1, r2}
	bl gpiAddCallback
_02307D18:
	mov r0, r7
	mov r1, r6
	bl GpiPeerRemoveOp
_02307D24:
	ldr r6, [r6, #0xc]
_02307D28:
	cmp r6, #0
	ldrne r0, [r7, #0x48]
	cmpne r6, r0
	bne _02307CA4
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end GpiCheckTimedOutPeerOperations

	arm_func_start GpiProcessPeer
GpiProcessPeer: ; 0x02307D40
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r1
	ldr r2, [r5]
	mov r6, r0
	cmp r2, #0x64
	mov r4, #0
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, pc}
	cmp r2, #0x69
	beq _02307D88
	ldr r2, [r5, #4]
	cmp r2, #0
	beq _02307D80
	bl GpiProcessPeerInitiatingConnection
	mov r4, r0
	b _02307D88
_02307D80:
	bl GpiProcessPeerAcceptingConnection
	mov r4, r0
_02307D88:
	cmp r4, #0
	ldreq r0, [r5]
	cmpeq r0, #0x69
	bne _02307DB4
	mov r0, r6
	mov r1, r5
	bl GpiProcessPeerConnected
	mov r4, r0
	mov r0, r6
	mov r1, r5
	bl GpiCheckTimedOutPeerOperations
_02307DB4:
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end GpiProcessPeer

	arm_func_start GpiDestroyPeer
GpiDestroyPeer: ; 0x02307DBC
	stmdb sp!, {r4, lr}
	mov r4, r1
	ldr r0, [r4, #0x1c]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #0x1c]
	ldr r0, [r4, #0x2c]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #0x2c]
	ldr r0, [r4, #0x3c]
	cmp r0, #0
	beq _02307DFC
	bl ArrayFree
	mov r0, #0
	str r0, [r4, #0x3c]
_02307DFC:
	mov r0, r4
	bl gsifree__cfg
	ldmia sp!, {r4, pc}
	arm_func_end GpiDestroyPeer

	arm_func_start GpiRemovePeer
GpiRemovePeer: ; 0x02307E08
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, r0
	movs r4, r1
	ldr r1, [r5]
	ldrne r2, [r1, #0x5d4]
	cmpne r2, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r2, r4
	ldreq r0, [r4, #0x4c]
	streq r0, [r1, #0x5d4]
	beq _02307E60
	ldr r0, [r2, #0x4c]
	cmp r0, r4
	beq _02307E58
_02307E40:
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r2, r0
	ldr r0, [r0, #0x4c]
	cmp r0, r4
	bne _02307E40
_02307E58:
	ldr r0, [r4, #0x4c]
	str r0, [r2, #0x4c]
_02307E60:
	ldr r0, [r4, #0x3c]
	bl ArrayLength
	cmp r0, #0
	beq _02307EC4
	mov r6, #0
	mov r7, r6
_02307E78:
	ldr r0, [r4, #0x3c]
	mov r1, r7
	bl ArrayNth
	ldr r2, [r0, #0x10]
	cmp r2, #0x64
	bge _02307EA8
	ldr ip, [r0]
	ldr r3, [r0, #0x14]
	ldr r1, [r4, #0x10]
	mov r0, r5
	add r3, ip, r3
	bl GpiSendServerBuddyMessage
_02307EA8:
	ldr r0, [r4, #0x3c]
	mov r1, r6
	bl ArrayDeleteAt
	ldr r0, [r4, #0x3c]
	bl ArrayLength
	cmp r0, #0
	bne _02307E78
_02307EC4:
	mov r0, r5
	mov r1, r4
	bl GpiDestroyPeer
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GpiRemovePeer

	arm_func_start GpiProcessPeers
GpiProcessPeers: ; 0x02307ED4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	ldr r5, [r4]
	bl GsUdpEngineThink
	ldr r7, [r5, #0x5d4]
	cmp r7, #0
	beq _02307F58
	mov r5, #0
_02307EF4:
	ldr r0, [r7]
	ldr r6, [r7, #0x4c]
	cmp r0, #0x6a
	mov r0, r4
	mov r1, r7
	bne _02307F14
	bl GpiRemovePeer
	b _02307F4C
_02307F14:
	bl GpiProcessPeer
	ldr r1, [r7]
	cmp r1, #0x6a
	beq _02307F40
	cmp r0, #0
	bne _02307F40
	mov r0, r5
	bl time_gsi
	ldr r1, [r7, #0x14]
	cmp r0, r1
	ble _02307F4C
_02307F40:
	mov r0, r4
	mov r1, r7
	bl GpiRemovePeer
_02307F4C:
	mov r7, r6
	cmp r6, #0
	bne _02307EF4
_02307F58:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GpiProcessPeers

	arm_func_start GpiGetPeerByProfile
GpiGetPeerByProfile: ; 0x02307F60
	ldr r0, [r0]
	ldr r0, [r0, #0x5d4]
	cmp r0, #0
	beq _02307F88
_02307F70:
	ldr r2, [r0, #0x10]
	cmp r2, r1
	bxeq lr
	ldr r0, [r0, #0x4c]
	cmp r0, #0
	bne _02307F70
_02307F88:
	mov r0, #0
	bx lr
	arm_func_end GpiGetPeerByProfile

	arm_func_start GpiGetPeerByAddr
GpiGetPeerByAddr: ; 0x02307F90
	ldr r0, [r0]
	cmp r1, #0
	cmpeq r2, #0
	moveq r0, #0
	bxeq lr
	ldr r0, [r0, #0x5d4]
	cmp r0, #0
	beq _02307FD0
_02307FB0:
	ldr r3, [r0, #8]
	cmp r3, r1
	ldreqh r3, [r0, #0xc]
	cmpeq r3, r2
	bxeq lr
	ldr r0, [r0, #0x4c]
	cmp r0, #0
	bne _02307FB0
_02307FD0:
	mov r0, #0
	bx lr
	arm_func_end GpiGetPeerByAddr

