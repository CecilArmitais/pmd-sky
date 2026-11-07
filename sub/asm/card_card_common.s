	.include "asm/macros.inc"
	.include "asm/include/card_card_common.inc"

	.text

	arm_func_start CARDi_InitCommon
CARDi_InitCommon: ; 0x03802624
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r4, _038026C8 ; =cardi_common
	mov r2, #0
	mvn r1, #2
	str r1, [r4, #0xc]
	mov r0, #4
	str r0, [r4, #0xf0]
	str r2, [r4, #0x10]
	str r2, [r4, #0x1c]
	str r2, [r4]
	str r2, [r4, #8]
	str r2, [r4, #0x18]
	str r2, [r4, #0x14]
	str r2, [r4, #0xf8]
	str r2, [r4, #0xf4]
	mov r0, #0x400
	str r0, [sp]
	ldr ip, [r4, #0xf0]
	ldr r1, _038026CC ; =CARDi_TaskThread
	ldr r3, _038026D0 ; =_03809660
	add r0, r4, #0x48
	str ip, [sp, #4]
	bl OS_CreateThread
	add r0, r4, #0x48
	bl OS_WakeupThreadDirect
	ldr r1, _038026D4 ; =CARDi_OnFifoRecv
	mov r0, #0xb
	bl PXI_SetFifoRecvCallback
	ldr r0, _038026D8 ; =0x027FFC40
	ldrh r0, [r0]
	cmp r0, #2
	moveq r0, #1
	movne r0, #0
	cmp r0, #0
	ldreq r0, _038026DC ; =_03809040
	moveq r1, #1
	streq r1, [r0]
	add sp, sp, #8
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_038026C8: .word cardi_common
_038026CC: .word CARDi_TaskThread
_038026D0: .word _03809660
_038026D4: .word CARDi_OnFifoRecv
_038026D8: .word 0x027FFC40
_038026DC: .word _03809040
	arm_func_end CARDi_InitCommon

	arm_func_start CARD_SetThreadPriority
CARD_SetThreadPriority: ; 0x038026E0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r5, _0380271C ; =cardi_common
	mov r7, r0
	bl OS_DisableInterrupts
	ldr r6, [r5, #0xf0]
	mov r4, r0
	mov r1, r7
	add r0, r5, #0x48
	str r7, [r5, #0xf0]
	bl OS_SetThreadPriority
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, r6
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_0380271C: .word cardi_common
	arm_func_end CARD_SetThreadPriority

	arm_func_start CARD_GetRomHeader
CARD_GetRomHeader: ; 0x03802720
	ldr r0, _03802728 ; =0x027FFA80
	bx lr
	.align 2, 0
_03802728: .word 0x027FFA80
	arm_func_end CARD_GetRomHeader
