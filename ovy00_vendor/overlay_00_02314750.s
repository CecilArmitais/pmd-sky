	.include "asm/macros.inc"
	.include "include/overlay_00_02314750.inc"

	.text

	arm_func_start FifoAddRear
FifoAddRear: ; 0x02314750
	ldr r2, [r0, #4]
	cmp r2, #0
	strne r1, [r2, #0x24]
	str r1, [r0, #4]
	mov r2, #0
	str r2, [r1, #0x24]
	ldr r2, [r0]
	cmp r2, #0
	streq r1, [r0]
	ldr r1, [r0, #8]
	add r1, r1, #1
	str r1, [r0, #8]
	bx lr
	arm_func_end FifoAddRear

	arm_func_start FIFOGetFirst
FIFOGetFirst: ; 0x02314784
	ldr r2, [r0]
	cmp r2, #0
	beq _023147B0
	ldr r1, [r2, #0x24]
	str r1, [r0]
	cmp r1, #0
	moveq r1, #0
	streq r1, [r0, #4]
	ldr r1, [r0, #8]
	sub r1, r1, #1
	str r1, [r0, #8]
_023147B0:
	mov r0, r2
	bx lr
	arm_func_end FIFOGetFirst

