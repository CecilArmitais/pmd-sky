	.include "asm/macros.inc"
	.include "asm/include/wm_req_GetWirelessCounter.inc"

	.text

	arm_func_start WMSP_GetWirelessCounter
WMSP_GetWirelessCounter: ; 0x027E5AF4
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x200
	add r0, sp, #0
	bl sub_027E290C
	mov r5, r0
	ldrh r4, [r5, #4]
	cmp r4, #0
	beq _027E5B3C
	bl WMSP_GetBuffer4Callback2Wm9
	mov r2, #0x20
	mov r1, #1
	strh r2, [r0]
	strh r1, [r0, #2]
	rsb r1, r1, #0x308
	strh r1, [r0, #4]
	strh r4, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E5B6C
_027E5B3C:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r4, r0
	mov r0, #0x20
	strh r0, [r4]
	mov r3, #0
	add r0, r5, #8
	add r1, r4, #8
	mov r2, #0xb4
	strh r3, [r4, #2]
	bl MIi_CpuCopy16
	mov r0, r4
	bl WMSP_ReturnResult2Wm9
_027E5B6C:
	add sp, sp, #0x200
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end WMSP_GetWirelessCounter
