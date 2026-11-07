	.include "asm/macros.inc"
	.include "asm/include/wram_frag_sub_038050F0.inc"

	.text

	arm_func_start sub_038050F0
sub_038050F0: ; 0x038050F0
	ldr ip, _038050F8 ; =SVC_Sleep
	bx ip
	.align 2, 0
_038050F8: .word SVC_Sleep
	arm_func_end sub_038050F0
