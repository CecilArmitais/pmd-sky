	.include "asm/macros.inc"
	.include "include/overlay_00_022FC1F0.inc"

	.text

	arm_func_start GhiIsPostAutoFree
GhiIsPostAutoFree: ; 0x022FC1F0
	ldr r0, [r0, #0x18]
	bx lr
	arm_func_end GhiIsPostAutoFree

