	.include "asm/macros.inc"
	.include "include/ghttpPost.inc"

	.text

	arm_func_start ghiFreePost
ghiFreePost: ; 0x022FC1F8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4]
	bl ArrayFree
	mov r0, r4
	bl gsifree__cfg
	ldmia sp!, {r4, pc}
	arm_func_end ghiFreePost

