	.include "asm/macros.inc"
	.include "asm/include/wm_req_SetEntry.inc"

	.text

	arm_func_start WMSP_SetEntry
WMSP_SetEntry: ; 0x027E7CBC
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x280
	ldr r1, _027E7D48 ; =_027F8878
	ldr r2, [r0, #4]
	ldr r4, [r1, #0x550]
	add r0, sp, #0
	strh r2, [r4, #0xf6]
	add r1, r4, #0xe8
	bl WMSP_CopyParentParam
	ldrh r1, [r4, #0xec]
	add r0, sp, #0x80
	add r1, r1, #0x10
	mov r1, r1, lsl #0x10
	add r2, sp, #0
	mov r1, r1, lsr #0x10
	bl WMSP_WL_ParamSetGameInfo
	mov r4, r0
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x21
	strh r1, [r0]
	ldrh r1, [r4, #4]
	cmp r1, #0
	moveq r1, #0
	streqh r1, [r0, #2]
	beq _027E7D38
	mov r1, #1
	strh r1, [r0, #2]
	add r1, r1, #0x244
	strh r1, [r0, #4]
	ldrh r1, [r4, #4]
	strh r1, [r0, #6]
_027E7D38:
	bl WMSP_ReturnResult2Wm9
	add sp, sp, #0x280
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E7D48: .word _027F8878
	arm_func_end WMSP_SetEntry
