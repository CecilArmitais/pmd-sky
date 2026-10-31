	.include "asm/macros.inc"
	.include "asm/include/wm_req_Initialize.inc"

	.text

	arm_func_start WMSP_Initialize
WMSP_Initialize: ; 0x027E29F0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r4, [r0, #4]
	ldr r1, _027E2A8C ; =_027F8878
	str r4, [r1, #0x54c]
	ldr r2, [r0, #8]
	str r2, [r1, #0x550]
	str r2, [r4]
	ldr r1, [r0, #0xc]
	str r1, [r4, #8]
	ldr r0, [r0, #0x10]
	bl WMSPi_CommonInit
	add r0, sp, #2
	add r1, sp, #0
	bl WMSPi_CommonWlIdle
	cmp r0, #0
	bne _027E2A60
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0
	strh r1, [r0]
	mov r1, #1
	strh r1, [r0, #2]
	ldrh r1, [sp, #2]
	strh r1, [r0, #4]
	ldrh r1, [sp]
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E2A80
_027E2A60:
	ldr r0, [r4]
	mov r1, #2
	strh r1, [r0]
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0
	strh r1, [r0]
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E2A80:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	.align 2, 0
_027E2A8C: .word _027F8878
	arm_func_end WMSP_Initialize
