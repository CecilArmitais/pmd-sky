	.include "asm/macros.inc"
	.include "include/gpiOperation.inc"

	.text

	arm_func_start GpiAddOperation
GpiAddOperation: ; 0x0230703C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	mov r0, #0x24
	mov r7, r1
	mov r6, r2
	mov r5, r3
	ldr r4, [r8]
	bl gsimalloc__cfg
	cmp r0, #0
	bne _02307078
	ldr r1, _023070F0 ; =ov00_0231B788
	mov r0, r8
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_02307078:
	str r7, [r0]
	ldr r1, [sp, #0x18]
	str r6, [r0, #4]
	str r1, [r0, #8]
	mov r1, #0
	str r1, [r0, #0x14]
	cmp r7, #0
	moveq r1, #1
	streq r1, [r0, #0x18]
	beq _023070C0
	ldr r2, [r4, #0x234]
	add r1, r2, #1
	str r1, [r4, #0x234]
	str r2, [r0, #0x18]
	ldr r1, [r4, #0x234]
	cmp r1, #2
	movlt r1, #2
	strlt r1, [r4, #0x234]
_023070C0:
	mov r3, #0
	ldr r2, [sp, #0x1c]
	str r3, [r0, #0x1c]
	ldr r1, [sp, #0x20]
	str r2, [r0, #0xc]
	str r1, [r0, #0x10]
	ldr r1, [r4, #0x5c4]
	str r1, [r0, #0x20]
	str r0, [r4, #0x5c4]
	str r0, [r5]
	mov r0, r3
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_023070F0: .word ov00_0231B788
	arm_func_end GpiAddOperation

	arm_func_start GpiDestroyOperation
GpiDestroyOperation: ; 0x023070F4
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	ldr r1, [r4]
	ldr r2, [r0]
	cmp r1, #3
	bne _02307150
	ldr r0, [r2, #0x238]
	ldr r5, [r4, #4]
	sub r0, r0, #1
	str r0, [r2, #0x238]
	ldr r0, [r5, #4]
	mov r1, #2
	bl shutdown
	ldr r0, [r5, #4]
	bl closesocket
	ldr r0, [r5, #0x18]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r5, #0x18]
	ldr r0, [r5, #8]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r5, #8]
_02307150:
	ldr r0, [r4, #4]
	bl gsifree__cfg
	mov r1, #0
	mov r0, r4
	str r1, [r4, #4]
	bl gsifree__cfg
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GpiDestroyOperation

	arm_func_start gpiRemoveOperation
gpiRemoveOperation: ; 0x0230716C
	stmdb sp!, {r3, lr}
	ldr r3, [r0]
	mov ip, #0
	ldr r2, [r3, #0x5c4]
	cmp r2, #0
	ldmeqia sp!, {r3, pc}
_02307184:
	cmp r2, r1
	bne _023071A8
	cmp ip, #0
	ldreq r2, [r2, #0x20]
	streq r2, [r3, #0x5c4]
	ldrne r2, [r1, #0x20]
	strne r2, [ip, #0x20]
	bl GpiDestroyOperation
	ldmia sp!, {r3, pc}
_023071A8:
	mov ip, r2
	ldr r2, [r2, #0x20]
	cmp r2, #0
	bne _02307184
	ldmia sp!, {r3, pc}
	arm_func_end gpiRemoveOperation

	arm_func_start GpiFindOperationByID
GpiFindOperationByID: ; 0x023071BC
	ldr r0, [r0]
	ldr r3, [r0, #0x5c4]
	cmp r3, #0
	beq _023071F4
_023071CC:
	ldr r0, [r3, #0x18]
	cmp r0, r2
	bne _023071E8
	cmp r1, #0
	strne r3, [r1]
	mov r0, #1
	bx lr
_023071E8:
	ldr r3, [r3, #0x20]
	cmp r3, #0
	bne _023071CC
_023071F4:
	cmp r1, #0
	movne r0, #0
	strne r0, [r1]
	mov r0, #0
	bx lr
	arm_func_end GpiFindOperationByID

