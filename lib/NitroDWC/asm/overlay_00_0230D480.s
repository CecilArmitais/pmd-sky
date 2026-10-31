	.include "asm/macros.inc"
	.include "include/overlay_00_0230D480.inc"

	.text

	arm_func_start gti2SocketErrorCallback
gti2SocketErrorCallback: ; 0x0230D480
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
	ldr r1, [r4, #0x24]
	cmp r1, #0
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
	ldr r1, [r4, #0x1c]
	add r1, r1, #1
	str r1, [r4, #0x1c]
	ldr r1, [r4, #0x24]
	blx r1
	ldr r0, [r4, #0x1c]
	sub r0, r0, #1
	str r0, [r4, #0x1c]
	ldr r0, [r4, #0x14]
	cmp r0, #0
	beq _0230D4E8
	ldr r0, [r4, #0x1c]
	cmp r0, #0
	bne _0230D4E8
	mov r0, r4
	bl gti2CloseSocket
	mov r0, #0
	ldmia sp!, {r4, pc}
_0230D4E8:
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end gti2SocketErrorCallback

	arm_func_start gti2ConnectAttemptCallback
gti2ConnectAttemptCallback: ; 0x0230D4F0
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0xc
	mov r4, r1
	movs r5, r0
	cmpne r4, #0
	addeq sp, sp, #0xc
	moveq r0, #1
	ldmeqia sp!, {r4, r5, pc}
	ldr r0, [r5, #0x20]
	cmp r0, #0
	addeq sp, sp, #0xc
	moveq r0, #1
	ldmeqia sp!, {r4, r5, pc}
	ldr r1, [r5, #0x1c]
	ldr r0, [sp, #0x20]
	add r1, r1, #1
	cmp r0, #0
	ldrne r0, [sp, #0x1c]
	str r1, [r5, #0x1c]
	ldr ip, [r4, #0x24]
	cmpne r0, #0
	moveq r0, #0
	streq r0, [sp, #0x1c]
	streq r0, [sp, #0x20]
	add ip, ip, #1
	ldr r0, [sp, #0x18]
	str ip, [r4, #0x24]
	str r0, [sp]
	ldr r1, [sp, #0x1c]
	ldr r0, [sp, #0x20]
	str r1, [sp, #4]
	str r0, [sp, #8]
	ldr ip, [r5, #0x20]
	mov r0, r5
	mov r1, r4
	blx ip
	ldr r0, [r5, #0x1c]
	sub r0, r0, #1
	str r0, [r5, #0x1c]
	ldr r0, [r4, #0x24]
	sub r0, r0, #1
	str r0, [r4, #0x24]
	ldr r0, [r5, #0x14]
	cmp r0, #0
	beq _0230D5C4
	ldr r0, [r5, #0x1c]
	cmp r0, #0
	bne _0230D5C4
	mov r0, r5
	bl gti2CloseSocket
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r4, r5, pc}
_0230D5C4:
	mov r0, #1
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, pc}
	arm_func_end gti2ConnectAttemptCallback

	arm_func_start gti2ConnectedCallback
gti2ConnectedCallback: ; 0x0230D5D0
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
	str r1, [r4, #0x18]
	ldr r0, [r4, #0x28]
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
	ldr ip, [r4, #0x24]
	cmp r3, #0
	add ip, ip, #1
	str ip, [r4, #0x24]
	ldr lr, [r4, #8]
	cmpne r2, #0
	ldr ip, [lr, #0x1c]
	moveq r2, #0
	add ip, ip, #1
	str ip, [lr, #0x1c]
	ldr ip, [r4, #0x28]
	moveq r3, r2
	mov r0, r4
	blx ip
	ldr r0, [r4, #0x24]
	sub r0, r0, #1
	str r0, [r4, #0x24]
	ldr r1, [r4, #8]
	ldr r0, [r1, #0x1c]
	sub r0, r0, #1
	str r0, [r1, #0x1c]
	ldr r0, [r4, #8]
	ldr r1, [r0, #0x14]
	cmp r1, #0
	beq _0230D670
	ldr r1, [r0, #0x1c]
	cmp r1, #0
	bne _0230D670
	bl gti2CloseSocket
	mov r0, #0
	ldmia sp!, {r4, pc}
_0230D670:
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end gti2ConnectedCallback

	arm_func_start gti2ReceivedCallback
gti2ReceivedCallback: ; 0x0230D678
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0x2c]
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
	ldr ip, [r4, #0x24]
	cmp r2, #0
	add ip, ip, #1
	str ip, [r4, #0x24]
	ldr lr, [r4, #8]
	cmpne r1, #0
	ldr ip, [lr, #0x1c]
	moveq r1, #0
	add ip, ip, #1
	str ip, [lr, #0x1c]
	ldr ip, [r4, #0x2c]
	moveq r2, r1
	mov r0, r4
	blx ip
	ldr r0, [r4, #0x24]
	sub r0, r0, #1
	str r0, [r4, #0x24]
	ldr r1, [r4, #8]
	ldr r0, [r1, #0x1c]
	sub r0, r0, #1
	str r0, [r1, #0x1c]
	ldr r0, [r4, #8]
	ldr r1, [r0, #0x14]
	cmp r1, #0
	beq _0230D714
	ldr r1, [r0, #0x1c]
	cmp r1, #0
	bne _0230D714
	bl gti2CloseSocket
	mov r0, #0
	ldmia sp!, {r4, pc}
_0230D714:
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end gti2ReceivedCallback

	arm_func_start gti2ClosedCallback
gti2ClosedCallback: ; 0x0230D71C
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
	ldr r2, [r4, #0x30]
	cmp r2, #0
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
	ldr r2, [r4, #0x24]
	add r2, r2, #1
	str r2, [r4, #0x24]
	ldr r3, [r4, #8]
	ldr r2, [r3, #0x1c]
	add r2, r2, #1
	str r2, [r3, #0x1c]
	ldr r2, [r4, #0x30]
	blx r2
	ldr r0, [r4, #0x24]
	sub r0, r0, #1
	str r0, [r4, #0x24]
	ldr r1, [r4, #8]
	ldr r0, [r1, #0x1c]
	sub r0, r0, #1
	str r0, [r1, #0x1c]
	ldr r0, [r4, #8]
	ldr r1, [r0, #0x14]
	cmp r1, #0
	beq _0230D7A4
	ldr r1, [r0, #0x1c]
	cmp r1, #0
	bne _0230D7A4
	bl gti2CloseSocket
	mov r0, #0
	ldmia sp!, {r4, pc}
_0230D7A4:
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end gti2ClosedCallback

	arm_func_start gti2PingCallback
gti2PingCallback: ; 0x0230D7AC
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
	ldr r2, [r4, #0x34]
	cmp r2, #0
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
	ldr r2, [r4, #0x24]
	add r2, r2, #1
	str r2, [r4, #0x24]
	ldr r3, [r4, #8]
	ldr r2, [r3, #0x1c]
	add r2, r2, #1
	str r2, [r3, #0x1c]
	ldr r2, [r4, #0x34]
	blx r2
	ldr r0, [r4, #0x24]
	sub r0, r0, #1
	str r0, [r4, #0x24]
	ldr r1, [r4, #8]
	ldr r0, [r1, #0x1c]
	sub r0, r0, #1
	str r0, [r1, #0x1c]
	ldr r0, [r4, #8]
	ldr r1, [r0, #0x14]
	cmp r1, #0
	beq _0230D834
	ldr r1, [r0, #0x1c]
	cmp r1, #0
	bne _0230D834
	bl gti2CloseSocket
	mov r0, #0
	ldmia sp!, {r4, pc}
_0230D834:
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end gti2PingCallback

	arm_func_start Gti2SendFilterCallback
Gti2SendFilterCallback: ; 0x0230D83C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r7, r0
	mov r6, r1
	mov r5, r2
	mov r4, r3
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r7, #0x98]
	bl ArrayNth
	movs lr, r0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r7, #0x24]
	cmp r4, #0
	add r0, r0, #1
	str r0, [r7, #0x24]
	ldr ip, [r7, #8]
	cmpne r5, #0
	ldr r3, [ip, #0x1c]
	moveq r5, #0
	add r3, r3, #1
	ldr r2, [sp, #0x18]
	str r3, [ip, #0x1c]
	str r2, [sp]
	moveq r4, r5
	mov r1, r6
	ldr r6, [lr]
	mov r0, r7
	mov r2, r5
	mov r3, r4
	blx r6
	ldr r0, [r7, #0x24]
	sub r0, r0, #1
	str r0, [r7, #0x24]
	ldr r1, [r7, #8]
	ldr r0, [r1, #0x1c]
	sub r0, r0, #1
	str r0, [r1, #0x1c]
	ldr r0, [r7, #8]
	ldr r1, [r0, #0x14]
	cmp r1, #0
	beq _0230D8FC
	ldr r1, [r0, #0x1c]
	cmp r1, #0
	bne _0230D8FC
	bl gti2CloseSocket
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230D8FC:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end Gti2SendFilterCallback

	arm_func_start gti2ReceiveFilterCallback
gti2ReceiveFilterCallback: ; 0x0230D904
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r7, r0
	mov r6, r1
	mov r5, r2
	mov r4, r3
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r7, #0x9c]
	bl ArrayNth
	movs lr, r0
	arm_func_end gti2ReceiveFilterCallback

	arm_func_start ov00_0230D92C
ov00_0230D92C: ; 0x0230D92C
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r7, #0x24]
	cmp r4, #0
	add r0, r0, #1
	str r0, [r7, #0x24]
	ldr ip, [r7, #8]
	cmpne r5, #0
	ldr r3, [ip, #0x1c]
	moveq r5, #0
	add r3, r3, #1
	ldr r2, [sp, #0x18]
	str r3, [ip, #0x1c]
	str r2, [sp]
	moveq r4, r5
	mov r1, r6
	ldr r6, [lr]
	mov r0, r7
	mov r2, r5
	mov r3, r4
	blx r6
	ldr r0, [r7, #0x24]
	sub r0, r0, #1
	str r0, [r7, #0x24]
	ldr r1, [r7, #8]
	ldr r0, [r1, #0x1c]
	sub r0, r0, #1
	str r0, [r1, #0x1c]
	ldr r0, [r7, #8]
	ldr r1, [r0, #0x14]
	cmp r1, #0
	beq _0230D9C4
	ldr r1, [r0, #0x1c]
	cmp r1, #0
	bne _0230D9C4
	bl gti2CloseSocket
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0230D9C4:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end ov00_0230D92C

	arm_func_start gti2DumpCallback
gti2DumpCallback: ; 0x0230D9CC
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0xc
	movs r5, r0
	mov r4, r1
	addeq sp, sp, #0xc
	moveq r0, #1
	ldmeqia sp!, {r4, r5, pc}
	ldr r0, [sp, #0x24]
	cmp r0, #0
	ldrne ip, [r5, #0x28]
	ldreq ip, [r5, #0x2c]
	cmp ip, #0
	addeq sp, sp, #0xc
	moveq r0, #1
	ldmeqia sp!, {r4, r5, pc}
	ldr r0, [sp, #0x20]
	ldr r1, [sp, #0x18]
	cmp r0, #0
	ldrne r0, [sp, #0x1c]
	cmpne r0, #0
	moveq r0, #0
	streq r0, [sp, #0x20]
	streq r0, [sp, #0x1c]
	ldr r0, [r5, #0x1c]
	cmp r4, #0
	add r0, r0, #1
	str r0, [r5, #0x1c]
	ldrne r0, [r4, #0x24]
	ldr lr, [sp, #0x20]
	addne r0, r0, #1
	strne r0, [r4, #0x24]
	str r1, [sp]
	ldr r0, [sp, #0x1c]
	mov r1, r4
	str r0, [sp, #4]
	mov r0, r5
	str lr, [sp, #8]
	blx ip
	ldr r0, [r5, #0x1c]
	cmp r4, #0
	sub r0, r0, #1
	str r0, [r5, #0x1c]
	ldrne r0, [r4, #0x24]
	subne r0, r0, #1
	strne r0, [r4, #0x24]
	ldr r0, [r5, #0x14]
	cmp r0, #0
	beq _0230DAAC
	ldr r0, [r5, #0x1c]
	cmp r0, #0
	bne _0230DAAC
	mov r0, r5
	bl gti2CloseSocket
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r4, r5, pc}
_0230DAAC:
	mov r0, #1
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, pc}
	arm_func_end gti2DumpCallback

	arm_func_start gti2UnrecognizedMessageCallback
gti2UnrecognizedMessageCallback: ; 0x0230DAB8
	stmdb sp!, {r3, r4, r5, lr}
	ldr r4, [sp, #0x14]
	movs r5, r0
	mov r0, #0
	str r0, [r4]
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r5, #0x30]
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [sp, #0x10]
	ldr ip, [r5, #0x1c]
	cmp r0, #0
	cmpne r3, #0
	moveq r3, #0
	streq r3, [sp, #0x10]
	add ip, ip, #1
	ldr r0, [sp, #0x10]
	str ip, [r5, #0x1c]
	str r0, [sp]
	ldr ip, [r5, #0x30]
	mov r0, r5
	blx ip
	str r0, [r4]
	ldr r0, [r5, #0x1c]
	sub r0, r0, #1
	str r0, [r5, #0x1c]
	ldr r0, [r5, #0x14]
	cmp r0, #0
	beq _0230DB50
	ldr r0, [r5, #0x1c]
	cmp r0, #0
	bne _0230DB50
	mov r0, r5
	bl gti2CloseSocket
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_0230DB50:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gti2UnrecognizedMessageCallback
