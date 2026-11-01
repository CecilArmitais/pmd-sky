	.include "asm/macros.inc"
	.include "include/gs_gt2Main.inc"

	.text

	arm_func_start gt2CreateSocket
gt2CreateSocket: ; 0x0230E074
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr lr, [sp, #0x10]
	mov ip, #0
	str lr, [sp]
	str ip, [sp, #4]
	bl gti2CreateSocket
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	arm_func_end gt2CreateSocket

	arm_func_start gt2CloseSocket
gt2CloseSocket: ; 0x0230E098
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl gt2CloseAllConnectionsHard
	mov r0, r4
	bl gti2CloseSocket
	ldmia sp!, {r4, pc}
	arm_func_end gt2CloseSocket

	arm_func_start gt2Think
gt2Think: ; 0x0230E0B0
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl gti2ReceiveMessages
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	mov r0, r4
	bl gti2SocketConnectionsThink
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	mov r0, r4
	bl gti2FreeClosedConnections
	ldmia sp!, {r4, pc}
	arm_func_end gt2Think

	arm_func_start gt2Listen
gt2Listen: ; 0x0230E0E0
	ldr ip, _0230E0E8 ; =gti2Listen
	bx ip
	.align 2, 0
_0230E0E8: .word gti2Listen
	arm_func_end gt2Listen

	arm_func_start gt2Accept
gt2Accept: ; 0x0230E0EC
	ldr ip, _0230E0F4 ; =gti2AcceptConnection
	bx ip
	.align 2, 0
_0230E0F4: .word gti2AcceptConnection
	arm_func_end gt2Accept

	arm_func_start gt2Reject
gt2Reject: ; 0x0230E0F8
	ldr ip, _0230E100 ; =gti2RejectConnection
	bx ip
	.align 2, 0
_0230E100: .word gti2RejectConnection
	arm_func_end gt2Reject

	arm_func_start gt2Connect
gt2Connect: ; 0x0230E104
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0xc
	mov r6, r0
	mov r5, r1
	mov r0, r2
	add r1, sp, #4
	add r2, sp, #0
	mov r4, r3
	bl gt2StringToAddress
	cmp r0, #0
	ldrne r2, [sp, #4]
	cmpne r2, #0
	ldrneh r3, [sp]
	cmpne r3, #0
	addeq sp, sp, #0xc
	moveq r0, #4
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	mov r1, r2, lsr #0x18
	mov r0, r2, lsr #8
	mov r7, r2, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	mov r8, r2, lsl #0x18
	orr r0, r1, r0
	and r7, r7, #0xff0000
	and r1, r8, #0xff000000
	orr r0, r7, r0
	orr r0, r1, r0
	and r0, r0, #0xe0000000
	cmp r0, #0xe0000000
	addeq sp, sp, #0xc
	moveq r0, #4
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	add r1, sp, #8
	mov r0, r6
	bl gti2NewOutgoingConnection
	cmp r0, #0
	addne sp, sp, #0xc
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r1, [sp, #0x2c]
	ldr r0, [sp, #8]
	ldr r2, [sp, #0x28]
	str r1, [r0, #0x20]
	ldr r0, [sp, #8]
	ldr r3, [sp, #0x30]
	mov r1, r4
	bl gti2StartConnectionAttempt
	movs r4, r0
	beq _0230E1DC
	ldr r0, [sp, #8]
	bl gti2FreeSocketConnection
	add sp, sp, #0xc
	mov r0, r4
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_0230E1DC:
	ldr r0, [sp, #0x34]
	cmp r0, #0
	bne _0230E200
	cmp r5, #0
	ldrne r0, [sp, #8]
	add sp, sp, #0xc
	strne r0, [r5]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_0230E200:
	ldr r1, [sp, #8]
	mov r8, #1
	ldr r0, [r1, #0x24]
	mov r7, #0
	add r0, r0, #1
	str r0, [r1, #0x24]
	mov r4, r8
_0230E21C:
	mov r0, r6
	bl gt2Think
	ldr r0, [sp, #8]
	ldr r0, [r0, #0xc]
	cmp r0, #5
	movge sb, r8
	movlt sb, r7
	cmp sb, #0
	bne _0230E248
	mov r0, r4
	bl msleep
_0230E248:
	cmp sb, #0
	beq _0230E21C
	ldr r1, [sp, #8]
	ldr r0, [r1, #0x24]
	sub r0, r0, #1
	str r0, [r1, #0x24]
	ldr r1, [sp, #8]
	ldr r0, [r1, #0xc]
	cmp r0, #5
	streq r1, [r5]
	ldr r0, [sp, #8]
	ldr r0, [r0, #0x18]
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	arm_func_end gt2Connect

	arm_func_start gt2Send
gt2Send: ; 0x0230E280
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r5, r0
	ldr r0, [r5, #0xc]
	mov r4, r3
	cmp r0, #5
	addne sp, sp, #8
	movne r0, #8
	ldmneia sp!, {r3, r4, r5, lr}
	addne sp, sp, #0x10
	bxne lr
	add r0, sp, #0x1c
	add r1, sp, #0x20
	bl gti2MessageCheck
	cmp r4, #0
	beq _0230E318
	ldr r0, [r5, #8]
	ldr r0, [r0, #0x40]
	cmp r0, #2
	bne _0230E318
	ldr r0, [sp, #0x1c]
	add r3, sp, #4
	ldrb r1, [r0]
	ldrb r0, [r0, #1]
	ldr r2, [sp, #0x20]
	strb r1, [r3]
	strb r0, [r3, #1]
	ldr r0, [r5, #8]
	ldrh r1, [sp, #4]
	ldr r0, [r0, #0x44]
	add r0, r1, r0
	cmp r2, r0
	addne sp, sp, #8
	movne r0, #9
	ldmneia sp!, {r3, r4, r5, lr}
	addne sp, sp, #0x10
	bxne lr
_0230E318:
	ldr r0, [r5, #0x98]
	bl ArrayLength
	cmp r0, #0
	beq _0230E354
	str r4, [sp]
	ldr r2, [sp, #0x1c]
	ldr r3, [sp, #0x20]
	mov r0, r5
	mov r1, #0
	bl gti2SendFilterCallback
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r3, r4, r5, lr}
	add sp, sp, #0x10
	bx lr
_0230E354:
	ldr r1, [sp, #0x1c]
	ldr r2, [sp, #0x20]
	mov r0, r5
	mov r3, r4
	bl gti2Send
	cmp r0, #0
	movne r0, #0
	moveq r0, #0xa
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, lr}
	add sp, sp, #0x10
	bx lr
	arm_func_end gt2Send

	arm_func_start gt2CloseConnectionHard
gt2CloseConnectionHard: ; 0x0230E384
	ldr ip, _0230E390 ; =gti2CloseConnection
	mov r1, #1
	bx ip
	.align 2, 0
_0230E390: .word gti2CloseConnection
	arm_func_end gt2CloseConnectionHard

	arm_func_start gti2CloseAllConnectionsHardMap
gti2CloseAllConnectionsHardMap: ; 0x0230E394
	ldr ip, _0230E3A0 ; =gt2CloseConnectionHard
	ldr r0, [r0]
	bx ip
	.align 2, 0
_0230E3A0: .word gt2CloseConnectionHard
	arm_func_end gti2CloseAllConnectionsHardMap

	arm_func_start gt2CloseAllConnectionsHard
gt2CloseAllConnectionsHard: ; 0x0230E3A4
	stmdb sp!, {r3, lr}
	ldr r1, _0230E3E0 ; =ov00_02328E18
	ldr r2, [r1]
	cmp r2, #1
	ldmeqia sp!, {r3, pc}
	mov r2, #1
	str r2, [r1]
	ldr r0, [r0, #0xc]
	ldr r1, _0230E3E4 ; =gti2CloseAllConnectionsHardMap
	mov r2, #0
	bl TableMapSafe
	ldr r0, _0230E3E0 ; =ov00_02328E18
	mov r1, #0
	str r1, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0230E3E0: .word ov00_02328E18
_0230E3E4: .word gti2CloseAllConnectionsHardMap
	arm_func_end gt2CloseAllConnectionsHard
