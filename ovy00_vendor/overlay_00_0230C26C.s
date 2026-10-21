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

	arm_func_start value_for_key
value_for_key: ; 0x0230C4C4
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x100
	ldr lr, _0230C588 ; =ov00_02318660
	add ip, sp, #0
	mov r4, r0
	mov r3, #0x80
_0230C4DC:
	ldrb r2, [lr]
	ldrb r0, [lr, #1]
	add lr, lr, #2
	strb r2, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	subs r3, r3, #1
	bne _0230C4DC
	ldr r2, _0230C58C ; =ov00_023289E8
	add r0, sp, #0
	ldr r3, [r2, #0x20]
	eor r3, r3, #1
	str r3, [r2, #0x20]
	bl strcat
	ldr r1, _0230C590 ; =ov00_0231BE4C
	add r0, sp, #0
	bl strcat
	add r1, sp, #0
	mov r0, r4
	bl strstr
	movs r4, r0
	addeq sp, sp, #0x100
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	add r0, sp, #0
	bl strlen
	ldr r1, _0230C58C ; =ov00_023289E8
	ldr r2, _0230C594 ; =ov00_02328C18
	ldr r1, [r1, #0x20]
	add r3, r4, r0
	add r0, r2, r1, lsl #8
	mov r2, r0
	b _0230C568
_0230C560:
	ldrsb r1, [r3], #1
	strb r1, [r2], #1
_0230C568:
	ldrsb r1, [r3]
	cmp r1, #0
	cmpne r1, #0x5c
	bne _0230C560
	mov r1, #0
	strb r1, [r2]
	add sp, sp, #0x100
	ldmia sp!, {r4, pc}
	.align 2, 0
_0230C588: .word ov00_02318660
_0230C58C: .word ov00_023289E8
_0230C590: .word ov00_0231BE4C
_0230C594: .word ov00_02328C18
	arm_func_end value_for_key

