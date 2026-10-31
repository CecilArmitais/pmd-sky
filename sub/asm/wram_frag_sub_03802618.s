	.include "asm/macros.inc"
	.include "asm/include/wram_frag_sub_03802618.inc"

	.text

	arm_func_start sub_03802618
sub_03802618: ; 0x03802618
	ldr ip, _03802620 ; =CARD_Init
	bx ip
	.align 2, 0
_03802620: .word CARD_Init
	arm_func_end sub_03802618
