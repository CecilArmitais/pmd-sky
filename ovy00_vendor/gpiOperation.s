	.include "asm/macros.inc"
	.include "include/gpiOperation.inc"

	.text

	arm_func_start gpiFailedOpCallback
gpiFailedOpCallback: ; 0x02306C84
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r6, r1
	ldr r2, [r6, #0xc]
	ldr r1, [r6, #0x10]
	mov r7, r0
	str r2, [sp, #8]
	str r1, [sp, #0xc]
	cmp r2, #0
	ldr r4, [r7]
	beq _02307028
	ldr r0, [r6]
	cmp r0, #6
	addls pc, pc, r0, lsl #2
	b _02307028
_02306CC0: ; jump table
	b _02306CDC ; case 0
	b _02306D68 ; case 1
	b _02306E60 ; case 2
	b _02306ECC ; case 3
	b _02306F54 ; case 4
	b _02306DE4 ; case 5
	b _02306FC0 ; case 6
_02306CDC:
	mov r0, #0x20
	bl gsimalloc
	movs r5, r0
	bne _02306D04
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306D04:
	mov r1, #0
	mov r2, #0x20
	bl memset
	ldr r1, [r6, #0x1c]
	ldr r0, _02307038 ; =0x00000201
	str r1, [r5]
	ldr r1, [r4, #0x5b8]
	cmp r1, r0
	bne _02306D38
	ldr r1, [r4, #0x1a0]
	mov r0, #0
	str r1, [r5, #4]
	str r0, [r4, #0x1a0]
_02306D38:
	add r1, sp, #8
	mov r0, r7
	mov r3, r5
	str r6, [sp]
	mov r2, #0
	str r2, [sp, #4]
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306D68:
	mov r0, #8
	bl gsimalloc
	movs r3, r0
	bne _02306D90
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306D90:
	mov r2, #0
	strb r2, [r3]
	strb r2, [r3, #1]
	strb r2, [r3, #2]
	strb r2, [r3, #3]
	strb r2, [r3, #4]
	strb r2, [r3, #5]
	strb r2, [r3, #6]
	strb r2, [r3, #7]
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r3]
	str r6, [sp]
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306DE4:
	mov r0, #8
	bl gsimalloc
	movs r3, r0
	bne _02306E0C
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306E0C:
	mov r2, #0
	strb r2, [r3]
	strb r2, [r3, #1]
	strb r2, [r3, #2]
	strb r2, [r3, #3]
	strb r2, [r3, #4]
	strb r2, [r3, #5]
	strb r2, [r3, #6]
	strb r2, [r3, #7]
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r3]
	str r6, [sp]
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306E60:
	mov r0, #0x204
	bl gsimalloc
	movs r4, r0
	bne _02306E88
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306E88:
	mov r1, #0
	mov r2, #0x204
	bl memset
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r4]
	mov r0, r7
	mov r3, r4
	str r6, [sp]
	mov r2, #0
	str r2, [sp, #4]
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306ECC:
	mov r0, #0x10
	bl gsimalloc
	movs r3, r0
	bne _02306EF4
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306EF4:
	mov r2, r3
	mov r1, #4
	mov r0, #0
_02306F00:
	strb r0, [r2]
	strb r0, [r2, #1]
	strb r0, [r2, #2]
	strb r0, [r2, #3]
	add r2, r2, #4
	subs r1, r1, #1
	bne _02306F00
	ldr r0, [r6, #0x1c]
	mov r2, #0
	str r0, [r3]
	str r2, [r3, #0xc]
	str r6, [sp]
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306F54:
	mov r0, #4
	bl gsimalloc
	movs r3, r0
	bne _02306F7C
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306F7C:
	mov r2, #0
	strb r2, [r3]
	strb r2, [r3, #1]
	strb r2, [r3, #2]
	strb r2, [r3, #3]
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r3]
	str r6, [sp]
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306FC0:
	mov r0, #4
	bl gsimalloc
	movs r3, r0
	bne _02306FE8
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306FE8:
	mov r2, #0
	strb r2, [r3]
	strb r2, [r3, #1]
	strb r2, [r3, #2]
	strb r2, [r3, #3]
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r3]
	str r6, [sp]
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
_02307028:
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02307034: .word ov00_0231B788
_02307038: .word 0x00000201
	arm_func_end gpiFailedOpCallback

	arm_func_start gpiAddOperation
gpiAddOperation: ; 0x0230703C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	mov r0, #0x24
	mov r7, r1
	mov r6, r2
	mov r5, r3
	ldr r4, [r8]
	bl gsimalloc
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
	arm_func_end gpiAddOperation

	arm_func_start gpiDestroyOperation
gpiDestroyOperation: ; 0x023070F4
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
	bl gsifree
	mov r0, #0
	str r0, [r5, #0x18]
	ldr r0, [r5, #8]
	bl gsifree
	mov r0, #0
	str r0, [r5, #8]
_02307150:
	ldr r0, [r4, #4]
	bl gsifree
	mov r1, #0
	mov r0, r4
	str r1, [r4, #4]
	bl gsifree
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gpiDestroyOperation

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
	bl gpiDestroyOperation
	ldmia sp!, {r3, pc}
_023071A8:
	mov ip, r2
	ldr r2, [r2, #0x20]
	cmp r2, #0
	bne _02307184
	ldmia sp!, {r3, pc}
	arm_func_end gpiRemoveOperation

	arm_func_start gpiFindOperationByID
gpiFindOperationByID: ; 0x023071BC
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
	arm_func_end gpiFindOperationByID

	arm_func_start gpiOperationsAreBlocking
gpiOperationsAreBlocking: ; 0x02307208
	ldr r0, [r0]
	ldr r1, [r0, #0x5c4]
	cmp r1, #0
	beq _0230723C
_02307218:
	ldr r0, [r1, #8]
	cmp r0, #0
	ldrne r0, [r1]
	cmpne r0, #3
	movne r0, #1
	bxne lr
	ldr r1, [r1, #0x20]
	cmp r1, #0
	bne _02307218
_0230723C:
	mov r0, #0
	bx lr
	arm_func_end gpiOperationsAreBlocking

	arm_func_start gpiProcessOperation
gpiProcessOperation: ; 0x02307244
	stmdb sp!, {r4, lr}
	mov r4, r1
	ldr r3, [r4]
	mov ip, #0
	cmp r3, #6
	addls pc, pc, r3, lsl #2
	b _023072C0
_02307260: ; jump table
	b _0230727C ; case 0
	b _02307288 ; case 1
	b _023072A0 ; case 2
	b _023072C0 ; case 3
	b _023072AC ; case 4
	b _02307294 ; case 5
	b _023072B8 ; case 6
_0230727C:
	bl gpiProcessConnect
	mov ip, r0
	b _023072C0
_02307288:
	bl gpiProcessNewProfile
	mov ip, r0
	b _023072C0
_02307294:
	bl gpiProcessDeleteProfle
	mov ip, r0
	b _023072C0
_023072A0:
	bl gpiProcessGetInfo
	mov ip, r0
	b _023072C0
_023072AC:
	bl gpiProcessRegisterUniqueNick
	mov ip, r0
	b _023072C0
_023072B8:
	bl gpiProcessRegisterCdKey
	mov ip, r0
_023072C0:
	cmp ip, #0
	strne ip, [r4, #0x1c]
	mov r0, ip
	ldmia sp!, {r4, pc}
	arm_func_end gpiProcessOperation
