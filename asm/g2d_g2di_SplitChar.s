	.include "asm/macros.inc"
	.include "g2d_g2di_SplitChar.inc"

	.text

	arm_func_start NNSi_G2dSplitCharUTF16
NNSi_G2dSplitCharUTF16: ; 0x0232BD04
	ldr r1, [r0]
	ldrh r2, [r1], #2
	str r1, [r0]
	mov r0, r2
	bx lr
	arm_func_end NNSi_G2dSplitCharUTF16
