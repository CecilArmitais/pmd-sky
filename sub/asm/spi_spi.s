	.include "asm/macros.inc"
	.include "asm/include/spi_spi.inc"

	.text

	arm_func_start SPI_Init
SPI_Init: ; 0x03803874
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #8
	ldr r1, _03803970 ; =_038098D0
	mov r4, r0
	ldrh r0, [r1]
	cmp r0, #0
	bne _03803964
	mov r0, #1
	strh r0, [r1]
	mov r0, #0
	str r0, [r1, #4]
	mov r0, #5
	str r0, [r1, #8]
	bl TP_Init
	bl NVRAM_Init
	bl MIC_Init
	bl PM_Init
	bl sub_037FE2B4
	ldr r1, _03803974 ; =SpiPxiCallback
	mov r0, #6
	bl PXI_SetFifoRecvCallback
	ldr r1, _03803974 ; =SpiPxiCallback
	mov r0, #9
	bl PXI_SetFifoRecvCallback
	ldr r1, _03803974 ; =SpiPxiCallback
	mov r0, #8
	bl PXI_SetFifoRecvCallback
	ldr r1, _03803974 ; =SpiPxiCallback
	mov r0, #4
	bl PXI_SetFifoRecvCallback
	ldr r0, _03803978 ; =_03809B80
	ldr r1, _0380397C ; =_03809BA0
	mov r2, #0x10
	bl OS_InitMessageQueue
	mov sb, #0
	mov r6, #0x18
	ldr r8, _03803980 ; =_03809BE0
	mov r7, sb
	mov r5, r6
_03803910:
	mla r0, sb, r5, r8
	mov r1, r7
	mov r2, r6
	bl MI_CpuFill8
	add sb, sb, #1
	cmp sb, #0x10
	blt _03803910
	ldr r0, _03803970 ; =_038098D0
	mov r2, #0
	str r2, [r0, #0x490]
	str r2, [r0, #0x498]
	str r2, [r0, #0x494]
	mov r0, #0x200
	str r0, [sp]
	ldr r0, _03803984 ; =_038098DC
	ldr r1, _03803988 ; =SpiCommonThread
	ldr r3, _03803978 ; =_03809B80
	str r4, [sp, #4]
	bl OS_CreateThread
	ldr r0, _03803984 ; =_038098DC
	bl OS_WakeupThreadDirect
_03803964:
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_03803970: .word _038098D0
_03803974: .word SpiPxiCallback
_03803978: .word _03809B80
_0380397C: .word _03809BA0
_03803980: .word _03809BE0
_03803984: .word _038098DC
_03803988: .word SpiCommonThread
	arm_func_end SPI_Init

	arm_func_start SPI_Lock
SPI_Lock: ; 0x0380398C
	stmdb sp!, {r4, r5, r6, lr}
	ldr r5, _038039E0 ; =_03809D64
	ldr r4, _038039E4 ; =_038098D0
	mov r6, r0
_0380399C:
	bl OS_DisableInterrupts
	ldr r1, [r4, #4]
	cmp r1, #0
	beq _038039BC
	bl OS_RestoreInterrupts
	mov r0, r5
	bl OS_SleepThread
	b _0380399C
_038039BC:
	ldr r1, _038039E4 ; =_038098D0
	mov r2, #1
	str r2, [r1, #4]
	mov r2, #4
	str r2, [r1, #8]
	str r6, [r1, #0x49c]
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_038039E0: .word _03809D64
_038039E4: .word _038098D0
	arm_func_end SPI_Lock

	arm_func_start SPI_Unlock
SPI_Unlock: ; 0x038039E8
	stmdb sp!, {r3, lr}
	ldr r1, _03803A40 ; =_038098D0
	ldr r2, [r1, #4]
	cmp r2, #0
	beq _03803A38
	ldr r2, [r1, #8]
	cmp r2, #4
	ldreq r1, [r1, #0x49c]
	cmpeq r1, r0
	bne _03803A38
	bl OS_DisableInterrupts
	ldr r1, _03803A40 ; =_038098D0
	mov r2, #5
	str r2, [r1, #8]
	mov r2, #0
	str r2, [r1, #4]
	str r2, [r1, #0x49c]
	bl OS_RestoreInterrupts
	ldr r0, _03803A44 ; =_03809D64
	bl OS_WakeupThread
_03803A38:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03803A40: .word _038098D0
_03803A44: .word _03809D64
	arm_func_end SPI_Unlock

	arm_func_start SPIi_ReturnResult
SPIi_ReturnResult: ; 0x03803A48
	stmdb sp!, {r4, r5, r6, lr}
	and r2, r0, #0x70
	cmp r2, #0x30
	bgt _03803A80
	bge _03803ACC
	cmp r2, #0x10
	bgt _03803A74
	bge _03803AB4
	cmp r2, #0
	beq _03803AB4
	b _03803AD0
_03803A74:
	cmp r2, #0x20
	beq _03803ACC
	b _03803AD0
_03803A80:
	cmp r2, #0x50
	bgt _03803A98
	bge _03803ABC
	cmp r2, #0x40
	beq _03803ABC
	b _03803AD0
_03803A98:
	cmp r2, #0x60
	bgt _03803AA8
	beq _03803AC4
	b _03803AD0
_03803AA8:
	cmp r2, #0x70
	beq _03803AC4
	b _03803AD0
_03803AB4:
	mov r4, #6
	b _03803AD0
_03803ABC:
	mov r4, #9
	b _03803AD0
_03803AC4:
	mov r4, #8
	b _03803AD0
_03803ACC:
	mov r4, #4
_03803AD0:
	and r0, r0, #0xff
	orr r0, r0, #0x80
	mov r0, r0, lsl #8
	orr r2, r0, #0x3000000
	and r0, r1, #0xff
	orr r6, r2, r0
	mov r5, #0
_03803AEC:
	mov r0, r4
	mov r1, r6
	mov r2, r5
	bl PXI_SendWordByFifo
	cmp r0, #0
	blt _03803AEC
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	arm_func_end SPIi_ReturnResult

	arm_func_start SPIi_CheckException
SPIi_CheckException: ; 0x03803B0C
	ldr r0, _03803B24 ; =_038098D0
	ldr r0, [r0, #4]
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	bx lr
	.align 2, 0
_03803B24: .word _038098D0
	arm_func_end SPIi_CheckException

	arm_func_start SPIi_GetException
SPIi_GetException: ; 0x03803B28
	ldr r1, _03803B3C ; =_038098D0
	mov r2, #1
	str r2, [r1, #4]
	str r0, [r1, #8]
	bx lr
	.align 2, 0
_03803B3C: .word _038098D0
	arm_func_end SPIi_GetException

	arm_func_start SPIi_ReleaseException
SPIi_ReleaseException: ; 0x03803B40
	stmdb sp!, {r3, lr}
	ldr r1, _03803B74 ; =_038098D0
	ldr r2, [r1, #8]
	cmp r2, r0
	bne _03803B6C
	ldr r0, _03803B78 ; =_03809D64
	mov r2, #5
	str r2, [r1, #8]
	mov r2, #0
	str r2, [r1, #4]
	bl OS_WakeupThread
_03803B6C:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03803B74: .word _038098D0
_03803B78: .word _03809D64
	arm_func_end SPIi_ReleaseException

	arm_func_start SPIi_SetEntry
SPIi_SetEntry: ; 0x03803B7C
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r4, r5, r6, lr}
	ldrh r2, [sp, #0x18]
	mov r5, r0
	cmp r2, #4
	mov r4, r1
	movhi r0, #0
	bhi _03803C3C
	bl OS_DisableInterrupts
	ldr r3, _03803C48 ; =_038098D0
	add r2, sp, #0x18
	ldr ip, [r3, #0x490]
	mov r1, #0x18
	mul r6, ip, r1
	ldr lr, _03803C4C ; =_03809BE0
	ldr ip, _03803C50 ; =_03809BE4
	str r5, [lr, r6]
	ldr r5, [r3, #0x490]
	bic r2, r2, #3
	mul lr, r5, r1
	str r4, [ip, lr]
	add r6, r2, #4
	ldrh r1, [sp, #0x18]
	ldr r5, _03803C54 ; =_038098D4
	mov lr, #0
	mov r2, #0x18
	b _03803C04
_03803BE8:
	ldr ip, [r3, #0x490]
	add r6, r6, #4
	mla r4, ip, r2, r5
	add r4, r4, lr, lsl #2
	ldr ip, [r6, #-4]
	add lr, lr, #1
	str ip, [r4, #0x314]
_03803C04:
	cmp lr, r1
	blt _03803BE8
	ldr r1, _03803C48 ; =_038098D0
	ldr r4, [r1, #0x490]
	add r2, r4, #1
	and r2, r2, #0xf
	str r2, [r1, #0x490]
	bl OS_RestoreInterrupts
	ldr r1, _03803C4C ; =_03809BE0
	mov r0, #0x18
	mla r1, r4, r0, r1
	ldr r0, _03803C58 ; =_03809B80
	mov r2, #0
	bl OS_SendMessage
_03803C3C:
	ldmia sp!, {r4, r5, r6, lr}
	add sp, sp, #0x10
	bx lr
	.align 2, 0
_03803C48: .word _038098D0
_03803C4C: .word _03809BE0
_03803C50: .word _03809BE4
_03803C54: .word _038098D4
_03803C58: .word _03809B80
	arm_func_end SPIi_SetEntry

	arm_func_start SPIi_CheckEntry
SPIi_CheckEntry: ; 0x03803C5C
	stmdb sp!, {r3, lr}
	ldr r0, _03803C78 ; =_03809B80
	add r1, sp, #0
	mov r2, #0
	bl OS_ReadMessage
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03803C78: .word _03809B80
	arm_func_end SPIi_CheckEntry

	arm_func_start SpiCommonThread
SpiCommonThread: ; 0x03803C7C
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	ldr r6, _03803CE4 ; =_03809B80
	add r5, sp, #0
	mov r4, #1
_03803C90:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl OS_ReceiveMessage
	ldr r0, [sp]
	ldr r1, [r0]
	cmp r1, #3
	addls pc, pc, r1, lsl #2
	b _03803C90
_03803CB4: ; jump table
	b _03803CC4 ; case 0
	b _03803CDC ; case 1
	b _03803CCC ; case 2
	b _03803CD4 ; case 3
_03803CC4:
	bl TP_ExecuteProcess
	b _03803C90
_03803CCC:
	bl MIC_ExecuteProcess
	b _03803C90
_03803CD4:
	bl PM_ExecuteProcess
	b _03803C90
_03803CDC:
	bl NVRAM_ExecuteProcess
	b _03803C90
	.align 2, 0
_03803CE4: .word _03809B80
	arm_func_end SpiCommonThread

	arm_func_start SpiPxiCallback
SpiPxiCallback: ; 0x03803CE8
	stmdb sp!, {r3, lr}
	cmp r2, #0
	bne _03803D48
	sub r0, r0, #4
	cmp r0, #5
	addls pc, pc, r0, lsl #2
	b _03803D48
_03803D04: ; jump table
	b _03803D40 ; case 0
	b _03803D48 ; case 1
	b _03803D1C ; case 2
	b _03803D48 ; case 3
	b _03803D34 ; case 4
	b _03803D28 ; case 5
_03803D1C:
	mov r0, r1
	bl TP_AnalyzeCommand
	b _03803D48
_03803D28:
	mov r0, r1
	bl MIC_AnalyzeCommand
	b _03803D48
_03803D34:
	mov r0, r1
	bl PM_AnalyzeCommand
	b _03803D48
_03803D40:
	mov r0, r1
	bl NVRAM_AnalyzeCommand
_03803D48:
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end SpiPxiCallback
