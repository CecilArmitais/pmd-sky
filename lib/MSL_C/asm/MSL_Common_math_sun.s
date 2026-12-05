	.include "asm/macros.inc"
	.include "include/MSL_Common_math_sun.inc"

	.text

	arm_func_start sub_0208DE1C
sub_0208DE1C: ; 0x0208DE1C
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r2
	add r2, sp, #0
	bl sub_0208C5D4
	ldr r2, [sp]
	add r2, r2, r4
	str r2, [sp]
	bl sub_0208C690
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end sub_0208DE1C
