	.include "asm/macros.inc"
	.include "asm/include/wm_req_SetBeaconTxRxInd.inc"

	.text

	arm_func_start WMSP_SetBeaconTxRxInd
WMSP_SetBeaconTxRxInd: ; 0x027E56C8
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x200
	ldr r1, [r0, #4]
	add r0, sp, #0
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	bl WMSP_WL_ParamSetBeaconSendRecvInd
	ldrh r4, [r0, #4]
	cmp r4, #0
	beq _027E5718
	bl WMSP_GetBuffer4Callback2Wm9
	mov r2, #0x19
	mov r1, #1
	strh r2, [r0]
	strh r1, [r0, #2]
	add r1, r1, #0x214
	strh r1, [r0, #4]
	strh r4, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E5730
_027E5718:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x19
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E5730:
	add sp, sp, #0x200
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end WMSP_SetBeaconTxRxInd
