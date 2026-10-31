	.include "asm/macros.inc"
	.include "asm/include/wm_req_EndDCF.inc"

	.text

	arm_func_start WMSP_EndDCF
WMSP_EndDCF: ; 0x027E5378
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x200
	ldr r0, _027E5430 ; =_027F8878
	ldr r4, [r0, #0x550]
	bl OS_DisableInterrupts
	ldrh r1, [r4]
	cmp r1, #0xb
	beq _027E53B8
	bl OS_RestoreInterrupts
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x13
	strh r1, [r0]
	mov r1, #3
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	b _027E5424
_027E53B8:
	mov r1, #0
	str r1, [r4, #0x10]
	mov r1, #8
	strh r1, [r4]
	bl OS_RestoreInterrupts
	add r0, sp, #0
	mov r1, #7
	bl WMSP_WL_MaClearData
	ldrh r4, [r0, #4]
	cmp r4, #0
	beq _027E540C
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x13
	strh r1, [r0]
	mov r1, #1
	strh r1, [r0, #2]
	mov r1, #0x104
	strh r1, [r0, #4]
	strh r4, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E5424
_027E540C:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x13
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E5424:
	add sp, sp, #0x200
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E5430: .word _027F8878
	arm_func_end WMSP_EndDCF
