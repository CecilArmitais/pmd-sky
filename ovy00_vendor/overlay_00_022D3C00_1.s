	.include "asm/macros.inc"
	.include "include/overlay_00_022D3C00_1.inc"

	.text

	arm_func_start count_digits
count_digits: ; 0x022D3C00
	b _022D3C08
_022D3C04:
	sub r1, r1, #1
	arm_func_end count_digits
_022D3C08:
	cmp r1, #0
	beq _022D3C20
	add r2, r0, r1, lsl #1
	ldrh r2, [r2, #-2]
	cmp r2, #0
	beq _022D3C04
_022D3C20:
	mov r0, r1
	bx lr

