	.include "asm/macros.inc"
	.include "include/gpiPeer.inc"

	.text

	arm_func_start gpiProcessPeerInitiatingConnection
gpiProcessPeerInitiatingConnection: ; 0x023072D0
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
	bl gpiPeerStartConnect
	cmp r0, #0
	beq _02307568
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307340:
	ldrh r1, [r6, #0xc]
	ldr r0, [r6, #8]
	add r2, sp, #8
	bl gsUdpEngineGetPeerState
	ldr r0, [sp, #8]
	cmp r0, #1
	bne _02307568
	ldr r1, [r6, #0x10]
	add r2, sp, #0xc
	mov r0, r7
	mov r5, #1
	bl gpiGetProfile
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
	bl gsifree
	ldr r0, [sp, #0xc]
	mov r1, #0
	str r1, [r0, #0x1c]
	ldr r0, [sp, #0xc]
	bl gpiCanFreeProfile
	cmp r0, #0
	beq _02307490
	ldr r1, [sp, #0xc]
	mov r0, r7
	bl gpiRemoveProfile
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
	bl gpiPeerGetSig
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
	bl gpiSendBufferToPeer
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
	arm_func_end gpiProcessPeerInitiatingConnection

	arm_func_start gpiProcessPeerAcceptingConnection
gpiProcessPeerAcceptingConnection: ; 0x023075E0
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
	bl gsUdpEngineGetPeerState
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
	bl gpiSendBufferToPeer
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
	arm_func_end gpiProcessPeerAcceptingConnection

	arm_func_start gpiPeerSendMessages
gpiPeerSendMessages: ; 0x02307824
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
	bl gpiSendBufferToPeer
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
	arm_func_end gpiPeerSendMessages

	arm_func_start gpiProcessPeerConnected
gpiProcessPeerConnected: ; 0x023078FC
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
	bl gpiSendBufferToPeer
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
	bl gpiPeerSendMessages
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
	bl gsimalloc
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
	bl gsimalloc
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
	bl gpiSendBuddyMessage
	b _02307C2C
_02307BD4:
	mov r0, r7
	mov r1, r6
	bl gpiBuddyHandleKeyRequest
	cmp r0, #0
	beq _02307C2C
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307BF0:
	mov r0, r7
	mov r1, r6
	bl gpiBuddyHandleKeyReply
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
	bl gsUdpEngineGetPeerState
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
	arm_func_end gpiProcessPeerConnected

	arm_func_start gpiCheckTimedOutPeerOperations
gpiCheckTimedOutPeerOperations: ; 0x02307C78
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
	bl gsimalloc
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
	bl gpiPeerRemoveOp
_02307D24:
	ldr r6, [r6, #0xc]
_02307D28:
	cmp r6, #0
	ldrne r0, [r7, #0x48]
	cmpne r6, r0
	bne _02307CA4
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end gpiCheckTimedOutPeerOperations

	arm_func_start gpiProcessPeer
gpiProcessPeer: ; 0x02307D40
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
	bl gpiProcessPeerInitiatingConnection
	mov r4, r0
	b _02307D88
_02307D80:
	bl gpiProcessPeerAcceptingConnection
	mov r4, r0
_02307D88:
	cmp r4, #0
	ldreq r0, [r5]
	cmpeq r0, #0x69
	bne _02307DB4
	mov r0, r6
	mov r1, r5
	bl gpiProcessPeerConnected
	mov r4, r0
	mov r0, r6
	mov r1, r5
	bl gpiCheckTimedOutPeerOperations
_02307DB4:
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end gpiProcessPeer

	arm_func_start gpiDestroyPeer
gpiDestroyPeer: ; 0x02307DBC
	stmdb sp!, {r4, lr}
	mov r4, r1
	ldr r0, [r4, #0x1c]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x1c]
	ldr r0, [r4, #0x2c]
	bl gsifree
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
	bl gsifree
	ldmia sp!, {r4, pc}
	arm_func_end gpiDestroyPeer

	arm_func_start gpiRemovePeer
gpiRemovePeer: ; 0x02307E08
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
	bl gpiSendServerBuddyMessage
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
	bl gpiDestroyPeer
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end gpiRemovePeer

	arm_func_start gpiProcessPeers
gpiProcessPeers: ; 0x02307ED4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	ldr r5, [r4]
	bl gsUdpEngineThink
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
	bl gpiRemovePeer
	b _02307F4C
_02307F14:
	bl gpiProcessPeer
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
	bl gpiRemovePeer
_02307F4C:
	mov r7, r6
	cmp r6, #0
	bne _02307EF4
_02307F58:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end gpiProcessPeers

	arm_func_start gpiGetPeerByProfile
gpiGetPeerByProfile: ; 0x02307F60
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
	arm_func_end gpiGetPeerByProfile

	arm_func_start gpiGetPeerByAddr
gpiGetPeerByAddr: ; 0x02307F90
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
	arm_func_end gpiGetPeerByAddr

	arm_func_start gpiFreeMessage
gpiFreeMessage: ; 0x02307FD8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4]
	bl gsifree
	mov r0, #0
	str r0, [r4]
	ldmia sp!, {r4, pc}
	arm_func_end gpiFreeMessage

	arm_func_start gpiAddPeer
gpiAddPeer: ; 0x02307FF4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r5, [r0]
	mov r0, #0x50
	mov r7, r1
	mov r6, r2
	bl gsimalloc
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r1, #0
	mov r2, #0x50
	bl memset
	mov r0, #0x64
	stmia r4, {r0, r6}
	mov r0, #0
	str r7, [r4, #0x10]
	bl time_gsi
	add r0, r0, #0x710
	add r0, r0, #0x2000
	str r0, [r4, #0x14]
	ldr r0, [r5, #0x5d4]
	ldr r2, _0230807C ; =gpiFreeMessage
	str r0, [r4, #0x4c]
	mov r0, #0x18
	mov r1, #0
	bl ArrayNew
	str r0, [r4, #0x3c]
	str r4, [r5, #0x5d4]
	mov r1, #0
	str r1, [r4, #0x44]
	str r1, [r4, #0x48]
	mov r0, r4
	str r1, [r4, #0x40]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0230807C: .word gpiFreeMessage
	arm_func_end gpiAddPeer

	arm_func_start gpiPeerGetSig
gpiPeerGetSig: ; 0x02308080
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x10
	mov r2, #0
	str r2, [sp]
	mov r4, r1
	str r2, [sp, #4]
	add r3, sp, #0xc
	mov r1, #2
	mov r5, r0
	str r2, [sp, #8]
	bl gpiAddOperation
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, [sp, #0xc]
	ldr r1, [r4, #0x10]
	ldr r2, [r0, #0x18]
	mov r0, r5
	bl gpiSendGetInfo
	cmp r0, #0
	moveq r0, #0x65
	streq r0, [r4]
	moveq r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gpiPeerGetSig

	arm_func_start gpiPeerStartConnect
gpiPeerStartConnect: ; 0x023080E4
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	mov r5, r1
	ldr r1, [r5, #0x10]
	mov r6, r0
	add r2, sp, #4
	ldr r4, [r6]
	bl gpiGetProfile
	cmp r0, #0
	bne _02308124
	ldr r1, _023081D8 ; =ov00_0231B798
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #8
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_02308124:
	ldr r0, [sp, #4]
	ldr r0, [r0, #0xc]
	cmp r0, #0
	beq _023081C4
	ldrh r1, [r0, #0x20]
	ldr r0, [r0, #0x1c]
	add r2, sp, #0
	bl gsUdpEngineGetPeerState
	ldr r0, [sp]
	cmp r0, #1
	cmpeq r0, #0
	beq _023081A4
	ldr r0, [sp, #4]
	ldr r3, _023081DC ; =0x00002710
	ldr r0, [r0, #0xc]
	add r2, r4, #0x220
	ldrh r1, [r0, #0x20]
	ldr r0, [r0, #0x1c]
	bl gsUdpEngineStartTalkingToPeer
	cmp r0, #5
	beq _023081A4
	ldr r2, _023081E0 ; =ov00_0231B84C
	mov r0, r6
	mov r1, #5
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #0
	bl gpiCallErrorCallback
	add sp, sp, #8
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_023081A4:
	ldr r0, [sp, #4]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x1c]
	str r0, [r5, #8]
	ldr r0, [sp, #4]
	ldr r0, [r0, #0xc]
	ldrh r0, [r0, #0x20]
	strh r0, [r5, #0xc]
_023081C4:
	mov r0, #0x67
	str r0, [r5]
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_023081D8: .word ov00_0231B798
_023081DC: .word 0x00002710
_023081E0: .word ov00_0231B84C
	arm_func_end gpiPeerStartConnect

	arm_func_start gpiPeerAddMessage
gpiPeerAddMessage: ; 0x023081E4
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x18
	movs r4, r1
	mov r8, r0
	mov r7, r2
	mov r6, r3
	addeq sp, sp, #0x18
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	cmp r6, #0
	addeq sp, sp, #0x18
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	mov r0, r6
	bl strlen
	mov r5, r0
	add r1, sp, #0
	mov r3, #0
	str r3, [r1, #0x10]
	ldr r2, _02308340 ; =ov00_0231B884
	mov r0, r8
	str r3, [r1]
	str r3, [r1, #4]
	str r3, [r1, #8]
	str r3, [r1, #0xc]
	str r3, [r1, #0x14]
	str r7, [sp, #0x10]
	bl gpiAppendStringToBuffer
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	add r1, sp, #0
	mov r0, r8
	mov r2, r7
	bl gpiAppendIntToBuffer
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r2, _02308344 ; =ov00_0231B888
	add r1, sp, #0
	mov r0, r8
	bl gpiAppendStringToBuffer
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	add r1, sp, #0
	mov r0, r8
	mov r2, r5
	bl gpiAppendIntToBuffer
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r2, _02308348 ; =ov00_0231B890
	add r1, sp, #0
	mov r0, r8
	bl gpiAppendStringToBuffer
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr ip, [sp, #8]
	add r1, sp, #0
	mov r0, r8
	mov r2, r6
	mov r3, r5
	str ip, [sp, #0x14]
	bl gpiAppendStringToBufferLen
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	add r1, sp, #0
	mov r0, r8
	mov r2, #0
	bl gpiAppendCharToBuffer
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r0, [r4, #0x3c]
	add r1, sp, #0
	bl ArrayAppend
	mov r0, #0
	bl time_gsi
	add r0, r0, #0x710
	add r0, r0, #0x2000
	str r0, [r4, #0x14]
	mov r0, #0
	add sp, sp, #0x18
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02308340: .word ov00_0231B884
_02308344: .word ov00_0231B888
_02308348: .word ov00_0231B890
	arm_func_end gpiPeerAddMessage

	arm_func_start gpiPeerStartTransferMessage
gpiPeerStartTransferMessage: ; 0x0230834C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x48
	mov r4, r1
	cmp r3, #0
	mov r5, r0
	addeq sp, sp, #0x48
	ldr lr, [r3]
	ldmib r3, {r1, ip}
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, pc}
	str r1, [sp]
	ldr r1, _023083A4 ; =ov00_0231B898
	add r0, sp, #8
	mov r3, lr
	str ip, [sp, #4]
	bl OS_SPrintf
	add r2, sp, #8
	mov r0, r5
	mov r1, r4
	bl gpiSendOrBufferString
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_023083A4: .word ov00_0231B898
	arm_func_end gpiPeerStartTransferMessage

	arm_func_start gpiPeerFinishTransferMessage
gpiPeerFinishTransferMessage: ; 0x023083A8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x20
	movs r6, r1
	mov r7, r0
	mov r5, r2
	mov r4, r3
	addeq sp, sp, #0x20
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mvn r0, #0
	cmp r5, #0
	ldreq r5, _02308474 ; =ov00_0231B8AC
	cmp r4, r0
	bne _023083EC
	mov r0, r5
	bl strlen
	mov r4, r0
_023083EC:
	ldr r1, _02308478 ; =ov00_0231B8B0
	add r0, sp, #0
	mov r2, r4
	bl OS_SPrintf
	add r2, sp, #0
	mov r0, r7
	mov r1, r6
	bl gpiSendOrBufferString
	cmp r0, #0
	addne sp, sp, #0x20
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, r7
	mov r1, r6
	mov r2, r5
	mov r3, r4
	bl gpiSendOrBufferStringLenToPeer
	cmp r0, #0
	addne sp, sp, #0x20
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, r7
	mov r1, r6
	mov r2, #0
	bl gpiSendOrBufferChar
	cmp r0, #0
	addne sp, sp, #0x20
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, #0
	bl time_gsi
	add r0, r0, #0x710
	add r0, r0, #0x2000
	str r0, [r6, #0x14]
	mov r0, #0
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02308474: .word ov00_0231B8AC
_02308478: .word ov00_0231B8B0
	arm_func_end gpiPeerFinishTransferMessage


	arm_func_start gpiPeerLeftCallback
gpiPeerLeftCallback: ; 0x0230847C
	stmdb sp!, {r3, lr}
	mov ip, r0
	mov r2, r1
	mov r0, r3
	mov r1, ip
	bl gpiGetPeerByAddr
	cmp r0, #0
	movne r1, #0x6a
	strne r1, [r0]
	ldmia sp!, {r3, pc}
	arm_func_end gpiPeerLeftCallback

	arm_func_start gpiPeerMessageCallback
gpiPeerMessageCallback: ; 0x023084A4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r4, [sp, #0x24]
	mov r7, r0
	mov r6, r1
	mov sl, r2
	mov r0, r4
	mov r1, r7
	mov r2, r6
	mov sb, r3
	bl gpiGetPeerByAddr
	movs r5, r0
	bne _023084FC
	mov r0, r4
	mvn r1, #0
	mov r2, #0
	bl gpiAddPeer
	movs r5, r0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	mov r0, #0x68
	str r0, [r5]
	str r7, [r5, #8]
	strh r6, [r5, #0xc]
_023084FC:
	ldr r7, [r5, #0x24]
	ldr r8, [r5, #0x20]
	ldr r6, [r5, #0x1c]
	sub r0, r8, r7
	cmp sb, r0
	ble _02308564
	cmp sb, #0x800
	movlt r0, #0x800
	movge r0, sb
	add r8, r7, r0
	mov r0, r6
	add r1, r8, #1
	bl gsirealloc
	cmp r0, #0
	bne _02308560
	mov r0, r6
	bl gsifree
	ldr r1, _02308598 ; =ov00_0231B838
	mov r0, r4
	bl gpiSetErrorString
	mov r0, r4
	mov r1, #1
	mov r2, #0
	bl gpiCallErrorCallback
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_02308560:
	mov r6, r0
_02308564:
	mov r1, sl
	mov r2, sb
	add r0, r6, r7
	bl memcpy
	str r6, [r5, #0x1c]
	ldr r0, [r5, #0x24]
	mov r1, #0
	add r0, r0, sb
	str r0, [r5, #0x24]
	str r8, [r5, #0x20]
	ldr r0, [r5, #0x24]
	strb r1, [r6, r0]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_02308598: .word ov00_0231B838
	arm_func_end gpiPeerMessageCallback

	arm_func_start gpiPeerAcceptedCallback
gpiPeerAcceptedCallback: ; 0x0230859C
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r2, r1
	mov r1, r4
	ldr r0, [sp, #8]
	mov r4, r3
	bl gpiGetPeerByAddr
	cmp r0, #0
	cmpne r4, #0
	movne r1, #0x6a
	strne r1, [r0]
	ldmia sp!, {r4, pc}
	arm_func_end gpiPeerAcceptedCallback

	arm_func_start gpiPeerPingReplyCallback
gpiPeerPingReplyCallback: ; 0x023085CC
	bx lr
	arm_func_end gpiPeerPingReplyCallback

	arm_func_start gpiPeerAddOp
gpiPeerAddOp: ; 0x023085D0
	cmp r0, #0
	cmpne r1, #0
	bxeq lr
	ldr r2, [r0, #0x40]
	cmp r2, #0
	bne _023085F8
	str r1, [r0, #0x44]
	str r1, [r0, #0x48]
	str r1, [r0, #0x40]
	bx lr
_023085F8:
	ldr r3, [r0, #0x48]
	ldr r2, [r0, #0x44]
	cmp r2, r3
	streq r1, [r2, #0xc]
	streq r1, [r0, #0x48]
	strne r1, [r3, #0xc]
	strne r1, [r0, #0x48]
	bx lr
	arm_func_end gpiPeerAddOp

	arm_func_start gpiPeerRemoveOp
gpiPeerRemoveOp: ; 0x02308618
	stmdb sp!, {r3, lr}
	cmp r0, #0
	cmpne r1, #0
	ldmeqia sp!, {r3, pc}
	ldr r2, [r0, #0x40]
	cmp r2, #0
	ldmeqia sp!, {r3, pc}
	ldr r3, [r0, #0x44]
	ldr r2, [r0, #0x48]
	cmp r3, r2
	cmpeq r3, r1
	bne _0230865C
	ldr r2, [r1, #0xc]
	str r2, [r0, #0x48]
	str r2, [r0, #0x44]
	str r2, [r0, #0x40]
	b _023086A0
_0230865C:
	cmp r3, r1
	bne _02308674
	ldr r2, [r3, #0xc]
	str r2, [r0, #0x44]
	str r2, [r0, #0x40]
	b _023086A0
_02308674:
	ldr r0, [r3, #0xc]
	cmp r0, r1
	beq _02308698
_02308680:
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r3, r0
	ldr r0, [r0, #0xc]
	cmp r0, r1
	bne _02308680
_02308698:
	ldr r0, [r1, #0xc]
	str r0, [r3, #0xc]
_023086A0:
	mov r0, r1
	bl gsifree
	ldmia sp!, {r3, pc}
	arm_func_end gpiPeerRemoveOp
