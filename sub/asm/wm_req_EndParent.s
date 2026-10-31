	.include "asm/macros.inc"
	.include "asm/include/wm_req_EndParent.inc"

	.text

	arm_func_start WMSP_EndParent
WMSP_EndParent: ; 0x027E32D8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x208
	ldr r0, _027E3494 ; =_027F8878
	ldr sl, [r0, #0x550]
	ldrh r0, [sl]
	cmp r0, #7
	beq _027E3310
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #9
	strh r1, [r0]
	mov r1, #3
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	b _027E3488
_027E3310:
	mov r0, #0
	strh r0, [sl, #0xf6]
	mov r8, #1
_027E331C:
	add r0, sl, #0x100
	ldrh r0, [r0, #0x82]
	mov r7, #1
	tst r0, r7, lsl r8
	beq _027E33EC
	add r0, sl, #0x128
	sub r1, r8, #1
	mov r2, #6
	mla r0, r1, r2, r0
	add r1, sp, #0
	bl MI_CpuCopy8
	mov sb, #0
	add r6, sp, #8
	add r5, sp, #0
	mov r4, #3
	b _027E3388
_027E335C:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl WMSP_WL_MlmeDeAuthenticate
	ldrh r0, [r0, #4]
	cmp r0, #0
	beq _027E3390
	cmp r0, #7
	cmpne r0, #0xc
	bne _027E3390
	add sb, sb, #1
_027E3388:
	cmp sb, #2
	blt _027E335C
_027E3390:
	bl OS_DisableInterrupts
	add r1, sl, #0x100
	ldrh r2, [r1, #0x82]
	tst r2, r7, lsl r8
	beq _027E33E8
	mvn r3, r7, lsl r8
	and r2, r2, r3
	strh r2, [r1, #0x82]
	ldrh r2, [sl, #0x86]
	add r1, sl, r8, lsl #3
	and r2, r2, r3
	strh r2, [sl, #0x86]
	mov r2, #0
	str r2, [r1, #0x738]
	str r2, [r1, #0x73c]
	bl OS_RestoreInterrupts
	mov r0, r8, lsl #0x10
	mov r1, r0, lsr #0x10
	add r2, sp, #0
	mov r0, #1
	bl WMSP_IndicateDisconnectionFromMyself
	b _027E33EC
_027E33E8:
	bl OS_RestoreInterrupts
_027E33EC:
	add r8, r8, #1
	cmp r8, #0x10
	blt _027E331C
	add r0, sp, #8
	mov r1, #1
	bl WMSP_WL_MlmeReset
	ldrh r1, [r0, #4]
	mov r0, #0
	cmp r1, #0
	beq _027E341C
	bl WmspError_EndParent__dup
	b _027E3488
_027E341C:
	strh r0, [sl, #0xc2]
	mov r1, #3
	strh r1, [sl]
	add r0, sp, #8
	bl sub_027E2898
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E3448
	ldr r0, _027E3498 ; =0x00000302
	bl WmspError_EndParent__dup
	b _027E3488
_027E3448:
	mov r0, #2
	strh r0, [sl]
	mov r1, #0
	str r1, [sl, #0x198]
	add r0, sl, #0x100
	strh r1, [r0, #0x96]
	add r0, sl, #0x19c
	mov r2, #0x50
	bl MI_CpuFill8
	bl WMSP_ResetSizeVars
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #9
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E3488:
	add sp, sp, #0x208
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	bx lr
	.align 2, 0
_027E3494: .word _027F8878
_027E3498: .word 0x00000302
	arm_func_end WMSP_EndParent

	arm_func_start WmspError_EndParent__dup
WmspError_EndParent__dup: ; 0x027E349C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #9
	strh r1, [r0]
	mov r1, #1
	strh r1, [r0, #2]
	strh r5, [r0, #4]
	strh r4, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end WmspError_EndParent__dup
