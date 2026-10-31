	.include "asm/macros.inc"
	.include "g2d_g2d_Load.inc"

	.text

	arm_func_start NNS_G2dFindBinaryBlock
NNS_G2dFindBinaryBlock: ; 0x02329FE4
	ldrh r2, [r0, #0xc]
	ldrh ip, [r0, #0xe]
	mov r3, #0
	add r0, r0, r2
	cmp ip, #0
	bls _0232A024
_02329FFC:
	ldr r2, [r0]
	cmp r2, r1
	bxeq lr
	add r2, r3, #1
	mov r2, r2, lsl #0x10
	ldr r3, [r0, #4]
	cmp ip, r2, lsr #16
	add r0, r0, r3
	mov r3, r2, lsr #0x10
	bhi _02329FFC
_0232A024:
	mov r0, #0
	bx lr
	arm_func_end NNS_G2dFindBinaryBlock
