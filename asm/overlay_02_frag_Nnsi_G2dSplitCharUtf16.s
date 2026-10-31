	.include "asm/macros.inc"
	.include "overlay_02_frag_Nnsi_G2dSplitCharUtf16.inc"

	.text

	arm_func_start Nnsi_G2dSplitCharUtf16
Nnsi_G2dSplitCharUtf16: ; 0x0232BD04
	ldr r1, [r0]
	ldrh r2, [r1], #2
	str r1, [r0]
	mov r0, r2
	bx lr
	arm_func_end Nnsi_G2dSplitCharUtf16
