	.include "asm/macros.inc"
	.include "asm/include/wm_req_PowerOff.inc"

	.text

	arm_func_start WMSP_PowerOff
WMSP_PowerOff: ; 0x027E8314
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x200
	ldr r0, _027E83BC ; =_027F8878
	ldr r5, [r0, #0x550]
	ldrh r0, [r5]
	cmp r0, #2
	beq _027E834C
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #6
	strh r1, [r0]
	mov r1, #3
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	b _027E83B0
_027E834C:
	add r0, sp, #0
	bl sub_027E2880
	mov r4, r0
	ldrh r0, [r4, #4]
	cmp r0, #0
	beq _027E8390
	bl WMSP_GetBuffer4Callback2Wm9
	mov r2, #6
	mov r1, #1
	strh r2, [r0]
	strh r1, [r0, #2]
	add r1, r1, #0x300
	strh r1, [r0, #4]
	ldrh r1, [r4, #4]
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E83B0
_027E8390:
	mov r0, #1
	strh r0, [r5]
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #6
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E83B0:
	add sp, sp, #0x200
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E83BC: .word _027F8878
	arm_func_end WMSP_PowerOff
