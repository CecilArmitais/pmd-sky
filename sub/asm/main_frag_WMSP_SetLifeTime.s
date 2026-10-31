	.include "asm/macros.inc"
	.include "asm/include/main_frag_WMSP_SetLifeTime.inc"

	.text

	arm_func_start WMSP_SetLifeTime
WMSP_SetLifeTime: ; 0x027E5784
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x200
	ldmib r0, {r1, r2, r3}
	ldr r0, [r0, #0x10]
	mov r1, r1, lsl #0x10
	mov r4, r0, lsl #0x10
	mov r2, r2, lsl #0x10
	mov r3, r3, lsl #0x10
	ldr ip, _027E58A4 ; =_027F8878
	mov r5, r4, lsr #0x10
	add r0, sp, #0
	mov r1, r1, lsr #0x10
	mov r2, r2, lsr #0x10
	mov r3, r3, lsr #0x10
	ldr r4, [ip, #0x550]
	bl WMSP_WL_ParamSetLifeTime
	ldrh r6, [r0, #4]
	cmp r6, #0
	beq _027E57F8
	bl WMSP_GetBuffer4Callback2Wm9
	mov r2, #0x1d
	mov r1, #1
	strh r2, [r0]
	strh r1, [r0, #2]
	add r1, r1, #0x210
	strh r1, [r0, #4]
	strh r6, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E5898
_027E57F8:
	ldr r0, _027E58A8 ; =0x0000FFFF
	cmp r5, r0
	beq _027E584C
	cmp r5, #0
	moveq r1, #1
	moveq r0, #0
	beq _027E5840
	mov r0, #0x64
	mul r2, r5, r0
	ldr r0, _027E58AC ; =0x000082EA
	mov r1, #0
	umull ip, r3, r2, r0
	mla r3, r2, r1, r3
	mov r1, r2, asr #0x1f
	mla r3, r1, r0, r3
	mov r1, ip, lsr #6
	mov r0, r3, lsr #6
	orr r1, r1, r3, lsl #26
_027E5840:
	str r1, [r4, #0x7b8]
	str r0, [r4, #0x7bc]
	b _027E5858
_027E584C:
	mov r0, #0
	str r0, [r4, #0x7b8]
	str r0, [r4, #0x7bc]
_027E5858:
	bl OS_GetTick
	orr r1, r1, #0
	orr r2, r0, #1
	mov r3, #0
_027E5868:
	add r0, r4, r3, lsl #3
	str r2, [r0, #0x738]
	add r3, r3, #1
	str r1, [r0, #0x73c]
	cmp r3, #0x10
	blt _027E5868
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x1d
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E5898:
	add sp, sp, #0x200
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027E58A4: .word _027F8878
_027E58A8: .word 0x0000FFFF
_027E58AC: .word 0x000082EA
	arm_func_end WMSP_SetLifeTime
