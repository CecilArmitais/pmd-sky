	.include "asm/macros.inc"
	.include "asm/include/os_os_alloc.inc"

	.text

	arm_func_start DLExtract
DLExtract: ; 0x037FCBA4
	ldr r3, [r1, #4]
	cmp r3, #0
	ldrne r2, [r1]
	strne r2, [r3]
	ldr r2, [r1]
	cmp r2, #0
	ldreq r0, [r1, #4]
	ldrne r1, [r1, #4]
	strne r1, [r2, #4]
	bx lr
	arm_func_end DLExtract

	arm_func_start DLInsert
DLInsert: ; 0x037FCBCC
	stmdb sp!, {r3, lr}
	mov lr, r0
	mov ip, #0
	b _037FCBEC
_037FCBDC:
	cmp r1, lr
	bls _037FCBF4
	mov ip, lr
	ldr lr, [lr, #4]
_037FCBEC:
	cmp lr, #0
	bne _037FCBDC
_037FCBF4:
	stmia r1, {ip, lr}
	cmp lr, #0
	beq _037FCC30
	str r1, [lr]
	ldr r3, [r1, #8]
	add r2, r1, r3
	cmp r2, lr
	bne _037FCC30
	ldr r2, [lr, #8]
	add r2, r3, r2
	str r2, [r1, #8]
	ldr lr, [lr, #4]
	str lr, [r1, #4]
	cmp lr, #0
	strne r1, [lr]
_037FCC30:
	cmp ip, #0
	beq _037FCC68
	str r1, [ip, #4]
	ldr r2, [ip, #8]
	add r3, ip, r2
	cmp r3, r1
	bne _037FCC6C
	ldr r1, [r1, #8]
	cmp lr, #0
	add r1, r2, r1
	str r1, [ip, #8]
	str lr, [ip, #4]
	strne ip, [lr]
	b _037FCC6C
_037FCC68:
	mov r0, r1
_037FCC6C:
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end DLInsert

	arm_func_start OS_AllocFromHeap
OS_AllocFromHeap: ; 0x037FCC74
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	mov r5, r1
	mov r7, r2
	bl OS_DisableInterrupts
	ldr r1, _037FCD80 ; =_03807800
	mov r6, r0
	ldr r1, [r1, r4, lsl #2]
	cmp r1, #0
	bne _037FCCA8
	bl OS_RestoreInterrupts
	mov r0, #0
	b _037FCD78
_037FCCA8:
	cmp r5, #0
	ldrlt r5, [r1]
	ldr r1, [r1, #0x10]
	mov r0, #0xc
	mla r4, r5, r0, r1
	ldr r0, [r4, #4]
	add r1, r7, #0x3f
	mov r5, r0
	bic r7, r1, #0x1f
	b _037FCCE0
_037FCCD0:
	ldr r1, [r5, #8]
	cmp r7, r1
	ble _037FCCE8
	ldr r5, [r5, #4]
_037FCCE0:
	cmp r5, #0
	bne _037FCCD0
_037FCCE8:
	cmp r5, #0
	bne _037FCD00
	mov r0, r6
	bl OS_RestoreInterrupts
	mov r0, #0
	b _037FCD78
_037FCD00:
	ldr r1, [r5, #8]
	sub r1, r1, r7
	cmp r1, #0x40
	bhs _037FCD20
	mov r1, r5
	bl DLExtract
	str r0, [r4, #4]
	b _037FCD54
_037FCD20:
	str r7, [r5, #8]
	add r2, r5, r7
	str r1, [r2, #8]
	ldr r0, [r5]
	str r0, [r5, r7]
	ldr r0, [r5, #4]
	str r0, [r2, #4]
	cmp r0, #0
	strne r2, [r0]
	ldr r0, [r2]
	cmp r0, #0
	strne r2, [r0, #4]
	streq r2, [r4, #4]
_037FCD54:
	ldr r1, [r4, #8]
	mov r0, #0
	stmia r5, {r0, r1}
	cmp r1, #0
	strne r5, [r1]
	mov r0, r6
	str r5, [r4, #8]
	bl OS_RestoreInterrupts
	add r0, r5, #0x20
_037FCD78:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_037FCD80: .word _03807800
	arm_func_end OS_AllocFromHeap

	arm_func_start OS_FreeToHeap
OS_FreeToHeap: ; 0x037FCD84
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	bl OS_DisableInterrupts
	ldr r1, _037FCDEC ; =_03807800
	mov r4, r0
	ldr r0, [r1, r7, lsl #2]
	cmp r6, #0
	ldrlt r6, [r0]
	ldr r1, [r0, #0x10]
	mov r0, #0xc
	mla r7, r6, r0, r1
	sub r5, r5, #0x20
	ldr r0, [r7, #8]
	mov r1, r5
	bl DLExtract
	str r0, [r7, #8]
	ldr r0, [r7, #4]
	mov r1, r5
	bl DLInsert
	str r0, [r7, #4]
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_037FCDEC: .word _03807800
	arm_func_end OS_FreeToHeap

	arm_func_start OS_SetCurrentHeap
OS_SetCurrentHeap: ; 0x037FCDF0
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	mov r5, r1
	bl OS_DisableInterrupts
	ldr r1, _037FCE20 ; =_03807800
	ldr r1, [r1, r4, lsl #2]
	ldr r4, [r1]
	str r5, [r1]
	bl OS_RestoreInterrupts
	mov r0, r4
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FCE20: .word _03807800
	arm_func_end OS_SetCurrentHeap

	arm_func_start OS_InitAlloc
OS_InitAlloc: ; 0x037FCE24
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r5, r1
	mov r4, r2
	mov r6, r3
	bl OS_DisableInterrupts
	ldr r2, _037FCEC8 ; =_03807800
	mov r1, #0xc
	str r5, [r2, r7, lsl #2]
	add r2, r5, #0x14
	str r2, [r5, #0x10]
	mov r7, #0
	mul r1, r6, r1
	str r6, [r5, #4]
	mvn lr, #0
	mov ip, r7
	mov r2, #0xc
	b _037FCE88
_037FCE6C:
	mul r3, r7, r2
	ldr r6, [r5, #0x10]
	add r7, r7, #1
	str lr, [r6, r3]
	add r3, r6, r3
	str ip, [r3, #8]
	str ip, [r3, #4]
_037FCE88:
	ldr r3, [r5, #4]
	cmp r7, r3
	blt _037FCE6C
	mvn r2, #0
	str r2, [r5]
	ldr r3, [r5, #0x10]
	bic r2, r4, #0x1f
	add r1, r3, r1
	add r1, r1, #0x1f
	bic r1, r1, #0x1f
	str r1, [r5, #8]
	str r2, [r5, #0xc]
	bl OS_RestoreInterrupts
	ldr r0, [r5, #8]
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_037FCEC8: .word _03807800
	arm_func_end OS_InitAlloc

	arm_func_start OS_CreateHeap
OS_CreateHeap: ; 0x037FCECC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	mov r6, r1
	mov r5, r2
	bl OS_DisableInterrupts
	ldr r2, _037FCF68 ; =_03807800
	add r1, r6, #0x1f
	ldr lr, [r2, r4, lsl #2]
	bic r6, r1, #0x1f
	ldr r7, [lr, #4]
	bic r5, r5, #0x1f
	mov r4, #0
	mov r1, #0xc
	b _037FCF50
_037FCF04:
	mul r3, r4, r1
	ldr ip, [lr, #0x10]
	ldr r2, [ip, r3]
	add r3, ip, r3
	cmp r2, #0
	bge _037FCF4C
	sub r1, r5, r6
	str r1, [r3]
	mov r2, #0
	str r2, [r6]
	str r2, [r6, #4]
	ldr r1, [r3]
	str r1, [r6, #8]
	str r6, [r3, #4]
	str r2, [r3, #8]
	bl OS_RestoreInterrupts
	mov r0, r4
	b _037FCF60
_037FCF4C:
	add r4, r4, #1
_037FCF50:
	cmp r4, r7
	blt _037FCF04
	bl OS_RestoreInterrupts
	mvn r0, #0
_037FCF60:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_037FCF68: .word _03807800
	arm_func_end OS_CreateHeap

	arm_func_start OS_CheckHeap
OS_CheckHeap: ; 0x037FCF6C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r4, #0
	mov r8, r0
	mov r7, r1
	mov r5, r4
	sub r6, r4, #1
	bl OS_DisableInterrupts
	ldr r1, _037FD108 ; =_03807800
	mvn r2, #0
	ldr r1, [r1, r8, lsl #2]
	cmp r7, r2
	ldr ip, [r1, #0x10]
	ldreq r7, [r1]
	cmp ip, #0
	beq _037FD0F8
	cmp r7, #0
	blt _037FD0F8
	ldr r2, [r1, #4]
	cmp r7, r2
	bge _037FD0F8
	mov r2, #0xc
	mul r3, r7, r2
	ldr r2, [ip, r3]
	add r7, ip, r3
	cmp r2, #0
	blt _037FD0F8
	ldr ip, [r7, #8]
	cmp ip, #0
	ldrne r3, [ip]
	cmpne r3, #0
	bne _037FD0F8
	b _037FD04C
_037FCFEC:
	ldr r3, [r1, #8]
	cmp r3, ip
	bhi _037FD0F8
	ldr r3, [r1, #0xc]
	cmp ip, r3
	bhs _037FD0F8
	tst ip, #0x1f
	bne _037FD0F8
	ldr lr, [ip, #4]
	cmp lr, #0
	ldrne r3, [lr]
	cmpne r3, ip
	bne _037FD0F8
	ldr r3, [ip, #8]
	cmp r3, #0x40
	blo _037FD0F8
	tst r3, #0x1f
	bne _037FD0F8
	add r4, r4, r3
	cmp r4, #0
	ble _037FD0F8
	cmp r4, r2
	bgt _037FD0F8
	mov ip, lr
_037FD04C:
	cmp ip, #0
	bne _037FCFEC
	ldr lr, [r7, #4]
	cmp lr, #0
	ldrne r3, [lr]
	cmpne r3, #0
	bne _037FD0F8
	b _037FD0E8
_037FD06C:
	ldr r3, [r1, #8]
	cmp r3, lr
	bhi _037FD0F8
	ldr r3, [r1, #0xc]
	cmp lr, r3
	bhs _037FD0F8
	tst lr, #0x1f
	bne _037FD0F8
	ldr r7, [lr, #4]
	cmp r7, #0
	ldrne r3, [r7]
	cmpne r3, lr
	bne _037FD0F8
	ldr ip, [lr, #8]
	cmp ip, #0x40
	blo _037FD0F8
	tst ip, #0x1f
	bne _037FD0F8
	cmp r7, #0
	beq _037FD0C8
	add r3, lr, ip
	cmp r3, r7
	bhs _037FD0F8
_037FD0C8:
	add r4, r4, ip
	sub r3, ip, #0x20
	cmp r4, #0
	add r5, r5, r3
	ble _037FD0F8
	cmp r4, r2
	bgt _037FD0F8
	mov lr, r7
_037FD0E8:
	cmp lr, #0
	bne _037FD06C
	cmp r4, r2
	moveq r6, r5
_037FD0F8:
	bl OS_RestoreInterrupts
	mov r0, r6
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_037FD108: .word _03807800
	arm_func_end OS_CheckHeap
