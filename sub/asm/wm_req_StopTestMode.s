	.include "asm/macros.inc"
	.include "asm/include/wm_req_StopTestMode.inc"

	.text

	arm_func_start WMSP_StopTestMode
WMSP_StopTestMode: ; 0x027E5760
	stmdb sp!, {r3, lr}
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x1b
	strh r1, [r0]
	mov r1, #4
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end WMSP_StopTestMode
