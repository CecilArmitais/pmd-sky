	.include "asm/macros.inc"
	.include "asm/include/math_math.inc"

	.text

	arm_func_start MATH_CountPopulation
MATH_CountPopulation: ; 0x03803830
	ldr r1, _03803868 ; =0x55555555
	ldr r2, _0380386C ; =0x33333333
	and r1, r1, r0, lsr #1
	sub r1, r0, r1
	ldr r0, _03803870 ; =0x0F0F0F0F
	and r3, r1, r2
	and r1, r2, r1, lsr #2
	add r1, r3, r1
	add r1, r1, r1, lsr #4
	and r0, r1, r0
	add r0, r0, r0, lsr #8
	add r0, r0, r0, lsr #16
	and r0, r0, #0xff
	bx lr
	.align 2, 0
_03803868: .word 0x55555555
_0380386C: .word 0x33333333
_03803870: .word 0x0F0F0F0F
	arm_func_end MATH_CountPopulation
