	.include "asm/macros.inc"
	.include "include/overlay_00_02315D90.inc"

	.text

	arm_func_start ServerBrowserGetMyPublicIPAddr
ServerBrowserGetMyPublicIPAddr: ; 0x02315D90
	ldr r0, [r0, #0x6f0]
	bx lr
	arm_func_end ServerBrowserGetMyPublicIPAddr

