	.include "asm/macros.inc"
	.include "asm/include/wm_req_SetParentParam.inc"

	.text

	arm_func_start WMSP_SetParentParam
WMSP_SetParentParam: ; 0x027E2F50
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x200
	ldr r1, _027E3008 ; =_027F8878
	ldr r0, [r0, #4]
	ldr r4, [r1, #0x550]
	mov r2, #0x40
	add r1, r4, #0xe8
	bl MI_CpuCopy8
	add r0, r4, #0x100
	ldrh r1, [r0, #0x1a]
	ldrh r0, [r0, #0xf4]
	mov r2, #1
	tst r0, r2, lsl r1
	bne _027E2FA4
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #7
	strh r1, [r0]
	mov r1, #6
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	b _027E2FFC
_027E2FA4:
	ldrh r1, [r4, #0xf8]
	add r0, sp, #0
	bl WMSP_WL_ParamSetMaxConnectableChild
	ldrh r4, [r0, #4]
	cmp r4, #0
	beq _027E2FE4
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #7
	strh r1, [r0]
	mov r2, #1
	ldr r1, _027E300C ; =0x00000212
	strh r2, [r0, #2]
	strh r1, [r0, #4]
	strh r4, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E2FFC
_027E2FE4:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #7
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E2FFC:
	add sp, sp, #0x200
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E3008: .word _027F8878
_027E300C: .word 0x00000212
	arm_func_end WMSP_SetParentParam
