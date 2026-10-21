	.include "asm/macros.inc"
	.include "include/overlay_00_0230C26C.inc"

	.text

	arm_func_start DoFind
DoFind: ; 0x0230C26C
	stmdb sp!, {lr}
	sub sp, sp, #0x14
	cmp r0, #0
	ldreq r0, _0230C298 ; =ov00_023289D8
	str r1, [sp]
	ldreq r0, [r0]
	add r1, sp, #0
	ldr r0, [r0]
	bl TableLookup
	add sp, sp, #0x14
	ldmia sp!, {pc}
	.align 2, 0
_0230C298: .word ov00_023289D8
	arm_func_end DoFind

	arm_func_start CloseStatsConnection
CloseStatsConnection: ; 0x0230C29C
	stmdb sp!, {r3, lr}
	ldr r0, _0230C304 ; =ov00_0231BDDC
	mvn r1, #0
	ldr r0, [r0, #4]
	cmp r0, r1
	beq _0230C2C8
	mov r1, #2
	bl shutdown
	ldr r0, _0230C304 ; =ov00_0231BDDC
	ldr r0, [r0, #4]
	bl closesocket
_0230C2C8:
	ldr r0, _0230C304 ; =ov00_0231BDDC
	mvn r1, #0
	str r1, [r0, #4]
	bl ClosePendingCallbacks
	ldr r0, _0230C308 ; =ov00_023289E8
	ldr r0, [r0, #0x28]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl gsifree__cfg
	ldr r0, _0230C308 ; =ov00_023289E8
	mov r1, #0
	str r1, [r0, #0x28]
	str r1, [r0, #0x18]
	str r1, [r0, #8]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0230C304: .word ov00_0231BDDC
_0230C308: .word ov00_023289E8
	arm_func_end CloseStatsConnection

	arm_func_start IsStatsConnected
IsStatsConnected: ; 0x0230C30C
	ldr r1, _0230C328 ; =ov00_0231BDDC
	mvn r0, #0
	ldr r1, [r1, #4]
	cmp r1, r0
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_0230C328: .word ov00_0231BDDC
	arm_func_end IsStatsConnected

	arm_func_start PersistThink
PersistThink: ; 0x0230C32C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r0, _0230C474 ; =ov00_0231BDDC
	mvn r1, #0
	ldr r0, [r0, #4]
	cmp r0, r1
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, _0230C478 ; =ov00_023289E8
	ldr r1, [r1, #0x2c]
	cmp r1, #5
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	bl SocketReadable
	cmp r0, #0
	beq _0230C458
	mov r7, #0
	ldr sl, _0230C478 ; =ov00_023289E8
	ldr sb, _0230C474 ; =ov00_0231BDDC
	mov r8, #0x100
	mov r6, r7
	mov r4, r7
_0230C380:
	ldr r1, [sl, #0x18]
	ldr r0, [sl, #8]
	sub r0, r1, r0
	cmp r0, #0x80
	bge _0230C3C4
	cmp r1, #0x100
	strlt r8, [sl, #0x18]
	movge r0, r1, lsl #1
	strge r0, [sl, #0x18]
	ldr r1, [sl, #0x18]
	ldr r0, [sl, #0x28]
	add r1, r1, #1
	bl gsirealloc
	str r0, [sl, #0x28]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0230C3C4:
	ldr r5, [sl, #8]
	ldr r1, [sl, #0x28]
	ldr r2, [sl, #0x18]
	ldr r0, [sb, #4]
	mov r3, r7
	add r1, r1, r5
	sub r2, r2, r5
	bl SocketRecv
	cmp r0, #0
	bgt _0230C3F8
	bl CloseStatsConnection
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0230C3F8:
	ldr r1, [sl, #8]
	add r1, r1, r0
	str r1, [sl, #8]
	ldr r0, [sl, #0x28]
	strb r6, [r0, r1]
	ldr r0, [sl, #0x28]
	ldr r1, [sl, #8]
	bl ProcessInBuffer
	ldr r1, [sl, #8]
	mov r5, r0
	cmp r5, r1
	streq r4, [sl, #8]
	beq _0230C448
	ldr r0, [sl, #0x28]
	sub r2, r1, r5
	add r1, r0, r5
	bl memmove
	ldr r0, [sl, #8]
	sub r0, r0, r5
	str r0, [sl, #8]
_0230C448:
	ldr r0, [sb, #4]
	bl SocketReadable
	cmp r0, #0
	bne _0230C380
_0230C458:
	ldr r1, _0230C474 ; =ov00_0231BDDC
	mvn r0, #0
	ldr r1, [r1, #4]
	cmp r1, r0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_0230C474: .word ov00_0231BDDC
_0230C478: .word ov00_023289E8
	arm_func_end PersistThink

	arm_func_start xcode_buf
xcode_buf: ; 0x0230C47C
	stmdb sp!, {r4, lr}
	ldr r2, _0230C4C0 ; =ov00_0231BDDC
	cmp r1, #0
	ldr r4, [r2]
	mov lr, #0
	ldmleia sp!, {r4, pc}
_0230C494:
	ldrsb ip, [r0, lr]
	ldrsb r3, [r4]
	eor r3, ip, r3
	strb r3, [r0, lr]
	ldrsb r3, [r4, #1]!
	add lr, lr, #1
	cmp r3, #0
	ldreq r4, [r2]
	cmp lr, r1
	blt _0230C494
	ldmia sp!, {r4, pc}
	.align 2, 0
_0230C4C0: .word ov00_0231BDDC
	arm_func_end xcode_buf

