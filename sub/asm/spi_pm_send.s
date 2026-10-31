	.include "asm/macros.inc"
	.include "asm/include/spi_pm_send.inc"

	.text

	arm_func_start PMi_SendPxiCommand
PMi_SendPxiCommand: ; 0x03804C0C
	stmdb sp!, {r4, r5, r6, lr}
	and r1, r1, #0x3f0000
	and r3, r0, #0x3c00000
	mov r1, r1, lsl #0x10
	mov r0, r2, lsl #0x10
	orr r1, r1, r3, lsl #22
	orr r6, r1, r0, lsr #16
	mov r5, #8
	mov r4, #0
_03804C30:
	mov r0, r5
	mov r1, r6
	mov r2, r4
	bl PXI_SendWordByFifo
	cmp r0, #0
	bne _03804C30
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	arm_func_end PMi_SendPxiCommand
