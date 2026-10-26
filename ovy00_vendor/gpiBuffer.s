	.include "asm/macros.inc"
	.include "include/gpiBuffer.inc"

	.text

	arm_func_start gpiAppendCharToBuffer
gpiAppendCharToBuffer: ; 0x0230251C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r4, r1
	ldr r5, [r4, #8]
	ldr r6, [r4, #4]
	mov r8, r0
	mov r7, r2
	cmp r6, r5
	ldr r0, [r4]
	bne _02302568
	add r6, r6, #0x800
	add r1, r6, #1
	bl gsirealloc
	cmp r0, #0
	bne _02302568
	ldr r1, _02302590 ; =ov00_0231AFB0
	mov r0, r8
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_02302568:
	strb r7, [r0, r5]
	add r1, r5, #1
	mov r2, #0
	strb r2, [r0, r1]
	ldr r1, [r4, #8]
	add r1, r1, #1
	str r1, [r4, #8]
	stmia r4, {r0, r6}
	mov r0, r2
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02302590: .word ov00_0231AFB0
	arm_func_end gpiAppendCharToBuffer

	arm_func_start gpiAppendStringToBufferLen
gpiAppendStringToBufferLen: ; 0x02302594
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	movs r8, r2
	mov sl, r0
	mov sb, r1
	mov r7, r3
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r4, [sb, #8]
	ldr r5, [sb, #4]
	ldr r6, [sb]
	sub r0, r5, r4
	cmp r0, r7
	bge _02302600
	cmp r7, #0x800
	movlt r0, #0x800
	movge r0, r7
	add r5, r5, r0
	mov r0, r6
	add r1, r5, #1
	bl gsirealloc
	movs r6, r0
	bne _02302600
	ldr r1, _02302634 ; =ov00_0231AFB0
	mov r0, sl
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_02302600:
	mov r1, r8
	mov r2, r7
	add r0, r6, r4
	bl memcpy
	add r1, r4, r7
	mov r0, #0
	strb r0, [r6, r1]
	ldr r1, [sb, #8]
	add r1, r1, r7
	str r1, [sb, #8]
	str r5, [sb, #4]
	str r6, [sb]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_02302634: .word ov00_0231AFB0
	arm_func_end gpiAppendStringToBufferLen

	arm_func_start gpiAppendStringToBuffer
gpiAppendStringToBuffer: ; 0x02302638
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r2
	mov r6, r0
	mov r5, r1
	mov r0, r4
	bl strlen
	mov r3, r0
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl gpiAppendStringToBufferLen
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end gpiAppendStringToBuffer

	arm_func_start gpiAppendIntToBuffer
gpiAppendIntToBuffer: ; 0x02302668
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x10
	mov r4, r1
	mov r5, r0
	ldr r1, _0230269C ; =ov00_0231AFC0
	add r0, sp, #0
	bl OS_SPrintf
	add r2, sp, #0
	mov r0, r5
	mov r1, r4
	bl gpiAppendStringToBuffer
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0230269C: .word ov00_0231AFC0
	arm_func_end gpiAppendIntToBuffer

	arm_func_start gpiSendData
gpiSendData: ; 0x023026A0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r1
	mov r7, r0
	mov r1, r2
	mov r2, r3
	mov r0, r8
	mov r3, #0
	ldr r6, [sp, #0x18]
	ldr r5, [sp, #0x1c]
	ldr r4, [sp, #0x20]
	bl send
	mvn r1, #0
	cmp r0, r1
	bne _0230274C
	mov r0, r8
	bl GOAGetLastError
	mvn r2, #5
	cmp r0, r2
	subne r1, r2, #0x14
	cmpne r0, r1
	subne r1, r2, #0x46
	cmpne r0, r1
	beq _0230273C
	ldrsb r0, [r4]
	cmp r0, #0x50
	ldreqsb r0, [r4, #1]
	cmpeq r0, #0x52
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r2, _02302778 ; =ov00_0231AFC4
	mov r0, r7
	mov r1, #5
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #0
	bl gpiCallErrorCallback
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_0230273C:
	mov r0, #0
	str r0, [r5]
	str r0, [r6]
	b _02302770
_0230274C:
	cmp r0, #0
	strne r0, [r5]
	movne r0, #0
	strne r0, [r6]
	bne _02302770
	mov r0, #0
	str r0, [r5]
	mov r0, #1
	str r0, [r6]
_02302770:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02302778: .word ov00_0231AFC4
	arm_func_end gpiSendData

	arm_func_start gpiSendOrBufferChar
gpiSendOrBufferChar: ; 0x0230277C
	mov r0, #0
	bx lr
	arm_func_end gpiSendOrBufferChar

	arm_func_start gpiSendOrBufferStringLenToPeer
gpiSendOrBufferStringLenToPeer: ; 0x02302784
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #8
	mov sb, r0
	ldr r4, [sb]
	movs r6, r3
	mov r5, #0
	mov r8, r1
	mov r7, r2
	addeq sp, sp, #8
	moveq r0, r5
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldr r1, [r8, #0x34]
	ldr r0, [r8, #0x38]
	subs r0, r1, r0
	bne _02302850
	ldr r0, [r8, #0x3c]
	bl ArrayLength
	cmp r0, #0
	bne _02302850
	ldrh r1, [r8, #0xc]
	ldr r0, [r8, #8]
	bl gsUdpEngineGetPeerOutBufferFreeSpace
	sub r0, r0, #0x17
	cmp r6, r0
	bgt _02302814
	str r6, [sp]
	mov r0, #1
	str r0, [sp, #4]
	ldrh r1, [r8, #0xc]
	ldr r0, [r8, #8]
	mov r3, r7
	add r2, r4, #0x220
	bl gsUdpEngineSendMessage
	mov r5, r6
	mov r6, #0
	b _02302850
_02302814:
	ldrh r1, [r8, #0xc]
	ldr r0, [r8, #8]
	bl gsUdpEngineGetPeerOutBufferFreeSpace
	cmp r0, #0x17
	bls _02302850
	sub r5, r0, #0x17
	str r5, [sp]
	mov r0, #1
	str r0, [sp, #4]
	ldrh r1, [r8, #0xc]
	ldr r0, [r8, #8]
	mov r3, r7
	add r2, r4, #0x220
	bl gsUdpEngineSendMessage
	sub r6, r6, r5
_02302850:
	cmp r6, #0
	beq _02302878
	mov r0, sb
	mov r3, r6
	add r1, r8, #0x2c
	add r2, r7, r5
	bl gpiAppendStringToBufferLen
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_02302878:
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end gpiSendOrBufferStringLenToPeer

	arm_func_start gpiSendOrBufferString
gpiSendOrBufferString: ; 0x02302884
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r2
	mov r6, r0
	mov r5, r1
	mov r0, r4
	bl strlen
	mov r3, r0
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl gpiSendOrBufferStringLenToPeer
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end gpiSendOrBufferString

	arm_func_start gpiRecvToBuffer
gpiRecvToBuffer: ; 0x023028B4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	str r0, [sp]
	mvn r0, #0
	str r0, [sp, #8]
	sub r0, r0, #0x4b
	str r0, [sp, #0x14]
	ldr r0, [sp, #8]
	mov fp, r2
	sub r0, r0, #0x19
	str r0, [sp, #0x10]
	ldr r0, [sp, #8]
	mov r8, #0
	sub r0, r0, #5
	ldr r5, [fp, #8]
	ldmia fp, {r4, r6}
	mov sl, r1
	str r3, [sp, #4]
	mov sb, r8
	str r0, [sp, #0xc]
_02302904:
	add r0, r5, #0x800
	cmp r0, r6
	ble _02302944
	mov r6, r0
	add r1, r0, #1
	mov r0, r4
	bl gsirealloc
	movs r4, r0
	bne _02302940
	ldr r1, _023029FC ; =ov00_0231AFB0
	ldr r0, [sp]
	bl gpiSetErrorString
	add sp, sp, #0x18
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02302940:
	stmia fp, {r4, r6}
_02302944:
	mov r0, sl
	add r1, r4, r5
	sub r2, r6, r5
	mov r3, #0
	bl recv
	mov r7, r0
	ldr r0, [sp, #8]
	cmp r7, r0
	bne _023029A4
	mov r0, sl
	bl GOAGetLastError
	ldr r1, [sp, #0xc]
	cmp r0, r1
	ldrne r1, [sp, #0x10]
	cmpne r0, r1
	ldrne r1, [sp, #0x14]
	cmpne r0, r1
	beq _023029B4
	ldr r1, _02302A00 ; =ov00_0231AFEC
	ldr r0, [sp]
	bl gpiSetErrorString
	add sp, sp, #0x18
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023029A4:
	cmp r7, #0
	moveq sb, #1
	addne r5, r5, r7
	addne r8, r8, r7
_023029B4:
	mov r0, #0
	cmp r7, #0
	strb r0, [r4, r5]
	blt _023029D4
	cmp sb, #0
	bne _023029D4
	cmp r8, #0x20000
	blt _02302904
_023029D4:
	str r4, [fp]
	str r5, [fp, #8]
	ldr r0, [sp, #4]
	str r6, [fp, #4]
	str r8, [r0]
	ldr r1, [sp, #0x40]
	mov r0, #0
	str sb, [r1]
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023029FC: .word ov00_0231AFB0
_02302A00: .word ov00_0231AFEC
	arm_func_end gpiRecvToBuffer

	arm_func_start gpiSendFromBuffer
gpiSendFromBuffer: ; 0x02302A04
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x1c
	mov sl, r0
	mov r0, r2
	ldr fp, [r2, #8]
	ldr r7, [r2, #0xc]
	ldr r8, [sp, #0x44]
	ldr r6, [r0]
	str r2, [sp, #0xc]
	mov sb, r1
	str r3, [sp, #0x10]
	subs r5, fp, r7
	mov r4, #0
	addeq sp, sp, #0x1c
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02302A44:
	add r0, sp, #0x18
	str r0, [sp]
	add r1, r7, r4
	add r0, sp, #0x14
	str r0, [sp, #4]
	add r2, r6, r1
	mov r0, sl
	mov r1, sb
	mov r3, r5
	str r8, [sp, #8]
	bl gpiSendData
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #0x14]
	cmp r0, #0
	subne r5, r5, r0
	addne r4, r4, r0
	cmp r0, #0
	cmpne r5, #0
	bne _02302A44
	ldr r0, [sp, #0x40]
	cmp r0, #0
	beq _02302AC4
	cmp r4, #0
	ble _02302AC8
	mov r0, r6
	add r1, r6, r4
	add r2, r5, #1
	bl memmove
	sub fp, fp, r4
	b _02302AC8
_02302AC4:
	add r7, r7, r4
_02302AC8:
	ldr r0, [sp, #0xc]
	str fp, [r0, #8]
	str r7, [r0, #0xc]
	ldr r0, [sp, #0x10]
	cmp r0, #0
	ldrne r1, [sp, #0x18]
	strne r1, [r0]
	mov r0, #0
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end gpiSendFromBuffer

	arm_func_start gpiSendBufferToPeer
gpiSendBufferToPeer: ; 0x02302AF0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	str r3, [sp, #8]
	ldr r3, [r3, #8]
	mov sl, r1
	str r3, [sp, #0xc]
	ldr r3, [sp, #8]
	ldr r1, [sp, #0xc]
	ldr r6, [r3, #0xc]
	ldr fp, [r0]
	subs r4, r1, r6
	ldr r1, [sp, #0x38]
	mov r0, r3
	str r1, [sp, #0x38]
	ldr r5, [r0]
	mov r7, #0
	mov sb, r2
	addeq sp, sp, #0x14
	moveq r0, r7
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, sl
	mov r1, sb
	bl gsUdpEngineGetPeerOutBufferFreeSpace
	sub r0, r0, #0x17
	cmp r4, r0
	bgt _02302B84
	mov r0, sl
	mov r1, sb
	str r4, [sp]
	mov r7, #1
	add r2, fp, #0x220
	add r3, r5, r6
	str r7, [sp, #4]
	bl gsUdpEngineSendMessage
	mov r7, r4
	mov r4, #0
	b _02302BD4
_02302B84:
	mov r0, sl
	mov r1, sb
	bl gsUdpEngineGetPeerOutBufferFreeSpace
	sub r8, r0, #0x17
	cmp r8, #0x17
	bls _02302BD4
	add r1, r6, r7
	add r3, r5, r1
	str r8, [sp]
	mov r1, #1
	str r1, [sp, #4]
	mov r0, sl
	mov r1, sb
	add r2, fp, #0x220
	bl gsUdpEngineSendMessage
	cmp r0, #8
	beq _02302BD4
	add r7, r7, r8
	subs r4, r4, r8
	bne _02302B84
_02302BD4:
	ldr r0, [sp, #0x3c]
	cmp r0, #0
	beq _02302C08
	cmp r7, #0
	beq _02302C0C
	mov r0, r5
	add r1, r5, r7
	add r2, r4, #1
	bl memmove
	ldr r0, [sp, #0xc]
	sub r0, r0, r7
	str r0, [sp, #0xc]
	b _02302C0C
_02302C08:
	add r6, r6, r7
_02302C0C:
	ldr r1, [sp, #0xc]
	ldr r0, [sp, #8]
	ldr r3, [sp, #8]
	str r1, [r0, #8]
	add r2, sp, #0x10
	mov r0, sl
	mov r1, sb
	str r6, [r3, #0xc]
	bl gsUdpEngineGetPeerState
	ldr r0, [sp, #0x10]
	cmp r0, #3
	ldreq r0, [sp, #0x38]
	moveq r1, #1
	ldrne r0, [sp, #0x38]
	movne r1, #0
	str r1, [r0]
	mov r0, #0
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end gpiSendBufferToPeer

	arm_func_start gpiReadMessageFromBuffer
gpiReadMessageFromBuffer: ; 0x02302C58
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r5, r2
	mov r0, #0
	mov r6, r1
	str r0, [r5]
	ldr r1, [r6, #8]
	mov r7, r3
	cmp r1, #5
	addlt sp, sp, #0x10
	ldmltia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r6]
	mov r1, #0xa
	bl strchr
	movs r4, r0
	beq _02302D7C
	ldr r1, _02302D88 ; =ov00_0231B018
	sub r0, r4, #5
	mov r2, #5
	bl strncmp
	cmp r0, #0
	addne sp, sp, #0x10
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, #0
	strb r0, [r4]
	ldr r0, [r6]
	ldr r1, _02302D8C ; =ov00_0231B020
	add r2, sp, #0
	mov r3, #0x10
	bl gpiValueForKey
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	add r0, sp, #0
	bl atoi
	str r0, [r7]
	ldr r0, [r6]
	ldr r1, _02302D90 ; =ov00_0231B024
	add r2, sp, #0
	mov r3, #0x10
	bl gpiValueForKey
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	add r0, sp, #0
	bl atoi
	ldr r2, [r6]
	add r1, r0, #1
	sub r2, r4, r2
	ldr r3, [r6, #8]
	add r2, r1, r2
	cmp r3, r2
	ble _02302D74
	ldrsb r2, [r4, r1]
	cmp r2, #0
	addne sp, sp, #0x10
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	add r3, r4, #1
	ldr r2, [sp, #0x28]
	str r3, [r5]
	str r0, [r2]
	ldr r0, [r6]
	sub r0, r4, r0
	add r0, r1, r0
	add r0, r0, #1
	str r0, [r6, #0xc]
	b _02302D7C
_02302D74:
	mov r0, #0xa
	strb r0, [r4]
_02302D7C:
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02302D88: .word ov00_0231B018
_02302D8C: .word ov00_0231B020
_02302D90: .word ov00_0231B024
	arm_func_end gpiReadMessageFromBuffer

	arm_func_start gpiClipBufferToPosition
gpiClipBufferToPosition: ; 0x02302D94
	stmdb sp!, {r4, lr}
	movs r4, r1
	ldrne r0, [r4]
	cmpne r0, #0
	ldrne r1, [r4, #0xc]
	cmpne r1, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #8]
	subs r2, r0, r1
	str r2, [r4, #8]
	beq _02302DD4
	ldr r0, [r4]
	ldr r1, [r4, #0xc]
	add r1, r0, r1
	bl memmove
_02302DD4:
	ldr r2, [r4]
	ldr r1, [r4, #8]
	mov r0, #0
	strb r0, [r2, r1]
	str r0, [r4, #0xc]
	ldmia sp!, {r4, pc}
	arm_func_end gpiClipBufferToPosition
