	.include "asm/macros.inc"
	.include "asm/include/wram_frag_sub_037FE2B4.inc"

	.text

	arm_func_start sub_037FE2B4
sub_037FE2B4: ; 0x037FE2B4
	ldr ip, _037FE2BC ; =PXI_InitFifo
	bx ip
	.align 2, 0
_037FE2BC: .word PXI_InitFifo
	arm_func_end sub_037FE2B4
