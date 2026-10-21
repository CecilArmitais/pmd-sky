	.include "asm/macros.inc"
	.include "include/gt2Message.inc"

	.text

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
	bl gti2ConnectedCallback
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
	bl gti2ClosedCallback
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
	bl ArrayNth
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
	bl ArrayDeleteAt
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
	bl ArrayNth
	cmp r6, #0
	ldr r5, [r0]
	mov r7, #0
	ble _0230E664
_0230E640:
	ldr r0, [r4, #0x60]
	mov r1, r7
	bl ArrayNth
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
	bl gti2BufferShorten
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
	bl gti2ReceiveFilterCallback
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
	bl gti2ReceivedCallback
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
	bl gti2ReceiveFilterCallback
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
	bl gti2ReceivedCallback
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
	bl gti2GetChallenge
	add r1, sp, #0
	add r0, r4, #0x68
	bl gti2GetResponse
	add r1, sp, #0x20
	add r2, sp, #0
	mov r0, r4
	bl gti2SendServerChallenge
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
	bl gti2SendClientResponse
	cmp r0, #0
	addeq sp, sp, #0x20
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r5, #0x38]
	cmp r0, #0
	beq _0230E91C
	bl gsifree__cfg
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
	bl current_time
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
	bl gti2ConnectAttemptCallback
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
	bl gti2ConnectedCallback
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
	bl gti2ConnectedCallback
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
	bl ArrayNth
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
	bl ArrayInsertSorted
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
	bl gti2BufferWriteData
	cmp r4, #0
	bne _0230ED70
	sub r0, r7, #1
	mov r2, r0, lsl #0x10
	ldrh r1, [sb, #0x66]
	mov r0, sb
	mov r2, r2, lsr #0x10
	bl gti2SendNack
	cmp r0, #0
	bne _0230EDE8
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0230ED70:
	ldr r0, [sb, #0x5c]
	mov r1, r4
	bl ArrayNth
	ldrh r0, [r0, #0xc]
	cmp r0, r7
	bne _0230EDE8
	ldr r0, [sb, #0x5c]
	sub r1, r4, #1
	bl ArrayNth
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
	bl gti2SendNack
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
	bl ArrayDeleteAt
	ldr r0, [sb, #0x5c]
	bl ArrayLength
	mov r6, r0
	cmp r6, #0
	mov r7, r8
	ble _0230EE70
_0230EE34:
	ldr r0, [sb, #0x5c]
	mov r1, r7
	bl ArrayNth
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
	bl gti2BufferShorten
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
	bl ArrayNth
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
	bl current_time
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
	bl ArrayNth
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
	bl gti2ResendMessage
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
	bl current_time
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
	bl gti2DumpCallback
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
	bl gti2DumpCallback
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
	bl current_time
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
	bl gti2DumpCallback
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

	arm_func_start gti2ReceiveMessages
gti2ReceiveMessages: ; 0x0230F838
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
	arm_func_end gti2ReceiveMessages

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
	bl current_time
	str r0, [sp, #0xc]
	ldr r0, [r5, #0x60]
	bl ArrayLength
	mov r4, r0
	ldr r0, [r5, #0x60]
	add r1, sp, #0
	bl ArrayAppend
	ldr r0, [r5, #0x60]
	bl ArrayLength
	add r1, r4, #1
	cmp r1, r0
	moveq r0, #1
	movne r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Gti2StoreOutgoingReliableMessageInfo

	arm_func_start gti2BeginReliableMessage
gti2BeginReliableMessage: ; 0x0230FA30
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
	bl gti2BufferWriteData
_0230FAD4:
	ldr r1, _0230FB20 ; =ov00_0231BF00
	add r0, r4, #0x50
	mov r2, #2
	bl gti2BufferWriteData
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
	arm_func_end gti2BeginReliableMessage

	arm_func_start gti2EndReliableMessage
gti2EndReliableMessage: ; 0x0230FB24
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x60]
	bl ArrayLength
	mov r1, r0
	ldr r0, [r4, #0x60]
	sub r1, r1, #1
	bl ArrayNth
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
	arm_func_end gti2EndReliableMessage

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
	bl gti2BeginReliableMessage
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
	bl gti2BufferWriteData
	mov r0, r6
	bl gti2EndReliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end gti2SendAppReliable

	arm_func_start gti2SendClientChallenge
gti2SendClientChallenge: ; 0x0230FBE0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r2, [r5, #8]
	mov r4, r1
	ldr r1, [r2, #0x44]
	add r3, sp, #0
	add r2, r1, #0x27
	mov r1, #1
	bl gti2BeginReliableMessage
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
	bl gti2BufferWriteData
	mov r0, r5
	bl gti2EndReliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gti2SendClientChallenge

	arm_func_start gti2SendServerChallenge
gti2SendServerChallenge: ; 0x0230FC48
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
	bl gti2BeginReliableMessage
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
	bl gti2BufferWriteData
	mov r1, r4
	add r0, r6, #0x50
	mov r2, #0x20
	bl gti2BufferWriteData
	mov r0, r6
	bl gti2EndReliableMessage
	cmp r0, #0
	ldrne r1, [r6, #0x88]
	moveq r0, #0
	movne r0, #1
	strne r1, [r6, #0x8c]
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end gti2SendServerChallenge

	arm_func_start gti2SendClientResponse
gti2SendClientResponse: ; 0x0230FCDC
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
	bl gti2BeginReliableMessage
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
	bl gti2BufferWriteData
	mov r1, r6
	mov r2, r5
	add r0, r4, #0x50
	bl gti2BufferWriteData
	mov r0, r4
	bl gti2EndReliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end gti2SendClientResponse

	arm_func_start gti2SendAccept
gti2SendAccept: ; 0x0230FD60
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	ldr r1, [r4, #8]
	add r3, sp, #0
	ldr r2, [r1, #0x44]
	mov r1, #4
	add r2, r2, #7
	bl gti2BeginReliableMessage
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
	bl gti2EndReliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end gti2SendAccept

	arm_func_start gti2SendReject
gti2SendReject: ; 0x0230FDC4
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
	bl gti2BeginReliableMessage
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
	bl gti2BufferWriteData
	mov r0, r6
	bl gti2EndReliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end gti2SendReject

	arm_func_start gti2SendClose
gti2SendClose: ; 0x0230FE44
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	ldr r1, [r4, #8]
	add r3, sp, #0
	ldr r2, [r1, #0x44]
	mov r1, #6
	add r2, r2, #7
	bl gti2BeginReliableMessage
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
	bl gti2EndReliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end gti2SendClose

	arm_func_start gti2SendKeepAlive
gti2SendKeepAlive: ; 0x0230FEA8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	ldr r1, [r4, #8]
	add r3, sp, #0
	ldr r2, [r1, #0x44]
	mov r1, #7
	add r2, r2, #7
	bl gti2BeginReliableMessage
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
	bl gti2EndReliableMessage
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end gti2SendKeepAlive

	arm_func_start gti2SendAppUnreliable
gti2SendAppUnreliable: ; 0x0230FF0C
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
	bl gti2BufferWriteData
_0230FFA4:
	ldr r1, _02310000 ; =ov00_0231BF00
	add r0, sb, #0x50
	mov r2, #2
	bl gti2BufferWriteData
	ldr r1, [sb, #8]
	add r0, sb, #0x50
	ldr r2, [r1, #0x44]
	add r1, r8, r2
	sub r2, r7, r2
	bl gti2BufferWriteData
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
	bl gti2BufferShorten
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_02310000: .word ov00_0231BF00
	arm_func_end gti2SendAppUnreliable

	arm_func_start gti2SendAck
gti2SendAck: ; 0x02310004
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
	arm_func_end gti2SendAck

	arm_func_start gti2SendNack
gti2SendNack: ; 0x023100A8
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
	arm_func_end gti2SendNack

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
	bl gti2SocketSend
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_02310224: .word ov00_0231BF00
	arm_func_end Gti2SendClosedOnSocket

	arm_func_start gti2ResendMessage
gti2ResendMessage: ; 0x02310228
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
	arm_func_end gti2ResendMessage

	arm_func_start gti2Send
gti2Send: ; 0x023102AC
	stmdb sp!, {r3, lr}
	cmp r3, #0
	beq _023102C0
	bl gti2SendAppReliable
	ldmia sp!, {r3, pc}
_023102C0:
	bl gti2SendAppUnreliable
	ldmia sp!, {r3, pc}
	arm_func_end gti2Send

