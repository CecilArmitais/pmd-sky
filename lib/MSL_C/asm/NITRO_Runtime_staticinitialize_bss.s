	.include "asm/macros.inc"
	.include "include/NITRO_Runtime_staticinitialize_bss.inc"

	.bss
	.global __global_destructor_chain
__global_destructor_chain:
	.space 0x4
