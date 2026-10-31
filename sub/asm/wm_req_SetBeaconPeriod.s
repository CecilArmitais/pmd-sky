	.include "asm/macros.inc"
	.include "asm/include/wm_req_SetBeaconPeriod.inc"

	.text

	arm_func_start WMSP_SetBeaconPeriod
WMSP_SetBeaconPeriod: ; 0x027E8740
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x200
	ldr r1, [r0, #4]
	add r0, sp, #0
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	bl WMSP_WL_ParamSetBeaconPeriod
	ldrh r4, [r0, #4]
	cmp r4, #0
	beq _027E8790
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x24
	strh r1, [r0]
	mov r2, #1
	ldr r1, _027E87B4 ; =0x00000242
	strh r2, [r0, #2]
	strh r1, [r0, #4]
	strh r4, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E87A8
_027E8790:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x24
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E87A8:
	add sp, sp, #0x200
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E87B4: .word 0x00000242
	arm_func_end WMSP_SetBeaconPeriod
