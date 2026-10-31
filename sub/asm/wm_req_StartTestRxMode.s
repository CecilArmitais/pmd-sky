	.include "asm/macros.inc"
	.include "asm/include/wm_req_StartTestRxMode.inc"

	.text

	arm_func_start WMSP_StartTestRxMode
WMSP_StartTestRxMode: ; 0x027E894C
	stmdb sp!, {r3, lr}
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x29
	strh r1, [r0]
	mov r1, #4
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end WMSP_StartTestRxMode
