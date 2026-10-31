	.include "asm/macros.inc"
	.include "asm/include/wm_req_AutoDeAuth.inc"

	.text

	arm_func_start WMSP_AutoDeAuth
WMSP_AutoDeAuth: ; 0x027E7D4C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x208
	add r1, sp, #0
	add r0, r0, #4
	mov r2, #6
	bl MI_CpuCopy8
	mov r8, #0
	add r7, sp, #8
	add r6, sp, #0
	mov r5, #0x13
	b _027E7DA8
_027E7D78:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl WMSP_WL_MlmeDeAuthenticate
	mov r4, r0
	ldrh r0, [r4, #4]
	cmp r0, #0
	beq _027E7DB0
	cmp r0, #7
	cmpne r0, #0xc
	bne _027E7DB0
	add r8, r8, #1
_027E7DA8:
	cmp r8, #2
	blt _027E7D78
_027E7DB0:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x22
	strh r1, [r0]
	ldrh r1, [r4, #4]
	cmp r1, #0
	moveq r1, #0
	streqh r1, [r0, #2]
	beq _027E7DE8
	mov r1, #1
	strh r1, [r0, #2]
	mov r1, #5
	strh r1, [r0, #4]
	ldrh r1, [r4, #4]
	strh r1, [r0, #6]
_027E7DE8:
	bl WMSP_ReturnResult2Wm9
	add sp, sp, #0x208
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	arm_func_end WMSP_AutoDeAuth
