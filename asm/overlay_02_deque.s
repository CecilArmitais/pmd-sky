	.include "asm/macros.inc"
	.include "overlay_02_deque.inc"

	.text

	arm_func_start Dwci_QuelForm
Dwci_QuelForm: ; 0x0234D720
	stmdb sp!, {r4, lr}
	mov r4, r0
	add r0, r4, #1
	mov r0, r0, lsl #2
	add r0, r0, #8
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	add r1, r4, #1
	strh r1, [r0]
	mov r1, #0
	strb r1, [r0, #2]
	strb r1, [r0, #3]
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_QuelForm

	arm_func_start Dwci_QuelFormEx
Dwci_QuelFormEx: ; 0x0234D754
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	bl Dwci_QuelForm
	cmp r6, #0
	mov r2, #0
	ble _0234D78C
_0234D774:
	add r1, r0, r2, lsl #2
	add r2, r2, #1
	str r5, [r1, #4]
	cmp r2, r6
	add r5, r5, r4
	blt _0234D774
_0234D78C:
	strb r6, [r0, #3]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end Dwci_QuelFormEx

	arm_func_start Dwci_QuelDelete
Dwci_QuelDelete: ; 0x0234D794
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, lr}
	add r0, sp, #8
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, lr}
	add sp, sp, #0x10
	bx lr
	arm_func_end Dwci_QuelDelete

	arm_func_start Dwci_QuelPushBack
Dwci_QuelPushBack: ; 0x0234D7B0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, r0
	mov r0, #1
	mov r4, r1
	bl OS_DisableIrqMask
	ldrb r2, [r5, #3]
	mov r6, r0
	ldrh r1, [r5]
	add r0, r2, #1
	bl FX_ModS32
	ldrb r1, [r5, #2]
	mov r7, r0
	cmp r7, r1
	bne _0234D7EC
	bl OS_Terminate
_0234D7EC:
	ldrb r1, [r5, #3]
	mov r0, r6
	add r1, r5, r1, lsl #2
	str r4, [r1, #4]
	strb r7, [r5, #3]
	bl OS_EnableIrqMask
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end Dwci_QuelPushBack

	arm_func_start Dwci_QuelPopBack
Dwci_QuelPopBack: ; 0x0234D808
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r0, #1
	mov r4, #0
	bl OS_DisableIrqMask
	ldrb r2, [r6, #3]
	ldrb r1, [r6, #2]
	mov r5, r0
	cmp r1, r2
	beq _0234D850
	ldrh r1, [r6]
	add r0, r2, r1
	sub r0, r0, #1
	bl FX_ModS32
	and r1, r0, #0xff
	strb r0, [r6, #3]
	add r0, r6, r1, lsl #2
	ldr r4, [r0, #4]
_0234D850:
	mov r0, r5
	bl OS_EnableIrqMask
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end Dwci_QuelPopBack
