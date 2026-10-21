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

	arm_func_start FIFORemove
FIFORemove: ; 0x023147B8
	ldr r2, [r0]
	mov r3, #0
	cmp r2, #0
	beq _0231481C
_023147C8:
	cmp r2, r1
	bne _0231480C
	cmp r3, #0
	ldrne r1, [r2, #0x24]
	strne r1, [r3, #0x24]
	ldr r1, [r0]
	cmp r1, r2
	ldreq r1, [r2, #0x24]
	streq r1, [r0]
	ldr r1, [r0, #4]
	cmp r1, r2
	streq r3, [r0, #4]
	ldr r1, [r0, #8]
	sub r1, r1, #1
	str r1, [r0, #8]
	mov r0, #1
	bx lr
_0231480C:
	mov r3, r2
	ldr r2, [r2, #0x24]
	cmp r2, #0
	bne _023147C8
_0231481C:
	mov r0, #0
	bx lr
	arm_func_end FIFORemove

