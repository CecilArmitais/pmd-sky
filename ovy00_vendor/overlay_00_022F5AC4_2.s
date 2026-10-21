	.include "asm/macros.inc"
	.include "include/overlay_00_022F5AC4_2.inc"

	.text

	arm_func_start GsiLargeIntStripLeadingZeroes
GsiLargeIntStripLeadingZeroes: ; 0x022F614C
	b _022F615C
_022F6150:
	ldr r1, [r0]
	sub r1, r1, #1
	str r1, [r0]
	arm_func_end GsiLargeIntStripLeadingZeroes
_022F615C:
	ldr r1, [r0]
	cmp r1, #0
	beq _022F6174
	ldr r1, [r0, r1, lsl #2]
	cmp r1, #0
	beq _022F6150
_022F6174:
	mov r0, #1
	bx lr

