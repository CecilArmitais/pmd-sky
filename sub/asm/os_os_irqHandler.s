	.include "asm/macros.inc"
	.include "asm/include/os_os_irqHandler.inc"

	.text

	arm_func_start OS_IrqHandler
OS_IrqHandler: ; 0x037FB488
	stmdb sp!, {lr}
	mov ip, #0x4000000
	add ip, ip, #0x210
	ldr r1, [ip, #-8]
	cmp r1, #0
	beq _037FB4A4
	b _037FB4A8
_037FB4A4:
	ldmia sp!, {pc}
_037FB4A8:
	ldmia ip, {r1, r2}
	ands r1, r1, r2
	beq _037FB4B8
	b _037FB4BC
_037FB4B8:
	ldmia sp!, {pc}
_037FB4BC:
	mov r3, #1
	mov r0, #0
_037FB4C4:
	ands r2, r1, r3, lsl r0
	beq _037FB4D0
	b _037FB4D4
_037FB4D0:
	add r0, r0, #1
_037FB4D4:
	beq _037FB4C4
	str r2, [ip, #4]
	ldr r1, _037FB4EC ; =_038074F4
	ldr r0, [r1, r0, lsl #2]
	ldr lr, _037FB4F0 ; =OS_IrqHandler_ThreadSwitch
	bx r0
	.align 2, 0
_037FB4EC: .word _038074F4
_037FB4F0: .word OS_IrqHandler_ThreadSwitch
	arm_func_end OS_IrqHandler

	arm_func_start OS_IrqHandler_ThreadSwitch
OS_IrqHandler_ThreadSwitch: ; 0x037FB4F4
	ldr ip, _037FB630 ; =_03807608
	mov r3, #0
	ldr ip, [ip]
	mov r2, #1
	cmp ip, #0
	beq _037FB544
_037FB50C:
	str r2, [ip, #0x48]
	str r3, [ip, #0x5c]
	str r3, [ip, #0x60]
	ldr r0, [ip, #0x64]
	str r3, [ip, #0x64]
	mov ip, r0
	cmp ip, #0
	bne _037FB50C
	ldr ip, _037FB630 ; =_03807608
	str r3, [ip]
	str r3, [ip, #4]
	ldr ip, _037FB634 ; =OSi_ThreadInfo
	mov r1, #1
	strh r1, [ip]
_037FB544:
	ldr ip, _037FB634 ; =OSi_ThreadInfo
	ldrh r1, [ip]
	cmp r1, #0
	beq _037FB558
	b _037FB55C
_037FB558:
	ldr pc, [sp], #0x4
_037FB55C:
	mov r1, #0
	strh r1, [ip]
	mov r3, #0xd2
	msr cpsr_c, r3
	add r2, ip, #8
	ldr r1, [r2]
_037FB574:
	cmp r1, #0
	bne _037FB580
	b _037FB584
_037FB580:
	ldrh r0, [r1, #0x48]
_037FB584:
	bne _037FB58C
	b _037FB590
_037FB58C:
	cmp r0, #1
_037FB590:
	bne _037FB598
	b _037FB59C
_037FB598:
	ldr r1, [r1, #0x4c]
_037FB59C:
	bne _037FB574
	cmp r1, #0
	bne _037FB5B4
_037FB5A8:
	mov r3, #0x92
	msr cpsr_c, r3
	ldr pc, [sp], #0x4
_037FB5B4:
	ldr r0, [ip, #4]
	cmp r1, r0
	beq _037FB5A8
	ldr r3, [ip, #0xc]
	cmp r3, #0
	beq _037FB5DC
	stmdb sp!, {r0, r1, ip}
	mov lr, pc
	bx r3
_037FB5D8:
	ldmia sp!, {r0, r1, ip}
_037FB5DC:
	str r1, [ip, #4]
	mrs r2, spsr
	str r2, [r0, #0]!
	ldmib sp!, {r2, r3}
	stmib r0!, {r2, r3}
	ldmib sp!, {r2, r3, ip, lr}
	stmib r0!, {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, sp, lr} ^
	stmib r0!, {lr}
	mov r3, #0xd3
	msr cpsr_c, r3
	stmib r0!, {sp}
	ldr sp, [r1, #0x44]
	mov r3, #0xd2
	msr cpsr_c, r3
	ldr r2, [r1, #0]!
	msr spsr_fc, r2
	ldr lr, [r1, #0x40]
	ldmib r1, {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, sp, lr} ^
	mov r0, r0
	stmda sp!, {r0, r1, r2, r3, ip, lr}
	ldmia sp!, {pc}
	.align 2, 0
_037FB630: .word _03807608
_037FB634: .word OSi_ThreadInfo
	arm_func_end OS_IrqHandler_ThreadSwitch
