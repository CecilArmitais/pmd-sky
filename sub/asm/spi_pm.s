	.include "asm/macros.inc"
	.include "asm/include/spi_pm.inc"

	.text

	arm_func_start PM_Init
PM_Init: ; 0x038048A4
	ldr r0, _038048D8 ; =_03809E4C
	mov r1, #1
	str r1, [r0, #4]
	mov r3, #0
	str r3, [r0, #0x28]
	ldr r0, _038048DC ; =_03809E54
	mov r2, r3
_038048C0:
	mov r1, r3, lsl #1
	add r3, r3, #1
	strh r2, [r0, r1]
	cmp r3, #0x10
	blt _038048C0
	bx lr
	.align 2, 0
_038048D8: .word _03809E4C
_038048DC: .word _03809E54
	arm_func_end PM_Init

	arm_func_start PM_AnalyzeCommand
PM_AnalyzeCommand: ; 0x038048E0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	tst r0, #0x2000000
	beq _03804910
	ldr r1, _03804A94 ; =_03809E54
	mov r4, #0
	mov r3, r4
_038048FC:
	mov r2, r4, lsl #1
	add r4, r4, #1
	strh r3, [r1, r2]
	cmp r4, #0x10
	blt _038048FC
_03804910:
	ldr r1, _03804A94 ; =_03809E54
	and r2, r0, #0xf0000
	mov r2, r2, lsr #0x10
	mov r2, r2, lsl #1
	strh r0, [r1, r2]
	tst r0, #0x1000000
	beq _03804A88
	ldr r1, _03804A98 ; =_03809E4C
	ldrh r2, [r1, #8]
	and r0, r2, #0xff00
	mov r0, r0, lsl #8
	mov r4, r0, lsr #0x10
	sub r0, r4, #0x60
	cmp r0, #7
	addls pc, pc, r0, lsl #2
	b _03804A7C
_03804950: ; jump table
	b _03804970 ; case 0
	b _03804980 ; case 1
	b _03804A7C ; case 2
	b _03804A18 ; case 3
	b _038049B4 ; case 4
	b _038049E8 ; case 5
	b _03804A4C ; case 6
	b _03804A64 ; case 7
_03804970:
	mov r0, #0x60
	mov r1, #0
	bl SPIi_ReturnResult
	b _03804A88
_03804980:
	ldrh ip, [r1, #0xa]
	mov r1, r4
	and r3, r2, #0xff
	mov r0, #3
	mov r2, #2
	str ip, [sp]
	bl SPIi_SetEntry
	cmp r0, #0
	bne _03804A88
	mov r0, r4
	mov r1, #4
	bl SPIi_ReturnResult
	b _03804A88
_038049B4:
	ldrh ip, [r1, #0xa]
	mov r1, r4
	and r3, r2, #0xff
	mov r0, #3
	mov r2, #2
	str ip, [sp]
	bl SPIi_SetEntry
	cmp r0, #0
	bne _03804A88
	mov r0, r4
	mov r1, #4
	bl SPIi_ReturnResult
	b _03804A88
_038049E8:
	mov r0, r2, lsl #0x10
	mov r1, r4
	mov r3, r0, lsr #0x10
	mov r0, #3
	mov r2, #1
	bl SPIi_SetEntry
	cmp r0, #0
	bne _03804A88
	mov r0, r4
	mov r1, #4
	bl SPIi_ReturnResult
	b _03804A88
_03804A18:
	ldrh r0, [r1, #0xa]
	mov r2, r2, lsl #0x18
	mov r1, r4
	orr r3, r0, r2, lsr #8
	mov r0, #3
	mov r2, #1
	bl SPIi_SetEntry
	cmp r0, #0
	bne _03804A88
	mov r0, r4
	mov r1, #4
	bl SPIi_ReturnResult
	b _03804A88
_03804A4C:
	and r0, r2, #0xff
	bl PM_SetLEDPattern
	mov r0, #0x66
	mov r1, #0
	bl SPIi_ReturnResult
	b _03804A88
_03804A64:
	bl PM_GetLEDPattern
	mov r0, r0, lsl #0x10
	mov r1, r0, lsr #0x10
	mov r0, #0x67
	bl SPIi_ReturnResult
	b _03804A88
_03804A7C:
	mov r0, r4
	mov r1, #1
	bl SPIi_ReturnResult
_03804A88:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	.align 2, 0
_03804A94: .word _03809E54
_03804A98: .word _03809E4C
	arm_func_end PM_AnalyzeCommand

	arm_func_start PM_ExecuteProcess
PM_ExecuteProcess: ; 0x03804A9C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	bl OS_DisableInterrupts
	mov r5, r0
	mov r0, #3
	bl SPIi_CheckException
	cmp r0, #0
	bne _03804ADC
	mov r0, r5
	bl OS_RestoreInterrupts
	ldr r0, [r4, #4]
	mov r1, #4
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	b _03804C00
_03804ADC:
	mov r0, #3
	bl SPIi_GetException
	mov r0, r5
	bl OS_RestoreInterrupts
	ldr r1, [r4, #4]
	sub r0, r1, #0x61
	cmp r0, #5
	addls pc, pc, r0, lsl #2
	b _03804BE8
_03804B00: ; jump table
	b _03804B18 ; case 0
	b _03804BE8 ; case 1
	b _03804BB4 ; case 2
	b _03804B3C ; case 3
	b _03804B78 ; case 4
	b _03804BDC ; case 5
_03804B18:
	ldr r0, _03804C08 ; =_03809E4C
	mov r1, #1
	str r1, [r0, #0x28]
	ldr r1, [r4, #8]
	strh r1, [r0, #2]
	ldr r1, [r4, #0xc]
	strh r1, [r0]
	bl PMi_DoSleep
	b _03804BF8
_03804B3C:
	ldr r2, _03804C08 ; =_03809E4C
	mov r0, #4
	str r0, [r2, #0x28]
	ldr r0, [r4, #8]
	str r0, [r2, #0x30]
	ldr r3, [r4, #0xc]
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	and r1, r3, #0xff
	str r3, [r2, #0x2c]
	bl PMi_SetRegister
	mov r0, #0x64
	mov r1, #0
	bl SPIi_ReturnResult
	b _03804BF8
_03804B78:
	ldr r1, _03804C08 ; =_03809E4C
	mov r0, #3
	str r0, [r1, #0x28]
	ldr r2, [r4, #8]
	mov r0, r2, lsl #0x10
	mov r4, r0, lsr #0x10
	mov r0, r4
	str r2, [r1, #0x30]
	bl PMi_GetRegister
	add r1, r4, #0x70
	mov r2, r1, lsl #0x10
	mov r1, r0
	mov r0, r2, lsr #0x10
	bl SPIi_ReturnResult
	b _03804BF8
_03804BB4:
	ldr r1, _03804C08 ; =_03809E4C
	mov r0, #2
	str r0, [r1, #0x28]
	ldr r0, [r4, #8]
	str r0, [r1, #0x2c]
	bl PMi_SwitchUtilityProc
	mov r0, #0x63
	mov r1, #0
	bl SPIi_ReturnResult
	b _03804BF8
_03804BDC:
	ldr r0, [r4, #8]
	bl PMi_SetLED
	b _03804BF8
_03804BE8:
	mov r0, r1, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #1
	bl SPIi_ReturnResult
_03804BF8:
	mov r0, #3
	bl SPIi_ReleaseException
_03804C00:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_03804C08: .word _03809E4C
	arm_func_end PM_ExecuteProcess
