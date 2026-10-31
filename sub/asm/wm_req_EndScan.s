	.include "asm/macros.inc"
	.include "asm/include/wm_req_EndScan.inc"

	.text

	arm_func_start WMSP_EndScan
WMSP_EndScan: ; 0x027E3DBC
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x200
	ldr r0, _027E3E84 ; =_027F8878
	add r4, sp, #0
	ldr r5, [r0, #0x550]
	ldrh r0, [r5]
	cmp r0, #5
	beq _027E3DF8
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xb
	strh r1, [r0]
	mov r1, #3
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	b _027E3E78
_027E3DF8:
	mov r0, r4
	bl sub_027E2898
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E3E18
	ldr r0, _027E3E88 ; =0x00000302
	bl WmspError_EndScan__dup
	b _027E3E78
_027E3E18:
	mov r0, #2
	strh r0, [r5]
	add r0, r5, #0x100
	ldrh r0, [r0, #0xee]
	cmp r0, #0
	bne _027E3E60
	mov r0, r4
	mov r1, #1
	bl WMSP_WL_ParamSetPreambleType
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E3E54
	ldr r0, _027E3E8C ; =0x0000020E
	bl WmspError_EndScan__dup
	b _027E3E78
_027E3E54:
	add r0, r5, #0x100
	mov r1, #1
	strh r1, [r0, #0xee]
_027E3E60:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xb
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E3E78:
	add sp, sp, #0x200
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E3E84: .word _027F8878
_027E3E88: .word 0x00000302
_027E3E8C: .word 0x0000020E
	arm_func_end WMSP_EndScan

	arm_func_start WmspError_EndScan__dup
WmspError_EndScan__dup: ; 0x027E3E90
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xb
	strh r1, [r0]
	mov r1, #1
	strh r1, [r0, #2]
	strh r5, [r0, #4]
	strh r4, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end WmspError_EndScan__dup
