	.include "asm/macros.inc"
	.include "include/gpiPeer.inc"

	.text

	arm_func_start gpiFreeMessage
gpiFreeMessage: ; 0x02307FD8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4]
	ldmia sp!, {r4, pc}
	arm_func_end gpiFreeMessage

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

