	.include "asm/macros.inc"
	.include "include/mb_common.inc"

	.text

	arm_func_start MBi_BlockHeaderEnd
MBi_BlockHeaderEnd: ; 0x022C537C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r4, r2
	add r2, r6, #0x1f
	mov r5, r1
	mov r0, r4
	bic r1, r2, #0x1f
	bl DC_FlushRange
	bl DC_WaitWriteBufferEmpty
	mov r0, r4
	mov r1, r6
	mov r2, r5
	bl MBi_SendMP
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end MBi_BlockHeaderEnd

	arm_func_start MBi_calc_cksum
MBi_calc_cksum: ; 0x022C53B4
	mov r3, r1, asr #1
	cmp r3, #0
	mov r2, #0
	ble _022C53D8
_022C53C4:
	ldrh r1, [r0], #2
	sub r3, r3, #1
	cmp r3, #0
	add r2, r2, r1
	bgt _022C53C4
_022C53D8:
	mov r0, r2, lsl #0x10
	mov r0, r0, lsr #0x10
	add r1, r0, r2, lsr #16
	ldr r0, _022C53FC ; =0x0000FFFF
	add r1, r1, r1, lsr #16
	eor r0, r1, r0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bx lr
	.align 2, 0
_022C53FC: .word 0x0000FFFF
	arm_func_end MBi_calc_cksum

