	.include "asm/macros.inc"
	.include "include/mb_block.inc"

	.text

	arm_func_start MBi_SetChildMPMaxSize
MBi_SetChildMPMaxSize: ; 0x022C7E20
	stmdb sp!, {r3, lr}
	ldr r2, _022C7E4C ; =ov00_02325064
	sub r1, r0, #2
	mov r0, #0x1e
	str r1, [r2, #8]
	bl _s32_div_f
	ldr r1, _022C7E4C ; =ov00_02325064
	mov r2, #0x1e
	str r0, [r1, #0xc]
	str r2, [r1, #0x10]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022C7E4C: .word ov00_02325064
	arm_func_end MBi_SetChildMPMaxSize

	arm_func_start MBi_SetParentPieceBuffer
MBi_SetParentPieceBuffer: ; 0x022C7E50
	ldr r3, _022C7E68 ; =ov00_02325064
	ldr ip, _022C7E6C ; =MI_CpuFill8
	mov r1, #0
	mov r2, #0x21c
	str r0, [r3, #4]
	bx ip
	.align 2, 0
_022C7E68: .word ov00_02325064
_022C7E6C: .word MI_CpuFill8
	arm_func_end MBi_SetParentPieceBuffer

	arm_func_start MBi_ClearParentPieceBuffer
MBi_ClearParentPieceBuffer: ; 0x022C7E70
	stmdb sp!, {r4, lr}
	ldr r1, _022C7EB0 ; =ov00_02325064
	ldr r1, [r1, #4]
	cmp r1, #0
	ldmeqia sp!, {r4, pc}
	sub r4, r0, #1
	add r0, r1, r4, lsl #5
	mov r1, #0
	mov r2, #0x1e
	bl MI_CpuFill8
	ldr r0, _022C7EB0 ; =ov00_02325064
	mov r1, #0
	ldr r0, [r0, #4]
	add r0, r0, r4, lsl #2
	str r1, [r0, #0x1e0]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022C7EB0: .word ov00_02325064
	arm_func_end MBi_ClearParentPieceBuffer

	arm_func_start MBi_MakeParentSendBuffer
MBi_MakeParentSendBuffer: ; 0x022C7EB4
	ldrb r2, [r0]
	mov r3, r1
	add r3, r3, #1
	strb r2, [r1]
	ldrb r1, [r0]
	cmp r1, #6
	addls pc, pc, r1, lsl #2
	b _022C7F28
_022C7ED4: ; jump table
	b _022C7F28 ; case 0
	b _022C7F30 ; case 1
	b _022C7F30 ; case 2
	b _022C7F30 ; case 3
	b _022C7EF0 ; case 4
	b _022C7F30 ; case 5
	b _022C7F30 ; case 6
_022C7EF0:
	ldrh r1, [r0, #2]
	strb r1, [r3]
	ldrh r1, [r0, #2]
	and r1, r1, #0xff00
	mov r1, r1, asr #8
	strb r1, [r3, #1]
	ldrh r1, [r0, #4]
	strb r1, [r3, #2]
	ldrh r0, [r0, #4]
	and r0, r0, #0xff00
	mov r0, r0, asr #8
	strb r0, [r3, #3]
	add r3, r3, #4
	b _022C7F30
_022C7F28:
	mov r0, #0
	bx lr
_022C7F30:
	mov r0, r3
	bx lr
	arm_func_end MBi_MakeParentSendBuffer

	arm_func_start MBi_SetRecvBufferFromChild
MBi_SetRecvBufferFromChild: ; 0x022C7F38
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldrb r0, [r6]
	mov r5, r1
	mov r4, r2
	strb r0, [r5]
	cmp r0, #7
	beq _022C7F6C
	cmp r0, #8
	beq _022C7FD0
	cmp r0, #9
	beq _022C7FF8
	b _022C8040
_022C7F6C:
	mov r0, r4
	bl IsGetAllRequestData
	cmp r0, #0
	beq _022C7F90
	ldr r0, _022C8050 ; =ov00_02325064
	sub r1, r4, #1
	ldr r0, [r0, #4]
	add r0, r0, r1, lsl #5
	ldmia sp!, {r4, r5, r6, pc}
_022C7F90:
	ldrb r2, [r6, #1]
	ldr r0, _022C8050 ; =ov00_02325064
	strb r2, [r5, #2]
	ldr r1, [r0, #0xc]
	cmp r2, r1
	movgt r0, #0
	ldmgtia sp!, {r4, r5, r6, pc}
	ldr r2, [r0, #8]
	add r0, r6, #2
	add r1, r5, #3
	bl MI_CpuCopy8
	mov r0, r5
	mov r1, r4
	bl MBi_ReceiveRequestDataPiece
	mov r4, r0
	b _022C8048
_022C7FD0:
	ldrb r0, [r6, #1]
	add r4, r6, #3
	strh r0, [r5, #2]
	ldrb r0, [r6, #2]
	ldrh r1, [r5, #2]
	mov r0, r0, lsl #8
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [r5, #2]
	b _022C8048
_022C7FF8:
	ldrb r0, [r6, #1]
	add r4, r6, #3
	ldr r1, _022C8050 ; =ov00_02325064
	strh r0, [r5, #2]
	ldrb r2, [r6, #2]
	ldrh r3, [r5, #2]
	mov r0, r4
	mov r2, r2, lsl #8
	and r2, r2, #0xff00
	orr r2, r3, r2
	strh r2, [r5, #2]
	ldr r2, [r1, #8]
	add r1, r5, #4
	bl MI_CpuCopy8
	ldr r0, _022C8050 ; =ov00_02325064
	ldr r0, [r0, #8]
	add r4, r4, r0
	b _022C8048
_022C8040:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022C8048:
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022C8050: .word ov00_02325064
	arm_func_end MBi_SetRecvBufferFromChild

	arm_func_start MBi_ReceiveRequestDataPiece
MBi_ReceiveRequestDataPiece: ; 0x022C8054
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _022C80DC ; =ov00_02325064
	mov r6, r1
	ldr r3, [r2, #4]
	cmp r3, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldrb r5, [r0, #2]
	ldr r1, [r2, #0xc]
	cmp r5, r1
	movgt r0, #0
	ldmgtia sp!, {r4, r5, r6, pc}
	sub r4, r6, #1
	ldr r2, [r2, #8]
	add r1, r3, r4, lsl #5
	mla r1, r5, r2, r1
	add r0, r0, #3
	bl MI_CpuCopy8
	ldr r0, _022C80DC ; =ov00_02325064
	mov r1, #1
	ldr r2, [r0, #4]
	mov r0, r6
	add r3, r2, #0x1e0
	ldr r2, [r3, r4, lsl #2]
	orr r1, r2, r1, lsl r5
	str r1, [r3, r4, lsl #2]
	bl IsGetAllRequestData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, _022C80DC ; =ov00_02325064
	ldr r0, [r0, #4]
	add r0, r0, r4, lsl #5
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022C80DC: .word ov00_02325064
	arm_func_end MBi_ReceiveRequestDataPiece

	arm_func_start IsGetAllRequestData
IsGetAllRequestData: ; 0x022C80E0
	ldr r1, _022C8130 ; =ov00_02325064
	mov r2, #0
	ldr ip, [r1, #0xc]
	cmp ip, #0
	ble _022C8128
	ldr r1, [r1, #4]
	sub r0, r0, #1
	add r0, r1, r0, lsl #2
	ldr r3, [r0, #0x1e0]
	mov r1, #1
_022C8108:
	tst r3, r1, lsl r2
	moveq r0, #0
	bxeq lr
	add r0, r2, #1
	mov r0, r0, lsl #0x10
	cmp ip, r0, lsr #16
	mov r2, r0, lsr #0x10
	bgt _022C8108
_022C8128:
	mov r0, #1
	bx lr
	.align 2, 0
_022C8130: .word ov00_02325064
	arm_func_end IsGetAllRequestData

