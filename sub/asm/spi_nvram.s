	.include "asm/macros.inc"
	.include "asm/include/spi_nvram.inc"

	.text

	arm_func_start NVRAM_Init
NVRAM_Init: ; 0x027F4FAC
	ldr r0, _027F4FD0 ; =_027F8E08
	mov r3, #0
	mov r2, r3
_027F4FB8:
	mov r1, r3, lsl #1
	add r3, r3, #1
	strh r2, [r0, r1]
	cmp r3, #0x10
	blt _027F4FB8
	bx lr
	.align 2, 0
_027F4FD0: .word _027F8E08
	arm_func_end NVRAM_Init

	arm_func_start NVRAM_AnalyzeCommand
NVRAM_AnalyzeCommand: ; 0x027F4FD4
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	tst r0, #0x2000000
	beq _027F5004
	ldr r2, _027F5174 ; =_027F8E08
	mov r5, #0
	mov lr, r5
_027F4FF0:
	mov r4, r5, lsl #1
	add r5, r5, #1
	strh lr, [r2, r4]
	cmp r5, #0x10
	blt _027F4FF0
_027F5004:
	ldr r2, _027F5174 ; =_027F8E08
	and r4, r0, #0xf0000
	mov r4, r4, lsr #0x10
	mov r4, r4, lsl #1
	strh r0, [r2, r4]
	tst r0, #0x1000000
	beq _027F5168
	ldr lr, _027F5178 ; =_027F8E08
	ldrh r0, [lr]
	and r2, r0, #0xff00
	mov r2, r2, lsl #8
	mov r4, r2, lsr #0x10
	sub r2, r4, #0x22
	cmp r2, #0xa
	addls pc, pc, r2, lsl #2
	b _027F513C
_027F5044: ; jump table
	b _027F5070 ; case 0
	b _027F50A8 ; case 1
	b _027F50A8 ; case 2
	b _027F50F0 ; case 3
	b _027F50F0 ; case 4
	b _027F5130 ; case 5
	b _027F5130 ; case 6
	b _027F513C ; case 7
	b _027F513C ; case 8
	b _027F513C ; case 9
	b _027F5070 ; case 10
