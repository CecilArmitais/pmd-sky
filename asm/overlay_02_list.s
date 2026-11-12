	.include "asm/macros.inc"
	.include "overlay_02_list.inc"

	.text

	arm_func_start Dwci_LstlForm
Dwci_LstlForm: ; 0x0234F0C0
	stmdb sp!, {r3, lr}
	mov r0, #0x10
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	mov r2, #0
	str r2, [r0]
	add r1, r0, #8
	str r1, [r0, #4]
	str r0, [r0, #8]
	str r2, [r0, #0xc]
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_LstlForm

	arm_func_start Dwci_LstlDelete
Dwci_LstlDelete: ; 0x0234F0EC
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, lr}
	add r0, sp, #8
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, lr}
	add sp, sp, #0x10
	bx lr
	arm_func_end Dwci_LstlDelete

	arm_func_start Dwci_LstlErase
Dwci_LstlErase: ; 0x0234F108
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #1
	bl OS_DisableIrqMask
	ldmia r4, {r2, r3}
	str r3, [r2, #4]
	ldr r3, [r4]
	ldr r2, [r4, #4]
	mov r1, #0
	str r3, [r2]
	str r1, [r4, #4]
	str r1, [r4]
	bl OS_EnableIrqMask
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_LstlErase

	arm_func_start Dwci_LstlInsert
Dwci_LstlInsert: ; 0x0234F140
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #1
	mov r4, r1
	bl OS_DisableIrqMask
	ldr r1, [r5]
	str r4, [r1, #4]
	ldr r1, [r5]
	stmia r4, {r1, r5}
	str r4, [r5]
	bl OS_EnableIrqMask
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Dwci_LstlInsert

	arm_func_start Dwci_LstlPushBack
Dwci_LstlPushBack: ; 0x0234F170
	ldr ip, _0234F17C ; =Dwci_LstlInsert
	add r0, r0, #8
	bx ip
	.align 2, 0
_0234F17C: .word Dwci_LstlInsert
	arm_func_end Dwci_LstlPushBack

	arm_func_start Dwci_LstlPushFront
Dwci_LstlPushFront: ; 0x0234F180
	ldr ip, _0234F18C ; =Dwci_LstlInsert
	ldr r0, [r0, #4]
	bx ip
	.align 2, 0
_0234F18C: .word Dwci_LstlInsert
	arm_func_end Dwci_LstlPushFront
