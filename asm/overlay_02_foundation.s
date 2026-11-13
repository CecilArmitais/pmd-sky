	.include "asm/macros.inc"
	.include "overlay_02_foundation.inc"

	.text

	arm_func_start DWCi_InputCoord
DWCi_InputCoord: ; 0x0234E378
	strh r0, [r2]
	strh r1, [r2, #2]
	bx lr
	arm_func_end DWCi_InputCoord

	arm_func_start DWCi_InputRect
DWCi_InputRect: ; 0x0234E384
	ldr ip, [sp]
	strh r0, [ip]
	strh r1, [ip, #2]
	strh r2, [ip, #4]
	strh r3, [ip, #6]
	bx lr
	arm_func_end DWCi_InputRect

	arm_func_start DWCi_Coord2Rect
DWCi_Coord2Rect: ; 0x0234E39C
	ldrh r3, [r0]
	strh r3, [r2]
	ldrh r3, [r0, #2]
	strh r3, [r2, #2]
	ldrh ip, [r0]
	ldrh r3, [r1]
	add r3, ip, r3
	strh r3, [r2, #4]
	ldrh r3, [r0, #2]
	ldrh r0, [r1, #2]
	add r0, r3, r0
	strh r0, [r2, #6]
	bx lr
	arm_func_end DWCi_Coord2Rect
