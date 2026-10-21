	.include "asm/macros.inc"
	.include "include/gpiUtility.inc"

	.text

	arm_func_start gpiSetErrorString
gpiSetErrorString: ; 0x0230BCCC
	ldr ip, _0230BCDC ; =strzcpy
	ldr r0, [r0]
	mov r2, #0x100
	bx ip
	.align 2, 0
_0230BCDC: .word strzcpy
	arm_func_end gpiSetErrorString

