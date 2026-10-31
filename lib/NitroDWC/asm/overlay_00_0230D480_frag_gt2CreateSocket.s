	.include "asm/macros.inc"
	.include "include/overlay_00_0230D480_frag_gt2CreateSocket.inc"

	.text

	arm_func_start gt2CreateSocket
gt2CreateSocket: ; 0x0230E074
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr lr, [sp, #0x10]
	mov ip, #0
	str lr, [sp]
	str ip, [sp, #4]
	bl gti2CreateSocket
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	arm_func_end gt2CreateSocket
