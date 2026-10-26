	.include "asm/macros.inc"
	.include "include/gsUdpEngine.inc"

	.text

	arm_func_start gsUdpEngineGetEngine
gsUdpEngineGetEngine: ; 0x022F7C58
	ldr r0, _022F7C60 ; =ov00_0232896C
	bx lr
	.align 2, 0
_022F7C60: .word ov00_0232896C
	arm_func_end gsUdpEngineGetEngine

	arm_func_start gsUdpMsgHandlerFree
gsUdpMsgHandlerFree: ; 0x022F7C64
	ldr ip, _022F7C70 ; =ArrayFree
	ldr r0, [r0, #0x20]
	bx ip
	.align 2, 0
_022F7C70: .word ArrayFree
	arm_func_end gsUdpMsgHandlerFree

	arm_func_start gsUdpMsgHandlerCompare
gsUdpMsgHandlerCompare: ; 0x022F7C74
	ldr ip, _022F7C80 ; =memcmp
	mov r2, #0x10
	bx ip
	.align 2, 0
_022F7C80: .word memcmp
	arm_func_end gsUdpMsgHandlerCompare

	arm_func_start gsUdpMsgHandlerCompare2
gsUdpMsgHandlerCompare2: ; 0x022F7C84
	ldr ip, _022F7C98 ; =memcmp
	add r0, r0, #0x10
	add r1, r1, #0x10
	mov r2, #0x10
	bx ip
	.align 2, 0
_022F7C98: .word memcmp
	arm_func_end gsUdpMsgHandlerCompare2

	arm_func_start gsUdpRemotePeerCompare
gsUdpRemotePeerCompare: ; 0x022F7C9C
	ldr r3, [r0]
	ldr r2, [r1]
	cmp r3, r2
	movne r0, #1
	bxne lr
	ldrh r2, [r0, #4]
	ldrh r0, [r1, #4]
	cmp r2, r0
	movne r0, #1
	moveq r0, #0
	bx lr
	arm_func_end gsUdpRemotePeerCompare

	arm_func_start gsUdpRemotePeerCompare2
gsUdpRemotePeerCompare2: ; 0x022F7CC8
	ldr r2, [r0, #8]
	ldr r0, [r1, #8]
	cmp r2, r0
	movne r0, #1
	moveq r0, #0
	bx lr
	arm_func_end gsUdpRemotePeerCompare2

	arm_func_start gsUdpSocketError
gsUdpSocketError: ; 0x022F7CE0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	bl gsUdpEngineGetEngine
	mov r7, r0
	ldr r2, [r7, #0x24]
	cmp r2, #0
	beq _022F7D04
	ldr r1, [r7, #0x2c]
	mov r0, #3
	blx r2
_022F7D04:
	ldr r0, [r7, #8]
	bl ArrayLength
	mov r6, r0
	mov r5, #0
	cmp r6, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, pc}
	mov r4, #3
_022F7D20:
	ldr r0, [r7, #8]
	mov r1, r5
	bl ArrayNth
	ldr r2, [r0, #0x34]
	cmp r2, #0
	beq _022F7D44
	ldr r1, [r0, #0x38]
	mov r0, r4
	blx r2
_022F7D44:
	add r5, r5, #1
	cmp r5, r6
	blt _022F7D20
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end gsUdpSocketError

	arm_func_start gsUdpClosedRoutingCB
gsUdpClosedRoutingCB: ; 0x022F7D54
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x10
	mov r8, r1
	mov sb, r0
	bl gsUdpEngineGetEngine
	sub r1, r8, #2
	cmp r1, #1
	mov r5, r0
	movls r8, #2
	bls _022F7D84
	cmp r8, #4
	moveq r8, #3
_022F7D84:
	ldr r0, [r5, #8]
	bl ArrayLength
	mov r7, r0
	cmp r7, #0
	mov r6, #0
	ble _022F7DF0
_022F7D9C:
	ldr r0, [r5, #8]
	mov r1, r6
	bl ArrayNth
	mov r4, r0
	ldr r0, [r4, #0x24]
	cmp r0, #0
	beq _022F7DE4
	mov r0, sb
	bl gt2GetRemoteIP
	mov sl, r0
	mov r0, sb
	bl gt2GetRemotePort
	mov r1, r0
	mov r0, sl
	mov r2, r8
	ldr r3, [r4, #0x38]
	ldr r4, [r4, #0x24]
	blx r4
_022F7DE4:
	add r6, r6, #1
	cmp r6, r7
	blt _022F7D9C
_022F7DF0:
	ldr r0, [r5, #0x14]
	cmp r0, #0
	beq _022F7E28
	mov r0, sb
	bl gt2GetRemoteIP
	mov r4, r0
	mov r0, sb
	bl gt2GetRemotePort
	mov r1, r0
	ldr r3, [r5, #0x2c]
	mov r0, r4
	mov r2, r8
	ldr r4, [r5, #0x14]
	blx r4
_022F7E28:
	str sb, [sp, #0xc]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r5, #4]
	ldr r2, _022F7E68 ; =gsUdpRemotePeerCompare2
	add r1, sp, #4
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	addeq sp, sp, #0x10
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, [r5, #4]
	bl ArrayDeleteAt
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F7E68: .word gsUdpRemotePeerCompare2
	arm_func_end gsUdpClosedRoutingCB

	arm_func_start gsUdpConnectedRoutingCB
gsUdpConnectedRoutingCB: ; 0x022F7E6C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x20
	mov r4, r1
	mov r5, r0
	bl gsUdpEngineGetEngine
	mov r7, r0
	cmp r4, #7
	addls pc, pc, r4, lsl #2
	b _022F7EE0
_022F7E90: ; jump table
	b _022F7ED4 ; case 0
	b _022F7EE0 ; case 1
	b _022F7EBC ; case 2
	b _022F7EE0 ; case 3
	b _022F7EE0 ; case 4
	b _022F7EE0 ; case 5
	b _022F7EC8 ; case 6
	b _022F7EB0 ; case 7
_022F7EB0:
	mov r0, #7
	str r0, [sp, #4]
	b _022F7EE8
_022F7EBC:
	mov r0, #2
	str r0, [sp, #4]
	b _022F7EE8
_022F7EC8:
	mov r0, #6
	str r0, [sp, #4]
	b _022F7EE8
_022F7ED4:
	mov r0, #0
	str r0, [sp, #4]
	b _022F7EE8
_022F7EE0:
	mov r0, #0xd
	str r0, [sp, #4]
_022F7EE8:
	cmp r4, #2
	bne _022F7F38
	mov r0, r5
	bl gt2GetRemoteIP
	str r0, [sp, #0x14]
	mov r0, r5
	bl gt2GetRemotePort
	strh r0, [sp, #0x18]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r7, #4]
	ldr r2, _022F8080 ; =gsUdpRemotePeerCompare
	add r1, sp, #0x14
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F7F38
	ldr r0, [r7, #4]
	bl ArrayDeleteAt
_022F7F38:
	ldr r0, [r7, #8]
	bl ArrayLength
	mov sb, r0
	cmp sb, #0
	mov r8, #0
	ble _022F8010
	mvn r6, #0
_022F7F54:
	ldr r0, [r7, #8]
	mov r1, r8
	bl ArrayNth
	mov sl, r0
	mov r0, r5
	bl gt2GetRemoteIP
	str r0, [sp, #8]
	mov r0, r5
	bl gt2GetRemotePort
	strh r0, [sp, #0xc]
	mov r0, #0
	str r0, [sp]
	ldr r0, [sl, #0x20]
	ldr r2, _022F8080 ; =gsUdpRemotePeerCompare
	add r1, sp, #8
	mov r3, #0
	bl ArraySearch
	mov fp, r0
	cmp fp, r6
	beq _022F8004
	ldr r0, [sl, #0x2c]
	cmp r0, #0
	beq _022F7FF0
	cmp r4, #2
	moveq r6, #1
	mov r0, r5
	movne r6, #0
	bl gt2GetRemoteIP
	mov r4, r0
	mov r0, r5
	bl gt2GetRemotePort
	ldr r1, [sl, #0x38]
	ldr r2, [sp, #4]
	str r1, [sp]
	mov r1, r0
	mov r0, r4
	ldr r4, [sl, #0x2c]
	mov r3, r6
	blx r4
_022F7FF0:
	ldr r0, [sl, #0x20]
	mov r1, fp
	bl ArrayDeleteAt
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F8004:
	add r8, r8, #1
	cmp r8, sb
	blt _022F7F54
_022F8010:
	ldr r0, [r7, #0x30]
	cmp r0, #0
	addle sp, sp, #0x20
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r7, #0x10]
	cmp r0, #0
	beq _022F806C
	cmp r4, #2
	moveq r8, #1
	mov r0, r5
	movne r8, #0
	bl gt2GetRemoteIP
	mov r6, r0
	mov r0, r5
	bl gt2GetRemotePort
	ldr r2, [r7, #0x2c]
	mov r1, r0
	str r2, [sp]
	ldr r4, [r7, #0x10]
	ldr r2, [sp, #4]
	mov r0, r6
	mov r3, r8
	blx r4
_022F806C:
	ldr r0, [r7, #0x30]
	sub r0, r0, #1
	str r0, [r7, #0x30]
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F8080: .word gsUdpRemotePeerCompare
	arm_func_end gsUdpConnectedRoutingCB

	arm_func_start gsUdpPingRoutingCB
gsUdpPingRoutingCB: ; 0x022F8084
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r5, r0
	mov r4, r1
	bl gsUdpEngineGetEngine
	mov r8, r0
	ldr r0, [r8, #8]
	bl ArrayLength
	mov sb, r0
	cmp sb, #0
	mov r6, #0
	ble _022F8108
_022F80B0:
	ldr r0, [r8, #8]
	mov r1, r6
	bl ArrayNth
	mov r7, r0
	ldr r0, [r7, #0x30]
	cmp r0, #0
	beq _022F80FC
	mov r0, r5
	bl gt2GetRemoteIP
	mov r6, r0
	mov r0, r5
	bl gt2GetRemotePort
	mov r1, r0
	ldr r3, [r7, #0x38]
	ldr r5, [r7, #0x30]
	mov r0, r6
	mov r2, r4
	blx r5
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F80FC:
	add r6, r6, #1
	cmp r6, sb
	blt _022F80B0
_022F8108:
	ldr r0, [r8, #0x18]
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	mov r0, r5
	bl gt2GetRemoteIP
	mov r6, r0
	mov r0, r5
	bl gt2GetRemotePort
	mov r1, r0
	ldr r3, [r8, #0x2c]
	ldr r5, [r8, #0x18]
	mov r0, r6
	mov r2, r4
	blx r5
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end gsUdpPingRoutingCB

	arm_func_start gsUdpReceivedRoutingCB
gsUdpReceivedRoutingCB: ; 0x022F8144
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x44
	mov r5, r2
	mov r7, r0
	mov r6, r1
	mov r4, r3
	bl gsUdpEngineGetEngine
	mov sl, r0
	cmp r5, #0x10
	blt _022F8218
	add r8, sp, #0x18
	mov r3, r6
	mov r2, #8
_022F8178:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [r8]
	strb r0, [r8, #1]
	add r8, r8, #2
	bne _022F8178
	mov r3, #0
	str r3, [sp]
	ldr r0, [sl, #8]
	ldr r2, _022F8268 ; =gsUdpMsgHandlerCompare2
	add r1, sp, #8
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F8218
	ldr r0, [sl, #8]
	bl ArrayNth
	mov sb, r0
	ldr r0, [sb, #0x28]
	cmp r0, #0
	beq _022F8218
	mov r0, r7
	bl gt2GetRemoteIP
	mov r8, r0
	mov r0, r7
	bl gt2GetRemotePort
	str r4, [sp]
	ldr r2, [sb, #0x38]
	mov r1, r0
	str r2, [sp, #4]
	ldr r4, [sb, #0x28]
	mov r0, r8
	add r2, r6, #0x10
	sub r3, r5, #0x10
	blx r4
	add sp, sp, #0x44
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F8218:
	ldr r0, [sl, #0x1c]
	cmp r0, #0
	addeq sp, sp, #0x44
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	mov r0, r7
	bl gt2GetRemoteIP
	mov r8, r0
	mov r0, r7
	bl gt2GetRemotePort
	str r4, [sp]
	ldr r2, [sl, #0x2c]
	mov r1, r0
	str r2, [sp, #4]
	ldr r4, [sl, #0x1c]
	mov r0, r8
	mov r2, r6
	mov r3, r5
	blx r4
	add sp, sp, #0x44
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F8268: .word gsUdpMsgHandlerCompare2
	arm_func_end gsUdpReceivedRoutingCB

	arm_func_start gsUdpUnrecognizedMsgCB
gsUdpUnrecognizedMsgCB: ; 0x022F826C
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r6, r1
	mov r5, r2
	mov r4, r3
	bl gsUdpEngineGetEngine
	ldr lr, [r0, #0x28]
	cmp lr, #0
	beq _022F82C0
	ldr ip, [r0, #0x2c]
	ldr r3, [sp, #0x18]
	mov r0, r6
	mov r1, r5
	mov r2, r4
	str ip, [sp]
	blx lr
	cmp r0, #0
	movne r0, #1
	add sp, sp, #4
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_022F82C0:
	mov r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end gsUdpUnrecognizedMsgCB

	arm_func_start gsUdpConnAttemptCB
gsUdpConnAttemptCB: ; 0x022F82CC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x60
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl gsUdpEngineGetEngine
	ldr r1, [sp, #0x80]
	mov r4, r0
	cmp r1, #0x10
	blt _022F8390
	ldr r3, [sp, #0x7c]
	add ip, sp, #0x24
	mov r2, #8
_022F8300:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	bne _022F8300
	str r6, [sp, #0x18]
	strh r5, [sp, #0x1c]
	str r7, [sp, #0x20]
	ldr r0, [r4, #4]
	add r1, sp, #0x18
	bl ArrayAppend
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #8]
	ldr r2, _022F83F8 ; =gsUdpMsgHandlerCompare
	add r1, sp, #0x24
	bl ArraySearch
	mvn r1, #0
	cmp r0, r1
	beq _022F8390
	ldr r5, _022F83FC ; =gsUdpClosedRoutingCB
	ldr r4, _022F8400 ; =gsUdpConnectedRoutingCB
	ldr r3, _022F8404 ; =gsUdpPingRoutingCB
	ldr r2, _022F8408 ; =gsUdpReceivedRoutingCB
	ldr r0, [sp, #0x20]
	add r1, sp, #8
	str r5, [sp, #0x10]
	str r4, [sp, #8]
	str r3, [sp, #0x14]
	str r2, [sp, #0xc]
	bl gt2Accept
	add sp, sp, #0x60
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F8390:
	ldr ip, [r4, #0x20]
	cmp ip, #0
	beq _022F83C8
	ldr r0, [sp, #0x80]
	ldr r2, [sp, #0x78]
	str r0, [sp]
	ldr r4, [r4, #0x2c]
	ldr r3, [sp, #0x7c]
	mov r0, r6
	mov r1, r5
	str r4, [sp, #4]
	blx ip
	add sp, sp, #0x60
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F83C8:
	mov r1, #0
	mov r0, r7
	mov r2, r1
	bl gt2Reject
	ldr r0, [r4, #4]
	bl ArrayLength
	mov r1, r0
	ldr r0, [r4, #4]
	sub r1, r1, #1
	bl ArrayRemoveAt
	add sp, sp, #0x60
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022F83F8: .word gsUdpMsgHandlerCompare
_022F83FC: .word gsUdpClosedRoutingCB
_022F8400: .word gsUdpConnectedRoutingCB
_022F8404: .word gsUdpPingRoutingCB
_022F8408: .word gsUdpReceivedRoutingCB
	arm_func_end gsUdpConnAttemptCB

	arm_func_start gsUdpEngineIsInitialized
gsUdpEngineIsInitialized: ; 0x022F840C
	stmdb sp!, {r3, lr}
	bl gsUdpEngineGetEngine
	ldr r0, [r0, #0xc]
	ldmia sp!, {r3, pc}
	arm_func_end gsUdpEngineIsInitialized

	arm_func_start gsUdpEngineInitialize
gsUdpEngineInitialize: ; 0x022F841C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x1c
	mov r6, r1
	mov r7, r0
	mov r5, r2
	mov r8, r3
	bl gsUdpEngineGetEngine
	mov r4, r0
	cmp r6, #0
	ldreq r6, _022F8560 ; =0x000005DC
	cmp r5, #0
	ldr r0, [sp, #0x48]
	str r8, [r4, #0x24]
	str r0, [r4, #0x28]
	ldr r1, [sp, #0x38]
	ldr r0, [sp, #0x3c]
	str r1, [r4, #0x10]
	str r0, [r4, #0x14]
	ldr r1, [sp, #0x40]
	ldr r0, [sp, #0x44]
	str r1, [r4, #0x18]
	str r0, [r4, #0x1c]
	ldr r3, [sp, #0x4c]
	ldreq r5, _022F8564 ; =0x000005B4
	add r2, sp, #4
	mov r1, r7
	mov r0, #0
	str r3, [r4, #0x20]
	bl gt2AddressToString
	ldr r7, _022F8568 ; =gsUdpSocketError
	add r1, sp, #4
	mov r0, r4
	mov r2, r5
	mov r3, r6
	str r7, [sp]
	bl gt2CreateSocket
	cmp r0, #0
	addne sp, sp, #0x1c
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r0, #0xc
	mov r1, #1
	mov r2, #0
	bl ArrayNew
	cmp r0, #0
	str r0, [r4, #4]
	addeq sp, sp, #0x1c
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r2, _022F856C ; =gsUdpMsgHandlerFree
	mov r0, #0x3c
	mov r1, #1
	bl ArrayNew
	cmp r0, #0
	str r0, [r4, #8]
	addeq sp, sp, #0x1c
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r0, [r4]
	ldr r1, _022F8570 ; =gsUdpUnrecognizedMsgCB
	bl gt2SetUnrecognizedMessageCallback
	ldr r0, [r4]
	ldr r1, _022F8574 ; =gsUdpConnAttemptCB
	bl gt2Listen
	ldr r0, [r4]
	bl gt2GetLocalIP
	str r0, [r4, #0x34]
	ldr r0, [r4]
	bl gt2GetLocalPort
	strh r0, [r4, #0x38]
	mov r2, #0
	ldr r1, [sp, #0x50]
	str r2, [r4, #0x30]
	mov r0, #1
	str r0, [r4, #0xc]
	cmp r1, #0
	strne r1, [r4, #0x2c]
	streq r2, [r4, #0x2c]
	mov r0, #0
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022F8560: .word 0x000005DC
_022F8564: .word 0x000005B4
_022F8568: .word gsUdpSocketError
_022F856C: .word gsUdpMsgHandlerFree
_022F8570: .word gsUdpUnrecognizedMsgCB
_022F8574: .word gsUdpConnAttemptCB
	arm_func_end gsUdpEngineInitialize

	arm_func_start gsUdpEngineGetPeerState
gsUdpEngineGetPeerState: ; 0x022F8578
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r7, r0
	mov r6, r1
	mov r5, r2
	bl gsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	bne _022F85B4
	mov r0, #3
	str r0, [r5]
	add sp, sp, #0x10
	mov r0, #0xb
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F85B4:
	str r7, [sp, #4]
	strh r6, [sp, #8]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #4]
	ldr r2, _022F8618 ; =gsUdpRemotePeerCompare
	add r1, sp, #4
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	bne _022F85F8
	mov r0, #3
	str r0, [r5]
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F85F8:
	ldr r0, [r4, #4]
	bl ArrayNth
	ldr r0, [r0, #8]
	bl gt2GetConnectionState
	str r0, [r5]
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022F8618: .word gsUdpRemotePeerCompare
	arm_func_end gsUdpEngineGetPeerState

	arm_func_start gsUdpEngineStartTalkingToPeer
gsUdpEngineStartTalkingToPeer: ; 0x022F861C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x84
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl gsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x84
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	cmp r8, #0
	cmpne r7, #0
	addeq sp, sp, #0x84
	moveq r0, #0xa
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	str r8, [sp, #0x60]
	strh r7, [sp, #0x64]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #4]
	ldr r2, _022F8830 ; =gsUdpRemotePeerCompare
	add r1, sp, #0x60
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F8728
	ldr r0, [r4, #4]
	bl ArrayNth
	mov r5, r0
	ldr r0, [r5, #8]
	bl gt2GetConnectionState
	cmp r0, #1
	addeq sp, sp, #0x84
	moveq r0, #5
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	cmp r0, #0
	bne _022F8824
	add r3, sp, #0x24
	mov r2, #8
_022F86C8:
	ldrb r1, [r6]
	ldrb r0, [r6, #1]
	add r6, r6, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F86C8
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #8]
	ldr r2, _022F8834 ; =gsUdpMsgHandlerCompare
	add r1, sp, #0x24
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F8824
	ldr r0, [r4, #8]
	bl ArrayNth
	ldr r0, [r0, #0x20]
	mov r1, r5
	bl ArrayAppend
	b _022F8824
_022F8728:
	add r2, sp, #0x6c
	mov r0, r8
	mov r1, r7
	bl gt2AddressToString
	ldr r3, _022F8838 ; =gsUdpClosedRoutingCB
	ldr r2, _022F883C ; =gsUdpConnectedRoutingCB
	ldr r1, _022F8840 ; =gsUdpPingRoutingCB
	ldr r0, _022F8844 ; =gsUdpReceivedRoutingCB
	str r3, [sp, #0x1c]
	str r2, [sp, #0x14]
	str r1, [sp, #0x20]
	str r0, [sp, #0x18]
	mov r0, #0x10
	str r0, [sp]
	add r0, sp, #0x14
	str r5, [sp, #4]
	str r0, [sp, #8]
	mov r0, #0
	str r0, [sp, #0xc]
	ldr r0, [r4]
	add r1, sp, #0x68
	add r2, sp, #0x6c
	mov r3, r6
	bl gt2Connect
	ldr r0, [r4, #4]
	add r1, sp, #0x60
	bl ArrayAppend
	add r3, sp, #0x24
	mov r2, #8
_022F879C:
	ldrb r1, [r6]
	ldrb r0, [r6, #1]
	add r6, r6, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F879C
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #8]
	ldr r2, _022F8834 ; =gsUdpMsgHandlerCompare
	add r1, sp, #0x24
	bl ArraySearch
	mov r5, r0
	mvn r0, #0
	cmp r5, r0
	ldreq r0, [r4, #0x30]
	addeq r0, r0, #1
	streq r0, [r4, #0x30]
	beq _022F8824
	ldr r0, [r4, #4]
	bl ArrayLength
	mov r1, r0
	ldr r0, [r4, #4]
	sub r1, r1, #1
	bl ArrayNth
	str r0, [sp, #0x10]
	ldr r0, [r4, #8]
	mov r1, r5
	bl ArrayNth
	ldr r0, [r0, #0x20]
	add r1, sp, #0x10
	bl ArrayAppend
_022F8824:
	mov r0, #0
	add sp, sp, #0x84
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022F8830: .word gsUdpRemotePeerCompare
_022F8834: .word gsUdpMsgHandlerCompare
_022F8838: .word gsUdpClosedRoutingCB
_022F883C: .word gsUdpConnectedRoutingCB
_022F8840: .word gsUdpPingRoutingCB
_022F8844: .word gsUdpReceivedRoutingCB
	arm_func_end gsUdpEngineStartTalkingToPeer

	arm_func_start gsUdpEngineSendMessage
gsUdpEngineSendMessage: ; 0x022F8848
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x28
	mov sb, r0
	mov r5, r1
	mov r8, r2
	mov r7, r3
	bl gsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x28
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldrsb r0, [r8]
	mov r3, #0
	ldr r2, _022F8984 ; =gsUdpRemotePeerCompare
	cmp r0, #0
	ldrne r0, [sp, #0x48]
	str sb, [sp, #0x1c]
	strh r5, [sp, #0x20]
	addne r6, r0, #0x10
	str r3, [sp]
	ldr r0, [r4, #4]
	add r1, sp, #0x1c
	ldreq r6, [sp, #0x48]
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	bne _022F88DC
	add r2, sp, #4
	mov r0, sb
	mov r1, r5
	bl gt2AddressToString
	add sp, sp, #0x28
	mov r0, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F88DC:
	ldr r0, [r4, #4]
	bl ArrayNth
	mov r4, r0
	ldr r0, [r4, #8]
	bl gt2GetOutgoingBufferSize
	cmp r6, r0
	ble _022F890C
	ldr r0, [sp, #0x4c]
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0xc
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F890C:
	mov r0, r6
	bl gsimalloc
	mov r5, r0
	mov r3, r5
	mov r2, #8
_022F8920:
	ldrb r1, [r8]
	ldrb r0, [r8, #1]
	add r8, r8, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F8920
	ldr r2, [sp, #0x48]
	mov r1, r7
	add r0, r5, #0x10
	bl memcpy
	ldr r0, [r4, #8]
	ldr r3, [sp, #0x4c]
	mov r1, r5
	mov r2, r6
	bl gt2Send
	mov r4, r0
	mov r0, r5
	bl gsifree
	cmp r4, #0
	movne r0, #8
	moveq r0, #0
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022F8984: .word gsUdpRemotePeerCompare
	arm_func_end gsUdpEngineSendMessage

	arm_func_start gsUdpEngineThink
gsUdpEngineThink: ; 0x022F8988
	stmdb sp!, {r3, lr}
	bl gsUdpEngineGetEngine
	ldr r1, [r0, #0xc]
	cmp r1, #0
	moveq r0, #3
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0]
	bl gt2Think
	mov r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end gsUdpEngineThink

	arm_func_start gsUdpEngineShutdown
gsUdpEngineShutdown: ; 0x022F89B0
	stmdb sp!, {r4, lr}
	bl gsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	moveq r0, #3
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4]
	bl gt2CloseSocket
	ldr r0, [r4, #8]
	bl ArrayFree
	ldr r0, [r4, #4]
	bl ArrayFree
	mov r0, #0
	str r0, [r4, #0xc]
	ldmia sp!, {r4, pc}
	arm_func_end gsUdpEngineShutdown

	arm_func_start gsUdpEngineGetLocalPort
gsUdpEngineGetLocalPort: ; 0x022F89F0
	stmdb sp!, {r3, lr}
	bl gsUdpEngineGetEngine
	ldr r1, [r0, #0xc]
	cmp r1, #0
	ldrneh r0, [r0, #0x38]
	moveq r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end gsUdpEngineGetLocalPort

	arm_func_start gsUdpEngineAddMsgHandler
gsUdpEngineAddMsgHandler: ; 0x022F8A0C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x3c
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl gsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x3c
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldrsb r0, [r8]
	cmp r0, #0
	addeq sp, sp, #0x3c
	moveq r0, #0xa
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldrsb r0, [r7]
	cmp r0, #0
	addeq sp, sp, #0x3c
	moveq r0, #0xa
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r2, [sp, #0x58]
	ldr r1, [sp, #0x5c]
	ldr r0, [sp, #0x60]
	str r2, [sp, #0x24]
	add r3, sp, #0
	str r5, [sp, #0x2c]
	str r1, [sp, #0x30]
	str r0, [sp, #0x28]
	str r6, [sp, #0x34]
	mov r2, #8
_022F8A90:
	ldrb r1, [r8]
	ldrb r0, [r8, #1]
	add r8, r8, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F8A90
	add r3, sp, #0x10
	mov r2, #8
_022F8AB8:
	ldrb r1, [r7]
	ldrb r0, [r7, #1]
	add r7, r7, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F8AB8
	mov r0, #4
	mov r1, #1
	mov r2, #0
	bl ArrayNew
	str r0, [sp, #0x20]
	cmp r0, #0
	addeq sp, sp, #0x3c
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r0, [sp, #0x64]
	add r1, sp, #0
	str r0, [sp, #0x38]
	ldr r0, [r4, #8]
	bl ArrayAppend
	mov r0, #0
	add sp, sp, #0x3c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	arm_func_end gsUdpEngineAddMsgHandler

	arm_func_start gsUdpEngineRemoveMsgHandler
gsUdpEngineRemoveMsgHandler: ; 0x022F8B1C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x40
	mov r5, r0
	bl gsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x40
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r5, #0
	ldrnesb r0, [r5]
	cmpne r0, #0
	addeq sp, sp, #0x40
	moveq r0, #0xa
	ldmeqia sp!, {r3, r4, r5, pc}
	add r3, sp, #0x14
	mov r2, #8
_022F8B64:
	ldrb r1, [r5]
	ldrb r0, [r5, #1]
	add r5, r5, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F8B64
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #8]
	ldr r2, _022F8BC0 ; =gsUdpMsgHandlerCompare2
	add r1, sp, #4
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F8BB4
	ldr r0, [r4, #8]
	bl ArrayDeleteAt
_022F8BB4:
	mov r0, #0
	add sp, sp, #0x40
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F8BC0: .word gsUdpMsgHandlerCompare2
	arm_func_end gsUdpEngineRemoveMsgHandler

	arm_func_start gsUdpEngineNoMoreMsgHandlers
gsUdpEngineNoMoreMsgHandlers: ; 0x022F8BC4
	stmdb sp!, {r3, lr}
	bl gsUdpEngineGetEngine
	ldr r1, [r0, #0xc]
	cmp r1, #0
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0, #8]
	bl ArrayLength
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end gsUdpEngineNoMoreMsgHandlers

	arm_func_start gsUdpEngineNoApp
gsUdpEngineNoApp: ; 0x022F8BF4
	stmdb sp!, {r3, lr}
	bl gsUdpEngineGetEngine
	ldr r1, [r0, #0xc]
	cmp r1, #0
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	ldr r1, [r0, #0x14]
	cmp r1, #0
	ldreq r1, [r0, #0x20]
	cmpeq r1, #0
	ldreq r1, [r0, #0x10]
	cmpeq r1, #0
	ldreq r1, [r0, #0x24]
	cmpeq r1, #0
	ldreq r1, [r0, #0x18]
	cmpeq r1, #0
	ldreq r1, [r0, #0x1c]
	cmpeq r1, #0
	ldreq r0, [r0, #0x28]
	cmpeq r0, #0
	movne r0, #0
	moveq r0, #1
	ldmia sp!, {r3, pc}
	arm_func_end gsUdpEngineNoApp

	arm_func_start gsUdpEngineGetPeerOutBufferFreeSpace
gsUdpEngineGetPeerOutBufferFreeSpace: ; 0x022F8C50
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x10
	mov r6, r0
	mov r5, r1
	bl gsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	str r6, [sp, #4]
	strh r5, [sp, #8]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #4]
	ldr r2, _022F8CCC ; =gsUdpRemotePeerCompare
	add r1, sp, #4
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, [r4, #4]
	bl ArrayNth
	ldr r0, [r0, #8]
	bl gt2GetOutgoingBufferFreeSpace
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022F8CCC: .word gsUdpRemotePeerCompare
	arm_func_end gsUdpEngineGetPeerOutBufferFreeSpace
