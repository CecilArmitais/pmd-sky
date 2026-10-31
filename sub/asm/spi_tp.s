	.include "asm/macros.inc"
	.include "asm/include/spi_tp.inc"

	.text

	arm_func_start TpVAlarmHandler
TpVAlarmHandler: ; 0x0380433C
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	mov r3, r4
	mov r0, #0
	mov r1, #0x10
	mov r2, #1
	bl SPIi_SetEntry
	cmp r0, #0
	bne _03804394
	ldr r0, [sp]
	ldr r3, _038043A0 ; =0x027FFFAA
	bic r0, r0, #0x6000000
	orr r0, r0, #0x6000000
	str r0, [sp]
	ldrh r0, [sp]
	ldrh r2, [sp, #2]
	strh r0, [r3]
	and r1, r4, #0xff
	mov r0, #0x10
	strh r2, [r3, #2]
	bl SPIi_ReturnResult
_03804394:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	.align 2, 0
_038043A0: .word 0x027FFFAA
	arm_func_end TpVAlarmHandler
