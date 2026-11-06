	.include "asm/macros.inc"
	.include "asm/include/wm_req_MeasureChannel.inc"

	.text

	arm_func_start WMSP_MeasureChannel
WMSP_MeasureChannel: ; 0x027E58B0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x214
	ldr r1, _027E5A4C ; =_027F8878
	mov r7, r0
	ldr r6, [r1, #0x550]
	add r4, sp, #0x14
	ldrh r0, [r6]
	cmp r0, #2
	beq _027E58F0
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x1e
	strh r1, [r0]
	mov r1, #3
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	b _027E5A40
_027E58F0:
	mov r0, r4
	bl WMSP_WL_DevGetStationState
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E5910
	mov r0, #0x308
	bl WmspError_MeasureChannel__dup
	b _027E5A40
_027E5910:
	ldrh r1, [r0, #6]
	mov r0, #2
	strh r0, [r6, #0xe6]
	cmp r1, #0x10
	bne _027E5990
	mov r1, r4
	mov r0, #0xa
	bl WMSP_SetAllParams
	cmp r0, #0
	beq _027E5A40
	mov r0, r4
	bl WMSP_WL_DevClass1
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E5958
	ldr r0, _027E5A50 ; =0x00000303
	bl WmspError_MeasureChannel__dup
	b _027E5A40
_027E5958:
	mov r0, #3
	mov r1, #1
	strh r0, [r6]
	mov r0, r4
	mov r3, r1
	mov r2, #0
	bl WMSP_WL_MlmePowerManagement
	ldrh r1, [r0, #4]
	mov r0, #1
	cmp r1, #0
	beq _027E598C
	bl WmspError_MeasureChannel__dup
	b _027E5A40
_027E598C:
	strh r0, [r6, #0xc6]
_027E5990:
	ldrh r8, [r7, #2]
	ldrh sb, [r7, #4]
	ldrh r5, [r7, #6]
	ldrh r7, [r7, #8]
	add r0, sp, #4
	mov r1, #0
	mov r2, #0x10
	bl MI_CpuFill8
	strb r5, [sp, #4]
	add r0, sp, #4
	str r0, [sp]
	mov r0, r4
	mov r1, r8
	mov r2, sb
	mov r3, r7
	bl WMSP_WL_MlmeMeasureChannel
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E59E8
	mov r0, #0xa
	bl WmspError_MeasureChannel__dup
	b _027E5A40
_027E59E8:
	ldrh r1, [r0, #8]
	mov r0, r4
	and r4, r1, #0xff
	mov r1, r1, lsl #8
	mov r5, r1, lsr #0x10
	bl WMSP_WL_DevIdle
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E5A18
	ldr r0, _027E5A54 ; =0x00000302
	bl WmspError_MeasureChannel__dup
	b _027E5A40
_027E5A18:
	mov r0, #2
	strh r0, [r6]
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x1e
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	strh r4, [r0, #8]
	strh r5, [r0, #0xa]
	bl WMSP_ReturnResult2Wm9
_027E5A40:
	add sp, sp, #0x214
	ldmia sp!, {r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_027E5A4C: .word _027F8878
_027E5A50: .word 0x00000303
_027E5A54: .word 0x00000302
	arm_func_end WMSP_MeasureChannel

	arm_func_start WmspError_MeasureChannel__dup
WmspError_MeasureChannel__dup: ; 0x027E5A58
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x1e
	strh r1, [r0]
	mov r1, #1
	strh r1, [r0, #2]
	strh r5, [r0, #4]
	strh r4, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end WmspError_MeasureChannel__dup
