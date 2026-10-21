	.include "asm/macros.inc"
	.include "include/overlay_00_022F9284.inc"

	.text

	arm_func_start GhiResetBuffer
GhiResetBuffer: ; 0x022F9284
	mov r2, #0
	str r2, [r0, #0xc]
	str r2, [r0, #0x10]
	ldr r1, [r0, #0x20]
	cmp r1, #0
	ldreq r0, [r0, #4]
	streqb r2, [r0]
	bx lr
	arm_func_end GhiResetBuffer

	arm_func_start GhiSendBufferedData
GhiSendBufferedData: ; 0x022F92A4
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	mov r7, r0
	mov r6, #0
	add r5, sp, #4
	add r4, sp, #0
	mvn r8, #0
_022F92C0:
	ldr r0, [r7, #0x4c]
	mov r1, r6
	mov r2, r5
	mov r3, r4
	bl GSISocketSelect
	cmp r0, r8
	beq _022F92F0
	cmp r0, #1
	bne _022F9328
	ldr r1, [sp]
	cmp r1, #0
	beq _022F9328
_022F92F0:
	mov r1, #1
	mov r2, #5
	str r1, [r7, #0x120]
	sub r1, r2, #6
	cmp r0, r1
	str r2, [r7, #0x3c]
	movne r0, #0
	bne _022F9318
	ldr r0, [r7, #0x4c]
	bl GOAGetLastError
_022F9318:
	add sp, sp, #8
	str r0, [r7, #0x50]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F9328:
	cmp r0, #1
	blt _022F933C
	ldr r0, [sp, #4]
	cmp r0, #0
	bne _022F9348
_022F933C:
	add sp, sp, #8
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F9348:
	ldr r3, [r7, #0x64]
	ldr r1, [r7, #0x58]
	ldr r2, [r7, #0x60]
	mov r0, r7
	add r1, r1, r3
	sub r2, r2, r3
	bl GhiDoSend
	cmp r0, r8
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r1, [r7, #0x64]
	add r1, r1, r0
	str r1, [r7, #0x64]
	ldr r0, [r7, #0x60]
	cmp r1, r0
	blt _022F92C0
	mov r0, #1
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end GhiSendBufferedData

	arm_func_start GhiReadDataFromBufferFixed
GhiReadDataFromBufferFixed: ; 0x022F9398
	stmdb sp!, {r3, r4, r5, lr}
	movs r4, r2
	mov r5, r0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r5, #0xc]
	cmp r0, r4
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, pc}
	ldr ip, [r5, #4]
	ldr r3, [r5, #0x10]
	mov r0, r1
	add r1, ip, r3
	bl memcpy
	ldr r1, [r5, #0x10]
	mov r0, #1
	add r1, r1, r4
	str r1, [r5, #0x10]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GhiReadDataFromBufferFixed

	arm_func_start GhiCallCompletedCallback
GhiCallCompletedCallback: ; 0x022F93E4
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr ip, [r5, #0x44]
	cmp ip, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r5, #0xc]
	cmp r0, #0
	ldreq r4, [r5, #0xe8]
	ldr r0, [r5, #0x48]
	movne r4, #0
	str r0, [sp]
	ldr r0, [r5, #4]
	ldr r1, [r5, #0x3c]
	ldr r3, [r5, #0x124]
	mov r2, r4
	blx ip
	cmp r4, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r0, #0
	moveq r0, #1
	streq r0, [r5, #0x100]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GhiCallCompletedCallback

	arm_func_start GhiCallProgressCallback
GhiCallProgressCallback: ; 0x022F943C
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	mov lr, r0
	ldr ip, [lr, #0x40]
	mov r3, r2
	cmp ip, #0
	addeq sp, sp, #0xc
	ldmeqia sp!, {pc}
	ldr r0, [lr, #0x124]
	mov r2, r1
	str r0, [sp]
	ldr r0, [lr, #0x128]
	str r0, [sp, #4]
	ldr r0, [lr, #0x48]
	str r0, [sp, #8]
	ldr r0, [lr, #4]
	ldr r1, [lr, #0x10]
	blx ip
	add sp, sp, #0xc
	ldmia sp!, {pc}
	arm_func_end GhiCallProgressCallback

	arm_func_start GhiCallPostCallback
GhiCallPostCallback: ; 0x022F948C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	mov r4, r0
	ldr r0, [r4, #0x174]
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0x164]
	bl ArrayLength
	str r0, [sp]
	ldr r0, [r4, #0x48]
	str r0, [sp, #4]
	ldr r0, [r4, #4]
	ldr r1, [r4, #0x16c]
	ldr r2, [r4, #0x170]
	ldr r3, [r4, #0x168]
	ldr ip, [r4, #0x174]
	blx ip
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	arm_func_end GhiCallPostCallback

	arm_func_start ghiCreateLock
ghiCreateLock: ; 0x022F94DC
	bx lr
	arm_func_end ghiCreateLock

	arm_func_start ghiFreeLock
ghiFreeLock: ; 0x022F94E0
	bx lr
	arm_func_end ghiFreeLock

	arm_func_start ghiLock
ghiLock: ; 0x022F94E4
	bx lr
	arm_func_end ghiLock

	arm_func_start ghiUnlock
ghiUnlock: ; 0x022F94E8
	bx lr
	arm_func_end ghiUnlock

	arm_func_start GhiDecryptReceivedData
GhiDecryptReceivedData: ; 0x022F94EC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r1, #0
	mov r6, r0
	str r1, [sp, #0xc]
	str r1, [sp, #8]
	add r5, sp, #8
	add r4, sp, #0xc
_022F950C:
	ldr ip, [r6, #0xd0]
	ldr r0, [r6, #0xcc]
	ldr r2, [r6, #0xc4]
	sub r0, r0, ip
	str r0, [sp, #0xc]
	ldr r3, [r6, #0xa8]
	ldr r0, [r6, #0xa4]
	ldr r1, [r6, #0xa0]
	sub r0, r0, r3
	str r0, [sp, #8]
	add r0, r1, r3
	stmia sp, {r0, r5}
	ldr lr, [r6, #0x1ac]
	mov r0, r6
	mov r3, r4
	add r1, r6, #0x190
	add r2, r2, ip
	blx lr
	mov r7, r0
	cmp r7, #2
	bne _022F9580
	ldr r1, [r6, #0xb0]
	add r0, r6, #0x9c
	bl GhiResizeBuffer
	cmp r0, #0
	bne _022F9590
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F9580:
	cmp r7, #3
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022F9590:
	cmp r7, #2
	ldreq r0, [sp, #8]
	cmpeq r0, #0
	beq _022F950C
	ldr r1, [sp, #0xc]
	ldr r0, [r6, #0xcc]
	cmp r1, r0
	addgt sp, sp, #0x10
	movgt r0, #0
	ldmgtia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r6, #0xd0]
	add r0, r0, r1
	str r0, [r6, #0xd0]
	ldr r1, [r6, #0xa8]
	ldr r0, [sp, #8]
	add r0, r1, r0
	str r0, [r6, #0xa8]
	ldr r0, [sp, #8]
	cmp r0, #0
	bgt _022F950C
	ldr r1, [r6, #0xd0]
	cmp r1, #0xff
	ble _022F9620
	ldr r0, [r6, #0xcc]
	subs r4, r0, r1
	bne _022F9604
	add r0, r6, #0xc0
	bl GhiResetBuffer
	b _022F9620
_022F9604:
	ldr r0, [r6, #0xc4]
	mov r2, r4
	add r1, r0, r1
	bl memmove
	mov r0, #0
	str r0, [r6, #0xd0]
	str r4, [r6, #0xcc]
_022F9620:
	mov r0, #1
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GhiDecryptReceivedData

	arm_func_start GhiDoReceive
GhiDoReceive: ; 0x022F962C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r5, r2
	ldr r2, [r5]
	ldr r0, [r7, #0x158]
	mov r6, r1
	cmp r0, #0
	sub r4, r2, #1
	beq _022F9680
	bl current_time
	ldr r1, _022F9730 ; =ov00_0231A7F0
	ldr r3, [r7, #0x15c]
	ldr r2, [r1]
	add r2, r3, r2
	cmp r0, r2
	movlo r0, #1
	ldmloia sp!, {r3, r4, r5, r6, r7, pc}
	str r0, [r7, #0x15c]
	ldr r0, [r1, #4]
	cmp r4, r0
	movge r4, r0
_022F9680:
	ldr r0, [r7, #0x4c]
	mov r1, r6
	mov r2, r4
	mov r3, #0
	bl SocketRecv
	mvn r1, #0
	cmp r0, r1
	bne _022F9704
	ldr r0, [r7, #0x4c]
	bl GOAGetLastError
	mvn r2, #0x37
	cmp r0, r2
	bne _022F96C4
	mov r0, #1
	str r0, [r7, #0x154]
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F96C4:
	add r1, r2, #0x32
	cmp r0, r1
	addne r1, r2, #0x1e
	cmpne r0, r1
	subne r1, r2, #0x14
	cmpne r0, r1
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r2, #1
	str r2, [r7, #0x120]
	mov r1, #5
	str r1, [r7, #0x3c]
	str r0, [r7, #0x50]
	str r2, [r7, #0x154]
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F9704:
	cmp r0, #0
	bne _022F971C
	mov r0, #1
	str r0, [r7, #0x154]
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F971C:
	mov r1, #0
	strb r1, [r6, r0]
	str r0, [r5]
	mov r0, r1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022F9730: .word ov00_0231A7F0
	arm_func_end GhiDoReceive

	arm_func_start GhiDoSend
GhiDoSend: ; 0x022F9734
	stmdb sp!, {r4, lr}
	mov r4, r0
	cmp r1, #0
	cmpne r2, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0x4c]
	mov r3, #0
	bl SocketSend
	mvn r1, #0
	cmp r0, r1
	bne _022F97A8
	ldr r0, [r4, #0x4c]
	bl GOAGetLastError
	mvn r2, #5
	cmp r0, r2
	subne r1, r2, #0x14
	cmpne r0, r1
	subne r1, r2, #0x46
	cmpne r0, r1
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	mov r1, #1
	str r1, [r4, #0x120]
	mov r1, #5
	str r1, [r4, #0x3c]
	str r0, [r4, #0x50]
	sub r0, r1, #6
	ldmia sp!, {r4, pc}
_022F97A8:
	ldr r1, [r4, #0x10]
	cmp r1, #6
	ldreq r1, [r4, #0x17c]
	cmpeq r1, #0
	ldreq r1, [r4, #0x16c]
	addeq r1, r1, r0
	streq r1, [r4, #0x16c]
	ldmia sp!, {r4, pc}
	arm_func_end GhiDoSend

	arm_func_start GhiTrySendThenBuffer
GhiTrySendThenBuffer: ; 0x022F97C8
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r0, [r6, #0x194]
	mov r5, r1
	mov r4, r2
	cmp r0, #0
	mov r3, #0
	beq _022F9840
	ldr r0, [r6, #0x19c]
	cmp r0, #1
	bne _022F9840
	add r0, r6, #0x54
	bl GhiEncryptDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r0, r6
	bl GhiSendBufferedData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r1, [r6, #0x64]
	ldr r0, [r6, #0x60]
	cmp r1, r0
	movlt r0, #2
	ldmltia sp!, {r4, r5, r6, pc}
	add r0, r6, #0x54
	bl GhiResetBuffer
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022F9840:
	ldr r1, [r6, #0x64]
	ldr r0, [r6, #0x60]
	cmp r1, r0
	blt _022F9880
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl GhiDoSend
	mov r3, r0
	mvn r0, #0
	cmp r3, r0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	cmp r3, r4
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, pc}
_022F9880:
	add r0, r6, #0x54
	add r1, r5, r3
	sub r2, r4, r3
	bl ghiAppendDataToBuffer
	cmp r0, #0
	moveq r0, #0
	movne r0, #2
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end GhiTrySendThenBuffer

	arm_func_start GhiFindFreeSlot
GhiFindFreeSlot: ; 0x022F98A0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r1, _022F9988 ; =ov00_023289B0
	mov r0, #0
	ldr r3, [r1]
	cmp r3, #0
	arm_func_end GhiFindFreeSlot

	arm_func_start ov00_022F98B4
ov00_022F98B4: ; 0x022F98B4
	ble _022F98D8
	ldr r2, [r1, #0xc]
_022F98BC:
	ldr r1, [r2, r0, lsl #2]
	ldr r1, [r1]
	cmp r1, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r0, r0, #1
	cmp r0, r3
	blt _022F98BC
_022F98D8:
	ldr r0, _022F9988 ; =ov00_023289B0
	ldr r6, [r0]
	ldr r0, [r0, #0xc]
	add r5, r6, #4
	mov r1, r5, lsl #2
	bl gsirealloc
	cmp r0, #0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldr r8, _022F9988 ; =ov00_023289B0
	mov r7, r6
	str r0, [r8, #0xc]
	cmp r6, r5
	bge _022F9978
	mov sb, #0
	mov r4, #0x1b4
_022F9918:
	mov r0, r4
	bl gsimalloc__cfg
	ldr r1, [r8, #0xc]
	str r0, [r1, r7, lsl #2]
	ldr r0, [r8, #0xc]
	ldr r0, [r0, r7, lsl #2]
	cmp r0, #0
	bne _022F9968
	sub r7, r7, #1
	cmp r7, r6
	blt _022F9960
	ldr r4, _022F9988 ; =ov00_023289B0
_022F9948:
	ldr r0, [r4, #0xc]
	ldr r0, [r0, r7, lsl #2]
	bl gsifree__cfg
	sub r7, r7, #1
	cmp r7, r6
	bge _022F9948
_022F9960:
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F9968:
	add r7, r7, #1
	str sb, [r0]
	cmp r7, r5
	blt _022F9918
_022F9978:
	ldr r1, _022F9988 ; =ov00_023289B0
	mov r0, r6
	str r5, [r1]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022F9988: .word ov00_023289B0
	arm_func_end ov00_022F98B4

	arm_func_start GhiNewConnection
GhiNewConnection: ; 0x022F998C
	stmdb sp!, {r3, r4, r5, lr}
	bl ghiLock
	bl GhiFindFreeSlot
	mov r5, r0
	mvn r0, #0
	cmp r5, r0
	bne _022F99B4
	bl ghiUnlock
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022F99B4:
	ldr r0, _022F9B3C ; =ov00_023289B0
	mov r1, #0
	ldr r0, [r0, #0xc]
	mov r2, #0x1b4
	ldr r4, [r0, r5, lsl #2]
	mov r0, r4
	bl memset
	mov r0, #1
	str r0, [r4]
	ldr r0, _022F9B3C ; =ov00_023289B0
	str r5, [r4, #4]
	ldr r2, [r0, #8]
	mov ip, #0
	add r1, r2, #1
	str r1, [r0, #8]
	str r2, [r4, #8]
	str ip, [r4, #0xc]
	str ip, [r4, #0x10]
	str ip, [r4, #0x14]
	str ip, [r4, #0x18]
	str ip, [r4, #0x1c]
	strh ip, [r4, #0x20]
	str ip, [r4, #0x24]
	str ip, [r4, #0x2c]
	str ip, [r4, #0x30]
	str ip, [r4, #0x34]
	str ip, [r4, #0x38]
	str ip, [r4, #0x3c]
	str ip, [r4, #0x40]
	str ip, [r4, #0x44]
	str ip, [r4, #0x48]
	sub r0, ip, #1
	str r0, [r4, #0x4c]
	str ip, [r4, #0x50]
	str ip, [r4, #0x108]
	str ip, [r4, #0x10c]
	str ip, [r4, #0x110]
	str ip, [r4, #0x114]
	str ip, [r4, #0x118]
	str ip, [r4, #0x11c]
	str ip, [r4, #0x120]
	str ip, [r4, #0x124]
	str r0, [r4, #0x128]
	str ip, [r4, #0x12c]
	str ip, [r4, #0x130]
	str ip, [r4, #0x134]
	str ip, [r4, #0x150]
	str ip, [r4, #0x158]
	str ip, [r4, #0x15c]
	str ip, [r4, #0x160]
	mov r0, #0x1f4
	str r0, [r4, #0x184]
	add r0, r4, #0x100
	mov r1, #0x50
	strh r1, [r0, #0x8c]
	str ip, [r4, #0x188]
	str ip, [r4, #0x190]
	mov r0, r4
	add r1, r4, #0x54
	mov r2, #0x800
	mov r3, #0x1000
	str ip, [r4, #0x1b0]
	bl GhiInitBuffer
	cmp r0, #0
	beq _022F9ACC
	mov r0, r4
	add r1, r4, #0x78
	mov r2, #0x800
	mov r3, #0x400
	bl GhiInitBuffer
_022F9ACC:
	cmp r0, #0
	beq _022F9AE8
	mov r2, #0x800
	mov r0, r4
	mov r3, r2
	add r1, r4, #0x9c
	bl GhiInitBuffer
_022F9AE8:
	cmp r0, #0
	beq _022F9B04
	mov r0, r4
	add r1, r4, #0xc0
	mov r2, #0x800
	mov r3, #0x400
	bl GhiInitBuffer
_022F9B04:
	cmp r0, #0
	bne _022F9B20
	mov r0, r4
	bl ghiFreeConnection
	bl ghiUnlock
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022F9B20:
	ldr r0, _022F9B3C ; =ov00_023289B0
	ldr r1, [r0, #4]
	add r1, r1, #1
	str r1, [r0, #4]
	bl ghiUnlock
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F9B3C: .word ov00_023289B0
	arm_func_end GhiNewConnection

	arm_func_start ghiFreeConnection
ghiFreeConnection: ; 0x022F9B40
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	movlt r0, #0
	ldmltia sp!, {r4, pc}
	ldr r0, _022F9C8C ; =ov00_023289B0
	ldr r0, [r0]
	cmp r1, r0
	movge r0, #0
	ldmgeia sp!, {r4, pc}
	bl ghiLock
	ldr r0, [r4, #0x14]
	bl gsifree__cfg
	ldr r0, [r4, #0x18]
	bl gsifree__cfg
	ldr r0, [r4, #0x24]
	bl gsifree__cfg
	ldr r0, [r4, #0x2c]
	bl gsifree__cfg
	ldr r0, [r4, #0x12c]
	bl gsifree__cfg
	ldr r0, [r4, #0x188]
	bl gsifree__cfg
	ldr r0, [r4, #0x4c]
	mvn r1, #0
	cmp r0, r1
	beq _022F9BD8
	mov r1, #2
	bl shutdown
	ldr r0, [r4, #0x4c]
	bl closesocket
_022F9BD8:
	add r0, r4, #0x54
	bl GhiFreeBuffer
	add r0, r4, #0x78
	bl GhiFreeBuffer
	add r0, r4, #0x9c
	bl GhiFreeBuffer
	add r0, r4, #0xc0
	bl GhiFreeBuffer
	add r0, r4, #0xe4
	bl GhiFreeBuffer
	ldr r0, [r4, #0x164]
	cmp r0, #0
	beq _022F9C14
	mov r0, r4
	bl GhiPostCleanupState
_022F9C14:
	ldr r0, [r4, #0x160]
	cmp r0, #0
	beq _022F9C3C
	bl GhiIsPostAutoFree
	cmp r0, #0
	beq _022F9C3C
	ldr r0, [r4, #0x160]
	bl ghiFreePost
	mov r0, #0
	str r0, [r4, #0x160]
_022F9C3C:
	ldr r0, [r4, #0x198]
	cmp r0, #0
	beq _022F9C68
	ldr r2, [r4, #0x1a4]
	cmp r2, #0
	beq _022F9C60
	mov r0, r4
	add r1, r4, #0x190
	blx r2
_022F9C60:
	mov r0, #0
	str r0, [r4, #0x198]
_022F9C68:
	mov r1, #0
	ldr r0, _022F9C8C ; =ov00_023289B0
	str r1, [r4]
	ldr r1, [r0, #4]
	sub r1, r1, #1
	str r1, [r0, #4]
	bl ghiUnlock
	mov r0, #1
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F9C8C: .word ov00_023289B0
	arm_func_end ghiFreeConnection

	arm_func_start ghiRequestToConnection
ghiRequestToConnection: ; 0x022F9C90
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl ghiLock
	cmp r4, #0
	blt _022F9CB4
	ldr r0, _022F9CE0 ; =ov00_023289B0
	ldr r1, [r0]
	cmp r4, r1
	blt _022F9CC0
_022F9CB4:
	bl ghiUnlock
	mov r0, #0
	ldmia sp!, {r4, pc}
_022F9CC0:
	ldr r0, [r0, #0xc]
	ldr r4, [r0, r4, lsl #2]
	ldr r0, [r4]
	cmp r0, #0
	moveq r4, #0
	bl ghiUnlock
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F9CE0: .word ov00_023289B0
	arm_func_end ghiRequestToConnection

