	.include "asm/macros.inc"
	.include "asm/include/spi_pm_pmic.inc"

	.text

	arm_func_start PMi_SetControl
PMi_SetControl: ; 0x03804D40
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0
	bl PMi_GetRegister
	orr r1, r0, r4
	mov r0, #0
	bl PMi_SetRegister
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end PMi_SetControl

	arm_func_start PMi_ResetControl
PMi_ResetControl: ; 0x03804D64
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0
	bl PMi_GetRegister
	mvn r1, r4
	and r0, r0, r1
	and r1, r0, #0xff
	mov r0, #0
	bl PMi_SetRegister
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end PMi_ResetControl
