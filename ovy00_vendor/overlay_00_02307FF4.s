	.include "asm/macros.inc"
	.include "include/overlay_00_02307FF4.inc"

	.text

	arm_func_start GpiAddPeer
GpiAddPeer: ; 0x02307FF4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r5, [r0]
	mov r0, #0x50
	mov r7, r1
	mov r6, r2
	bl gsimalloc__cfg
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
	arm_func_end GpiAddPeer

	arm_func_start GpiPeerGetSig
GpiPeerGetSig: ; 0x02308080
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
	bl GpiAddOperation
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, [sp, #0xc]
	ldr r1, [r4, #0x10]
	ldr r2, [r0, #0x18]
	mov r0, r5
	bl GpiSendGetInfo
	cmp r0, #0
	moveq r0, #0x65
	streq r0, [r4]
	moveq r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GpiPeerGetSig

	arm_func_start GpiPeerStartConnect
GpiPeerStartConnect: ; 0x023080E4
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	mov r5, r1
	ldr r1, [r5, #0x10]
	mov r6, r0
	add r2, sp, #4
	ldr r4, [r6]
	bl GpiGetProfile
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
	bl GsUdpEngineGetPeerState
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
	bl GsUdpEngineStartTalkingToPeer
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
	arm_func_end GpiPeerStartConnect

	arm_func_start GpiPeerAddMessage
GpiPeerAddMessage: ; 0x023081E4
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
	bl GpiAppendCharToBuffer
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
	arm_func_end GpiPeerAddMessage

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
	bl gpiSendOrBufferStringLen
	cmp r0, #0
	addne sp, sp, #0x20
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, r7
	mov r1, r6
	mov r2, #0
	bl GpiSendOrBufferChar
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

	arm_func_start GpiPeerLeftCallback
GpiPeerLeftCallback: ; 0x0230847C
	stmdb sp!, {r3, lr}
	mov ip, r0
	mov r2, r1
	mov r0, r3
	mov r1, ip
	bl GpiGetPeerByAddr
	cmp r0, #0
	movne r1, #0x6a
	strne r1, [r0]
	ldmia sp!, {r3, pc}
	arm_func_end GpiPeerLeftCallback

	arm_func_start GpiPeerMessageCallback
GpiPeerMessageCallback: ; 0x023084A4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r4, [sp, #0x24]
	mov r7, r0
	mov r6, r1
	mov sl, r2
	mov r0, r4
	mov r1, r7
	mov r2, r6
	mov sb, r3
	bl GpiGetPeerByAddr
	movs r5, r0
	bne _023084FC
	mov r0, r4
	mvn r1, #0
	mov r2, #0
	bl GpiAddPeer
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
	bl gsifree__cfg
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
	arm_func_end GpiPeerMessageCallback

	arm_func_start GpiPeerAcceptedCallback
GpiPeerAcceptedCallback: ; 0x0230859C
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r2, r1
	mov r1, r4
	ldr r0, [sp, #8]
	mov r4, r3
	bl GpiGetPeerByAddr
	cmp r0, #0
	cmpne r4, #0
	movne r1, #0x6a
	strne r1, [r0]
	ldmia sp!, {r4, pc}
	arm_func_end GpiPeerAcceptedCallback

	arm_func_start GpiPeerPingReplyCallback
GpiPeerPingReplyCallback: ; 0x023085CC
	bx lr
	arm_func_end GpiPeerPingReplyCallback

	arm_func_start GpiPeerAddOp
GpiPeerAddOp: ; 0x023085D0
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
	arm_func_end GpiPeerAddOp

	arm_func_start GpiPeerRemoveOp
GpiPeerRemoveOp: ; 0x02308618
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
	bl gsifree__cfg
	ldmia sp!, {r3, pc}
	arm_func_end GpiPeerRemoveOp

