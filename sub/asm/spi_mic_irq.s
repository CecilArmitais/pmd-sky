	.include "asm/macros.inc"
	.include "asm/include/spi_mic_irq.inc"

	.text

	arm_func_start MIC_SetIrqFunction
MIC_SetIrqFunction: ; 0x03805D98
	ldr r2, _03805DBC ; =OS_IRQTable
	mov r3, #0
_03805DA0:
	tst r0, #1
	strne r1, [r2, r3, lsl #2]
	add r3, r3, #1
	cmp r3, #0x19
	mov r0, r0, lsr #1
	blt _03805DA0
	bx lr
	.align 2, 0
_03805DBC: .word OS_IRQTable
	arm_func_end MIC_SetIrqFunction

	arm_func_start MIC_EnableMultipleInterrupt
MIC_EnableMultipleInterrupt: ; 0x03805DC0
	stmdb sp!, {r3, lr}
	ldr r3, _03805E14 ; =0x0380FFFC
	ldr r0, _03805E18 ; =sub_03805E64
	ldr r2, [r3]
	cmp r2, r0
	beq _03805E0C
	ldr r0, _03805E1C ; =_0380B24C
	mov r1, #0
	str r1, [r0]
	sub r1, r3, #0x17c
	str r1, [r0, #4]
	mov r1, #0x40
	str r1, [r0, #8]
	str r2, [r0, #0xc]
	bl OS_DisableInterrupts
	ldr r2, _03805E18 ; =sub_03805E64
	ldr r1, _03805E14 ; =0x0380FFFC
	str r2, [r1]
	bl OS_RestoreInterrupts
_03805E0C:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03805E14: .word 0x0380FFFC
_03805E18: .word sub_03805E64
_03805E1C: .word _0380B24C
	arm_func_end MIC_EnableMultipleInterrupt

	arm_func_start MIC_DisableMultipleInterrupt
MIC_DisableMultipleInterrupt: ; 0x03805E20
	stmdb sp!, {r3, lr}
	ldr r1, _03805E58 ; =0x0380FFFC
	ldr r0, _03805E5C ; =sub_03805E64
	ldr r1, [r1]
	cmp r1, r0
	bne _03805E50
	bl OS_DisableInterrupts
	ldr r1, _03805E60 ; =_0380B24C
	ldr r2, _03805E58 ; =0x0380FFFC
	ldr r1, [r1, #0xc]
	str r1, [r2]
	bl OS_RestoreInterrupts
_03805E50:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03805E58: .word 0x0380FFFC
_03805E5C: .word sub_03805E64
_03805E60: .word _0380B24C
	arm_func_end MIC_DisableMultipleInterrupt
