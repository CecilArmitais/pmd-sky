	.include "asm/macros.inc"
	.include "asm/include/wm_req_EndMP.inc"

	.text

	arm_func_start WMSP_EndMP
WMSP_EndMP: ; 0x027E50A4
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x200
	ldr r0, _027E51B4 ; =_027F8878
	mov r4, #0
	ldr r6, [r0, #0x550]
	ldrh r0, [r6]
	cmp r0, #9
	cmpne r0, #0xa
	beq _027E50E4
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x10
	strh r1, [r0]
	mov r1, #3
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	b _027E51A8
_027E50E4:
	bl OS_DisableInterrupts
	ldr r1, [r6, #0xc]
	mov r5, r0
	mov r0, #0
	cmp r1, #1
	str r0, [r6, #0xc]
	moveq r4, #1
	bl WMSP_CancelVAlarm
	bl WMSP_SetThreadPriorityLow
	ldrh r0, [r6]
	cmp r0, #0xa
	moveq r0, #8
	streqh r0, [r6]
	beq _027E5128
	cmp r0, #9
	moveq r0, #7
	streqh r0, [r6]
_027E5128:
	mov r0, r5
	bl OS_RestoreInterrupts
	add r0, sp, #0
	mov r1, #0
	bl WMSP_WL_ParamSetNullKeyResponseMode
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E5154
	ldr r0, _027E51B8 ; =0x00000216
	bl WmspError_EndMP__dup
	b _027E51A8
_027E5154:
	add r0, sp, #0
	mov r1, #7
	bl WMSP_WL_MaClearData
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E5178
	mov r0, #0x104
	bl WmspError_EndMP__dup
	b _027E51A8
_027E5178:
	mov r0, #0
	strh r0, [r6, #0x8a]
	cmp r4, #0
	beq _027E5190
	ldr r0, _027E51BC ; =0x0000FFFF
	bl WMSP_CleanSendQueue
_027E5190:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x10
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E51A8:
	add sp, sp, #0x200
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027E51B4: .word _027F8878
_027E51B8: .word 0x00000216
_027E51BC: .word 0x0000FFFF
	arm_func_end WMSP_EndMP

	arm_func_start WmspError_EndMP__dup
WmspError_EndMP__dup: ; 0x027E51C0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x10
	strh r1, [r0]
	mov r1, #1
	strh r1, [r0, #2]
	strh r5, [r0, #4]
	strh r4, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end WmspError_EndMP__dup
