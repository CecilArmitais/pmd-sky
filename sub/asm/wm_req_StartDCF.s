	.include "asm/macros.inc"
	.include "asm/include/wm_req_StartDCF.inc"

	.text

	arm_func_start WMSP_StartDCF
WMSP_StartDCF: ; 0x027E51F4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _027E527C ; =_027F8878
	ldr r2, [r0, #8]
	ldr r4, [r1, #0x550]
	mov r5, r2, lsl #0x10
	ldr r6, [r0, #4]
	mov r7, r5, lsr #0x10
	bl OS_DisableInterrupts
	str r6, [r4, #0xb0]
	strh r7, [r4, #0xb8]
	add r1, r6, r5, lsr #16
	str r1, [r4, #0xb4]
	mov r1, #0
	strh r1, [r4, #0xae]
	str r1, [r4, #0xa8]
	strh r1, [r4, #0xac]
	str r1, [r4, #0x18]
	mov r1, #0xb
	strh r1, [r4]
	mov r5, r0
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x11
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	mov r1, #0xe
	strh r1, [r0, #4]
	bl WMSP_ReturnResult2Wm9
	mov r1, #1
	mov r0, r5
	str r1, [r4, #0x10]
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027E527C: .word _027F8878
	arm_func_end WMSP_StartDCF
