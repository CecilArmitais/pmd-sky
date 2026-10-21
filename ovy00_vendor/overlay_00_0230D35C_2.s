	.include "asm/macros.inc"
	.include "include/overlay_00_0230D35C_2.inc"

	.text

	arm_func_start Gt2GetConnectionData
Gt2GetConnectionData: ; 0x0230E460
	ldr r0, [r0, #0x40]
	bx lr
	arm_func_end Gt2GetConnectionData

