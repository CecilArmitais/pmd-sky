	.include "asm/macros.inc"
	.include "asm/include/wm_req_SetMPParameter.inc"

	.text

	arm_func_start WMSP_SetMPParameter
WMSP_SetMPParameter: ; 0x027E83C0
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x1c
	mov r6, r0
	add r1, sp, #0
	add r0, r6, #4
	bl WMSP_SetMPParameterCore
	mov r5, r0
	bl WMSP_GetBuffer4Callback2Wm9
	mov r4, r0
	mov r0, #0x23
	strh r0, [r4]
	strh r5, [r4, #2]
	ldr r3, [r6, #4]
	add r0, sp, #0
	add r1, r4, #8
	mov r2, #0x1c
	str r3, [r4, #4]
	bl MI_CpuCopy8
	mov r0, r4
	bl WMSP_ReturnResult2Wm9
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, lr}
	bx lr
	arm_func_end WMSP_SetMPParameter
