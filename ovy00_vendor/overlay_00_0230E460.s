	.include "asm/macros.inc"
	.include "include/overlay_00_0230E460.inc"

	.text

	arm_func_start gt2GetConnectionData
gt2GetConnectionData: ; 0x0230E460
	ldr r0, [r0, #0x40]
	bx lr
	arm_func_end gt2GetConnectionData

