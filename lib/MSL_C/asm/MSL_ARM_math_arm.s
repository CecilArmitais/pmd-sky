	.include "asm/macros.inc"
	.include "include/MSL_ARM_math_arm.inc"

	.text

    arm_func_start nan
nan: ; 0x02086450
	ldr r0, _02086460 ; =_020B2FBC
	ldr ip, _02086464 ; =_f2d
	ldr r0, [r0]
	bx ip
	.align 2, 0
_02086460: .word _020B2FBC
_02086464: .word _f2d
	arm_func_end nan
