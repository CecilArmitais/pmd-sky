	.include "asm/macros.inc"
	.include "asm/include/wm_req_End.inc"

	.text

	arm_func_start WMSP_End
WMSP_End: ; 0x027E2EA0
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x200
	ldr r0, _027E2F4C ; =_027F8878
	ldr r4, [r0, #0x550]
	ldrh r0, [r4]
	cmp r0, #2
	beq _027E2ED8
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #2
	strh r1, [r0]
	mov r1, #3
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	b _027E2F40
_027E2ED8:
	add r0, sp, #0
	bl sub_027E2880
	ldrh r5, [r0, #4]
	cmp r5, #0
	beq _027E2F14
	bl WMSP_GetBuffer4Callback2Wm9
	mov r2, #2
	mov r1, #1
	strh r2, [r0]
	strh r1, [r0, #2]
	add r1, r1, #0x300
	strh r1, [r0, #4]
	strh r5, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E2F40
_027E2F14:
	mov r0, #1
	strh r0, [r4]
	bl PM_SetLEDPattern
	mov r0, #0
	strh r0, [r4]
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #2
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E2F40:
	add sp, sp, #0x200
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E2F4C: .word _027F8878
	arm_func_end WMSP_End
