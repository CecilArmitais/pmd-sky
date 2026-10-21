	.include "asm/macros.inc"
	.include "include/socl_misc.inc"

	.text

	arm_func_start SOCLi_RoundUp4
SOCLi_RoundUp4: ; 0x022CF090
	add r0, r0, #3
	bic r0, r0, #3
	bx lr
	arm_func_end SOCLi_RoundUp4

