	.include "asm/macros.inc"
	.include "asm/include/wram_frag_SPI_Init.inc"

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
