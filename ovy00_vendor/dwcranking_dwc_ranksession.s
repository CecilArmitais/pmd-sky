	.include "asm/macros.inc"
	.include "include/dwcranking_dwc_ranksession.inc"

	.text

	arm_func_start b64size
b64size: ; 0x022EEB04
	ldr r1, _022EEB38 ; =0xAAAAAAAB
	mov r3, #3
	umull r1, r2, r0, r1
	mov r2, r2, lsr #1
	umull r1, r2, r3, r2
	subs r2, r0, r1
	ldr r1, _022EEB38 ; =0xAAAAAAAB
	movne r3, #1
	umull r1, r2, r0, r1
	moveq r3, #0
	add r0, r3, r2, lsr #1
	mov r0, r0, lsl #2
	bx lr
	.align 2, 0
_022EEB38: .word 0xAAAAAAAB
	arm_func_end b64size

	arm_func_start my_randinit
my_randinit: ; 0x022EEB3C
	ldr r1, _022EEB4C ; =ov00_02327720
	orr r0, r0, r0, lsl #16
	str r0, [r1]
	bx lr
	.align 2, 0
_022EEB4C: .word ov00_02327720
	arm_func_end my_randinit

