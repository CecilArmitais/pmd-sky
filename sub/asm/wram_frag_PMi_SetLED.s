	.include "asm/macros.inc"
	.include "asm/include/wram_frag_PMi_SetLED.inc"

	.text

	arm_func_start PMi_SetLED
PMi_SetLED: ; 0x03804EB4
	stmdb sp!, {r4, lr}
	mov r4, r0
	cmp r4, #1
	beq _03804ED8
	cmp r4, #2
	beq _03804EF0
	cmp r4, #3
	beq _03804EE4
	b _03804F04
_03804ED8:
	mov r0, #0x10
	bl PMi_ResetControl
	b _03804F08
_03804EE4:
	mov r0, #0x30
	bl PMi_SetControl
	b _03804F08
_03804EF0:
	mov r0, #0x20
	bl PMi_ResetControl
	mov r0, #0x10
	bl PMi_SetControl
	b _03804F08
_03804F04:
	bl sub_037FDE70
_03804F08:
	ldr r0, _03804F18 ; =_0380756C
	str r4, [r0]
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_03804F18: .word _0380756C
	arm_func_end PMi_SetLED
