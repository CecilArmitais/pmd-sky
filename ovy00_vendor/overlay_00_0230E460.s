	.include "asm/macros.inc"
	.include "include/overlay_00_0230E460.inc"

	.text

	arm_func_start Gt2GetConnectionData
Gt2GetConnectionData: ; 0x0230E460
	ldr r0, [r0, #0x40]
	bx lr
	arm_func_end Gt2GetConnectionData

	arm_func_start gti2UShortFromBuffer
gti2UShortFromBuffer: ; 0x0230E468
	ldrb r2, [r0, r1]
	add r1, r1, #1
	ldrb r1, [r0, r1]
	mov r0, r2, lsl #8
	and r0, r0, #0xff00
	mov r0, r0, lsl #0x10
	orr r0, r1, r0, lsr #16
	bx lr
	arm_func_end gti2UShortFromBuffer

	arm_func_start gti2UShortToBuffer
gti2UShortToBuffer: ; 0x0230E488
	mov r3, r2, asr #8
	strb r3, [r0, r1]
	add r1, r1, #1
	strb r2, [r0, r1]
	bx lr
	arm_func_end gti2UShortToBuffer

	arm_func_start gti2SNDiff
gti2SNDiff: ; 0x0230E49C
	sub r0, r0, r1
	mov r0, r0, lsl #0x10
	mov r0, r0, asr #0x10
	bx lr
	arm_func_end gti2SNDiff

	arm_func_start gti2ConnectionError
gti2ConnectionError: ; 0x0230E4AC
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r3, [r6, #0xc]
	mov r5, r1
	mov r4, r2
	cmp r3, #5
	bge _0230E514
	ldr r1, [r6, #0x10]
	cmp r1, #0
	beq _0230E4FC
	bl gti2ConnectionClosed
	mov r2, #0
	mov r0, r6
	mov r1, r5
	mov r3, r2
	bl Gti2ConnectedCallback
	cmp r0, #0
	bne _0230E538
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_0230E4FC:
	cmp r3, #4
	moveq r0, #1
	streq r0, [r6, #0x14]
	mov r0, r6
	bl gti2ConnectionClosed
	b _0230E538
_0230E514:
	cmp r3, #7
	beq _0230E538
	bl gti2ConnectionClosed
	mov r0, r6
	mov r1, r4
	bl Gti2ClosedCallback
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
_0230E538:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end gti2ConnectionError

	arm_func_start gti2ConnectionCommunicationError
gti2ConnectionCommunicationError: ; 0x0230E540
	ldr ip, _0230E550 ; =gti2ConnectionError
	mov r1, #7
	mov r2, #2
	bx ip
	.align 2, 0
_0230E550: .word gti2ConnectionError
	arm_func_end gti2ConnectionCommunicationError

	arm_func_start gti2ConnectionMemoryError
gti2ConnectionMemoryError: ; 0x0230E554
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl gti2SendClosed
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	mov r0, r4
	mov r1, #1
	mov r2, #4
	bl gti2ConnectionError
	ldmia sp!, {r4, pc}
	arm_func_end gti2ConnectionMemoryError

	arm_func_start gti2HandleESN
gti2HandleESN: ; 0x0230E580
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	ldr r0, [r4, #0x60]
	mov r7, r1
	bl ArrayLength
	movs r5, r0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r5, #0
	mov r6, #0
	ble _0230E5D4
_0230E5AC:
	ldr r0, [r4, #0x60]
	mov r1, r6
	bl ArrayNth_Gsi
	ldrh r0, [r0, #8]
	mov r1, r7
	bl gti2SNDiff
	cmp r0, #0
	addlt r6, r6, #1
	cmplt r6, r5
	blt _0230E5AC
_0230E5D4:
	cmp r6, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r6, #0
	sub r6, r6, #1
	beq _0230E604
_0230E5EC:
	ldr r0, [r4, #0x60]
	mov r1, r6
	bl ArrayDeleteAt_Gsi
	cmp r6, #0
	sub r6, r6, #1
	bne _0230E5EC
_0230E604:
	ldr r0, [r4, #0x60]
	bl ArrayLength
	movs r6, r0
	bne _0230E624
	mov r0, #0
	str r0, [r4, #0x58]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230E624:
	ldr r0, [r4, #0x60]
	mov r1, #0
	bl ArrayNth_Gsi
	cmp r6, #0
	ldr r5, [r0]
	mov r7, #0
	ble _0230E664
_0230E640:
	ldr r0, [r4, #0x60]
	mov r1, r7
	bl ArrayNth_Gsi
	ldr r1, [r0]
	add r7, r7, #1
	sub r1, r1, r5
	str r1, [r0]
	cmp r7, r6
	blt _0230E640
_0230E664:
	mov r2, r5
	add r0, r4, #0x50
	mov r1, #0
	bl Gti2BufferShorten
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end gti2HandleESN

	arm_func_start gti2HandleAppUnreliable
gti2HandleAppUnreliable: ; 0x0230E67C
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r6, r0
	ldr r0, [r6, #0xc]
	mov r5, r1
	cmp r0, #5
	cmpne r0, #6
	mov r4, r2
	addne sp, sp, #4
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, pc}
	ldr r0, [r6, #0x9c]
	bl ArrayLength
	cmp r0, #0
	beq _0230E6E4
	mov r1, #0
	mov r0, r6
	mov r2, r5
	mov r3, r4
	str r1, [sp]
	bl Gti2ReceiveFilterCallback
	cmp r0, #0
	movne r0, #1
	add sp, sp, #4
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_0230E6E4:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	mov r3, #0
	bl Gti2ReceivedCallback
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end gti2HandleAppUnreliable

	arm_func_start gti2HandleAppReliable
gti2HandleAppReliable: ; 0x0230E70C
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r6, r0
	ldr r3, [r6, #0xc]
	mov r5, r1
	cmp r3, #5
	mov r4, r2
	cmpne r3, #6
	beq _0230E748
	bl gti2ConnectionCommunicationError
	cmp r0, #0
	bne _0230E7AC
	add sp, sp, #4
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_0230E748:
	ldr r0, [r6, #0x9c]
	bl ArrayLength
	cmp r0, #0
	beq _0230E788
	mov ip, #1
	mov r0, r6
	mov r2, r5
	mov r3, r4
	mov r1, #0
	str ip, [sp]
	bl Gti2ReceiveFilterCallback
	cmp r0, #0
	movne r0, #1
	add sp, sp, #4
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_0230E788:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	mov r3, #1
	bl Gti2ReceivedCallback
	cmp r0, #0
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, pc}
_0230E7AC:
	mov r0, #1
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end gti2HandleAppReliable

	arm_func_start gti2HandleClientChallenge
gti2HandleClientChallenge: ; 0x0230E7B8
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x40
	mov r4, r0
	ldr r3, [r4, #0xc]
	cmp r3, #2
	beq _0230E7E8
	bl gti2ConnectionCommunicationError
	cmp r0, #0
	movne r0, #1
	add sp, sp, #0x40
	moveq r0, #0
	ldmia sp!, {r4, pc}
_0230E7E8:
	cmp r2, #0x20
	bge _0230E808
	bl gti2ConnectionCommunicationError
	cmp r0, #0
	movne r0, #1
	add sp, sp, #0x40
	moveq r0, #0
	ldmia sp!, {r4, pc}
_0230E808:
	add r0, sp, #0x20
	bl gti2GetResponse
	add r0, sp, #0
	bl Gti2GetChallenge
	add r1, sp, #0
	add r0, r4, #0x68
	bl gti2GetResponse
	add r1, sp, #0x20
	add r2, sp, #0
	mov r0, r4
	bl Gti2SendServerChallenge
	cmp r0, #0
	moveq r0, #0
	movne r0, #3
	strne r0, [r4, #0xc]
	movne r0, #1
	add sp, sp, #0x40
	ldmia sp!, {r4, pc}
	arm_func_end gti2HandleClientChallenge

	arm_func_start gti2HandleServerChallenge
gti2HandleServerChallenge: ; 0x0230E850
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x20
	mov r5, r0
	ldr r3, [r5, #0xc]
	mov r4, r1
	cmp r3, #0
	beq _0230E884
	bl gti2ConnectionCommunicationError
	cmp r0, #0
	movne r0, #1
	add sp, sp, #0x20
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_0230E884:
	cmp r2, #0x40
	bge _0230E8A4
	bl gti2ConnectionCommunicationError
	cmp r0, #0
	movne r0, #1
	add sp, sp, #0x20
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_0230E8A4:
	mov r0, r4
	add r1, r5, #0x68
	bl gti2CheckResponse
	cmp r0, #0
	bne _0230E8D4
	mov r0, r5
	bl gti2ConnectionCommunicationError
	cmp r0, #0
	movne r0, #1
	add sp, sp, #0x20
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_0230E8D4:
	add r0, sp, #0
	add r1, r4, #0x20
	bl gti2GetResponse
	ldr r2, [r5, #0x38]
	ldr r3, [r5, #0x3c]
	add r1, sp, #0
	mov r0, r5
	bl Gti2SendClientResponse
	cmp r0, #0
	addeq sp, sp, #0x20
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r5, #0x38]
	cmp r0, #0
	beq _0230E91C
	bl gsifree
	mov r0, #0
	str r0, [r5, #0x38]
_0230E91C:
	mov r0, #1
	str r0, [r5, #0xc]
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gti2HandleServerChallenge

	arm_func_start gti2HandleClientResponse
gti2HandleClientResponse: ; 0x0230E92C
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0xc
	mov r6, r0
	ldr r3, [r6, #0xc]
	mov r5, r1
	mov r4, r2
	cmp r3, #3
	beq _0230E964
	bl gti2ConnectionCommunicationError
	cmp r0, #0
	movne r0, #1
	add sp, sp, #0xc
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_0230E964:
	cmp r4, #0x20
	bge _0230E984
	bl gti2ConnectionCommunicationError
	cmp r0, #0
	movne r0, #1
	add sp, sp, #0xc
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_0230E984:
	mov r0, r5
	add r1, r6, #0x68
	bl gti2CheckResponse
	cmp r0, #0
	bne _0230E9B4
	mov r0, r6
	bl gti2ConnectionCommunicationError
	cmp r0, #0
	movne r0, #1
	add sp, sp, #0xc
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_0230E9B4:
	ldr r0, [r6, #8]
	ldr r0, [r0, #0x20]
	cmp r0, #0
	bne _0230E9F0
	mov r0, r6
	bl gti2SendClosed
	cmp r0, #0
	addeq sp, sp, #0xc
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	mov r0, r6
	bl gti2ConnectionClosed
	add sp, sp, #0xc
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, pc}
_0230E9F0:
	mov r0, #4
	str r0, [r6, #0xc]
	bl current_time_gsi
	ldr r2, [r6, #0x8c]
	add r1, r5, #0x20
	sub r0, r0, r2
	stmia sp, {r0, r1}
	sub r0, r4, #0x20
	str r0, [sp, #8]
	ldrh r3, [r6, #4]
	ldr r0, [r6, #8]
	ldr r2, [r6]
	mov r1, r6
	bl Gti2ConnectAttemptCallback
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end gti2HandleClientResponse

	arm_func_start gti2HandleAccept
gti2HandleAccept: ; 0x0230EA3C
	stmdb sp!, {r3, lr}
	ldr r1, [r0, #0xc]
	cmp r1, #1
	beq _0230EA60
	bl gti2ConnectionCommunicationError
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
_0230EA60:
	mov r1, #0
	mov ip, #5
	mov r2, r1
	mov r3, r1
	str ip, [r0, #0xc]
	bl Gti2ConnectedCallback
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end gti2HandleAccept

	arm_func_start gti2HandleReject
gti2HandleReject: ; 0x0230EA88
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r3, [r6, #0xc]
	mov r5, r1
	mov r4, r2
	cmp r3, #1
	beq _0230EAB8
	bl gti2ConnectionCommunicationError
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_0230EAB8:
	bl gti2ConnectionClosed
	mov r0, r6
	bl gti2SendClosed
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r0, r6
	mov r2, r5
	mov r3, r4
	mov r1, #2
	bl Gti2ConnectedCallback
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end gti2HandleReject

	arm_func_start gti2HandleClose
gti2HandleClose: ; 0x0230EAF4
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl gti2SendClosed
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0xc]
	mov r1, #2
	cmp r0, #6
	moveq r2, #0
	movne r2, #1
	mov r0, r4
	bl gti2ConnectionError
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end gti2HandleClose

	arm_func_start gti2DeliverReliableMessage
gti2DeliverReliableMessage: ; 0x0230EB38
	stmdb sp!, {r3, lr}
	ldrh ip, [r0, #0x66]
	cmp r1, #0
	add ip, ip, #1
	strh ip, [r0, #0x66]
	bne _0230EB6C
	mov r1, r2
	mov r2, r3
	bl gti2HandleAppReliable
	cmp r0, #0
	bne _0230EC30
	mov r0, #0
	ldmia sp!, {r3, pc}
_0230EB6C:
	cmp r1, #1
	bne _0230EB90
	mov r1, r2
	mov r2, r3
	bl gti2HandleClientChallenge
	cmp r0, #0
	bne _0230EC30
	mov r0, #0
	ldmia sp!, {r3, pc}
_0230EB90:
	cmp r1, #2
	bne _0230EBB4
	mov r1, r2
	mov r2, r3
	bl gti2HandleServerChallenge
	cmp r0, #0
	bne _0230EC30
	mov r0, #0
	ldmia sp!, {r3, pc}
_0230EBB4:
	cmp r1, #3
	bne _0230EBD8
	mov r1, r2
	mov r2, r3
	bl gti2HandleClientResponse
	cmp r0, #0
	bne _0230EC30
	mov r0, #0
	ldmia sp!, {r3, pc}
_0230EBD8:
	cmp r1, #4
	bne _0230EBF4
	bl gti2HandleAccept
	cmp r0, #0
	bne _0230EC30
	mov r0, #0
	ldmia sp!, {r3, pc}
_0230EBF4:
	cmp r1, #5
	bne _0230EC18
	mov r1, r2
	mov r2, r3
	bl gti2HandleReject
	cmp r0, #0
	bne _0230EC30
	mov r0, #0
	ldmia sp!, {r3, pc}
_0230EC18:
	cmp r1, #6
	bne _0230EC30
	bl gti2HandleClose
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
_0230EC30:
	mov r0, #1
	ldmia sp!, {r3, pc}
	arm_func_end gti2DeliverReliableMessage

	arm_func_start gti2IncomingBufferMessageCompare
gti2IncomingBufferMessageCompare: ; 0x0230EC38
	ldr ip, _0230EC48 ; =gti2SNDiff
	ldrh r0, [r0, #0xc]
	ldrh r1, [r1, #0xc]
	bx ip
	.align 2, 0
_0230EC48: .word gti2SNDiff
	arm_func_end gti2IncomingBufferMessageCompare

	arm_func_start gti2BufferIncomingMessage
gti2BufferIncomingMessage: ; 0x0230EC4C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x10
	mov sb, r0
	ldr r0, [sb, #0x5c]
	mov r8, r1
	mov r7, r2
	mov r6, r3
	ldr r5, [sp, #0x34]
	bl ArrayLength
	mov r4, r0
	cmp r4, #0
	mov sl, #0
	ble _0230ECC8
_0230EC80:
	ldr r0, [sb, #0x5c]
	mov r1, sl
	bl ArrayNth_Gsi
	ldrh r0, [r0, #0xc]
	cmp r0, r7
	bne _0230ECAC
	mov r0, #0
	str r0, [r5]
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0230ECAC:
	mov r1, r7
	bl gti2SNDiff
	cmp r0, #0
	bgt _0230ECC8
	add sl, sl, #1
	cmp sl, r4
	blt _0230EC80
_0230ECC8:
	add r0, sb, #0x44
	bl gti2GetBufferFreeSpace
	ldr r2, [sp, #0x30]
	cmp r0, r2
	movlt r0, #1
	addlt sp, sp, #0x10
	strlt r0, [r5]
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, [sb, #0x4c]
	add r1, sp, #0
	str r2, [sp, #4]
	str r8, [sp, #8]
	strh r7, [sp, #0xc]
	str r0, [sp]
	ldr r0, [sb, #0x5c]
	ldr r2, _0230EDFC ; =gti2IncomingBufferMessageCompare
	bl ArrayInsertSorted_Gsi
	ldr r0, [sb, #0x5c]
	bl ArrayLength
	add r1, r4, #1
	cmp r1, r0
	movne r0, #1
	addne sp, sp, #0x10
	strne r0, [r5]
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r2, [sp, #0x30]
	mov r1, r6
	add r0, sb, #0x44
	bl Gti2BufferWriteData
	cmp r4, #0
	bne _0230ED70
	sub r0, r7, #1
	mov r2, r0, lsl #0x10
	ldrh r1, [sb, #0x66]
	mov r0, sb
	mov r2, r2, lsr #0x10
	bl Gti2SendNack
	cmp r0, #0
	bne _0230EDE8
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0230ED70:
	ldr r0, [sb, #0x5c]
	mov r1, r4
	bl ArrayNth_Gsi
	ldrh r0, [r0, #0xc]
	cmp r0, r7
	bne _0230EDE8
	ldr r0, [sb, #0x5c]
	sub r1, r4, #1
	bl ArrayNth_Gsi
	mov r4, r0
	ldrh r1, [r4, #0xc]
	mov r0, r7
	bl gti2SNDiff
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	cmp r0, #1
	bls _0230EDE8
	ldrh r1, [r4, #0xc]
	sub r0, r7, #1
	mov r2, r0, lsl #0x10
	add r0, r1, #1
	mov r1, r0, lsl #0x10
	mov r0, sb
	mov r1, r1, lsr #0x10
	mov r2, r2, lsr #0x10
	bl Gti2SendNack
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0230EDE8:
	mov r0, #0
	str r0, [r5]
	mov r0, #1
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_0230EDFC: .word gti2IncomingBufferMessageCompare
	arm_func_end gti2BufferIncomingMessage

	arm_func_start gti2RemoveHoldMessage
gti2RemoveHoldMessage: ; 0x0230EE00
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov sb, r0
	ldr r0, [sb, #0x5c]
	ldmia r1, {r4, r5}
	mov r1, r2
	mov r8, #0
	bl ArrayDeleteAt_Gsi
	ldr r0, [sb, #0x5c]
	bl ArrayLength
	mov r6, r0
	cmp r6, #0
	mov r7, r8
	ble _0230EE70
_0230EE34:
	ldr r0, [sb, #0x5c]
	mov r1, r7
	bl ArrayNth_Gsi
	ldr r1, [r0]
	cmp r1, r4
	ble _0230EE64
	sub r1, r1, r5
	str r1, [r0]
	ldr r0, [r0, #4]
	add r0, r1, r0
	cmp r8, r0
	movle r8, r0
_0230EE64:
	add r7, r7, #1
	cmp r7, r6
	blt _0230EE34
_0230EE70:
	mov r1, r4
	mov r2, r5
	add r0, sb, #0x44
	bl Gti2BufferShorten
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end gti2RemoveHoldMessage

	arm_func_start gti2DeliverHoldMessages
gti2DeliverHoldMessages: ; 0x0230EE84
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
_0230EE8C:
	ldr r0, [r6, #0x5c]
	bl ArrayLength
	subs r5, r0, #1
	bmi _0230EEFC
_0230EE9C:
	ldr r0, [r6, #0x5c]
	mov r1, r5
	bl ArrayNth_Gsi
	mov r4, r0
	ldrh r1, [r4, #0xc]
	ldrh r0, [r6, #0x66]
	cmp r1, r0
	bne _0230EEF4
	ldr ip, [r6, #0x44]
	ldr r1, [r4, #8]
	ldmia r4, {r2, r3}
	mov r0, r6
	add r2, ip, r2
	bl gti2DeliverReliableMessage
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r0, r6
	mov r1, r4
	mov r2, r5
	bl gti2RemoveHoldMessage
	b _0230EE8C
_0230EEF4:
	subs r5, r5, #1
	bpl _0230EE9C
_0230EEFC:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end gti2DeliverHoldMessages

	arm_func_start gti2SetPendingAck
gti2SetPendingAck: ; 0x0230EF04
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x90]
	cmp r0, #0
	ldmneia sp!, {r4, pc}
	mov r0, #1
	str r0, [r4, #0x90]
	bl current_time_gsi
	str r0, [r4, #0x94]
	ldmia sp!, {r4, pc}
	arm_func_end gti2SetPendingAck

	arm_func_start Gti2HandleReliableMessage
Gti2HandleReliableMessage: ; 0x0230EF2C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0xc
	mov sb, r0
	ldr r4, [sb, #8]
	mov r6, r3
	ldr r3, [r4, #0x44]
	mov r8, r1
	add r5, r3, #7
	mov r7, r2
	cmp r6, r5
	bge _0230EF70
	bl gti2ConnectionCommunicationError
	cmp r0, #0
	movne r0, #1
	add sp, sp, #0xc
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_0230EF70:
	add r0, r7, r3
	mov r1, #3
	bl gti2UShortFromBuffer
	ldr r1, [sb, #8]
	mov r4, r0
	ldr r0, [r1, #0x44]
	mov r1, #5
	add r0, r7, r0
	bl gti2UShortFromBuffer
	ldr r2, [sb, #8]
	mov r1, r0
	ldr r0, [r2, #0x40]
	cmp r0, #2
	cmpeq r8, #0
	addne r7, r7, r5
	subne r6, r6, r5
	bne _0230EFEC
	ldr r0, [r2, #0x44]
	ldrb r2, [r7]
	add r0, r0, #5
	strb r2, [r7, r0]
	ldr r0, [sb, #8]
	ldrb r2, [r7, #1]
	ldr r0, [r0, #0x44]
	add r0, r0, #6
	strb r2, [r7, r0]
	ldr r0, [sb, #8]
	ldr r0, [r0, #0x44]
	sub r0, r5, r0
	add r7, r7, r0
	sub r6, r6, r0
_0230EFEC:
	mov r0, sb
	bl gti2HandleESN
	cmp r0, #0
	addeq sp, sp, #0xc
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldrh r1, [sb, #0x66]
	cmp r4, r1
	bne _0230F058
	mov r0, sb
	bl gti2SetPendingAck
	mov r0, sb
	mov r1, r8
	mov r2, r7
	mov r3, r6
	bl gti2DeliverReliableMessage
	cmp r0, #0
	addeq sp, sp, #0xc
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	mov r0, sb
	bl gti2DeliverHoldMessages
	cmp r0, #0
	movne r0, #1
	add sp, sp, #0xc
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_0230F058:
	mov r0, r4
	bl gti2SNDiff
	cmp r0, #0
	bge _0230F07C
	mov r0, sb
	bl gti2SetPendingAck
	add sp, sp, #0xc
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_0230F07C:
	add r5, sp, #8
	str r6, [sp]
	mov r0, sb
	mov r1, r8
	mov r2, r4
	mov r3, r7
	str r5, [sp, #4]
	bl gti2BufferIncomingMessage
	cmp r0, #0
	addeq sp, sp, #0xc
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r0, [sp, #8]
	cmp r0, #0
	beq _0230F0D0
	mov r0, sb
	bl gti2ConnectionMemoryError
	cmp r0, #0
	addeq sp, sp, #0xc
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
_0230F0D0:
	mov r0, #1
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	arm_func_end Gti2HandleReliableMessage

	arm_func_start gti2HandleAck
gti2HandleAck: ; 0x0230F0DC
	stmdb sp!, {r4, lr}
	mov r4, r0
	cmp r2, #2
	beq _0230F100
	bl gti2ConnectionCommunicationError
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r4, pc}
_0230F100:
	mov r0, r1
	mov r1, #0
	bl gti2UShortFromBuffer
	mov r1, r0
	mov r0, r4
	bl gti2HandleESN
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r4, pc}
	arm_func_end gti2HandleAck

	arm_func_start gti2HandleNack
gti2HandleNack: ; 0x0230F128
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r7, r1
	mov r4, r0
	mov r0, r7
	mov r1, #0
	mov r5, r2
	bl gti2UShortFromBuffer
	mov r6, r0
	cmp r5, #2
	moveq r7, r6
	beq _0230F188
	cmp r5, #4
	bne _0230F170
	mov r0, r7
	mov r1, #2
	bl gti2UShortFromBuffer
	mov r7, r0
	b _0230F188
_0230F170:
	mov r0, r4
	bl gti2ConnectionCommunicationError
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_0230F188:
	ldr r0, [r4, #0x60]
	bl ArrayLength
	mov r8, r0
	cmp r8, #0
	mov sb, #0
	ble _0230F1FC
_0230F1A0:
	ldr r0, [r4, #0x60]
	mov r1, sb
	bl ArrayNth_Gsi
	mov r5, r0
	ldrh r0, [r5, #8]
	mov r1, r6
	bl gti2SNDiff
	cmp r0, #0
	blt _0230F1F0
	ldrh r0, [r5, #8]
	mov r1, r7
	bl gti2SNDiff
	cmp r0, #0
	bgt _0230F1F0
	mov r0, r4
	mov r1, r5
	bl Gti2ResendMessage
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_0230F1F0:
	add sb, sb, #1
	cmp sb, r8
	blt _0230F1A0
_0230F1FC:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end gti2HandleNack

	arm_func_start gti2HandlePing
gti2HandlePing: ; 0x0230F204
	ldr ip, _0230F20C ; =gti2SendPong
	bx ip
	.align 2, 0
_0230F20C: .word gti2SendPong
	arm_func_end gti2HandlePing

	arm_func_start Gti2HandlePong
Gti2HandlePong: ; 0x0230F210
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	ldr r0, [r4, #0x34]
	mov r5, r1
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r2, #8
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, _0230F2A0 ; =ov00_0231BEF8
	mov r0, r5
	mov r2, #4
	bl memcmp
	cmp r0, #0
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
	ldrb r1, [r5, #4]
	ldrb r0, [r5, #5]
	add r2, sp, #0
	strb r1, [r2]
	strb r0, [r2, #1]
	ldrb r1, [r5, #6]
	ldrb r0, [r5, #7]
	strb r1, [r2, #2]
	strb r0, [r2, #3]
	bl current_time_gsi
	mov r2, r0
	ldr r1, [sp]
	mov r0, r4
	sub r1, r2, r1
	bl Gti2PingCallback
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0230F2A0: .word ov00_0231BEF8
	arm_func_end Gti2HandlePong

	arm_func_start gti2HandleClosed
gti2HandleClosed: ; 0x0230F2A4
	stmdb sp!, {r3, lr}
	ldr r1, [r0, #0xc]
	cmp r1, #7
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	cmp r1, #6
	moveq r2, #0
	movne r2, #1
	mov r1, #2
	bl gti2ConnectionError
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r3, pc}
	arm_func_end gti2HandleClosed

	arm_func_start Gti2HandleUnreliableMessage
Gti2HandleUnreliableMessage: ; 0x0230F2DC
	stmdb sp!, {r3, lr}
	ldr ip, [r0, #8]
	cmp r1, #0x64
	ldr ip, [ip, #0x44]
	add lr, ip, #3
	sub ip, r3, lr
	bne _0230F314
	add r1, r2, lr
	mov r2, ip
	bl gti2HandleAck
	cmp r0, #0
	bne _0230F398
	mov r0, #0
	ldmia sp!, {r3, pc}
_0230F314:
	cmp r1, #0x65
	bne _0230F338
	add r1, r2, lr
	mov r2, ip
	bl gti2HandleNack
	cmp r0, #0
	bne _0230F398
	mov r0, #0
	ldmia sp!, {r3, pc}
_0230F338:
	cmp r1, #0x66
	bne _0230F35C
	mov r1, r2
	mov r2, r3
	bl gti2HandlePing
	cmp r0, #0
	bne _0230F398
	mov r0, #0
	ldmia sp!, {r3, pc}
_0230F35C:
	cmp r1, #0x67
	bne _0230F380
	add r1, r2, lr
	mov r2, ip
	bl Gti2HandlePong
	cmp r0, #0
	bne _0230F398
	mov r0, #0
	ldmia sp!, {r3, pc}
_0230F380:
	cmp r1, #0x68
	bne _0230F398
	bl gti2HandleClosed
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
_0230F398:
	mov r0, #1
	ldmia sp!, {r3, pc}
	arm_func_end Gti2HandleUnreliableMessage

	arm_func_start Gti2HandleMessage
Gti2HandleMessage: ; 0x0230F3A0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	mov sl, r0
	ldr r6, [sp, #0x40]
	mov r8, r2
	ldr r4, [sl, #0x44]
	mov sb, r1
	mov r7, r3
	mov r1, r7
	mov r2, r6
	sub fp, r8, r4
	add r4, sb, r4
	bl gti2SocketFindConnection
	str r0, [sp, #0x14]
	ldr r0, [sl, #0x2c]
	cmp r0, #0
	beq _0230F418
	mov r0, #0
	stmia sp, {r0, sb}
	str r8, [sp, #8]
	str r0, [sp, #0xc]
	ldr r1, [sp, #0x14]
	mov r0, sl
	mov r2, r7
	mov r3, r6
	bl Gti2DumpCallback
	cmp r0, #0
	addeq sp, sp, #0x18
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F418:
	cmp fp, #2
	ble _0230F43C
	ldr r1, _0230F698 ; =ov00_0231BF00
	mov r0, r4
	mov r2, #2
	bl memcmp
	cmp r0, #0
	moveq r5, #1
	beq _0230F440
_0230F43C:
	mov r5, #0
_0230F440:
	ldr r0, [sp, #0x14]
	cmp r0, #0
	bne _0230F544
	add ip, sp, #0x10
	mov r0, sl
	mov r1, r7
	mov r2, r6
	mov r3, sb
	stmia sp, {r8, ip}
	bl Gti2UnrecognizedMessageCallback
	cmp r0, #0
	addeq sp, sp, #0x18
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #0x10]
	cmp r0, #0
	addne sp, sp, #0x18
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r5, #0
	beq _0230F4A0
	ldrb r0, [r4, #2]
	cmp r0, #1
	beq _0230F4E0
_0230F4A0:
	cmp r5, #0
	beq _0230F4B4
	ldrb r0, [r4, #2]
	cmp r0, #0x68
	beq _0230F4D4
_0230F4B4:
	mov r0, sl
	mov r1, r7
	mov r2, r6
	bl Gti2SendClosedOnSocket
	cmp r0, #0
	addeq sp, sp, #0x18
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F4D4:
	add sp, sp, #0x18
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F4E0:
	ldr r0, [sl, #0x20]
	cmp r0, #0
	addeq sp, sp, #0x18
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r1, sp, #0x14
	mov r0, sl
	mov r2, r7
	mov r3, r6
	bl gti2NewIncomingConnection
	cmp r0, #0
	beq _0230F544
	cmp r0, #5
	beq _0230F538
	mov r0, sl
	mov r1, r7
	mov r2, r6
	bl Gti2SendClosedOnSocket
	cmp r0, #0
	addeq sp, sp, #0x18
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F538:
	add sp, sp, #0x18
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F544:
	ldr r0, [sp, #0x14]
	ldr r1, [r0, #0xc]
	cmp r1, #7
	bne _0230F588
	cmp r5, #0
	beq _0230F568
	ldrb r1, [r4, #2]
	cmp r1, #0x68
	beq _0230F57C
_0230F568:
	bl gti2SendClosed
	cmp r0, #0
	addeq sp, sp, #0x18
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F57C:
	add sp, sp, #0x18
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F588:
	cmp r5, #0
	beq _0230F5D0
	cmp fp, #4
	blt _0230F5D0
	ldr r1, _0230F698 ; =ov00_0231BF00
	add r0, r4, #2
	mov r2, #2
	bl memcmp
	cmp r0, #0
	bne _0230F5D0
	ldrb r0, [sb, #1]
	add r4, r4, #2
	sub r8, r8, #2
	strb r0, [sb, #3]
	ldrb r0, [sb]
	mov r5, #0
	strb r0, [sb, #2]
	add sb, sb, #2
_0230F5D0:
	cmp r5, #0
	bne _0230F644
	ldr r0, [sp, #0x14]
	ldr r1, [r0, #0xc]
	cmp r1, #5
	bge _0230F61C
	add r4, sp, #0x10
	str r8, [sp]
	mov r0, sl
	mov r1, r7
	mov r2, r6
	mov r3, sb
	str r4, [sp, #4]
	bl Gti2UnrecognizedMessageCallback
	cmp r0, #0
	bne _0230F638
	add sp, sp, #0x18
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F61C:
	mov r1, sb
	mov r2, r8
	bl gti2HandleAppUnreliable
	cmp r0, #0
	addeq sp, sp, #0x18
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F638:
	add sp, sp, #0x18
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F644:
	ldrb r1, [r4, #2]
	cmp r1, #8
	bge _0230F674
	ldr r0, [sp, #0x14]
	mov r2, sb
	mov r3, r8
	bl Gti2HandleReliableMessage
	cmp r0, #0
	movne r0, #1
	add sp, sp, #0x18
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F674:
	ldr r0, [sp, #0x14]
	mov r2, sb
	mov r3, r8
	bl Gti2HandleUnreliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0230F698: .word ov00_0231BF00
	arm_func_end Gti2HandleMessage

	arm_func_start gti2HandleConnectionReset
gti2HandleConnectionReset: ; 0x0230F69C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r7, r0
	mov r6, r1
	mov r5, r2
	bl gti2SocketFindConnection
	ldr r1, [r7, #0x2c]
	mov r4, r0
	cmp r1, #0
	beq _0230F700
	mov r0, #1
	str r0, [sp]
	mov ip, #0
	str ip, [sp, #4]
	str ip, [sp, #8]
	mov r0, r7
	mov r1, r4
	mov r2, r6
	mov r3, r5
	str ip, [sp, #0xc]
	bl Gti2DumpCallback
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_0230F700:
	cmp r4, #0
	addeq sp, sp, #0x10
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r4, #0xc]
	cmp r0, #0
	bne _0230F770
	ldr r0, [r4, #0x20]
	cmp r0, #0
	beq _0230F740
	bl current_time_gsi
	ldr r2, [r4, #0x1c]
	ldr r1, [r4, #0x20]
	sub r0, r0, r2
	cmp r0, r1
	bhs _0230F74C
_0230F740:
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230F74C:
	mov r0, r4
	mov r1, #6
	mov r2, #1
	bl gti2ConnectionError
	cmp r0, #0
	bne _0230F790
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230F770:
	mov r0, r4
	mov r1, #2
	mov r2, #1
	bl gti2ConnectionError
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_0230F790:
	mov r0, #1
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end gti2HandleConnectionReset

	arm_func_start Gti2HandleHostUnreachable
Gti2HandleHostUnreachable: ; 0x0230F79C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x10
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl gti2SocketFindConnection
	ldr r1, [r8, #0x2c]
	mov r4, r0
	cmp r1, #0
	beq _0230F804
	mov r0, #1
	str r0, [sp]
	mov r0, #0
	str r0, [sp, #4]
	str r0, [sp, #8]
	mov r0, r8
	mov r1, r4
	mov r2, r7
	mov r3, r6
	str r5, [sp, #0xc]
	bl Gti2DumpCallback
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
_0230F804:
	cmp r4, #0
	addeq sp, sp, #0x10
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	mov r0, r4
	mov r1, #6
	mov r2, #1
	bl gti2ConnectionError
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end Gti2HandleHostUnreachable

	arm_func_start Gti2ReceiveMessages
Gti2ReceiveMessages: ; 0x0230F838
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x5f0
	mov sl, r0
	ldr r0, [sl]
	bl CanReceiveOnSocket
	cmp r0, #0
	beq _0230F9AC
	mvn r6, #0xe
	sub r5, r6, #8
	sub r4, r6, #0x14
	add r7, r6, #0xe
	add r8, sp, #0x14
	mov sb, #8
	add fp, sp, #0xc
_0230F870:
	str sb, [sp, #8]
	str fp, [sp]
	add r0, sp, #8
	str r0, [sp, #4]
	ldr r0, [sl]
	ldr r2, _0230F9B8 ; =0x000005DC
	mov r1, r8
	mov r3, #0
	bl recvfrom
	mov r2, r0
	cmp r2, r7
	bne _0230F958
	ldr r0, [sl]
	bl GOAGetLastError
	cmp r0, r6
	bne _0230F8F0
	ldrh ip, [sp, #0xe]
	ldr r1, [sp, #0x10]
	mov r0, sl
	mov r2, ip, asr #8
	and r3, r2, #0xff
	mov r2, ip, lsl #8
	and r2, r2, #0xff00
	orr r2, r3, r2
	mov r2, r2, lsl #0x10
	mov r2, r2, lsr #0x10
	bl gti2HandleConnectionReset
	cmp r0, #0
	bne _0230F99C
	add sp, sp, #0x5f0
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F8F0:
	cmp r0, r5
	bne _0230F93C
	ldrh ip, [sp, #0xe]
	ldr r1, [sp, #0x10]
	mov r0, sl
	mov r2, ip, asr #8
	and r3, r2, #0xff
	mov r2, ip, lsl #8
	and r2, r2, #0xff00
	orr r2, r3, r2
	mov r2, r2, lsl #0x10
	mov r2, r2, lsr #0x10
	mov r3, #0
	bl Gti2HandleHostUnreachable
	cmp r0, #0
	bne _0230F99C
	add sp, sp, #0x5f0
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F93C:
	cmp r0, r4
	beq _0230F99C
	mov r0, sl
	bl gti2SocketError
	add sp, sp, #0x5f0
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F958:
	ldrh ip, [sp, #0xe]
	mov r0, sl
	mov r1, r8
	mov r3, ip, asr #8
	mov ip, ip, lsl #8
	and r3, r3, #0xff
	and ip, ip, #0xff00
	orr r3, r3, ip
	mov r3, r3, lsl #0x10
	mov r3, r3, lsr #0x10
	str r3, [sp]
	ldr r3, [sp, #0x10]
	bl Gti2HandleMessage
	cmp r0, #0
	addeq sp, sp, #0x5f0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230F99C:
	ldr r0, [sl]
	bl CanReceiveOnSocket
	cmp r0, #0
	bne _0230F870
_0230F9AC:
	mov r0, #1
	add sp, sp, #0x5f0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0230F9B8: .word 0x000005DC
	arm_func_end Gti2ReceiveMessages

	arm_func_start Gti2StoreOutgoingReliableMessageInfo
Gti2StoreOutgoingReliableMessageInfo: ; 0x0230F9BC
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x10
	add r4, sp, #0
	mov r3, #0
	mov r5, r0
	str r3, [r4]
	str r3, [r4, #4]
	str r3, [r4, #8]
	str r3, [r4, #0xc]
	ldr r0, [r5, #0x58]
	str r0, [sp]
	str r2, [sp, #4]
	strh r1, [sp, #8]
	bl current_time_gsi
	str r0, [sp, #0xc]
	ldr r0, [r5, #0x60]
	bl ArrayLength
	mov r4, r0
	ldr r0, [r5, #0x60]
	add r1, sp, #0
	bl ArrayAppend_Gsi
	ldr r0, [r5, #0x60]
	bl ArrayLength
	add r1, r4, #1
	cmp r1, r0
	moveq r0, #1
	movne r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Gti2StoreOutgoingReliableMessageInfo

	arm_func_start Gti2BeginReliableMessage
Gti2BeginReliableMessage: ; 0x0230FA30
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	ldr r0, [r4, #8]
	mov r6, r2
	ldr r2, [r0, #0x44]
	add r0, r4, #0x50
	sub r2, r6, r2
	mov r7, r1
	mov r5, r3
	strh r2, [sp]
	bl gti2GetBufferFreeSpace
	cmp r0, r6
	bge _0230FA80
	mov r0, r4
	bl gti2ConnectionMemoryError
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	strne r0, [r5]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230FA80:
	ldrh r1, [r4, #0x64]
	mov r0, r4
	mov r2, r6
	bl Gti2StoreOutgoingReliableMessageInfo
	cmp r0, #0
	bne _0230FAB4
	mov r0, r4
	bl gti2ConnectionMemoryError
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	strne r0, [r5]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230FAB4:
	ldr r1, [r4, #8]
	ldr r0, [r1, #0x40]
	cmp r0, #2
	bne _0230FAD4
	ldr r2, [r1, #0x44]
	add r1, sp, #0
	add r0, r4, #0x50
	bl Gti2BufferWriteData
_0230FAD4:
	ldr r1, _0230FB20 ; =ov00_0231BF00
	add r0, r4, #0x50
	mov r2, #2
	bl Gti2BufferWriteData
	add r0, r4, #0x50
	and r1, r7, #0xff
	bl Gti2BufferWriteByte
	ldrh r1, [r4, #0x64]
	add r0, r4, #0x50
	add r2, r1, #1
	strh r2, [r4, #0x64]
	bl Gti2BufferWriteUShort
	ldrh r1, [r4, #0x66]
	add r0, r4, #0x50
	bl Gti2BufferWriteUShort
	mov r0, #0
	str r0, [r5]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0230FB20: .word ov00_0231BF00
	arm_func_end Gti2BeginReliableMessage

	arm_func_start Gti2EndReliableMessage
Gti2EndReliableMessage: ; 0x0230FB24
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x60]
	bl ArrayLength
	mov r1, r0
	ldr r0, [r4, #0x60]
	sub r1, r1, #1
	bl ArrayNth_Gsi
	ldmia r0, {r1, r2}
	ldr r3, [r4, #0x50]
	mov r0, r4
	add r1, r3, r1
	bl gti2ConnectionSendData
	cmp r0, #0
	mov r0, #0
	strne r0, [r4, #0x90]
	movne r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end Gti2EndReliableMessage

	arm_func_start gti2SendAppReliable
gti2SendAppReliable: ; 0x0230FB6C
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r4, r2
	mov r5, r1
	add r3, sp, #0
	add r2, r4, #7
	mov r1, #0
	mov r6, r0
	bl Gti2BeginReliableMessage
	cmp r0, #0
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, [sp]
	cmp r0, #0
	addne sp, sp, #4
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, pc}
	mov r1, r5
	mov r2, r4
	add r0, r6, #0x50
	bl Gti2BufferWriteData
	mov r0, r6
	bl Gti2EndReliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end gti2SendAppReliable

	arm_func_start Gti2SendClientChallenge
Gti2SendClientChallenge: ; 0x0230FBE0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r2, [r5, #8]
	mov r4, r1
	ldr r1, [r2, #0x44]
	add r3, sp, #0
	add r2, r1, #0x27
	mov r1, #1
	bl Gti2BeginReliableMessage
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [sp]
	cmp r0, #0
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
	mov r1, r4
	add r0, r5, #0x50
	mov r2, #0x20
	bl Gti2BufferWriteData
	mov r0, r5
	bl Gti2EndReliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Gti2SendClientChallenge

	arm_func_start Gti2SendServerChallenge
Gti2SendServerChallenge: ; 0x0230FC48
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r6, r0
	ldr r3, [r6, #8]
	mov r5, r1
	ldr r1, [r3, #0x44]
	mov r4, r2
	add r2, r1, #0x47
	add r3, sp, #0
	mov r1, #2
	bl Gti2BeginReliableMessage
	cmp r0, #0
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, [sp]
	cmp r0, #0
	addne sp, sp, #4
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, pc}
	mov r1, r5
	add r0, r6, #0x50
	mov r2, #0x20
	bl Gti2BufferWriteData
	mov r1, r4
	add r0, r6, #0x50
	mov r2, #0x20
	bl Gti2BufferWriteData
	mov r0, r6
	bl Gti2EndReliableMessage
	cmp r0, #0
	ldrne r1, [r6, #0x88]
	moveq r0, #0
	movne r0, #1
	strne r1, [r6, #0x8c]
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end Gti2SendServerChallenge

	arm_func_start Gti2SendClientResponse
Gti2SendClientResponse: ; 0x0230FCDC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	ldr ip, [r4, #8]
	mov r5, r3
	ldr ip, [ip, #0x44]
	add lr, r5, #0x27
	mov r7, r1
	mov r6, r2
	add r3, sp, #0
	add r2, lr, ip
	mov r1, #3
	bl Gti2BeginReliableMessage
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [sp]
	cmp r0, #0
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r1, r7
	add r0, r4, #0x50
	mov r2, #0x20
	bl Gti2BufferWriteData
	mov r1, r6
	mov r2, r5
	add r0, r4, #0x50
	bl Gti2BufferWriteData
	mov r0, r4
	bl Gti2EndReliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end Gti2SendClientResponse

	arm_func_start Gti2SendAccept
Gti2SendAccept: ; 0x0230FD60
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	ldr r1, [r4, #8]
	add r3, sp, #0
	ldr r2, [r1, #0x44]
	mov r1, #4
	add r2, r2, #7
	bl Gti2BeginReliableMessage
	cmp r0, #0
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, pc}
	ldr r0, [sp]
	cmp r0, #0
	addne sp, sp, #4
	movne r0, #1
	ldmneia sp!, {r3, r4, pc}
	mov r0, r4
	bl Gti2EndReliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end Gti2SendAccept

	arm_func_start Gti2SendReject
Gti2SendReject: ; 0x0230FDC4
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r6, r0
	ldr r3, [r6, #8]
	mov r4, r2
	ldr r2, [r3, #0x44]
	add ip, r4, #7
	mov r5, r1
	add r3, sp, #0
	add r2, ip, r2
	mov r1, #5
	bl Gti2BeginReliableMessage
	cmp r0, #0
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, [sp]
	cmp r0, #0
	addne sp, sp, #4
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, pc}
	mov r1, r5
	mov r2, r4
	add r0, r6, #0x50
	bl Gti2BufferWriteData
	mov r0, r6
	bl Gti2EndReliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end Gti2SendReject

	arm_func_start Gti2SendClose
Gti2SendClose: ; 0x0230FE44
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	ldr r1, [r4, #8]
	add r3, sp, #0
	ldr r2, [r1, #0x44]
	mov r1, #6
	add r2, r2, #7
	bl Gti2BeginReliableMessage
	cmp r0, #0
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, pc}
	ldr r0, [sp]
	cmp r0, #0
	addne sp, sp, #4
	movne r0, #1
	ldmneia sp!, {r3, r4, pc}
	mov r0, r4
	bl Gti2EndReliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end Gti2SendClose

	arm_func_start Gti2SendKeepAlive
Gti2SendKeepAlive: ; 0x0230FEA8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	ldr r1, [r4, #8]
	add r3, sp, #0
	ldr r2, [r1, #0x44]
	mov r1, #7
	add r2, r2, #7
	bl Gti2BeginReliableMessage
	cmp r0, #0
	addeq sp, sp, #4
	moveq r0, #0
	ldmeqia sp!, {r3, r4, pc}
	ldr r0, [sp]
	cmp r0, #0
	addne sp, sp, #4
	movne r0, #1
	ldmneia sp!, {r3, r4, pc}
	mov r0, r4
	bl Gti2EndReliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end Gti2SendKeepAlive

	arm_func_start Gti2SendAppUnreliable
Gti2SendAppUnreliable: ; 0x0230FF0C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r7, r2
	mov sb, r0
	mov r8, r1
	cmp r7, #2
	blt _0230FF44
	ldr r0, [sb, #8]
	ldr r1, _02310000 ; =ov00_0231BF00
	ldr r0, [r0, #0x44]
	mov r2, #2
	add r0, r8, r0
	bl memcmp
	cmp r0, #0
	beq _0230FF64
_0230FF44:
	mov r0, sb
	mov r1, r8
	mov r2, r7
	bl gti2ConnectionSendData
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_0230FF64:
	add r6, r7, #2
	add r0, sb, #0x50
	bl gti2GetBufferFreeSpace
	cmp r0, r6
	movlt r0, #1
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldr r0, [sb, #8]
	ldr r5, [sb, #0x50]
	ldr r0, [r0, #0x40]
	ldr r4, [sb, #0x58]
	cmp r0, #2
	bne _0230FFA4
	mov r1, r8
	add r0, sb, #0x50
	mov r2, #2
	bl Gti2BufferWriteData
_0230FFA4:
	ldr r1, _02310000 ; =ov00_0231BF00
	add r0, sb, #0x50
	mov r2, #2
	bl Gti2BufferWriteData
	ldr r1, [sb, #8]
	add r0, sb, #0x50
	ldr r2, [r1, #0x44]
	add r1, r8, r2
	sub r2, r7, r2
	bl Gti2BufferWriteData
	mov r0, sb
	mov r2, r6
	add r1, r5, r4
	bl gti2ConnectionSendData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	mov r2, r6
	add r0, sb, #0x50
	mvn r1, #0
	bl Gti2BufferShorten
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_02310000: .word ov00_0231BF00
	arm_func_end Gti2SendAppUnreliable

	arm_func_start Gti2SendAck
Gti2SendAck: ; 0x02310004
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0xc
	mov r5, r0
	ldr r0, [r5, #8]
	mov r4, #0
	ldr r0, [r0, #0x40]
	cmp r0, #2
	bne _02310048
	mov r1, #5
	add r0, sp, #0
	strh r1, [sp]
	ldrb r1, [r0]
	add r2, sp, #2
	ldrb r0, [r0, #1]
	strb r1, [r2]
	add r4, r4, #2
	strb r0, [r2, #1]
_02310048:
	ldr r1, _023100A4 ; =ov00_0231BF00
	add r0, sp, #2
	ldrb r2, [r1]
	ldrb r1, [r1, #1]
	add r3, r0, r4
	strb r2, [r0, r4]
	strb r1, [r3, #1]
	add r1, r4, #2
	mov r2, #0x64
	strb r2, [r0, r1]
	ldrh r2, [r5, #0x66]
	add r1, r4, #3
	bl gti2UShortToBuffer
	add r1, sp, #2
	mov r0, r5
	add r2, r4, #5
	bl gti2ConnectionSendData
	cmp r0, #0
	mov r0, #0
	strne r0, [r5, #0x90]
	movne r0, #1
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_023100A4: .word ov00_0231BF00
	arm_func_end Gti2SendAck

	arm_func_start Gti2SendNack
Gti2SendNack: ; 0x023100A8
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0xc
	mov r7, r0
	ldr r0, [r7, #8]
	mov r6, r1
	ldr r0, [r0, #0x40]
	mov r5, r2
	cmp r0, #2
	mov r4, #0
	bne _023100F4
	mov r1, #7
	add r0, sp, #0
	strh r1, [sp]
	ldrb r1, [r0]
	add r2, sp, #2
	ldrb r0, [r0, #1]
	strb r1, [r2]
	add r4, r4, #2
	strb r0, [r2, #1]
_023100F4:
	ldr r1, _0231016C ; =ov00_0231BF00
	add r0, sp, #2
	ldrb r2, [r1]
	ldrb r1, [r1, #1]
	add r3, r0, r4
	strb r2, [r0, r4]
	strb r1, [r3, #1]
	mov r2, r6
	add r3, r4, #2
	mov ip, #0x65
	add r1, r4, #3
	strb ip, [r0, r3]
	bl gti2UShortToBuffer
	cmp r6, r5
	add r4, r4, #5
	beq _02310148
	add r0, sp, #2
	mov r1, r4
	mov r2, r5
	bl gti2UShortToBuffer
	add r4, r4, #2
_02310148:
	add r1, sp, #2
	mov r0, r7
	mov r2, r4
	bl gti2ConnectionSendData
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0231016C: .word ov00_0231BF00
	arm_func_end Gti2SendNack

	arm_func_start gti2SendPong
gti2SendPong: ; 0x02310170
	ldr ip, _02310180 ; =gti2ConnectionSendData
	mov r3, #0x67
	strb r3, [r1, #2]
	bx ip
	.align 2, 0
_02310180: .word gti2ConnectionSendData
	arm_func_end gti2SendPong

	arm_func_start gti2SendClosed
gti2SendClosed: ; 0x02310184
	ldr ip, _0231019C ; =Gti2SendClosedOnSocket
	mov r1, r0
	ldrh r2, [r1, #4]
	ldr r0, [r1, #8]
	ldr r1, [r1]
	bx ip
	.align 2, 0
_0231019C: .word Gti2SendClosedOnSocket
	arm_func_end gti2SendClosed

	arm_func_start Gti2SendClosedOnSocket
Gti2SendClosedOnSocket: ; 0x023101A0
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0xc
	ldr r3, [r0, #0x40]
	mov ip, #0
	cmp r3, #2
	bne _023101DC
	mov r4, #3
	add r3, sp, #4
	strh r4, [sp, #4]
	ldrb r4, [r3]
	add r5, sp, #6
	ldrb r3, [r3, #1]
	strb r4, [r5]
	add ip, ip, #2
	strb r3, [r5, #1]
_023101DC:
	ldr r4, _02310224 ; =ov00_0231BF00
	add r3, sp, #6
	ldrb lr, [r4]
	ldrb r4, [r4, #1]
	add r5, r3, ip
	strb lr, [r3, ip]
	strb r4, [r5, #1]
	add lr, ip, #2
	mov r4, #0x68
	strb r4, [r3, lr]
	add ip, ip, #3
	str ip, [sp]
	bl Gti2SocketSend
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_02310224: .word ov00_0231BF00
	arm_func_end Gti2SendClosedOnSocket

	arm_func_start Gti2ResendMessage
Gti2ResendMessage: ; 0x02310228
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r0, [r5, #8]
	mov r4, r1
	ldr r1, [r4]
	ldr r0, [r0, #0x44]
	ldrh r2, [r5, #0x66]
	add r1, r1, r0
	ldr r0, [r5, #0x50]
	add r1, r1, #5
	bl gti2UShortToBuffer
	ldr r3, [r5, #0x50]
	ldmia r4, {r1, r2}
	mov r0, r5
	add r1, r3, r1
	bl gti2ConnectionSendData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r5, #0x88]
	str r0, [r4, #0xc]
	ldr r0, [r5, #8]
	ldr r1, [r4]
	ldr r0, [r0, #0x44]
	ldr r2, [r5, #0x50]
	add r0, r1, r0
	add r0, r0, #2
	ldrb r0, [r2, r0]
	cmp r0, #2
	ldreq r0, [r5, #0x88]
	streq r0, [r5, #0x8c]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Gti2ResendMessage

	arm_func_start gti2Send
gti2Send: ; 0x023102AC
	stmdb sp!, {r3, lr}
	cmp r3, #0
	beq _023102C0
	bl gti2SendAppReliable
	ldmia sp!, {r3, pc}
_023102C0:
	bl Gti2SendAppUnreliable
	ldmia sp!, {r3, pc}
	arm_func_end gti2Send

	arm_func_start gti2ConnectionHash
gti2ConnectionHash: ; 0x023102C8
	stmdb sp!, {r3, lr}
	ldr r2, [r0]
	ldrh r0, [r2, #4]
	ldr r2, [r2]
	mul r0, r2, r0
	bl _u32_div_f
	mov r0, r1
	ldmia sp!, {r3, pc}
	arm_func_end gti2ConnectionHash

	arm_func_start gti2ConnectionCompare
gti2ConnectionCompare: ; 0x023102E8
	ldr r3, [r0]
	ldr r2, [r1]
	ldr r0, [r3]
	ldr r1, [r2]
	cmp r0, r1
	subne r0, r0, r1
	bxne lr
	ldrh r1, [r3, #4]
	ldrh r0, [r2, #4]
	sub r0, r1, r0
	mov r0, r0, lsl #0x10
	mov r0, r0, asr #0x10
	bx lr
	arm_func_end gti2ConnectionCompare

	arm_func_start gti2ConnectionFree
gti2ConnectionFree: ; 0x0231031C
	ldr ip, _02310328 ; =gti2ConnectionCleanup
	ldr r0, [r0]
	bx ip
	.align 2, 0
_02310328: .word gti2ConnectionCleanup
	arm_func_end gti2ConnectionFree

	arm_func_start gti2SocketFindConnection
gti2SocketFindConnection: ; 0x0231032C
	stmdb sp!, {lr}
	sub sp, sp, #0xa4
	add r3, sp, #4
	str r1, [sp, #4]
	strh r2, [sp, #8]
	str r3, [sp]
	ldr r0, [r0, #0xc]
	add r1, sp, #0
	bl TableLookup_Gsi
	cmp r0, #0
	ldrne r0, [r0]
	moveq r0, #0
	add sp, sp, #0xa4
	ldmia sp!, {pc}
	arm_func_end gti2SocketFindConnection

	arm_func_start Gti2CreateSocket
Gti2CreateSocket: ; 0x02310364
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x1c
	mov r4, r1
	mov r7, r3
	mov r6, r0
	mov r8, r2
	ldr r5, [sp, #0x3c]
	bl SocketStartUp_Ghi
	cmp r7, #0
	moveq r7, #0x10000
	cmp r8, #0
	add r1, sp, #0x10
	add r2, sp, #8
	mov r0, r4
	moveq r8, #0x10000
	bl Gt2StringToAddress
	cmp r0, #0
	addeq sp, sp, #0x1c
	moveq r0, #4
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r0, #0x4c
	bl gsimalloc
	movs r4, r0
	addeq sp, sp, #0x1c
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r1, #0
	mov r2, #0x4c
	bl memset
	mvn r0, #0
	str r0, [r4]
	str r7, [r4, #0x3c]
	ldr r1, [sp, #0x38]
	str r8, [r4, #0x38]
	str r1, [r4, #0x24]
	ldr r0, _0231059C ; =gti2ConnectionCompare
	ldr r3, _023105A0 ; =gti2ConnectionHash
	str r0, [sp]
	mov ip, #0
	mov r0, #4
	mov r1, #0x20
	mov r2, #2
	str ip, [sp, #4]
	bl TableNew2_Gsi
	str r0, [r4, #0xc]
	cmp r0, #0
	bne _02310434
	mov r0, r4
	bl gsifree
	add sp, sp, #0x1c
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02310434:
	mov r0, #4
	ldr r2, _023105A4 ; =gti2ConnectionFree
	mov r1, r0
	bl ArrayNew_Gsi
	str r0, [r4, #0x10]
	cmp r0, #0
	bne _0231046C
	ldr r0, [r4, #0xc]
	bl TableFree_Gsi
	mov r0, r4
	bl gsifree
	add sp, sp, #0x1c
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_0231046C:
	mov r0, #2
	mov r1, r0
	mov r2, #0
	bl SocketCreate
	str r0, [r4]
	cmp r5, #3
	str r5, [r4, #0x40]
	moveq r0, #0
	streq r0, [r4, #0x44]
	strne r5, [r4, #0x44]
	ldr r1, [r4]
	mvn r0, #0
	cmp r1, r0
	bne _023104C8
	ldr r0, [r4, #0xc]
	bl TableFree_Gsi
	ldr r0, [r4, #0x10]
	bl ArrayFree_Gsi
	mov r0, r4
	bl gsifree
	add sp, sp, #0x1c
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_023104C8:
	ldrh r0, [sp, #8]
	add r1, sp, #0x14
	mov ip, #0
	mov r2, r0, asr #8
	mov r0, r0, lsl #8
	and r2, r2, #0xff
	and r0, r0, #0xff00
	orr r0, r2, r0
	str ip, [r1]
	mov r2, #2
	ldr r3, [sp, #0x10]
	str ip, [r1, #4]
	strb r2, [sp, #0x15]
	str r3, [sp, #0x18]
	strh r0, [sp, #0x16]
	cmp r5, #3
	beq _02310550
	ldr r0, [r4]
	mov r2, #8
	bl bind
	mvn r1, #0
	cmp r0, r1
	bne _02310550
	ldr r0, [r4]
	bl SocketClose
	ldr r0, [r4, #0xc]
	bl TableFree_Gsi
	ldr r0, [r4, #0x10]
	bl ArrayFree_Gsi
	mov r0, r4
	bl gsifree
	add sp, sp, #0x1c
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02310550:
	mov r0, #8
	str r0, [sp, #0xc]
	ldr r0, [r4]
	add r1, sp, #0x14
	add r2, sp, #0xc
	bl getsockname
	ldr r1, [sp, #0x18]
	mov r0, #0
	str r1, [r4, #4]
	ldrh r1, [sp, #0x16]
	mov r2, r1, asr #8
	mov r1, r1, lsl #8
	and r2, r2, #0xff
	and r1, r1, #0xff00
	orr r1, r2, r1
	strh r1, [r4, #8]
	str r4, [r6]
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0231059C: .word gti2ConnectionCompare
_023105A0: .word gti2ConnectionHash
_023105A4: .word gti2ConnectionFree
	arm_func_end Gti2CreateSocket

	arm_func_start gti2CloseSocket
gti2CloseSocket: ; 0x023105A8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x1c]
	cmp r0, #0
	movne r0, #1
	strne r0, [r4, #0x14]
	ldmneia sp!, {r4, pc}
	ldr r0, [r4]
	bl SocketClose
	ldr r0, [r4, #0xc]
	bl TableFree_Gsi
	ldr r0, [r4, #0x10]
	bl ArrayFree_Gsi
	mov r0, r4
	bl gsifree
	bl SocketShutDown
	ldmia sp!, {r4, pc}
	arm_func_end gti2CloseSocket

	arm_func_start gti2Listen
gti2Listen: ; 0x023105EC
	str r1, [r0, #0x20]
	bx lr
	arm_func_end gti2Listen

	arm_func_start gti2CreateConnectionObject
gti2CreateConnectionObject: ; 0x023105F4
	ldr ip, _02310600 ; =gsimalloc
	mov r0, #0xa0
	bx ip
	.align 2, 0
_02310600: .word gsimalloc
	arm_func_end gti2CreateConnectionObject

	arm_func_start gti2NewSocketConnection
gti2NewSocketConnection: ; 0x02310604
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r3
	mov r5, r2
	mov r3, #0
	mov r6, r1
	mov r1, r5
	mov r2, r4
	mov r7, r0
	str r3, [sp]
	bl gti2SocketFindConnection
	cmp r0, #0
	movne r0, #5
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	bl gti2CreateConnectionObject
	str r0, [sp]
	cmp r0, #0
	beq _02310794
	mov r1, #0
	mov r2, #0xa0
	bl memset
	ldr r0, [sp]
	str r5, [r0]
	ldr r0, [sp]
	strh r4, [r0, #4]
	ldr r0, [sp]
	str r7, [r0, #8]
	bl current_time_gsi
	ldr r2, [sp]
	mov r1, #0
	str r0, [r2, #0x1c]
	ldr r2, [sp]
	ldr r0, [r2, #0x1c]
	str r0, [r2, #0x88]
	ldr r0, [sp]
	strh r1, [r0, #0x64]
	ldr r0, [sp]
	strh r1, [r0, #0x66]
	ldr r0, [sp]
	ldr r1, [r7, #0x3c]
	add r0, r0, #0x44
	bl gti2AllocateBuffer
	cmp r0, #0
	beq _02310794
	ldr r0, [sp]
	ldr r1, [r7, #0x38]
	add r0, r0, #0x50
	bl gti2AllocateBuffer
	cmp r0, #0
	beq _02310794
	mov r0, #0x10
	mov r1, #0x40
	mov r2, #0
	bl ArrayNew_Gsi
	ldr r1, [sp]
	str r0, [r1, #0x5c]
	ldr r0, [sp]
	ldr r0, [r0, #0x5c]
	cmp r0, #0
	beq _02310794
	mov r0, #0x10
	mov r1, #0x40
	mov r2, #0
	bl ArrayNew_Gsi
	ldr r1, [sp]
	str r0, [r1, #0x60]
	ldr r0, [sp]
	ldr r0, [r0, #0x60]
	cmp r0, #0
	beq _02310794
	mov r0, #4
	mov r1, #2
	mov r2, #0
	bl ArrayNew_Gsi
	ldr r1, [sp]
	str r0, [r1, #0x98]
	ldr r0, [sp]
	ldr r0, [r0, #0x98]
	cmp r0, #0
	beq _02310794
	mov r0, #4
	mov r1, #2
	mov r2, #0
	bl ArrayNew_Gsi
	ldr r1, [sp]
	str r0, [r1, #0x9c]
	ldr r0, [sp]
	ldr r0, [r0, #0x9c]
	cmp r0, #0
	beq _02310794
	ldr r0, [r7, #0xc]
	add r1, sp, #0
	bl TableEnter_Gsi
	mov r0, r7
	mov r1, r5
	mov r2, r4
	bl gti2SocketFindConnection
	str r0, [r6]
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
_02310794:
	ldr r0, [sp]
	cmp r0, #0
	beq _0231080C
	ldr r0, [r0, #0x44]
	bl gsifree
	ldr r0, [sp]
	ldr r0, [r0, #0x50]
	bl gsifree
	ldr r0, [sp]
	ldr r0, [r0, #0x5c]
	cmp r0, #0
	beq _023107C8
	bl ArrayFree_Gsi
_023107C8:
	ldr r0, [sp]
	ldr r0, [r0, #0x60]
	cmp r0, #0
	beq _023107DC
	bl ArrayFree_Gsi
_023107DC:
	ldr r0, [sp]
	ldr r0, [r0, #0x98]
	cmp r0, #0
	beq _023107F0
	bl ArrayFree_Gsi
_023107F0:
	ldr r0, [sp]
	ldr r0, [r0, #0x9c]
	cmp r0, #0
	beq _02310804
	bl ArrayFree_Gsi
_02310804:
	ldr r0, [sp]
	bl gsifree
_0231080C:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end gti2NewSocketConnection

	arm_func_start gti2FreeSocketConnection
gti2FreeSocketConnection: ; 0x02310814
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, [sp, #0x10]
	ldr r0, [r1, #0x14]
	cmp r0, #0
	ldreq r0, [r1, #0x24]
	cmpeq r0, #0
	ldmneia sp!, {r4, r5, r6, lr}
	addne sp, sp, #0x10
	bxne lr
	ldr r0, [r1, #0xc]
	cmp r0, #7
	ldr r0, [r1, #8]
	bne _023108C0
	ldr r0, [r0, #0x10]
	bl ArrayLength
	mov r4, r0
	mov r5, #0
	cmp r4, #0
	ldmleia sp!, {r4, r5, r6, lr}
	addle sp, sp, #0x10
	bxle lr
_0231086C:
	ldr r6, [sp, #0x10]
	mov r1, r5
	ldr r0, [r6, #8]
	ldr r0, [r0, #0x10]
	bl ArrayNth_Gsi
	ldr r0, [r0]
	cmp r6, r0
	bne _023108A8
	ldr r0, [r6, #8]
	mov r1, r5
	ldr r0, [r0, #0x10]
	bl ArrayDeleteAt_Gsi
	ldmia sp!, {r4, r5, r6, lr}
	add sp, sp, #0x10
	bx lr
_023108A8:
	add r5, r5, #1
	cmp r5, r4
	blt _0231086C
	ldmia sp!, {r4, r5, r6, lr}
	add sp, sp, #0x10
	bx lr
_023108C0:
	ldr r0, [r0, #0xc]
	add r1, sp, #0x10
	bl TableRemove_Gsi
	ldmia sp!, {r4, r5, r6, lr}
	add sp, sp, #0x10
	bx lr
	arm_func_end gti2FreeSocketConnection

	arm_func_start Gti2SocketSend
Gti2SocketSend: ; 0x023108D8
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x18
	mov r6, r0
	mov r5, r1
	add r0, sp, #0x34
	add r1, sp, #0x38
	mov r4, r2
	bl gti2MessageCheck
	ldr r0, [r6, #0x40]
	cmp r0, #3
	beq _02310928
	ldr r0, [r6]
	bl CanSendOnSocket
	cmp r0, #0
	addeq sp, sp, #0x18
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, lr}
	addeq sp, sp, #0x10
	bxeq lr
_02310928:
	mov r1, r4, asr #8
	mov r0, r4, lsl #8
	add r2, sp, #0x10
	mov r3, #0
	str r3, [r2, #4]
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	str r3, [r2]
	mov r1, #2
	strh r0, [sp, #0x12]
	strb r1, [sp, #0x11]
	str r5, [sp, #0x14]
	str r2, [sp]
	mov r0, #8
	str r0, [sp, #4]
	ldr r0, [r6]
	ldr r1, [sp, #0x34]
	ldr r2, [sp, #0x38]
	bl sendto
	mvn r1, #0
	cmp r0, r1
	bne _02310A70
	ldr r0, [r6]
	bl GOAGetLastError
	mvn r2, #0xe
	cmp r0, r2
	bne _023109C4
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl gti2HandleConnectionReset
	cmp r0, #0
	bne _02310AD8
	add sp, sp, #0x18
	mov r0, #0
	ldmia sp!, {r4, r5, r6, lr}
	add sp, sp, #0x10
	bx lr
_023109C4:
	sub r1, r2, #8
	cmp r0, r1
	bne _02310A00
	mov r0, r6
	mov r1, r5
	mov r2, r4
	mov r3, #1
	bl Gti2HandleHostUnreachable
	cmp r0, #0
	bne _02310AD8
	add sp, sp, #0x18
	mov r0, #0
	ldmia sp!, {r4, r5, r6, lr}
	add sp, sp, #0x10
	bx lr
_02310A00:
	sub r1, r2, #0x1b
	cmp r0, r1
	addne r1, r2, #9
	cmpne r0, r1
	addeq sp, sp, #0x18
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, lr}
	addeq sp, sp, #0x10
	bxeq lr
	sub r1, r2, #0x1b
	cmp r0, r1
	addne r1, r2, #9
	cmpne r0, r1
	addeq sp, sp, #0x18
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, lr}
	addeq sp, sp, #0x10
	bxeq lr
	sub r1, r2, #0x14
	cmp r0, r1
	beq _02310AD8
	mov r0, r6
	bl gti2SocketError
	add sp, sp, #0x18
	mov r0, #0
	ldmia sp!, {r4, r5, r6, lr}
	add sp, sp, #0x10
	bx lr
_02310A70:
	ldr r0, [r6, #0x28]
	cmp r0, #0
	beq _02310AD8
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl gti2SocketFindConnection
	mov r1, #0
	str r1, [sp]
	ldr r2, [sp, #0x34]
	mov r1, r0
	str r2, [sp, #4]
	ldr ip, [sp, #0x38]
	mov r3, r4
	mov r0, r6
	mov r2, r5
	str ip, [sp, #8]
	mov r4, #1
	str r4, [sp, #0xc]
	bl Gti2DumpCallback
	cmp r0, #0
	addeq sp, sp, #0x18
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, lr}
	addeq sp, sp, #0x10
	bxeq lr
_02310AD8:
	mov r0, #1
	add sp, sp, #0x18
	ldmia sp!, {r4, r5, r6, lr}
	add sp, sp, #0x10
	bx lr
	arm_func_end Gti2SocketSend

	arm_func_start gti2SocketConnectionsThinkMap
gti2SocketConnectionsThinkMap: ; 0x02310AEC
	stmdb sp!, {r4, lr}
	ldr r4, [r0]
	ldr r1, [r1]
	ldr r0, [r4, #0xc]
	cmp r0, #7
	beq _02310B18
	mov r0, r4
	bl gti2ConnectionThink
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
_02310B18:
	ldr r0, [r4, #0xc]
	cmp r0, #7
	ldreq r0, [r4, #0x14]
	cmpeq r0, #0
	ldreq r0, [r4, #0x24]
	cmpeq r0, #0
	bne _02310B3C
	mov r0, r4
	bl gti2FreeSocketConnection
_02310B3C:
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end gti2SocketConnectionsThinkMap

	arm_func_start gti2SocketConnectionsThink
gti2SocketConnectionsThink: ; 0x02310B44
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	bl current_time_gsi
	str r0, [sp]
	ldr r0, [r4, #0xc]
	ldr r1, _02310B7C ; =gti2SocketConnectionsThinkMap
	add r2, sp, #0
	bl TableMapSafe2_Gsi
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_02310B7C: .word gti2SocketConnectionsThinkMap
	arm_func_end gti2SocketConnectionsThink

	arm_func_start gti2FreeClosedConnections
gti2FreeClosedConnections: ; 0x02310B80
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r0, [r5, #0x10]
	bl ArrayLength
	subs r4, r0, #1
	ldmmiia sp!, {r3, r4, r5, pc}
_02310B98:
	ldr r0, [r5, #0x10]
	mov r1, r4
	bl ArrayNth_Gsi
	ldr r0, [r0]
	bl gti2FreeSocketConnection
	subs r4, r4, #1
	bpl _02310B98
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gti2FreeClosedConnections

	arm_func_start gti2SocketError
gti2SocketError: ; 0x02310BB8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r1, [r4, #0x18]
	cmp r1, #0
	ldmneia sp!, {r4, pc}
	mov r1, #1
	str r1, [r4, #0x18]
	bl gt2CloseAllConnectionsHard
	mov r0, r4
	bl Gti2SocketErrorCallback
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	mov r0, r4
	bl gti2CloseSocket
	ldmia sp!, {r4, pc}
	arm_func_end gti2SocketError

	arm_func_start Gt2AddressToString
Gt2AddressToString: ; 0x02310BF4
	stmdb sp!, {r3, r4, r5, lr}
	movs r4, r2
	mov r5, r1
	bne _02310C20
	ldr r2, _02310C90 ; =ov00_02328E1C
	ldr r3, _02310C94 ; =ov00_02328E20
	ldr ip, [r2]
	mov r1, #0x16
	eor ip, ip, #1
	arm_func_end Gt2AddressToString

	arm_func_start ov00_02310C18
ov00_02310C18: ; 0x02310C18
	mla r4, ip, r1, r3
	str ip, [r2]
_02310C20:
	cmp r0, #0
	beq _02310C68
	str r0, [sp]
	cmp r5, #0
	beq _02310C50
	bl SOC_InetNtoA
	mov r2, r0
	ldr r1, _02310C98 ; =ov00_0231BF04
	mov r0, r4
	mov r3, r5
	bl OS_SPrintf
	b _02310C88
_02310C50:
	bl SOC_InetNtoA
	mov r2, r0
	ldr r1, _02310C9C ; =ov00_0231BF0C
	mov r0, r4
	bl OS_SPrintf
	b _02310C88
_02310C68:
	cmp r5, #0
	moveq r0, #0
	streqb r0, [r4]
	beq _02310C88
	ldr r1, _02310CA0 ; =ov00_0231BF10
	mov r0, r4
	mov r2, r5
	bl OS_SPrintf
_02310C88:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02310C90: .word ov00_02328E1C
_02310C94: .word ov00_02328E20
_02310C98: .word ov00_0231BF04
_02310C9C: .word ov00_0231BF0C
_02310CA0: .word ov00_0231BF10
	arm_func_end ov00_02310C18

	arm_func_start Gt2StringToAddress
Gt2StringToAddress: ; 0x02310CA4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x104
	movs r8, r0
	mov r7, r1
	ldrnesb r1, [r8]
	mov r4, #0
	mov r6, r2
	cmpne r1, #0
	moveq r4, #0
	moveq r5, r4
	beq _02310DDC
	mov r1, #0x3a
	bl strchr
	movs r5, r0
	moveq r5, r4
	beq _02310D98
	cmp r5, r8
	moveq r8, r4
	beq _02310D10
	sub sb, r5, r8
	add r0, sp, #0
	mov r1, r8
	mov r2, sb
	bl memcpy
	add r8, sp, #0
	mov r0, r4
	strb r0, [r8, sb]
_02310D10:
	ldrsb r0, [r5, #1]
	add r3, r5, #1
	cmp r0, #0
	beq _02310D68
	ldr r1, _02310DF8 ; =_020AEDB0
	mov r2, #0
_02310D28:
	cmp r0, #0
	blt _02310D38
	cmp r0, #0x80
	blt _02310D40
_02310D38:
	mov r0, r2
	b _02310D4C
_02310D40:
	mov r0, r0, lsl #1
	ldrh r0, [r1, r0]
	and r0, r0, #8
_02310D4C:
	cmp r0, #0
	addeq sp, sp, #0x104
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldrsb r0, [r3, #1]!
	cmp r0, #0
	bne _02310D28
_02310D68:
	add r0, r5, #1
	bl atoi
	cmp r0, #0
	blt _02310D84
	ldr r1, _02310DFC ; =0x0000FFFF
	cmp r0, r1
	ble _02310D90
_02310D84:
	add sp, sp, #0x104
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02310D90:
	mov r0, r0, lsl #0x10
	mov r5, r0, lsr #0x10
_02310D98:
	cmp r8, #0
	beq _02310DDC
	mov r0, r8
	bl inet_addr
	mov r4, r0
	mvn r0, #0
	cmp r4, r0
	bne _02310DDC
	mov r0, r8
	bl SOC_GetHostByName
	cmp r0, #0
	addeq sp, sp, #0x104
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r0, [r0, #0xc]
	ldr r0, [r0]
	ldr r4, [r0]
_02310DDC:
	cmp r7, #0
	strne r4, [r7]
	cmp r6, #0
	strneh r5, [r6]
	mov r0, #1
	add sp, sp, #0x104
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_02310DF8: .word _020AEDB0
_02310DFC: .word 0x0000FFFF
	arm_func_end Gt2StringToAddress

	arm_func_start gti2MessageCheck
gti2MessageCheck: ; 0x02310E00
	stmdb sp!, {r4, lr}
	ldr r2, [r0]
	mov r4, r1
	cmp r2, #0
	bne _02310E28
	ldr r2, _02310E4C ; =ov00_0231BF14
	mov r1, #0
	str r2, [r0]
	str r1, [r4]
	ldmia sp!, {r4, pc}
_02310E28:
	ldr r1, [r4]
	mvn r0, #0
	cmp r1, r0
	ldmneia sp!, {r4, pc}
	mov r0, r2
	bl strlen
	add r0, r0, #1
	str r0, [r4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_02310E4C: .word ov00_0231BF14
	arm_func_end gti2MessageCheck

	arm_func_start GetLocalIP_Gsi
GetLocalIP_Gsi: ; 0x02310E50
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, #0
	bl getlocalhost_gsi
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
	bl ArrayNth_Gsi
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
	bl ArrayNew_Gsi
	ldr r1, _02311574 ; =ov00_02329098
	str r0, [r1]
_02311540:
	ldr r0, _02311574 ; =ov00_02329098
	add r1, sp, #0
	ldr r0, [r0]
	bl ArrayAppend_Gsi
	ldr r0, _02311574 ; =ov00_02329098
	ldr r0, [r0]
	bl ArrayLength
	ldr r2, _02311574 ; =ov00_02329098
	sub r1, r0, #1
	ldr r0, [r2]
	bl ArrayNth_Gsi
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
	bl ArrayNth_Gsi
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

	arm_func_start NnFreeNegotiateList
NnFreeNegotiateList: ; 0x023115E0
	stmdb sp!, {r3, lr}
	ldr r0, _02311608 ; =ov00_02329098
	ldr r0, [r0]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl ArrayFree_Gsi
	ldr r0, _02311608 ; =ov00_02329098
	mov r1, #0
	str r1, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02311608: .word ov00_02329098
	arm_func_end NnFreeNegotiateList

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
	bl getlocalhost_gsi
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
	bl current_time_gsi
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
	bl current_time_gsi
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
	bl current_time_gsi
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
	bl current_time_gsi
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
	bl SocketClose
_02311D7C:
	ldr r0, _02311DBC ; =ov00_0231BF18
	mvn r1, #0
	str r1, [r0, #8]
	ldr r0, [r0, #4]
	cmp r0, r1
	beq _02311D98
	bl SocketClose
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

	arm_func_start NnBeginNegotiationWithSocket
NnBeginNegotiationWithSocket: ; 0x02311EE0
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
	arm_func_end NnBeginNegotiationWithSocket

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
	bl SocketClose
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
	bl current_time_gsi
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
	bl current_time_gsi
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
	bl current_time_gsi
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
	bl current_time_gsi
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
	bl current_time_gsi
	add r0, r0, #0x3e8
	str r0, [sb, #0x2c]
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_023122AC: .word ov00_02329098
_023122B0: .word ov00_0231BF18
_023122B4: .word ov00_0232919C
	arm_func_end NegotiateThink

	arm_func_start NnThink
NnThink: ; 0x023122B8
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
	bl ArrayNth_Gsi
	bl NegotiateThink
	subs r5, r5, #1
	bpl _023122FC
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02312318: .word ov00_02329098
	arm_func_end NnThink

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
	bl current_time_gsi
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
	bl current_time_gsi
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

	arm_func_start qr2_init_socketa
qr2_init_socketa: ; 0x023127EC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x40
	movs r5, r0
	mov r8, r1
	mov r4, r2
	mov r7, r3
	ldreq r6, _02312998 ; =ov00_0231BF8C
	beq _0231281C
	ldr r0, _0231299C ; =0x00000D94
	bl gsimalloc
	mov r6, r0
	str r0, [r5]
_0231281C:
	bl current_time_gsi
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
	arm_func_end qr2_init_socketa

	arm_func_start qr2_register_natneg_callback
qr2_register_natneg_callback: ; 0x023129B0
	cmp r0, #0
	ldreq r0, _023129C4 ; =ov00_0231BF88
	ldreq r0, [r0]
	str r1, [r0, #0xa0]
	bx lr
	.align 2, 0
_023129C4: .word ov00_0231BF88
	arm_func_end qr2_register_natneg_callback

	arm_func_start qr2_register_clientmessage_callback
qr2_register_clientmessage_callback: ; 0x023129C8
	cmp r0, #0
	ldreq r0, _023129DC ; =ov00_0231BF88
	ldreq r0, [r0]
	str r1, [r0, #0xa4]
	bx lr
	.align 2, 0
_023129DC: .word ov00_0231BF88
	arm_func_end qr2_register_clientmessage_callback

	arm_func_start qr2_register_publicaddress_callback
qr2_register_publicaddress_callback: ; 0x023129E0
	cmp r0, #0
	ldreq r0, _023129F4 ; =ov00_0231BF88
	ldreq r0, [r0]
	str r1, [r0, #0xa8]
	bx lr
	.align 2, 0
_023129F4: .word ov00_0231BF88
	arm_func_end qr2_register_publicaddress_callback

	arm_func_start qr2_think
qr2_think: ; 0x023129F8
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldreq r0, _02312A30 ; =ov00_0231BF88
	ldreq r4, [r0]
	ldr r0, [r4, #0xbc]
	cmp r0, #0
	beq _02312A1C
	mov r0, r4
	bl qr2_check_send_heartbeat
_02312A1C:
	mov r0, r4
	bl qr2_check_queries
	mov r0, r4
	bl qr2_expire_ip_verify
	ldmia sp!, {r4, pc}
	.align 2, 0
_02312A30: .word ov00_0231BF88
	arm_func_end qr2_think

	arm_func_start qr2_check_queries
qr2_check_queries: ; 0x02312A34
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	mov r1, #8
	mov sl, r0
	str r1, [sp, #8]
	ldr r0, [sl, #0xc4]
	cmp r0, #0
	addeq sp, sp, #0x14
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sl]
	bl CanReceiveOnSocket
	cmp r0, #0
	addeq sp, sp, #0x14
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r5, #0
	ldr r7, _02312ADC ; =ov00_023293F4
	add sb, sp, #0xc
	add r8, sp, #8
	mov r6, #0xff
	mov fp, r5
	mvn r4, #0
_02312A88:
	str sb, [sp]
	str r8, [sp, #4]
	ldr r0, [sl]
	mov r1, r7
	mov r2, r6
	mov r3, fp
	bl recvfrom
	mov r2, r0
	cmp r2, r4
	beq _02312AC4
	mov r0, sl
	mov r1, r7
	mov r3, sb
	strb r5, [r7, r2]
	bl qr2_parse_querya
_02312AC4:
	ldr r0, [sl]
	bl CanReceiveOnSocket
	cmp r0, #0
	bne _02312A88
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02312ADC: .word ov00_023293F4
	arm_func_end qr2_check_queries

	arm_func_start qr2_check_send_heartbeat
qr2_check_send_heartbeat: ; 0x02312AE0
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl current_time_gsi
	ldr r2, [r4]
	mvn r1, #0
	cmp r2, r1
	ldmeqia sp!, {r4, pc}
	ldr r3, [r4, #0xb8]
	cmp r3, #0
	ble _02312B60
	ldr r2, [r4, #0xac]
	ldr r1, _02312BE4 ; =0x00002710
	sub r2, r0, r2
	cmp r2, r1
	bls _02312B60
	cmp r3, #4
	blt _02312B44
	mov r0, #0
	str r0, [r4, #0xb8]
	ldr r2, [r4, #0x10c]
	ldr r3, [r4, #0x9c]
	ldr r1, _02312BE8 ; =ov00_0231CD40
	mov r0, #5
	blx r3
	ldmia sp!, {r4, pc}
_02312B44:
	mov r0, r4
	mov r1, #3
	bl send_heartbeat
	ldr r0, [r4, #0xb8]
	add r0, r0, #1
	str r0, [r4, #0xb8]
	b _02312BC0
_02312B60:
	ldr r1, [r4, #0xb4]
	cmp r1, #0
	beq _02312B90
	ldr r2, [r4, #0xac]
	ldr r1, _02312BE4 ; =0x00002710
	sub r2, r0, r2
	cmp r2, r1
	bls _02312B90
	mov r0, r4
	mov r1, #1
	bl send_heartbeat
	b _02312BC0
_02312B90:
	ldr r3, [r4, #0xac]
	ldr r1, _02312BEC ; =0x0000EA60
	sub r2, r0, r3
	cmp r2, r1
	bhi _02312BB4
	cmp r3, #0
	beq _02312BB4
	cmp r0, r3
	bhs _02312BC0
_02312BB4:
	mov r0, r4
	mov r1, #0
	bl send_heartbeat
_02312BC0:
	bl current_time_gsi
	ldr r2, [r4, #0xb0]
	ldr r1, _02312BF0 ; =0x00004E20
	sub r0, r0, r2
	cmp r0, r1
	ldmlsia sp!, {r4, pc}
	mov r0, r4
	bl send_keepalive
	ldmia sp!, {r4, pc}
	.align 2, 0
_02312BE4: .word 0x00002710
_02312BE8: .word ov00_0231CD40
_02312BEC: .word 0x0000EA60
_02312BF0: .word 0x00004E20
	arm_func_end qr2_check_send_heartbeat

	arm_func_start qr2_send_statechanged
qr2_send_statechanged: ; 0x02312BF4
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldreq r0, _02312C48 ; =ov00_0231BF88
	ldreq r4, [r0]
	ldr r0, [r4, #0xbc]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	bl current_time_gsi
	ldr r2, [r4, #0xac]
	ldr r1, _02312C4C ; =0x00002710
	sub r0, r0, r2
	cmp r0, r1
	movlo r0, #1
	strlo r0, [r4, #0xb4]
	ldmloia sp!, {r4, pc}
	mov r0, r4
	mov r1, #1
	bl send_heartbeat
	mov r0, #0
	str r0, [r4, #0xb4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_02312C48: .word ov00_0231BF88
_02312C4C: .word 0x00002710
	arm_func_end qr2_send_statechanged

	arm_func_start qr2_shutdown
qr2_shutdown: ; 0x02312C50
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldreq r0, _02312CCC ; =ov00_0231BF88
	ldreq r4, [r0]
	ldr r0, [r4, #0xbc]
	cmp r0, #0
	beq _02312C78
	mov r0, r4
	mov r1, #2
	bl send_heartbeat
_02312C78:
	ldr r0, [r4]
	mvn r1, #0
	cmp r0, r1
	ldrne r1, [r4, #0xc4]
	cmpne r1, #0
	beq _02312C94
	bl SocketClose
_02312C94:
	mvn r0, #0
	str r0, [r4]
	mov r0, #0
	str r0, [r4, #0xac]
	ldr r0, [r4, #0xc4]
	cmp r0, #0
	beq _02312CB4
	bl SocketShutDown
_02312CB4:
	ldr r0, _02312CD0 ; =ov00_0231BF8C
	cmp r4, r0
	ldmeqia sp!, {r4, pc}
	mov r0, r4
	bl gsifree
	ldmia sp!, {r4, pc}
	.align 2, 0
_02312CCC: .word ov00_0231BF88
_02312CD0: .word ov00_0231BF8C
	arm_func_end qr2_shutdown

	arm_func_start qr2_keybuffer_add
qr2_keybuffer_add: ; 0x02312CD4
	ldr r3, [r0, #0x100]
	cmp r3, #0xfe
	movge r0, #0
	bxge lr
	cmp r1, #1
	blt _02312CF4
	cmp r1, #0xfe
	ble _02312CFC
_02312CF4:
	mov r0, #0
	bx lr
_02312CFC:
	add r2, r3, #1
	str r2, [r0, #0x100]
	strb r1, [r0, r3]
	mov r0, #1
	bx lr
	arm_func_end qr2_keybuffer_add

	arm_func_start qr2_buffer_add_int
qr2_buffer_add_int: ; 0x02312D10
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x14
	mov r2, r1
	mov r4, r0
	ldr r1, _02312D40 ; =ov00_0231CD78
	add r0, sp, #0
	bl OS_SPrintf
	add r1, sp, #0
	mov r0, r4
	bl Qr2_Buffer_AddA
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_02312D40: .word ov00_0231CD78
	arm_func_end qr2_buffer_add_int

	arm_func_start Qr2_Buffer_AddA
Qr2_Buffer_AddA: ; 0x02312D44
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	mov r4, r0
	mov r0, r6
	bl strlen
	ldr r3, [r4, #0x578]
	ldr r1, _02312DAC ; =0x00000578
	add r5, r0, #1
	sub r0, r1, r3
	cmp r5, r0
	movgt r5, r0
	cmp r5, #0
	movle r0, #0
	ldmleia sp!, {r4, r5, r6, pc}
	mov r1, r6
	mov r2, r5
	add r0, r4, r3
	bl memcpy
	ldr r0, [r4, #0x578]
	mov r1, #0
	add r0, r0, r5
	str r0, [r4, #0x578]
	sub r0, r0, #1
	strb r1, [r4, r0]
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02312DAC: .word 0x00000578
	arm_func_end Qr2_Buffer_AddA

	arm_func_start enum_local_ips
enum_local_ips: ; 0x02312DB0
	stmdb sp!, {r4, r5, r6, lr}
	bl getlocalhost_gsi
	cmp r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r1, _02312E1C ; =ov00_0232939C
	mov r6, #0
	ldr ip, _02312E20 ; =ov00_023293A0
	str r6, [r1]
_02312DD0:
	ldr r2, [r0, #0xc]
	mov r5, r6, lsl #2
	ldr r4, [r2, r6, lsl #2]
	cmp r4, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldrb r3, [r4]
	ldrb r2, [r4, #1]
	add r6, r6, #1
	add lr, ip, r5
	strb r3, [ip, r5]
	strb r2, [lr, #1]
	ldrb r3, [r4, #2]
	ldrb r2, [r4, #3]
	cmp r6, #5
	strb r3, [lr, #2]
	strb r2, [lr, #3]
	str r6, [r1]
	blt _02312DD0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02312E1C: .word ov00_0232939C
_02312E20: .word ov00_023293A0
	arm_func_end enum_local_ips

	arm_func_start get_sockaddrin__02313638
get_sockaddrin__02313638: ; 0x02312E24
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	mov r4, r1, asr #8
	mov r1, r1, lsl #8
	mov r6, r2
	mov r5, #2
	and r2, r4, #0xff
	and r1, r1, #0xff00
	strb r5, [r6, #1]
	orr r1, r2, r1
	strh r1, [r6, #2]
	mov r4, #0
	movs r7, r0
	mov r5, r3
	streq r4, [r6, #4]
	beq _02312E70
	bl inet_addr
	str r0, [r6, #4]
_02312E70:
	ldr r1, [r6, #4]
	mvn r0, #0
	cmp r1, r0
	bne _02312EB8
	ldr r1, _02312EC8 ; =ov00_0231CD7C
	mov r0, r7
	bl strcmp
	cmp r0, #0
	beq _02312EB8
	mov r0, r7
	bl SOC_GetHostByName
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r4, #0xc]
	ldr r0, [r0]
	ldr r0, [r0]
	str r0, [r6, #4]
_02312EB8:
	cmp r5, #0
	strne r4, [r5]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02312EC8: .word ov00_0231CD7C
	arm_func_end get_sockaddrin__02313638

	arm_func_start swap_byte_qr2
swap_byte_qr2: ; 0x02312ECC
	ldrb r3, [r0]
	ldrb r2, [r1]
	strb r2, [r0]
	strb r3, [r1]
	bx lr
	arm_func_end swap_byte_qr2

	arm_func_start encode_ct
encode_ct: ; 0x02312EE0
	cmp r0, #0x1a
	addlo r0, r0, #0x41
	andlo r0, r0, #0xff
	bxlo lr
	cmp r0, #0x34
	addlo r0, r0, #0x47
	andlo r0, r0, #0xff
	bxlo lr
	cmp r0, #0x3e
	sublo r0, r0, #4
	andlo r0, r0, #0xff
	bxlo lr
	moveq r0, #0x2b
	bxeq lr
	cmp r0, #0x3f
	moveq r0, #0x2f
	movne r0, #0
	bx lr
	arm_func_end encode_ct

	arm_func_start gs_encode
gs_encode: ; 0x02312F28
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #8
	mov r7, r1
	mov r8, r0
	mov r6, r2
	cmp r7, #0
	mov r4, #0
	ble _02312FDC
_02312F48:
	mov r2, #0
	add r3, sp, #4
	mov r0, r2
_02312F54:
	cmp r4, r7
	ldrltb r1, [r8], #1
	add r2, r2, #1
	add r4, r4, #1
	strltb r1, [r3]
	strgeb r0, [r3]
	cmp r2, #2
	add r3, r3, #1
	ble _02312F54
	ldrb r0, [sp, #4]
	ldrb r5, [sp, #5]
	ldrb r2, [sp, #6]
	mov r3, r0, lsl #0x1e
	mov r1, r5, asr #4
	add ip, r1, r3, lsr #26
	and r1, r2, #0x3f
	mov r3, r5, lsl #0x1c
	mov r2, r2, asr #6
	mov r0, r0, asr #2
	add r2, r2, r3, lsr #26
	add r5, sp, #0
	strb r0, [sp]
	strb ip, [sp, #1]
	strb r2, [sp, #2]
	strb r1, [sp, #3]
	mov sb, #0
_02312FBC:
	ldrb r0, [r5], #1
	bl encode_ct
	add sb, sb, #1
	cmp sb, #3
	strb r0, [r6], #1
	ble _02312FBC
	cmp r4, r7
	blt _02312F48
_02312FDC:
	mov r0, #0
	strb r0, [r6]
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end gs_encode

	arm_func_start gs_encrypt
gs_encrypt: ; 0x02312FEC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x104
	str r1, [sp]
	add r4, sp, #4
	mov sl, r0
	mov sb, r2
	mov r8, r3
	mov r1, #0
_0231300C:
	add r0, r1, #1
	mov r0, r0, lsl #0x10
	strb r1, [r4], #1
	mov r1, r0, asr #0x10
	cmp r1, #0x100
	blt _0231300C
	mov r4, #0
	add r6, sp, #4
	mov r5, r4
	mov r7, r4
	mov fp, r6
_02313038:
	ldrb r3, [r6]
	ldrb r2, [sl, r4]
	ldr r1, [sp]
	add r0, r4, #1
	add r2, r3, r2
	add r2, r5, r2
	mov r3, r2, lsr #0x1f
	rsb r2, r3, r2, lsl #24
	add r2, r3, r2, ror #24
	and r5, r2, #0xff
	bl _s32_div_f
	and r4, r1, #0xff
	mov r0, r6
	add r1, fp, r5
	bl swap_byte_qr2
	add r0, r7, #1
	mov r0, r0, lsl #0x10
	mov r7, r0, asr #0x10
	cmp r7, #0x100
	add r6, r6, #1
	blt _02313038
	mov r6, #0
	cmp r8, #0
	mov r7, r6
	mov r5, r6
	addle sp, sp, #0x104
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r4, sp, #4
_023130A8:
	ldrb r0, [sb, r5]
	add r0, r6, r0
	add r0, r0, #1
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #24
	add r0, r1, r0, ror #24
	and r6, r0, #0xff
	ldrb r1, [r4, r6]
	add r0, r4, r6
	add r1, r1, r7
	mov r2, r1, lsr #0x1f
	rsb r1, r2, r1, lsl #24
	add r1, r2, r1, ror #24
	and r7, r1, #0xff
	add r1, r4, r7
	bl swap_byte_qr2
	ldrb r3, [r4, r6]
	ldrb r1, [r4, r7]
	add r0, r5, #1
	mov r2, r0, lsl #0x10
	add r0, r3, r1
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #24
	add r0, r1, r0, ror #24
	and r0, r0, #0xff
	ldrb r1, [sb, r5]
	ldrb r0, [r4, r0]
	cmp r8, r2, asr #16
	eor r0, r1, r0
	strb r0, [sb, r5]
	mov r5, r2, asr #0x10
	bgt _023130A8
	add sp, sp, #0x104
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end gs_encrypt

	arm_func_start qr_add_packet_header
qr_add_packet_header: ; 0x02313130
	strb r1, [r0]
	ldrb ip, [r2]
	ldrb r3, [r2, #1]
	mov r1, #5
	strb ip, [r0, #1]
	strb r3, [r0, #2]
	ldrb r3, [r2, #2]
	ldrb r2, [r2, #3]
	strb r3, [r0, #3]
	strb r2, [r0, #4]
	str r1, [r0, #0x578]
	bx lr
	arm_func_end qr_add_packet_header

	arm_func_start compute_challenge_response
compute_challenge_response: ; 0x02313160
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x44
	mov r5, r3
	cmp r5, #1
	mov r6, r0
	mov r4, r1
	addlt sp, sp, #0x44
	ldmltia sp!, {r3, r4, r5, r6, pc}
	cmp r5, #0x41
	addgt sp, sp, #0x44
	ldmgtia sp!, {r3, r4, r5, r6, pc}
	sub r0, r5, #1
	ldrsb r0, [r2, r0]
	cmp r0, #0
	addne sp, sp, #0x44
	ldmneia sp!, {r3, r4, r5, r6, pc}
	add r0, sp, #0
	mov r1, r2
	bl strcpy
	add r0, r6, #0x44
	bl strlen
	mov r1, r0
	add r2, sp, #0
	add r0, r6, #0x44
	sub r3, r5, #1
	bl gs_encrypt
	ldr r2, [r4, #0x578]
	sub r1, r5, #1
	add r0, sp, #0
	add r2, r4, r2
	bl gs_encode
	ldr r0, [r4, #0x578]
	add r0, r4, r0
	bl strlen
	ldr r1, [r4, #0x578]
	add r0, r0, #1
	add r0, r1, r0
	str r0, [r4, #0x578]
	add sp, sp, #0x44
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end compute_challenge_response

	arm_func_start handle_public_address
handle_public_address: ; 0x02313200
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	mov r4, r0
	mov r0, r1
	ldr r1, _023132AC ; =ov00_0231CD8C
	add r2, sp, #4
	add r3, sp, #0
	bl STD_TSScanf
	ldr r0, [sp, #4]
	ldr lr, [sp]
	mov r2, r0, lsr #0x18
	mov r1, r0, lsr #8
	mov r3, r0, lsl #8
	mov ip, r0, lsl #0x18
	and r2, r2, #0xff
	and r1, r1, #0xff00
	orr r1, r2, r1
	and r3, r3, #0xff0000
	mov r0, lr, lsl #0x10
	and r2, ip, #0xff000000
	orr r1, r3, r1
	orrs r2, r2, r1
	mov r1, r0, lsr #0x10
	str r2, [sp, #4]
	cmpne r1, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0x104]
	cmp r0, r2
	addeq r0, r4, #0x100
	ldreqh r0, [r0, #8]
	cmpeq r0, r1
	addeq sp, sp, #8
	ldmeqia sp!, {r4, pc}
	str r2, [r4, #0x104]
	add r0, r4, #0x100
	strh r1, [r0, #8]
	ldr r0, [sp, #4]
	ldr r2, [r4, #0x10c]
	ldr r3, [r4, #0xa8]
	blx r3
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_023132AC: .word ov00_0231CD8C
	arm_func_end handle_public_address

	arm_func_start qr_build_partial_query_reply
qr_build_partial_query_reply: ; 0x023132B0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x10c
	movs fp, r3
	mov r3, #0
	ldr r7, [sp, #0x130]
	str r3, [sp, #0x108]
	mov sl, r0
	mov sb, r1
	mov r8, r2
	addeq sp, sp, #0x10c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	sub r0, r8, #1
	cmp r0, #1
	bhi _02313360
	ldr r1, [sb, #0x578]
	ldr r0, _02313504 ; =0x00000578
	sub r0, r0, r1
	cmp r0, #2
	addlo sp, sp, #0x10c
	ldmloia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sl, #0x10c]
	ldr r2, [sl, #0x98]
	mov r0, r8
	blx r2
	str r0, [sp]
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp, #4]
	add r0, sp, #4
	ldrb r1, [r0]
	ldr r2, [sb, #0x578]
	ldrb r0, [r0, #1]
	add r3, sb, r2
	strb r1, [sb, r2]
	strb r0, [r3, #1]
	ldr r0, [sb, #0x578]
	add r0, r0, #2
	str r0, [sb, #0x578]
	b _02313368
_02313360:
	mov r0, #1
	str r0, [sp]
_02313368:
	cmp fp, #0xff
	bne _02313440
	ldr r2, [sl, #0x10c]
	ldr r3, [sl, #0x94]
	add r1, sp, #8
	mov r0, r8
	blx r3
	ldr r0, [sp, #0x108]
	mov r5, #0
	cmp r0, #0
	ble _02313404
	ldr fp, _02313508 ; =ov00_0231CD98
	ldr r4, _0231350C ; =ov00_0231CF68
	add r7, sp, #8
_023133A0:
	ldrb r0, [r7]
	ldr r1, [r4, r0, lsl #2]
	mov r0, sb
	cmp r1, #0
	moveq r1, fp
	bl Qr2_Buffer_AddA
	cmp r8, #0
	bne _023133F0
	ldrb r0, [r7]
	ldr r2, [sl, #0x10c]
	ldr r3, [sl, #0x88]
	mov r1, sb
	ldr r6, [sb, #0x578]
	blx r3
	ldr r0, [sb, #0x578]
	cmp r6, r0
	bne _023133F0
	ldr r1, _02313510 ; =ov00_0231CDA0
	mov r0, sb
	bl Qr2_Buffer_AddA
_023133F0:
	ldr r0, [sp, #0x108]
	add r5, r5, #1
	cmp r5, r0
	add r7, r7, #1
	blt _023133A0
_02313404:
	ldr r1, [sb, #0x578]
	ldr r0, _02313504 ; =0x00000578
	sub r0, r0, r1
	cmp r0, #1
	addlt sp, sp, #0x10c
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, r1, #1
	str r0, [sb, #0x578]
	mov r0, #0
	strb r0, [sb, r1]
	ldr fp, [sp, #0x108]
	cmp r8, #0
	add r7, sp, #8
	addeq sp, sp, #0x10c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02313440:
	ldr r0, [sp]
	mov r4, #0
	cmp r0, #0
	addle sp, sp, #0x10c
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02313454:
	mov r5, #0
	cmp fp, #0
	ble _023134EC
_02313460:
	cmp r8, #0
	ldr r6, [sb, #0x578]
	bne _02313484
	ldrb r0, [r7, r5]
	ldr r2, [sl, #0x10c]
	ldr r3, [sl, #0x88]
	mov r1, sb
	blx r3
	b _023134C8
_02313484:
	cmp r8, #1
	bne _023134A8
	ldrb r0, [r7, r5]
	ldr r3, [sl, #0x10c]
	ldr ip, [sl, #0x8c]
	mov r1, r4
	mov r2, sb
	blx ip
	b _023134C8
_023134A8:
	cmp r8, #2
	bne _023134C8
	ldrb r0, [r7, r5]
	ldr r3, [sl, #0x10c]
	ldr ip, [sl, #0x90]
	mov r1, r4
	mov r2, sb
	blx ip
_023134C8:
	ldr r0, [sb, #0x578]
	cmp r6, r0
	bne _023134E0
	ldr r1, _02313510 ; =ov00_0231CDA0
	mov r0, sb
	bl Qr2_Buffer_AddA
_023134E0:
	add r5, r5, #1
	cmp r5, fp
	blt _02313460
_023134EC:
	ldr r0, [sp]
	add r4, r4, #1
	cmp r4, r0
	blt _02313454
	add sp, sp, #0x10c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02313504: .word 0x00000578
_02313508: .word ov00_0231CD98
_0231350C: .word ov00_0231CF68
_02313510: .word ov00_0231CDA0
	arm_func_end qr_build_partial_query_reply

	arm_func_start qr_build_query_reply
qr_build_query_reply: ; 0x02313514
	stmdb sp!, {r3, r4, r5, lr}
	str r3, [sp]
	mov r3, r2
	mov r2, #0
	mov r5, r0
	mov r4, r1
	bl qr_build_partial_query_reply
	ldr ip, [sp, #0x14]
	ldr r3, [sp, #0x10]
	mov r0, r5
	mov r1, r4
	mov r2, #1
	str ip, [sp]
	bl qr_build_partial_query_reply
	ldr r0, [sp, #0x1c]
	ldr r3, [sp, #0x18]
	str r0, [sp]
	mov r0, r5
	mov r1, r4
	mov r2, #2
	bl qr_build_partial_query_reply
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end qr_build_query_reply

	arm_func_start qr_build_split_query_reply
qr_build_split_query_reply: ; 0x0231356C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r8, r2
	ldr r2, [r8]
	mov sl, r0
	cmp r2, #3
	mov sb, r1
	movge r0, #0
	ldmgeia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sb, #0x578]
	ldr r0, _02313814 ; =0x00000578
	sub r0, r0, r1
	cmp r0, #0x20
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _02313818 ; =ov00_0231CDA4
	mov r0, sb
	bl Qr2_Buffer_AddA
	ldr r0, [sb, #0x578]
	str r0, [sp]
	add r0, r0, #1
	str r0, [sb, #0x578]
	ldr r1, [r8, #4]
	add r0, r1, #1
	str r0, [r8, #4]
	ldr r0, [sp]
	strb r1, [sb, r0]
	ldr r0, [r8]
	cmp r0, #3
	bge _023137F8
_023135E0:
	ldr r0, [r8, #0x114]
	cmp r0, #0
	bne _02313600
	ldr r0, [r8]
	ldr r2, [sl, #0x10c]
	ldr r3, [sl, #0x94]
	add r1, r8, #0x14
	blx r3
_02313600:
	ldr r0, [r8, #0xc]
	cmp r0, #0
	bne _02313628
	ldr r0, [r8]
	cmp r0, #0
	beq _02313628
	ldr r1, [sl, #0x10c]
	ldr r2, [sl, #0x98]
	blx r2
	str r0, [r8, #0xc]
_02313628:
	ldr r1, [sb, #0x578]
	ldr r4, _02313814 ; =0x00000578
	sub r0, r4, r1
	cmp r0, #0x64
	movlt r0, #1
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, r1, #1
	str r0, [sb, #0x578]
	ldr r0, [r8]
	strb r0, [sb, r1]
	ldr r1, [r8, #8]
	ldr r0, [r8, #0x114]
	cmp r1, r0
	bge _023137A8
	mov r5, #0
	ldr r6, _0231381C ; =ov00_0231CF68
	mov fp, r5
_0231366C:
	add r0, r8, r1
	ldrb r7, [r0, #0x14]
	mov r0, sb
	ldr r1, [r6, r7, lsl #2]
	bl Qr2_Buffer_AddA
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r8]
	cmp r0, #0
	bne _023136C4
	ldr r2, [sl, #0x10c]
	ldr r3, [sl, #0x88]
	mov r0, r7
	mov r1, sb
	blx r3
	ldr r0, [sb, #0x578]
	sub r0, r4, r0
	cmp r0, #1
	bge _02313788
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023136C4:
	ldr r1, [sb, #0x578]
	sub r0, r4, r1
	cmp r0, #1
	movlt r0, #1
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r1
	add r0, r0, #1
	str r0, [sb, #0x578]
	ldr r0, [r8, #0x10]
	strb r0, [sb, r1]
	ldr r1, [r8, #0x10]
	ldr r0, [r8, #0xc]
	cmp r1, r0
	bge _02313768
_023136FC:
	ldr r0, [r8]
	cmp r0, #1
	bne _02313720
	ldr r3, [sl, #0x10c]
	ldr ip, [sl, #0x8c]
	mov r0, r7
	mov r2, sb
	blx ip
	b _0231373C
_02313720:
	cmp r0, #2
	bne _0231373C
	ldr r3, [sl, #0x10c]
	ldr ip, [sl, #0x90]
	mov r0, r7
	mov r2, sb
	blx ip
_0231373C:
	ldr r0, [sb, #0x578]
	sub r0, r4, r0
	cmp r0, #1
	movlt r0, #1
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r8, #0x10]
	add r1, r0, #1
	str r1, [r8, #0x10]
	ldr r0, [r8, #0xc]
	cmp r1, r0
	blt _023136FC
_02313768:
	ldr r1, [sb, #0x578]
	sub r0, r4, r1
	cmp r0, #0
	ble _02313788
	mov r0, r1
	add r0, r0, #1
	str r0, [sb, #0x578]
	strb r5, [sb, r1]
_02313788:
	ldr r0, [r8, #8]
	add r0, r0, #1
	str r0, [r8, #8]
	str fp, [r8, #0x10]
	ldr r1, [r8, #8]
	ldr r0, [r8, #0x114]
	cmp r1, r0
	blt _0231366C
_023137A8:
	ldr r1, [sb, #0x578]
	ldr r0, _02313814 ; =0x00000578
	sub r0, r0, r1
	cmp r0, #0
	ble _023137CC
	add r0, r1, #1
	str r0, [sb, #0x578]
	mov r0, #0
	strb r0, [sb, r1]
_023137CC:
	ldr r1, [r8]
	mov r0, #0
	add r1, r1, #1
	str r1, [r8]
	str r0, [r8, #8]
	str r0, [r8, #0xc]
	str r0, [r8, #0x10]
	str r0, [r8, #0x114]
	ldr r0, [r8]
	cmp r0, #3
	blt _023135E0
_023137F8:
	ldr r0, [sp]
	ldrb r1, [sb, r0]
	mov r0, #1
	orr r2, r1, #0x80
	ldr r1, [sp]
	strb r2, [sb, r1]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02313814: .word 0x00000578
_02313818: .word ov00_0231CDA4
_0231381C: .word ov00_0231CF68
	arm_func_end qr_build_split_query_reply

	arm_func_start qr_process_query
qr_process_query: ; 0x02313820
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x128
	mov ip, #0
	ldr r4, [sp, #0x148]
	cmp r3, #3
	mov r6, r0
	mov r5, r1
	mov r7, ip
	mov r8, ip
	addlt sp, sp, #0x128
	mov lr, ip
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldrb sb, [r2], #1
	sub r3, r3, #1
	cmp sb, #0
	cmpne sb, #0xff
	movne r7, r2
	subne r3, r3, sb
	addne r2, r2, sb
	cmp r3, #2
	addlt sp, sp, #0x128
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldrb r1, [r2], #1
	sub r3, r3, #1
	cmp r1, #0
	cmpne r1, #0xff
	movne lr, r2
	subne r3, r3, r1
	addne r2, r2, r1
	cmp r3, #1
	addlt sp, sp, #0x128
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldrb sl, [r2], #1
	sub r3, r3, #1
	cmp sl, #0
	cmpne sl, #0xff
	movne r8, r2
	subne r3, r3, sl
	addne r2, r2, sl
	cmp r3, #0
	addlt sp, sp, #0x128
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldrgtb ip, [r2]
	and r0, ip, #1
	cmp r0, #1
	bne _0231396C
	mov r3, #0
	add r2, sp, #0x10
	mov r0, r6
	mov r1, r5
	str r3, [sp, #0x14]
	str r3, [sp, #0x10]
	str r3, [sp, #0x18]
	str r3, [sp, #0x1c]
	str r3, [sp, #0x20]
	str r3, [sp, #0x124]
	bl qr_build_split_query_reply
	cmp r0, #1
	addne sp, sp, #0x128
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	add sl, sp, #0x10
	mov sb, #8
	mov r8, #0
	mov r7, #5
_02313920:
	stmia sp, {r4, sb}
	ldr r0, [r6]
	ldr r2, [r5, #0x578]
	mov r1, r5
	mov r3, r8
	bl sendto
	str r7, [r5, #0x578]
	ldr r0, [sp, #0x14]
	cmp r0, #7
	addgt sp, sp, #0x128
	ldmgtia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	mov r0, r6
	mov r1, r5
	mov r2, sl
	bl qr_build_split_query_reply
	cmp r0, #1
	beq _02313920
	add sp, sp, #0x128
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0231396C:
	stmia sp, {r1, lr}
	str sl, [sp, #8]
	mov r0, r6
	mov r1, r5
	mov r2, sb
	mov r3, r7
	str r8, [sp, #0xc]
	bl qr_build_query_reply
	str r4, [sp]
	mov r0, #8
	str r0, [sp, #4]
	ldr r0, [r6]
	ldr r2, [r5, #0x578]
	mov r1, r5
	mov r3, #0
	bl sendto
	add sp, sp, #0x128
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end qr_process_query

	arm_func_start qr_process_client_message
qr_process_client_message: ; 0x023139B4
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0xc
	ldr ip, _02313AD8 ; =ov00_02318760
	mov r3, r0
	ldrb r4, [ip]
	ldrb r0, [ip, #1]
	ldrb lr, [ip, #2]
	strb r4, [sp, #4]
	strb r0, [sp, #5]
	ldrb r0, [ip, #3]
	cmp r2, #0xa
	add r6, sp, #4
	strb lr, [sp, #6]
	strb r0, [sp, #7]
	ldrb lr, [ip, #4]
	ldrb r0, [ip, #5]
	mov r5, #1
	strb lr, [sp, #8]
	strb r0, [sp, #9]
	blt _02313A30
	mov r4, #0
_02313A08:
	ldrb ip, [r6]
	ldrb r0, [r1, r4]
	cmp ip, r0
	movne r5, #0
	bne _02313A34
	add r4, r4, #1
	cmp r4, #6
	add r6, r6, #1
	blt _02313A08
	b _02313A34
_02313A30:
	mov r5, #0
_02313A34:
	cmp r5, #0
	beq _02313AB0
	ldrb r2, [r1, #6]
	ldrb r0, [r1, #7]
	add ip, sp, #0
	strb r2, [ip]
	strb r0, [ip, #1]
	ldrb r2, [r1, #8]
	ldrb r0, [r1, #9]
	strb r0, [ip, #3]
	strb r2, [ip, #2]
	ldr r2, [r3, #0xa0]
	cmp r2, #0
	addeq sp, sp, #0xc
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr lr, [sp]
	ldr r1, [r3, #0x10c]
	mov r3, lr, lsr #0x18
	mov r0, lr, lsr #8
	mov ip, lr, lsl #8
	and r3, r3, #0xff
	and r0, r0, #0xff00
	mov lr, lr, lsl #0x18
	orr r0, r3, r0
	and ip, ip, #0xff0000
	and r3, lr, #0xff000000
	orr r0, ip, r0
	orr r0, r3, r0
	blx r2
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
_02313AB0:
	ldr ip, [r3, #0xa4]
	cmp ip, #0
	addeq sp, sp, #0xc
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	mov r0, r1
	mov r1, r2
	ldr r2, [r3, #0x10c]
	blx ip
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_02313AD8: .word ov00_02318760
	arm_func_end qr_process_client_message

	arm_func_start qr_got_recent_message
qr_got_recent_message: ; 0x02313ADC
	stmdb sp!, {r4, lr}
	mov r3, #0
_02313AE4:
	add r2, r0, r3, lsl #2
	ldr r2, [r2, #0xd8]
	cmp r1, r2
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
	add r3, r3, #1
	cmp r3, #0xa
	blt _02313AE4
	ldr r2, [r0, #0x100]
	ldr ip, _02313B3C ; =0x66666667
	add lr, r2, #1
	smull r3, r4, ip, lr
	mov r2, lr, lsr #0x1f
	add r4, r2, r4, asr #2
	mov ip, #0xa
	smull r2, r3, ip, r4
	sub r4, lr, r2
	str r4, [r0, #0x100]
	add r0, r0, r4, lsl #2
	str r1, [r0, #0xd8]
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_02313B3C: .word 0x66666667
	arm_func_end qr_got_recent_message

	arm_func_start qr2_process_ip_verify
qr2_process_ip_verify: ; 0x02313B40
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	mov sl, r0
	mov sb, r1
	mov r5, r2
	mov r4, #0
	bl current_time_gsi
	ldrb r1, [sl, #0x110]
	mov r7, r0
	mvn r8, #0
	tst r1, #0x80
	mov r1, r4
	bne _02313B88
	mov r0, sb
	bl qr2_buffer_add_int
	add sp, sp, #0xc
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02313B88:
	ldr r0, [r5, #4]
	mov r3, r8
_02313B90:
	cmp r8, r3
	addeq r2, sl, r4, lsl #4
	ldreq r2, [r2, #0x118]
	add r6, sl, r4, lsl #4
	cmpeq r2, #0
	ldr r2, [r6, #0x118]
	moveq r8, r4
	cmp r0, r2
	bne _02313BC8
	add r2, r6, #0x100
	ldrh r6, [r5, #2]
	ldrh r2, [r2, #0x16]
	cmp r6, r2
	addeq r1, r1, #1
_02313BC8:
	add r4, r4, #1
	cmp r4, #0xc8
	blt _02313B90
	cmp r1, #5
	addgt sp, sp, #0xc
	movgt r0, #0
	ldmgtia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mvn r0, #0
	cmp r8, r0
	addeq sp, sp, #0xc
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r5]
	ldr r0, [r5, #4]
	add r2, sl, r8, lsl #4
	str r1, [r2, #0x114]
	str r0, [r2, #0x118]
	bl rand
	mov r6, r0
	bl rand
	mov r5, r0
	bl rand
	mov r4, r0
	bl rand
	mov fp, r0
	bl rand
	str r0, [sp]
	bl rand
	str r0, [sp, #4]
	bl rand
	str r0, [sp, #8]
	bl rand
	orr r6, r5, r6, lsl #16
	orr r5, fp, r4, lsl #16
	ldr r2, [sp, #4]
	ldr r1, [sp]
	add r4, sl, r8, lsl #4
	orr r3, r2, r1, lsl #16
	mov r1, r6, lsl #0x18
	and r2, r1, #0xff000000
	mov r1, r5, lsl #8
	mov r3, r3, lsr #0x18
	and r5, r3, #0xff
	ldr r3, [sp, #8]
	and r1, r1, #0xff0000
	orr r0, r0, r3, lsl #16
	mov r0, r0, lsr #8
	and r0, r0, #0xff00
	orr r0, r5, r0
	orr r0, r1, r0
	orr r0, r2, r0
	str r0, [r4, #0x11c]
	str r7, [r4, #0x120]
	ldr r1, [r4, #0x11c]
	mov r0, sb
	bl qr2_buffer_add_int
	mov r0, #1
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end qr2_process_ip_verify

	arm_func_start qr2_check_ip_verify
qr2_check_ip_verify: ; 0x02313CB4
	stmdb sp!, {r4, r5, r6, lr}
	ldr r6, [r1, #4]
	mov r5, #0
_02313CC0:
	add r4, r0, r5, lsl #4
	ldr r3, [r4, #0x118]
	cmp r6, r3
	bne _02313D00
	add r3, r4, #0x100
	ldrh lr, [r1, #2]
	ldrh ip, [r3, #0x16]
	cmp lr, ip
	ldreq ip, [r4, #0x11c]
	cmpeq r2, ip
	bne _02313D00
	mov r0, #0
	str r0, [r4, #0x118]
	strh r0, [r3, #0x16]
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_02313D00:
	add r5, r5, #1
	cmp r5, #0xc8
	blt _02313CC0
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end qr2_check_ip_verify

	arm_func_start qr2_expire_ip_verify
qr2_expire_ip_verify: ; 0x02313D14
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, #0
	bl current_time_gsi
	mov r1, r4
_02313D28:
	add r3, r5, r4, lsl #4
	ldr r2, [r3, #0x118]
	cmp r2, #0
	beq _02313D48
	ldr r2, [r3, #0x120]
	sub r2, r0, r2
	cmp r2, #0xfa0
	strhi r1, [r3, #0x118]
_02313D48:
	add r4, r4, #1
	cmp r4, #0xc8
	blt _02313D28
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end qr2_expire_ip_verify

	arm_func_start qr2_parse_querya
qr2_parse_querya: ; 0x02313D58
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x18c
	sub sp, sp, #0x400
	movs r8, r0
	mov r0, #0
	str r0, [sp, #0x588]
	ldreq r0, _02314150 ; =ov00_0231BF88
	mov r7, r2
	ldreq r8, [r0]
	ldrsb r0, [r1]
	mov r6, r3
	cmp r0, #0x3b
	bne _02313DBC
	ldr r3, [r8, #0xd4]
	cmp r3, #0
	addeq sp, sp, #0x18c
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	mov r0, r1
	mov r1, r7
	mov r2, r6
	blx r3
	add sp, sp, #0x18c
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02313DBC:
	cmp r7, #7
	addlt sp, sp, #0x18c
	addlt sp, sp, #0x400
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, pc}
	and r0, r0, #0xff
	cmp r0, #0xfe
	ldreqb r0, [r1, #1]
	cmpeq r0, #0xfd
	addne sp, sp, #0x18c
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r0, [r8, #0xb8]
	add r4, r1, #3
	cmp r0, #0
	movgt r0, #0
	strgt r0, [r8, #0xb8]
	ldrsb sb, [r1, #2]
	add r5, r1, #7
	add r0, sp, #0x10
	mov r1, sb
	mov r2, r4
	sub r7, r7, #7
	bl qr_add_packet_header
	cmp sb, #9
	addls pc, pc, sb, lsl #2
	b _02314118
_02313E24: ; jump table
	b _02313E70 ; case 0
	b _02313F04 ; case 1
	b _02313F8C ; case 2
	b _02314118 ; case 3
	b _02313FC4 ; case 4
	b _02314118 ; case 5
	b _02314048 ; case 6
	b _02314118 ; case 7
	b _02314118 ; case 8
	b _02313E4C ; case 9
_02313E4C:
	add r1, sp, #0x10
	mov r0, r8
	mov r2, r6
	bl qr2_process_ip_verify
	cmp r0, #0
	bne _02314124
	add sp, sp, #0x18c
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02313E70:
	ldrb r0, [r8, #0x110]
	and r0, r0, #0x80
	cmp r0, #0x80
	bne _02313EE0
	cmp r7, #4
	addlt sp, sp, #0x18c
	addlt sp, sp, #0x400
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r4, [r5], #4
	mov r0, r8
	mov r2, r4, lsr #0x18
	mov r1, r4, lsr #8
	mov r3, r4, lsl #8
	mov r4, r4, lsl #0x18
	and r2, r2, #0xff
	and r1, r1, #0xff00
	and r3, r3, #0xff0000
	orr r1, r2, r1
	orr r2, r3, r1
	and r4, r4, #0xff000000
	mov r1, r6
	orr r2, r4, r2
	sub r7, r7, #4
	bl qr2_check_ip_verify
	cmp r0, #0
	addeq sp, sp, #0x18c
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02313EE0:
	add r1, sp, #0x10
	mov r0, r8
	mov r2, r5
	mov r3, r7
	str r6, [sp]
	bl qr_process_query
	add sp, sp, #0x18c
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02313F04:
	mov r2, #0
	str r2, [sp, #0xc]
_02313F0C:
	add r0, r8, r2
	ldrsb r1, [r4, r2]
	ldrsb r0, [r0, #0x84]
	cmp r1, r0
	addne sp, sp, #0x18c
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, pc}
	add r2, r2, #1
	str r2, [sp, #0xc]
	cmp r2, #4
	blt _02313F0C
	cmp r7, #0xf
	blt _02313F74
	add r4, r5, r7
	ldr r1, _02314154 ; =ov00_0231CDB0
	add r2, sp, #8
	sub r0, r4, #0xf
	bl STD_TSScanf
	ldr r0, [sp, #8]
	strb r0, [r8, #0x110]
	ldr r0, [r8, #0xa8]
	cmp r0, #0
	beq _02313F74
	mov r0, r8
	sub r1, r4, #0xd
	bl handle_public_address
_02313F74:
	add r1, sp, #0x10
	mov r0, r8
	mov r2, r5
	mov r3, r7
	bl compute_challenge_response
	b _02314124
_02313F8C:
	ldr r0, [sp, #0x588]
	cmp r7, #0x20
	movgt r7, #0x20
	add r3, sp, #0x10
	mov r4, #5
	mov r1, r5
	mov r2, r7
	add r0, r3, r0
	strb r4, [sp, #0x10]
	bl memcpy
	ldr r0, [sp, #0x588]
	add r0, r0, r7
	str r0, [sp, #0x588]
	b _02314124
_02313FC4:
	ldr r1, [r8, #0xb8]
	mvn r0, #0
	cmp r1, r0
	addeq sp, sp, #0x18c
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	mov r2, #0
	str r2, [sp, #0xc]
_02313FE4:
	add r0, r8, r2
	ldrsb r1, [r4, r2]
	ldrsb r0, [r0, #0x84]
	cmp r1, r0
	addne sp, sp, #0x18c
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, pc}
	add r2, r2, #1
	str r2, [sp, #0xc]
	cmp r2, #4
	blt _02313FE4
	cmp r7, #2
	addlt sp, sp, #0x18c
	addlt sp, sp, #0x400
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, pc}
	mvn r0, #0
	str r0, [r8, #0xb8]
	ldrsb r0, [r5]
	ldr r2, [r8, #0x10c]
	ldr r3, [r8, #0x9c]
	add r1, r5, #1
	blx r3
	add sp, sp, #0x18c
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02314048:
	mov r2, #0
	str r2, [sp, #0xc]
_02314050:
	add r0, r8, r2
	ldrsb r1, [r4, r2]
	ldrsb r0, [r0, #0x84]
	cmp r1, r0
	addne sp, sp, #0x18c
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, pc}
	add r2, r2, #1
	str r2, [sp, #0xc]
	cmp r2, #4
	blt _02314050
	cmp r7, #4
	addlt sp, sp, #0x18c
	addlt sp, sp, #0x400
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, pc}
	mov r0, #7
	strb r0, [sp, #0x10]
	ldrb r1, [r5]
	ldrb r0, [r5, #1]
	ldr r2, [sp, #0x588]
	add r4, sp, #0x10
	strb r1, [r4, r2]
	add r4, r4, r2
	strb r0, [r4, #1]
	ldrb r2, [r5, #2]
	ldrb r1, [r5, #3]
	add r3, sp, #0xc
	mov r0, r8
	strb r2, [r4, #2]
	strb r1, [r4, #3]
	ldr r1, [sp, #0x588]
	add r1, r1, #4
	str r1, [sp, #0x588]
	ldrb r2, [r5]
	ldrb r1, [r5, #1]
	strb r2, [r3]
	strb r1, [r3, #1]
	ldrb r2, [r5, #2]
	ldrb r1, [r5, #3]
	strb r2, [r3, #2]
	strb r1, [r3, #3]
	ldr r1, [sp, #0xc]
	bl qr_got_recent_message
	cmp r0, #0
	bne _02314124
	mov r0, r8
	add r1, r5, #4
	sub r2, r7, #4
	bl qr_process_client_message
	b _02314124
_02314118:
	add sp, sp, #0x18c
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02314124:
	str r6, [sp]
	mov r0, #8
	str r0, [sp, #4]
	ldr r0, [r8]
	ldr r2, [sp, #0x588]
	add r1, sp, #0x10
	mov r3, #0
	bl sendto
	add sp, sp, #0x18c
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_02314150: .word ov00_0231BF88
_02314154: .word ov00_0231CDB0
	arm_func_end qr2_parse_querya

	arm_func_start send_keepalive
send_keepalive: ; 0x02314158
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x184
	sub sp, sp, #0x400
	mov r4, r0
	mov r3, #0
	add r0, sp, #8
	add r2, r4, #0x84
	mov r1, #8
	str r3, [sp, #0x580]
	bl qr_add_packet_header
	add r0, r4, #0xcc
	str r0, [sp]
	mov r0, #8
	str r0, [sp, #4]
	ldr r0, [r4]
	ldr r2, [sp, #0x580]
	add r1, sp, #8
	mov r3, #0
	bl sendto
	bl current_time_gsi
	str r0, [r4, #0xb0]
	add sp, sp, #0x184
	add sp, sp, #0x400
	ldmia sp!, {r3, r4, pc}
	arm_func_end send_keepalive

	arm_func_start send_heartbeat
send_heartbeat: ; 0x023141B8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x31c
	sub sp, sp, #0x800
	mov sl, r0
	mov sb, r1
	mov r3, #0
	add r0, sp, #0x5a0
	add r2, sl, #0x84
	mov r1, #3
	str r3, [sp, #0xb18]
	bl qr_add_packet_header
	ldr r4, _0231440C ; =ov00_0232939C
	mov r8, #0
	ldr r0, [r4]
	cmp r0, #0
	ble _02314248
	ldr fp, _02314410 ; =ov00_0231CDB8
	ldr r5, _02314414 ; =ov00_023293A0
	add r7, sp, #0x10
	add r6, sp, #0x5a0
_02314208:
	mov r0, r7
	mov r1, fp
	mov r2, r8
	bl OS_SPrintf
	mov r0, r6
	mov r1, r7
	bl Qr2_Buffer_AddA
	ldr r0, [r5, r8, lsl #2]
	bl SOC_InetNtoA
	mov r1, r0
	mov r0, r6
	bl Qr2_Buffer_AddA
	add r8, r8, #1
	ldr r0, [r4]
	cmp r8, r0
	blt _02314208
_02314248:
	ldr r1, _02314418 ; =ov00_0231CDC4
	add r0, sp, #0x5a0
	bl Qr2_Buffer_AddA
	ldr r1, [sl, #0xc0]
	add r0, sp, #0x5a0
	bl qr2_buffer_add_int
	ldr r1, _0231441C ; =ov00_0231CDD0
	add r0, sp, #0x5a0
	bl Qr2_Buffer_AddA
	ldr r0, [sl, #0xc8]
	cmp r0, #0
	ldrne r1, _02314420 ; =ov00_0231CDD8
	add r0, sp, #0x5a0
	ldreq r1, _02314424 ; =ov00_0231CDDC
	bl Qr2_Buffer_AddA
	cmp sb, #0
	beq _023142A4
	ldr r1, _02314428 ; =ov00_0231CDE0
	add r0, sp, #0x5a0
	bl Qr2_Buffer_AddA
	add r0, sp, #0x5a0
	mov r1, sb
	bl qr2_buffer_add_int
_023142A4:
	ldr r1, _0231442C ; =ov00_0231CDF0
	add r0, sp, #0x5a0
	bl Qr2_Buffer_AddA
	add r0, sp, #0x5a0
	add r1, sl, #4
	bl Qr2_Buffer_AddA
	ldr r0, [sl, #0xa8]
	cmp r0, #0
	beq _023142FC
	ldr r1, _02314430 ; =ov00_0231CDFC
	add r0, sp, #0x5a0
	bl Qr2_Buffer_AddA
	ldr r1, [sl, #0x104]
	add r0, sp, #0x5a0
	bl qr2_buffer_add_int
	ldr r1, _02314434 ; =ov00_0231CE08
	add r0, sp, #0x5a0
	bl Qr2_Buffer_AddA
	add r0, sl, #0x100
	ldrh r1, [r0, #8]
	add r0, sp, #0x5a0
	bl qr2_buffer_add_int
_023142FC:
	cmp sb, #2
	beq _0231439C
	ldr r2, [sp, #0xb18]
	add r0, sp, #0x24
	add r1, sp, #0x5a0
	bl memcpy
	ldr r0, [sp, #0xb18]
	mov r2, #0xff
	str r0, [sp, #0x59c]
	str r2, [sp]
	mov r3, #0
	str r3, [sp, #4]
	str r2, [sp, #8]
	add r1, sp, #0x24
	mov r0, sl
	str r3, [sp, #0xc]
	bl qr_build_query_reply
	ldr r1, [sp, #0x59c]
	ldr r0, _02314438 ; =0x00000578
	sub r0, r0, r1
	cmp r0, #1
	bge _02314380
	ldr r0, [sp, #0xb18]
	mov r3, #0
	str r0, [sp, #0x59c]
	str r3, [sp]
	str r3, [sp, #4]
	str r3, [sp, #8]
	add r1, sp, #0x24
	mov r0, sl
	mov r2, #0xff
	str r3, [sp, #0xc]
	bl qr_build_query_reply
_02314380:
	ldr r2, [sp, #0x59c]
	add r0, sp, #0x5a0
	add r1, sp, #0x24
	bl memcpy
	ldr r0, [sp, #0x59c]
	str r0, [sp, #0xb18]
	b _023143C4
_0231439C:
	ldr r2, [sp, #0xb18]
	ldr r0, _02314438 ; =0x00000578
	sub r0, r0, r2
	cmp r0, #1
	blt _023143C4
	add r1, r2, #1
	str r1, [sp, #0xb18]
	add r0, sp, #0x5a0
	mov r1, #0
	strb r1, [r0, r2]
_023143C4:
	add r0, sl, #0xcc
	str r0, [sp]
	mov r0, #8
	str r0, [sp, #4]
	ldr r0, [sl]
	ldr r2, [sp, #0xb18]
	add r1, sp, #0x5a0
	mov r3, #0
	bl sendto
	bl current_time_gsi
	str r0, [sl, #0xac]
	str r0, [sl, #0xb0]
	cmp sb, #0
	movne r0, #0
	strne r0, [sl, #0xb4]
	add sp, sp, #0x31c
	add sp, sp, #0x800
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0231440C: .word ov00_0232939C
_02314410: .word ov00_0231CDB8
_02314414: .word ov00_023293A0
_02314418: .word ov00_0231CDC4
_0231441C: .word ov00_0231CDD0
_02314420: .word ov00_0231CDD8
_02314424: .word ov00_0231CDDC
_02314428: .word ov00_0231CDE0
_0231442C: .word ov00_0231CDF0
_02314430: .word ov00_0231CDFC
_02314434: .word ov00_0231CE08
_02314438: .word 0x00000578
	arm_func_end send_heartbeat

	arm_func_start qr2_internal_is_master_only_key
qr2_internal_is_master_only_key: ; 0x0231443C
	stmdb sp!, {r4, lr}
	ldr r1, _02314480 ; =ov00_0231CF68
	mov r4, r0
	ldr r1, [r1, #0x7c]
	bl strcmp
	cmp r0, #0
	beq _02314470
	ldr r1, _02314480 ; =ov00_0231CF68
	mov r0, r4
	ldr r1, [r1, #0x80]
	bl strcmp
	cmp r0, #0
	bne _02314478
_02314470:
	mov r0, #1
	ldmia sp!, {r4, pc}
_02314478:
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_02314480: .word ov00_0231CF68
	arm_func_end qr2_internal_is_master_only_key

