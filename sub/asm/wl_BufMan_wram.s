	.include "asm/macros.inc"
	.include "asm/include/wl_BufMan_wram.inc"

	.text

	arm_func_start NewHeapBuf
NewHeapBuf: ; 0x037F873C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #0x1000000
	mov r4, r1
	bl OS_DisableIrqMask
	ldrh r1, [r5, #8]
	cmp r1, #0
	mvneq r1, #0
	streq r1, [r4]
	streq r4, [r5]
	ldrne r1, [r5, #4]
	strne r1, [r4]
	strne r4, [r1, #4]
	mvn r1, #0
	str r1, [r4, #4]
	ldrh r2, [r5, #0xa]
	ldr r1, _037F87A8 ; =0x0000BF1D
	strh r2, [r4, #8]
	strh r1, [r4, #0xa]
	str r4, [r5, #4]
	ldrh r1, [r5, #8]
	add r1, r1, #1
	strh r1, [r5, #8]
	bl OS_EnableIrqMask
	mov r0, #0
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037F87A8: .word 0x0000BF1D
	arm_func_end NewHeapBuf

	arm_func_start DeleteHeapBuf
DeleteHeapBuf: ; 0x037F87AC
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	ldrh r2, [r4, #0xa]
	ldr r1, _037F8868 ; =0x0000BF1D
	mov r5, r0
	cmp r2, r1
	movne r0, #1
	bne _037F8860
	ldrh r1, [r4, #8]
	ldrh r0, [r5, #0xa]
	cmp r1, r0
	movne r0, #2
	bne _037F8860
	mov r0, #0x1000000
	bl OS_DisableIrqMask
	ldrh r1, [r5, #8]
	sub r1, r1, #1
	strh r1, [r5, #8]
	ldrh r1, [r5, #8]
	cmp r1, #0
	mvneq r1, #0
	streq r1, [r5]
	streq r1, [r5, #4]
	beq _037F8850
	ldr r1, [r5]
	cmp r4, r1
	ldreq r2, [r4, #4]
	mvneq r1, #0
	streq r2, [r5]
	streq r1, [r2]
	beq _037F8850
	ldr r1, [r5, #4]
	ldr r2, [r4]
	cmp r4, r1
	streq r2, [r5, #4]
	mvneq r1, #0
	streq r1, [r2, #4]
	ldrne r1, [r4, #4]
	strne r2, [r1]
	ldmneia r4, {r1, r2}
	strne r2, [r1, #4]
_037F8850:
	mov r1, #0
	strh r1, [r4, #8]
	bl OS_EnableIrqMask
	mov r0, #0
_037F8860:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037F8868: .word 0x0000BF1D
	arm_func_end DeleteHeapBuf

	arm_func_start AllocateHeapBuf
AllocateHeapBuf: ; 0x037F886C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _037F8900 ; =0x0380FFF4
	movs r3, r1
	ldr r1, [r2]
	mov r5, r0
	moveq r0, #0
	beq _037F88F8
	ldr r0, [r1, #0x17c]
	cmp r0, #0
	beq _037F88A0
	cmp r0, #1
	beq _037F88B8
	b _037F88CC
_037F88A0:
	ldr r0, [r1, #0x180]
	ldr r1, [r1, #0x184]
	add r2, r3, #0xc
	bl OS_AllocFromHeap
	mov r4, r0
	b _037F88CC
_037F88B8:
	ldr r1, [r1, #0x180]
	add r0, r3, #0xc
	mov lr, pc
	bx r1
_037F88C8:
	mov r4, r0
_037F88CC:
	cmp r4, #0
	moveq r0, #0
	beq _037F88F8
	ldr r1, _037F8904 ; =0x0000BF1D
	mov r0, r5
	strh r1, [r4, #0xa]
	mov r2, #0
	mov r1, r4
	strh r2, [r4, #8]
	bl AddHeapBuf
	mov r0, r4
_037F88F8:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037F8900: .word 0x0380FFF4
_037F8904: .word 0x0000BF1D
	arm_func_end AllocateHeapBuf

	arm_func_start ReleaseHeapBuf
ReleaseHeapBuf: ; 0x037F8908
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r1
	ldr r5, _037F8980 ; =0x0380FFF4
	ldrh r3, [r4, #0xa]
	ldr r2, _037F8984 ; =0x0000BF1D
	ldr r5, [r5]
	cmp r3, r2
	movne r0, #1
	bne _037F8978
	bl DeleteHeapBuf
	movs r6, r0
	bne _037F8974
	ldr r0, [r5, #0x17c]
	cmp r0, #0
	beq _037F8950
	cmp r0, #1
	beq _037F8964
	b _037F8974
_037F8950:
	ldr r0, [r5, #0x180]
	ldr r1, [r5, #0x184]
	mov r2, r4
	bl OS_FreeToHeap
	b _037F8974
_037F8964:
	ldr r1, [r5, #0x184]
	mov r0, r4
	mov lr, pc
	bx r1
_037F8974:
	mov r0, r6
_037F8978:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_037F8980: .word 0x0380FFF4
_037F8984: .word 0x0000BF1D
	arm_func_end ReleaseHeapBuf

	arm_func_start MoveHeapBuf
MoveHeapBuf: ; 0x037F8988
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r2
	ldrh r3, [r6, #0xa]
	ldr r2, _037F89F0 ; =0x0000BF1D
	mov r4, r0
	cmp r3, r2
	mov r7, r1
	movne r0, #1
	bne _037F89E8
	mov r0, #0x1000000
	bl OS_DisableIrqMask
	mov r5, r0
	mov r0, r4
	mov r1, r6
	bl DeleteHeapBuf
	movs r4, r0
	bne _037F89DC
	mov r0, r7
	mov r1, r6
	bl AddHeapBuf
	mov r4, r0
_037F89DC:
	mov r0, r5
	bl OS_EnableIrqMask
	mov r0, r4
_037F89E8:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_037F89F0: .word 0x0000BF1D
	arm_func_end MoveHeapBuf

	arm_func_start AddHeapBuf
AddHeapBuf: ; 0x037F89F4
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	ldrh r2, [r4, #0xa]
	ldr r1, _037F8A7C ; =0x0000BF1D
	mov r5, r0
	cmp r2, r1
	movne r0, #1
	bne _037F8A74
	ldrh r0, [r4, #8]
	cmp r0, #0
	movne r0, #2
	bne _037F8A74
	mov r0, #0x1000000
	bl OS_DisableIrqMask
	ldrh r1, [r5, #8]
	cmp r1, #0
	mvneq r1, #0
	streq r1, [r4]
	streq r4, [r5]
	ldrne r1, [r5, #4]
	strne r1, [r4]
	strne r4, [r1, #4]
	mvn r1, #0
	str r1, [r4, #4]
	ldrh r1, [r5, #0xa]
	strh r1, [r4, #8]
	str r4, [r5, #4]
	ldrh r1, [r5, #8]
	add r1, r1, #1
	strh r1, [r5, #8]
	bl OS_EnableIrqMask
	mov r0, #0
_037F8A74:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037F8A7C: .word 0x0000BF1D
	arm_func_end AddHeapBuf

	arm_func_start GetHeapBufNextAdrs
GetHeapBufNextAdrs: ; 0x037F8A80
	ldr r0, [r0, #4]
	bx lr
	arm_func_end GetHeapBufNextAdrs
