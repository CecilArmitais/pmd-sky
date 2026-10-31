	.include "asm/macros.inc"
	.include "asm/include/spi_pm_pmic.inc"

	.text

	arm_func_start PMi_SetRegister
PMi_SetRegister: ; 0x03804C50
	stmdb sp!, {r4, lr}
	ldr r2, _03804C9C ; =0x040001C0
	mov r4, r1
_03804C5C:
	ldrh r1, [r2]
	tst r1, #0x80
	bne _03804C5C
	ldr r1, _03804CA0 ; =0x00008202
	and r0, r0, #0xff
	strh r1, [r2]
	add r1, r1, #0x600
	strh r1, [r2]
	bl SPI_SendWait
	ldr r2, _03804CA4 ; =0x00008002
	ldr r1, _03804C9C ; =0x040001C0
	and r0, r4, #0xff
	strh r2, [r1]
	strh r0, [r1, #2]
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_03804C9C: .word 0x040001C0
_03804CA0: .word 0x00008202
_03804CA4: .word 0x00008002
	arm_func_end PMi_SetRegister

	arm_func_start SPI_SendWait
SPI_SendWait: ; 0x03804CA8
	ldr r1, _03804CC8 ; =0x040001C2
	and r0, r0, #0xff
	strh r0, [r1]
	sub r1, r1, #2
_03804CB8:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _03804CB8
	bx lr
	.align 2, 0
_03804CC8: .word 0x040001C2
	arm_func_end SPI_SendWait

	arm_func_start PMi_GetRegister
PMi_GetRegister: ; 0x03804CCC
	stmdb sp!, {r3, lr}
	ldr r2, _03804D30 ; =0x040001C0
_03804CD4:
	ldrh r1, [r2]
	tst r1, #0x80
	bne _03804CD4
	ldr r1, _03804D34 ; =0x00008202
	orr r0, r0, #0x80
	strh r1, [r2]
	add r1, r1, #0x600
	and r0, r0, #0xff
	strh r1, [r2]
	bl SPI_SendWait
	ldr r2, _03804D38 ; =0x00008002
	ldr r1, _03804D30 ; =0x040001C0
	mov r0, #0
	strh r2, [r1]
	strh r0, [r1, #2]
_03804D10:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _03804D10
	ldr r0, _03804D3C ; =0x040001C2
	ldrh r0, [r0]
	and r0, r0, #0xff
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03804D30: .word 0x040001C0
_03804D34: .word 0x00008202
_03804D38: .word 0x00008002
_03804D3C: .word 0x040001C2
	arm_func_end PMi_GetRegister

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
