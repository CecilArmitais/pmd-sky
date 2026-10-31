	.include "asm/macros.inc"
	.include "asm/include/wram_frag_sub_038050F0.inc"

	.text

	arm_func_start sub_038050F0
sub_038050F0: ; 0x038050F0
	ldr ip, _038050F8 ; =sub_038037D6
	bx ip
	.align 2, 0
_038050F8: .word sub_038037D6
	arm_func_end sub_038050F0
