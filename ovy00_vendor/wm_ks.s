	.include "asm/macros.inc"
	.include "include/wm_ks.inc"

	.text

	arm_func_start WM_StartKeySharing
WM_StartKeySharing: ; 0x022C1390
	stmdb sp!, {r3, lr}
	mov ip, #1
	rsb r2, ip, #0x10000
	mov r3, #2
	str ip, [sp]
	bl WM_StartDataSharing
	ldmia sp!, {r3, pc}
	arm_func_end WM_StartKeySharing

	arm_func_start WM_EndDataSharing__022C1BC0
WM_EndDataSharing__022C1BC0: ; 0x022C13AC
	ldr ip, _022C13B4 ; =WM_EndDataSharing
	bx ip
	.align 2, 0
_022C13B4: .word WM_EndDataSharing
	arm_func_end WM_EndDataSharing__022C1BC0

