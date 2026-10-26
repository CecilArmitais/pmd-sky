	.include "asm/macros.inc"
	.include "include/ghttpCommon.inc"

	.text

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

	arm_func_start ghiDecryptReceivedData
ghiDecryptReceivedData: ; 0x022F94EC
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
	bl ghiResizeBuffer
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
	bl ghiResetBuffer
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
	arm_func_end ghiDecryptReceivedData

	arm_func_start ghiDoReceive
ghiDoReceive: ; 0x022F962C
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
	bl recv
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
	arm_func_end ghiDoReceive

	arm_func_start ghiDoSend
ghiDoSend: ; 0x022F9734
	stmdb sp!, {r4, lr}
	mov r4, r0
	cmp r1, #0
	cmpne r2, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0x4c]
	mov r3, #0
	bl send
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
	arm_func_end ghiDoSend

	arm_func_start ghiTrySendThenBuffer
ghiTrySendThenBuffer: ; 0x022F97C8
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
	bl ghiEncryptDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r0, r6
	bl ghiSendBufferedData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r1, [r6, #0x64]
	ldr r0, [r6, #0x60]
	cmp r1, r0
	movlt r0, #2
	ldmltia sp!, {r4, r5, r6, pc}
	add r0, r6, #0x54
	bl ghiResetBuffer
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
	bl ghiDoSend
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
	arm_func_end ghiTrySendThenBuffer
