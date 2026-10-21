	.include "asm/macros.inc"
	.include "include/overlay_00_02315ABC.inc"

	.text

	arm_func_start SBIsNullServer
SBIsNullServer: ; 0x02315ABC
	ldr r1, _02315AD4 ; =ov00_023294F4
	ldr r1, [r1, #8]
	cmp r0, r1
	moveq r0, #1
	movne r0, #0
	bx lr
	.align 2, 0
_02315AD4: .word ov00_023294F4
	arm_func_end SBIsNullServer

