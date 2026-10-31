	.include "asm/macros.inc"
	.include "asm/include/wm_req_StartConnect.inc"

	.text

	arm_func_start WMSP_StartConnectEx
WMSP_StartConnectEx: ; 0x027E3EC4
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x250
	ldr r1, _027E4454 ; =_027F8878
	add r4, sp, #0x50
	ldr r7, [r1, #0x550]
	ldr r5, [r1, #0x54c]
	ldrh r1, [r7]
	mov r6, r0
	cmp r1, #2
	bne _027E3EF8
	ldr r0, [r7, #0xc8]
	tst r0, #1
	beq _027E3F1C
_027E3EF8:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xc
	strh r1, [r0]
	mov r1, #3
	strh r1, [r0, #2]
	mov r1, #6
	strh r1, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	b _027E4448
_027E3F1C:
	ldr r0, [r6, #4]
	add r1, r5, #0x10
	mov r2, #0xc0
	bl MI_CpuCopy8
	ldrh r0, [r5, #0x4c]
	cmp r0, #0x10
	blo _027E3F68
	ldrb r0, [r5, #0x5b]
	tst r0, #1
	bne _027E3F68
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xc
	strh r1, [r0]
	mov r1, #0xb
	strh r1, [r0, #2]
	mov r1, #6
	strh r1, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	b _027E4448
_027E3F68:
	ldrh r1, [r5, #0x46]
	add r0, r7, #0x100
	mov r2, #1
	ldrh r0, [r0, #0xf4]
	mov r1, r2, lsl r1
	tst r1, r0
	beq _027E3F90
	rsb r0, r2, #0x2000
	tst r0, r1, asr #1
	bne _027E3FB0
_027E3F90:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xc
	strh r1, [r0]
	mov r1, #6
	strh r1, [r0, #2]
	strh r1, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	b _027E4448
_027E3FB0:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xc
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	mov r1, #6
	strh r1, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	add r0, r7, #0x100
	ldrh r1, [r0, #0xec]
	cmp r1, #1
	ldrh r1, [r5, #0x3e]
	bne _027E3FF8
	tst r1, #1
	movne r1, #1
	strneh r1, [r0, #0xec]
	moveq r1, #2
	b _027E4008
_027E3FF8:
	tst r1, #2
	movne r1, #2
	strneh r1, [r0, #0xec]
	moveq r1, #1
_027E4008:
	streqh r1, [r0, #0xec]
	ldrh r0, [r5, #0x3c]
	tst r0, #0x20
	movne r1, #1
	add r0, r7, #0x100
	moveq r1, #0
	strh r1, [r0, #0xee]
	ldrh r0, [r5, #0x4c]
	mov r1, r4
	cmp r0, #0
	moveq r0, #3
	movne r0, #2
	strh r0, [r7, #0xe6]
	mov r0, #0xc
	bl WMSP_SetAllParams
	cmp r0, #0
	beq _027E4448
	mov r0, r4
	mov r1, #0
	bl WMSP_WL_ParamSetNullKeyResponseMode
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E4074
	ldr r0, _027E4458 ; =0x00000216
	mov r2, #0
	bl WmspError_StartConnect__dup
	b _027E4448
_027E4074:
	ldrh r0, [r5, #0x4c]
	cmp r0, #0x10
	bhs _027E40D0
	ldrh r1, [r5, #0x42]
	cmp r1, #0
	moveq r0, #1
	beq _027E409C
	ldr r0, _027E445C ; =0x00002710
	bl _s32_div_f
	add r0, r0, #1
_027E409C:
	mov r0, r0, lsl #0x10
	mov r1, r0, lsr #0x10
	cmp r1, #0xff
	movhi r1, #0xff
	mov r0, r4
	bl WMSP_WL_ParamSetBeaconLostThreshold
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E40D0
	ldr r0, _027E4460 ; =0x0000020B
	mov r2, #0
	bl WmspError_StartConnect__dup
	b _027E4448
_027E40D0:
	mov r0, r4
	bl sub_027E28B0
	ldrh r1, [r0, #4]
	mov r2, #0
	cmp r1, #0
	beq _027E40F4
	ldr r0, _027E4464 ; =0x00000303
	bl WmspError_StartConnect__dup
	b _027E4448
_027E40F4:
	mov r0, #3
	strh r0, [r7]
	ldr r0, [r6, #0x20]
	mov r3, #1
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	mov r0, r0, lsl #0x10
	mov r8, r0, lsr #0x10
	mov r0, r4
	mov r1, r8
	bl WMSP_WL_MlmePowerManagement
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E4140
	mov r0, #1
	mov r2, #0
	bl WmspError_StartConnect__dup
	b _027E4448
_027E4140:
	strh r8, [r7, #0xc6]
	add r1, sp, #0xc
	add r0, r5, #0x10
	mov r2, #0x40
	bl MI_CpuCopy8
	ldrh r0, [r7, #0xe6]
	cmp r0, #2
	bne _027E419C
	mov r0, #0x20
	strh r0, [sp, #0x16]
	ldr r0, [r5, #0x54]
	add r1, sp, #0x20
	strh r0, [sp, #0x18]
	ldr r2, [r5, #0x54]
	add r0, r6, #8
	mov r2, r2, lsr #0x10
	strh r2, [sp, #0x1a]
	ldrh ip, [r5, #0x58]
	mov r3, #0
	mov r2, #0x18
	strh ip, [sp, #0x1c]
	strh r3, [sp, #0x1e]
	bl MI_CpuCopy8
_027E419C:
	add r2, sp, #0xc
	mov r0, r4
	mov r1, #0x7d0
	bl WMSP_WL_MlmeJoin
	ldrh r1, [r0, #4]
	cmp r1, #0
	ldreqh r2, [r0, #6]
	cmpeq r2, #0
	beq _027E41D0
	ldrh r2, [r0, #6]
	mov r0, #3
	bl WmspError_StartConnect__dup
	b _027E4448
_027E41D0:
	add r1, r7, #0x8a
	add r0, r0, #8
	add r1, r1, #0x100
	mov r2, #6
	bl MI_CpuCopy8
	add r0, r7, #0x8a
	add r1, sp, #6
	add r0, r0, #0x100
	mov r2, #6
	bl MI_CpuCopy8
	ldrh r2, [r6, #0x26]
	add r1, sp, #6
	mov r0, r4
	mov r3, #0x7d0
	bl WMSP_WL_MlmeAuthenticate
	ldrh r1, [r0, #4]
	cmp r1, #0xc
	ldreqh r2, [r0, #6]
	cmpeq r2, #0x13
	bne _027E4240
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xc
	strh r1, [r0]
	strh r1, [r0, #2]
	mov r1, #6
	strh r1, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	b _027E4448
_027E4240:
	cmp r1, #0
	ldreqh r2, [r0, #6]
	cmpeq r2, #0
	beq _027E4260
	ldrh r2, [r0, #6]
	mov r0, #4
	bl WmspError_StartConnect__dup
	b _027E4448
_027E4260:
	add r0, r7, #0x8a
	add r1, sp, #0
	add r0, r0, #0x100
	mov r2, #6
	bl MI_CpuCopy8
	add r1, sp, #0
	mov r0, r4
	mov r2, #1
	mov r3, #0x7d0
	bl WMSP_WL_MlmeAssociate
	mov r4, r0
	bl OS_DisableInterrupts
	ldrh r2, [r4, #4]
	mov r6, r0
	cmp r2, #0xc
	ldreqh r1, [r4, #6]
	cmpeq r1, #0x13
	bne _027E42CC
	bl OS_RestoreInterrupts
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xc
	strh r1, [r0]
	strh r1, [r0, #2]
	mov r1, #6
	strh r1, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	b _027E4448
_027E42CC:
	cmp r2, #0
	ldreqh r0, [r4, #6]
	cmpeq r0, #0
	beq _027E42F8
	mov r0, r6
	bl OS_RestoreInterrupts
	ldrh r1, [r4, #4]
	ldrh r2, [r4, #6]
	mov r0, #6
	bl WmspError_StartConnect__dup
	b _027E4448
_027E42F8:
	ldrh r1, [r4, #8]
	add r0, r7, #0x100
	strh r1, [r0, #0x88]
	ldrh r0, [r5, #0x58]
	add r1, r7, #0x1f8
	strh r0, [r7, #0xba]
	mov r0, #1
	mov r2, #0x10
	bl MIi_CpuClear16
	ldrh r0, [r5, #0x12]
	and r0, r0, #0xff
	tst r0, #2
	mov r0, r0, asr #2
	addeq r0, r0, #0x19
	and r4, r0, #0xff
	mov r0, r4
	bl WMSP_GetLinkLevel
	strh r0, [r7, #0xbc]
	mov r0, r4
	bl WMSP_FillRssiIntoList
	bl OS_DisableInterrupts
	add r1, r7, #0x100
	mov r2, #1
	strh r2, [r1, #0x82]
	strh r2, [r7, #0x86]
	ldr r1, [r7, #0x7bc]
	ldr r2, [r7, #0x7b8]
	cmp r1, #0
	mov r4, r0
	cmpeq r2, #0
	beq _027E4388
	bl OS_GetTick
	orr r0, r0, #1
	str r0, [r7, #0x738]
	orr r0, r1, #0
	str r0, [r7, #0x73c]
_027E4388:
	mov r0, #8
	strh r0, [r7]
	ldrb r0, [r5, #0x5b]
	tst r0, #4
	movne r1, #0x2a
	ldrh r0, [r5, #0x5c]
	moveq r1, #0
	add r0, r0, r1
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl WMSP_SetParentMaxSize
	ldrb r0, [r5, #0x5b]
	tst r0, #4
	movne r1, #6
	ldrh r0, [r5, #0x5e]
	moveq r1, #0
	add r0, r0, r1
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl WMSP_SetChildMaxSize
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #1
	strh r0, [r7, #0xc2]
	bl WMSP_GetBuffer4Callback2Wm9
	mov r4, r0
	mov r0, #0xc
	strh r0, [r4]
	mov r0, #0
	strh r0, [r4, #2]
	mov r0, #7
	strh r0, [r4, #8]
	add r0, r7, #0x100
	ldrh r2, [r0, #0x88]
	add r1, r7, #0x8a
	strh r2, [r4, #0xa]
	add r0, r1, #0x100
	add r1, r4, #0x10
	mov r2, #6
	bl MI_CpuCopy8
	ldrh r1, [r7, #0x30]
	mov r0, r4
	strh r1, [r4, #0x16]
	ldrh r1, [r7, #0x32]
	strh r1, [r4, #0x18]
	bl WMSP_ReturnResult2Wm9
	mov r0, r6
	bl OS_RestoreInterrupts
_027E4448:
	add sp, sp, #0x250
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_027E4454: .word _027F8878
_027E4458: .word 0x00000216
_027E445C: .word 0x00002710
_027E4460: .word 0x0000020B
_027E4464: .word 0x00000303
	arm_func_end WMSP_StartConnectEx

	arm_func_start WmspError_StartConnect__dup
WmspError_StartConnect__dup: ; 0x027E4468
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xc
	strh r1, [r0]
	mov r1, #1
	strh r1, [r0, #2]
	strh r6, [r0, #4]
	strh r5, [r0, #6]
	strh r4, [r0, #0xe]
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	arm_func_end WmspError_StartConnect__dup