_027F5070:
	ldrh ip, [lr, #4]
	ldrh r2, [lr, #2]
	mov r0, r0, lsl #0x18
	and ip, ip, #0xff00
	orr r0, r0, r2, lsl #8
	orr ip, r0, ip, lsr #8
	cmp ip, #0x2000000
	blo _027F5098
	cmp ip, #0x2800000
	blo _027F513C
_027F5098:
	mov r0, r4
	mov r1, #2
	bl SPIi_ReturnResult
	b _027F5168
_027F50A8:
	ldrh r2, [lr, #8]
	ldrh r1, [lr, #0xa]
	orr ip, r1, r2, lsl #16
	cmp ip, #0x2000000
	blo _027F50C4
	cmp ip, #0x2800000
	blo _027F50D4
_027F50C4:
	mov r0, r4
	mov r1, #2
	bl SPIi_ReturnResult
	b _027F5168
_027F50D4:
	ldrh r2, [lr, #2]
	mov r3, r0, lsl #0x18
	ldrh r1, [lr, #4]
	ldrh r0, [lr, #6]
	orr r3, r2, r3, lsr #8
	orr r1, r0, r1, lsl #16
	b _027F513C
_027F50F0:
	ldrh r2, [lr, #6]
	ldrh r1, [lr, #8]
	orr ip, r1, r2, lsl #16
	cmp ip, #0x2000000
	blo _027F510C
	cmp ip, #0x2800000
	blo _027F511C
_027F510C:
	mov r0, r4
	mov r1, #2
	bl SPIi_ReturnResult
	b _027F5168
_027F511C:
	ldrh r2, [lr, #2]
	mov r0, r0, lsl #0x18
	ldrh r1, [lr, #4]
	orr r3, r2, r0, lsr #8
	b _027F513C
_027F5130:
	ldrh r2, [lr, #2]
	mov r0, r0, lsl #0x18
	orr r3, r2, r0, lsr #8
_027F513C:
	str r1, [sp]
	mov r1, r4
	mov r0, #1
	mov r2, #3
	str ip, [sp, #4]
	bl SPIi_SetEntry
	cmp r0, #0
	bne _027F5168
	mov r0, r4
	mov r1, #4
	bl SPIi_ReturnResult
_027F5168:
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F5174: .word _027F8E08
_027F5178: .word _027F8E08
	arm_func_end NVRAM_AnalyzeCommand

	arm_func_start NVRAM_ExecuteProcess
NVRAM_ExecuteProcess: ; 0x027F517C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	bl OS_DisableInterrupts
	mov r5, r0
	mov r0, #1
	bl SPIi_CheckException
	cmp r0, #0
	bne _027F51BC
	mov r0, r5
	bl OS_RestoreInterrupts
	ldr r0, [r4, #4]
	mov r1, #4
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	b _027F5448
_027F51BC:
	mov r0, #1
	bl SPIi_GetException
	mov r0, r5
	bl OS_RestoreInterrupts
	ldr r0, [r4, #4]
	sub r0, r0, #0x20
	cmp r0, #0xd
	addls pc, pc, r0, lsl #2
	b _027F540C
_027F51E0: ; jump table
	b _027F5218 ; case 0
	b _027F5220 ; case 1
	b _027F5228 ; case 2
	b _027F5234 ; case 3
	b _027F5274 ; case 4
	b _027F52B4 ; case 5
	b _027F52FC ; case 6
	b _027F5344 ; case 7
	b _027F537C ; case 8
	b _027F53B4 ; case 9
	b _027F53BC ; case 10
	b _027F53C4 ; case 11
	b _027F53F8 ; case 12
	b _027F5404 ; case 13
_027F5218:
	bl NVRAM_WriteEnable
	b _027F542C
_027F5220:
	bl NVRAM_WriteDisable
	b _027F542C
_027F5228:
	ldr r0, [r4, #0x10]
	bl NVRAM_ReadStatusRegister
	b _027F542C
_027F5234:
	bl NvramCheckReadyToRead
	cmp r0, #0
	bne _027F5260
	ldr r0, [r4, #4]
	mov r1, #3
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	mov r0, #1
	bl SPIi_ReleaseException
	b _027F5448
_027F5260:
	ldr r0, [r4, #8]
	ldr r1, [r4, #0xc]
	ldr r2, [r4, #0x10]
	bl NVRAM_ReadDataBytes
	b _027F542C
_027F5274:
	bl NvramCheckReadyToRead
	cmp r0, #0
	bne _027F52A0
	ldr r0, [r4, #4]
	mov r1, #3
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	mov r0, #1
	bl SPIi_ReleaseException
	b _027F5448
_027F52A0:
	ldr r0, [r4, #8]
	ldr r1, [r4, #0xc]
	ldr r2, [r4, #0x10]
	bl NVRAM_ReadDataBytesAtHigherSpeed
	b _027F542C
_027F52B4:
	bl NvramCheckReadyToWrite
	cmp r0, #0
	bne _027F52E0
	ldr r0, [r4, #4]
	mov r1, #3
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	mov r0, #1
	bl SPIi_ReleaseException
	b _027F5448
_027F52E0:
	ldr r1, [r4, #0xc]
	ldr r0, [r4, #8]
	mov r1, r1, lsl #0x10
	ldr r2, [r4, #0x10]
	mov r1, r1, lsr #0x10
	bl NVRAM_PageWrite
	b _027F542C
_027F52FC:
	bl NvramCheckReadyToWrite
	cmp r0, #0
	bne _027F5328
	ldr r0, [r4, #4]
	mov r1, #3
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	mov r0, #1
	bl SPIi_ReleaseException
	b _027F5448
_027F5328:
	ldr r1, [r4, #0xc]
	ldr r0, [r4, #8]
	mov r1, r1, lsl #0x10
	ldr r2, [r4, #0x10]
	mov r1, r1, lsr #0x10
	bl NVRAM_PageProgram
	b _027F542C
_027F5344:
	bl NvramCheckReadyToWrite
	cmp r0, #0
	bne _027F5370
	ldr r0, [r4, #4]
	mov r1, #3
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	mov r0, #1
	bl SPIi_ReleaseException
	b _027F5448
_027F5370:
	ldr r0, [r4, #8]
	bl NVRAM_PageErase
	b _027F542C
_027F537C:
	bl NvramCheckReadyToWrite
	cmp r0, #0
	bne _027F53A8
	ldr r0, [r4, #4]
	mov r1, #3
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	mov r0, #1
	bl SPIi_ReleaseException
	b _027F5448
_027F53A8:
	ldr r0, [r4, #8]
	bl NVRAM_SectorErase
	b _027F542C
_027F53B4:
	bl NVRAM_DeepPowerDown
	b _027F542C
_027F53BC:
	bl NVRAM_ReleaseFromDeepPowerDown
	b _027F542C
_027F53C4:
	bl NvramCheckReadyToWrite
	cmp r0, #0
	bne _027F53F0
	ldr r0, [r4, #4]
	mov r1, #3
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	mov r0, #1
	bl SPIi_ReleaseException
	b _027F5448
_027F53F0:
	bl NVRAM_ChipErase
	b _027F542C
_027F53F8:
	ldr r0, [r4, #0x10]
	bl NVRAM_ReadSiliconId
	b _027F542C
_027F5404:
	bl NVRAM_SoftwareReset
	b _027F542C
_027F540C:
	mov r0, #1
	bl SPIi_ReleaseException
	ldr r0, [r4, #4]
	mov r1, #1
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	b _027F5448
_027F542C:
	ldr r0, [r4, #4]
	mov r1, #0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	mov r0, #1
	bl SPIi_ReleaseException
_027F5448:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end NVRAM_ExecuteProcess

	arm_func_start NvramCheckReadyToRead
NvramCheckReadyToRead: ; 0x027F5450
	stmdb sp!, {r3, lr}
	add r0, sp, #0
	bl NVRAM_ReadStatusRegister
	ldrh r0, [sp]
	tst r0, #1
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end NvramCheckReadyToRead

	arm_func_start NvramCheckReadyToWrite
NvramCheckReadyToWrite: ; 0x027F5474
	stmdb sp!, {r3, lr}
	add r0, sp, #0
	bl NVRAM_ReadStatusRegister
	ldrh r0, [sp]
	tst r0, #1
	movne r0, #0
	bne _027F549C
	tst r0, #2
	movne r0, #1
	moveq r0, #0
_027F549C:
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end NvramCheckReadyToWrite
