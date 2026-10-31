	.include "asm/macros.inc"
	.include "asm/include/wm_req_InitWirelessCounter.inc"

	.text

	arm_func_start WMSP_InitWirelessCounter
WMSP_InitWirelessCounter: ; 0x027E5A8C
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x200
	add r0, sp, #0
	bl sub_027E28DC
	ldrh r4, [r0, #4]
	cmp r4, #0
	beq _027E5AD0
	bl WMSP_GetBuffer4Callback2Wm9
	mov r2, #0x1f
	mov r1, #1
	strh r2, [r0]
	strh r1, [r0, #2]
	add r1, r1, #0x304
	strh r1, [r0, #4]
	strh r4, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E5AE8
_027E5AD0:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x1f
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E5AE8:
	add sp, sp, #0x200
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end WMSP_InitWirelessCounter
