	.include "asm/macros.inc"
	.include "asm/include/wm_req_Disable.inc"

	.text

	arm_func_start WMSP_Disable
WMSP_Disable: ; 0x027E7FF4
	stmdb sp!, {r4, lr}
	ldr r0, _027E8058 ; =_027F8878
	ldr r4, [r0, #0x550]
	ldrh r0, [r4]
	cmp r0, #1
	beq _027E8028
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #4
	strh r1, [r0]
	mov r1, #3
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	b _027E8050
_027E8028:
	mov r0, #1
	bl PM_SetLEDPattern
	mov r0, #0
	strh r0, [r4]
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #4
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E8050:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E8058: .word _027F8878
	arm_func_end WMSP_Disable
