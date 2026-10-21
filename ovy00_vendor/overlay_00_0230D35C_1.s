	.include "asm/macros.inc"
	.include "include/overlay_00_0230D35C_1.inc"

	.text

	arm_func_start gti2AllocateBuffer
gti2AllocateBuffer: ; 0x0230D35C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	mov r0, r4
	bl gsimalloc__cfg
	str r0, [r5]
	cmp r0, #0
	moveq r0, #0
	strne r4, [r5, #4]
	movne r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gti2AllocateBuffer
