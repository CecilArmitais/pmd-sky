	.include "asm/macros.inc"
	.include "asm/include/os_os_irqTable.inc"

	.text

	arm_func_start OS_IrqDummy
OS_IrqDummy: ; 0x037FB638
	bx lr
	arm_func_end OS_IrqDummy

	arm_func_start OSi_IrqCallback
OSi_IrqCallback: ; 0x037FB63C
	stmdb sp!, {r3, r4, r5, lr}
	mov r1, #0xc
	mul r5, r0, r1
	ldr r2, _037FB6B4 ; =_03807610
	ldr r3, _037FB6B8 ; =_038074E0
	mov r4, r0, lsl #1
	ldr r1, [r2, r5]
	mov r0, #0
	ldrh r3, [r3, r4]
	mov r4, #1
	str r0, [r2, r5]
	cmp r1, #0
	mov r4, r4, lsl r3
	beq _037FB684
	ldr r0, _037FB6BC ; =_03807618
	ldr r0, [r0, r5]
	mov lr, pc
	bx r1
_037FB684:
	ldr r2, _037FB6C0 ; =0x0380FFF8
	ldr r0, _037FB6C4 ; =_03807614
	ldr r1, [r2]
	orr r1, r1, r4
	str r1, [r2]
	ldr r0, [r0, r5]
	cmp r0, #0
	bne _037FB6AC
	mov r0, r4
	bl OS_DisableIrqMask
_037FB6AC:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FB6B4: .word _03807610
_037FB6B8: .word _038074E0
_037FB6BC: .word _03807618
_037FB6C0: .word 0x0380FFF8
_037FB6C4: .word _03807614
	arm_func_end OSi_IrqCallback

	arm_func_start OSi_IrqDma0
OSi_IrqDma0: ; 0x037FB6C8
	ldr ip, _037FB6D4 ; =OSi_IrqCallback
	mov r0, #0
	bx ip
	.align 2, 0
_037FB6D4: .word OSi_IrqCallback
	arm_func_end OSi_IrqDma0

	arm_func_start OSi_IrqDma1
OSi_IrqDma1: ; 0x037FB6D8
	ldr ip, _037FB6E4 ; =OSi_IrqCallback
	mov r0, #1
	bx ip
	.align 2, 0
_037FB6E4: .word OSi_IrqCallback
	arm_func_end OSi_IrqDma1

	arm_func_start OSi_IrqDma2
OSi_IrqDma2: ; 0x037FB6E8
	ldr ip, _037FB6F4 ; =OSi_IrqCallback
	mov r0, #2
	bx ip
	.align 2, 0
_037FB6F4: .word OSi_IrqCallback
	arm_func_end OSi_IrqDma2

	arm_func_start OSi_IrqDma3
OSi_IrqDma3: ; 0x037FB6F8
	ldr ip, _037FB704 ; =OSi_IrqCallback
	mov r0, #3
	bx ip
	.align 2, 0
_037FB704: .word OSi_IrqCallback
	arm_func_end OSi_IrqDma3

	arm_func_start OSi_IrqTimer0
OSi_IrqTimer0: ; 0x037FB708
	ldr ip, _037FB714 ; =OSi_IrqCallback
	mov r0, #4
	bx ip
	.align 2, 0
_037FB714: .word OSi_IrqCallback
	arm_func_end OSi_IrqTimer0

	arm_func_start OSi_IrqTimer1
OSi_IrqTimer1: ; 0x037FB718
	ldr ip, _037FB724 ; =OSi_IrqCallback
	mov r0, #5
	bx ip
	.align 2, 0
_037FB724: .word OSi_IrqCallback
	arm_func_end OSi_IrqTimer1

	arm_func_start OSi_IrqTimer2
OSi_IrqTimer2: ; 0x037FB728
	ldr ip, _037FB734 ; =OSi_IrqCallback
	mov r0, #6
	bx ip
	.align 2, 0
_037FB734: .word OSi_IrqCallback
	arm_func_end OSi_IrqTimer2

	arm_func_start OSi_IrqTimer3
OSi_IrqTimer3: ; 0x037FB738
	ldr ip, _037FB744 ; =OSi_IrqCallback
	mov r0, #7
	bx ip
	.align 2, 0
_037FB744: .word OSi_IrqCallback
	arm_func_end OSi_IrqTimer3

	arm_func_start OSi_IrqVBlank
OSi_IrqVBlank: ; 0x037FB748
	stmdb sp!, {r3, lr}
	ldr r2, _037FB78C ; =0x027FFC3C
	ldr r0, _037FB790 ; =_03807610
	ldr r1, [r2]
	ldr r3, [r0, #0x60]
	add r0, r1, #1
	str r0, [r2]
	cmp r3, #0
	beq _037FB774
	mov lr, pc
	bx r3
_037FB774:
	ldr r1, _037FB794 ; =0x0380FFF8
	ldr r0, [r1]
	orr r0, r0, #1
	str r0, [r1]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FB78C: .word 0x027FFC3C
_037FB790: .word _03807610
_037FB794: .word 0x0380FFF8
	arm_func_end OSi_IrqVBlank
