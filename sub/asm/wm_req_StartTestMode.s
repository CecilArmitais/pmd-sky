	.include "asm/macros.inc"
	.include "asm/include/wm_req_StartTestMode.inc"

	.text

	arm_func_start WMSP_StartTestMode
WMSP_StartTestMode: ; 0x027E573C
	stmdb sp!, {r3, lr}
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x1a
	strh r1, [r0]
	mov r1, #4
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end WMSP_StartTestMode
