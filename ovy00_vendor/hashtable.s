	.include "asm/macros.inc"
	.include "include/hashtable.inc"

	.text

	arm_func_start TableNew
TableNew: ; 0x022F4B94
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr ip, [sp, #0x10]
	str r3, [sp]
	mov r3, r2
	mov r2, #4
	str ip, [sp, #4]
	bl TableNew2
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	arm_func_end TableNew

