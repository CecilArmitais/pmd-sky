	.include "asm/macros.inc"
	.include "asm/include/wl_WlIntr.inc"

	.text

	arm_func_start WlIntrRfWakeup
WlIntrRfWakeup: ; 0x027EB830
	ldr r0, _027EB840 ; =0x04808010
	mov r1, #0x800
	strh r1, [r0]
	bx lr
	.align 2, 0
_027EB840: .word 0x04808010
	arm_func_end WlIntrRfWakeup

	arm_func_start CheckKeyTxEndMain
CheckKeyTxEndMain: ; 0x027EB844
	stmdb sp!, {r4, lr}
	ldrh r1, [r0]
	mov r4, #0
	cmp r1, #2
	bne _027EB884
	ldr r2, _027EB8B4 ; =0x04808094
	ldr r3, [r0, #8]
	ldr r1, _027EB8B8 ; =0x00003FFF
	ldrh r2, [r2]
	and r1, r3, r1
	mov r1, r1, lsr #1
	orr r1, r1, #0x8000
	cmp r1, r2
	movne r1, #1
	strneh r1, [r0]
	orrne r4, r4, #1
_027EB884:
	ldrh r1, [r0]
	cmp r1, #1
	bne _027EB8A8
	ldr r1, [r0, #8]
	ldrh r1, [r1]
	tst r1, #1
	beq _027EB8A8
	bl TxEndKeyData
	orr r4, r4, #2
_027EB8A8:
	mov r0, r4
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EB8B4: .word 0x04808094
_027EB8B8: .word 0x00003FFF
	arm_func_end CheckKeyTxEndMain

	arm_func_start InitializeIntr
InitializeIntr: ; 0x027EB8BC
	stmdb sp!, {r3, lr}
	ldr r1, _027EB8DC ; =WlIntr
	mov r0, #0x1000000
	bl OS_SetIrqFunction
	mov r0, #0x1000000
	bl OS_EnableIrqMask
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EB8DC: .word WlIntr
	arm_func_end InitializeIntr

	arm_func_start ReleaseIntr
ReleaseIntr: ; 0x027EB8E0
	stmdb sp!, {r3, lr}
	mov r0, #0x1000000
	bl OS_DisableIrqMask
	mov r0, #0x1000000
	mov r1, #0
	bl OS_SetIrqFunction
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end ReleaseIntr
