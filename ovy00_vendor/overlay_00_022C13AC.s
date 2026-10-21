	.include "asm/macros.inc"
	.include "include/overlay_00_022C13AC.inc"

	.text

	arm_func_start WM_EndDataSharing__022C1BC0
WM_EndDataSharing__022C1BC0: ; 0x022C13AC
	ldr ip, _022C13B4 ; =WM_EndDataSharing
	bx ip
	.align 2, 0
_022C13B4: .word WM_EndDataSharing
	arm_func_end WM_EndDataSharing__022C1BC0

