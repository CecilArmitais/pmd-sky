	.include "asm/macros.inc"
	.include "include/overlay_00_0230B930.inc"

	.text

	arm_func_start strzcpy
strzcpy: ; 0x0230B930
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r2
	bl strncpy
	add r0, r5, r4
	mov r1, #0
	strb r1, [r0, #-1]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end strzcpy

