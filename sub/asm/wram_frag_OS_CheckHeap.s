	.include "asm/macros.inc"
	.include "asm/include/wram_frag_OS_CheckHeap.inc"

	.text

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
