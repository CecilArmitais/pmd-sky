	.include "asm/macros.inc"
	.include "asm/include/pxi_pxi_fifo.inc"

	.text

	arm_func_start PXI_InitFifo
PXI_InitFifo: ; 0x037FE2C0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	bl OS_DisableInterrupts
	ldr r1, _037FE380 ; =_0380785C
	mov r4, r0
	ldrh r0, [r1]
	cmp r0, #0
	bne _037FE370
	ldr r0, _037FE384 ; =0x027FFC00
	mov r2, #1
	strh r2, [r1]
	mov r2, #0
	str r2, [r0, #0x38c]
	ldr r0, _037FE388 ; =_03807860
	mov r1, r2
_037FE2F8:
	str r1, [r0, r2, lsl #2]
	add r2, r2, #1
	cmp r2, #0x20
	blt _037FE2F8
	ldr r2, _037FE38C ; =0x0000C408
	ldr r1, _037FE390 ; =0x04000184
	mov r0, #0x40000
	strh r2, [r1]
	bl OS_ResetRequestIrqMask
	ldr r1, _037FE394 ; =PXIi_HandlerRecvFifoNotEmpty
	mov r0, #0x40000
	bl OS_SetIrqFunction
	mov r0, #0x40000
	bl OS_EnableIrqMask
	mov r5, #8
	ldr r8, _037FE398 ; =0x04000180
	mov r6, r5
	mov r7, #0x3e8
	b _037FE368
_037FE344:
	mov r0, r5, lsl #8
	strh r0, [r8]
	mov r0, r7
	bl sub_037FDD64
	ldrh r0, [r8]
	and r0, r0, #0xf
	cmp r0, r5
	movne r5, r6
	sub r5, r5, #1
_037FE368:
	cmp r5, #0
	bge _037FE344
_037FE370:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_037FE380: .word _0380785C
_037FE384: .word 0x027FFC00
_037FE388: .word _03807860
_037FE38C: .word 0x0000C408
_037FE390: .word 0x04000184
_037FE394: .word PXIi_HandlerRecvFifoNotEmpty
_037FE398: .word 0x04000180
	arm_func_end PXI_InitFifo

	arm_func_start PXI_SetFifoRecvCallback
PXI_SetFifoRecvCallback: ; 0x037FE39C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	mov r5, r1
	bl OS_DisableInterrupts
	ldr r1, _037FE3E4 ; =_03807860
	ldr r3, _037FE3E8 ; =0x027FFC00
	str r5, [r1, r4, lsl #2]
	cmp r5, #0
	ldrne r2, [r3, #0x38c]
	mov r1, #1
	orrne r1, r2, r1, lsl r4
	ldreq r2, [r3, #0x38c]
	mvneq r1, r1, lsl r4
	andeq r1, r2, r1
	str r1, [r3, #0x38c]
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FE3E4: .word _03807860
_037FE3E8: .word 0x027FFC00
	arm_func_end PXI_SetFifoRecvCallback

	arm_func_start PXI_IsCallbackReady
PXI_IsCallbackReady: ; 0x037FE3EC
	ldr r2, _037FE40C ; =0x027FFC00
	mov r3, #1
	add r1, r2, r1, lsl #2
	ldr r1, [r1, #0x388]
	tst r1, r3, lsl r0
	moveq r3, #0
	mov r0, r3
	bx lr
	.align 2, 0
_037FE40C: .word 0x027FFC00
	arm_func_end PXI_IsCallbackReady

	arm_func_start PXI_SendWordByFifo
PXI_SendWordByFifo: ; 0x037FE410
	stmdb sp!, {r3, lr}
	ldr r3, [sp]
	and r0, r0, #0x1f
	bic r3, r3, #0x1f
	orr r0, r3, r0
	bic r3, r0, #0x20
	mov r0, r2, lsl #0x1f
	orr r0, r3, r0, lsr #26
	and r0, r0, #0x3f
	orr r0, r0, r1, lsl #6
	str r0, [sp]
	bl PXIi_SetToFifo
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end PXI_SendWordByFifo

	arm_func_start PXIi_SetToFifo
PXIi_SetToFifo: ; 0x037FE448
	stmdb sp!, {r4, lr}
	ldr r2, _037FE4A4 ; =0x04000184
	mov r4, r0
	ldrh r0, [r2]
	tst r0, #0x4000
	ldrneh r1, [r2]
	mvnne r0, #0
	orrne r1, r1, #0xc000
	strneh r1, [r2]
	bne _037FE49C
	bl OS_DisableInterrupts
	ldr r2, _037FE4A4 ; =0x04000184
	ldrh r1, [r2]
	tst r1, #2
	beq _037FE490
	bl OS_RestoreInterrupts
	mvn r0, #1
	b _037FE49C
_037FE490:
	str r4, [r2, #4]
	bl OS_RestoreInterrupts
	mov r0, #0
_037FE49C:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FE4A4: .word 0x04000184
	arm_func_end PXIi_SetToFifo

	arm_func_start PXIi_HandlerRecvFifoNotEmpty
PXIi_HandlerRecvFifoNotEmpty: ; 0x037FE4A8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #4
	ldr r6, [sp]
	mvn r8, #3
	ldr r4, _037FE580 ; =_03807860
	ldr sb, _037FE584 ; =0x04000184
	add sl, r8, #1
	mov r7, #0x4100000
	mov r5, #0
_037FE4CC:
	ldrh r0, [sb]
	tst r0, #0x4000
	ldrneh r0, [sb]
	addne r1, r8, #1
	orrne r0, r0, #0xc000
	strneh r0, [sb]
	bne _037FE514
	bl OS_DisableInterrupts
	ldrh r1, [sb]
	tst r1, #0x100
	beq _037FE504
	bl OS_RestoreInterrupts
	mov r1, r8
	b _037FE514
_037FE504:
	ldr r6, [r7]
	str r6, [sp]
	bl OS_RestoreInterrupts
	mov r1, r5
_037FE514:
	cmp r1, r8
	beq _037FE574
	cmp r1, sl
	beq _037FE4CC
	mov r0, r6, lsl #0x1b
	movs r0, r0, lsr #0x1b
	beq _037FE4CC
	ldr r3, [r4, r0, lsl #2]
	cmp r3, #0
	beq _037FE554
	mov r2, r6, lsl #0x1a
	mov r1, r6, lsr #6
	mov r2, r2, lsr #0x1f
	mov lr, pc
	bx r3
_037FE550:
	b _037FE4CC
_037FE554:
	mov r0, r6, lsl #0x1a
	movs r0, r0, lsr #0x1f
	bne _037FE4CC
	orr r6, r6, #0x20
	mov r0, r6
	str r6, [sp]
	bl PXIi_SetToFifo
	b _037FE4CC
_037FE574:
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	bx lr
	.align 2, 0
_037FE580: .word _03807860
_037FE584: .word 0x04000184
	arm_func_end PXIi_HandlerRecvFifoNotEmpty
