	.include "asm/macros.inc"
	.include "asm/include/wm_req_Reset.inc"

	.text

	arm_func_start WMSP_Reset
WMSP_Reset: ; 0x027E2A90
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x210
	ldr r0, _027E2E5C ; =_027F8878
	mov r4, #0
	ldr r8, [r0, #0x550]
	bl OS_DisableInterrupts
	ldr r1, [r8, #0xc]
	mov r5, r0
	cmp r1, #1
	bne _027E2AEC
	mov r0, r4
	str r0, [r8, #0xc]
	mov r4, #1
	bl WMSP_CancelVAlarm
	bl WMSP_SetThreadPriorityLow
	ldrh r0, [r8]
	cmp r0, #0xa
	moveq r0, #8
	streqh r0, [r8]
	beq _027E2AEC
	cmp r0, #9
	moveq r0, #7
	streqh r0, [r8]
_027E2AEC:
	ldrh r1, [r8]
	add r0, r1, #0xf9
	add r0, r0, #0xff00
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	cmp r0, #1
	bhi _027E2B20
	add r0, r8, #0x100
	cmp r1, #7
	moveq sl, #1
	ldrh sb, [r0, #0x82]
	movne sl, #0
	b _027E2B24
_027E2B20:
	mov sb, #0
_027E2B24:
	add r0, r8, #0x100
	mov r1, #0
	strh r1, [r0, #0x82]
	strh r1, [r8, #0x86]
	str r1, [r8, #0x14]
	str r1, [r8, #0x10]
	str r1, [r8, #0x1c]
	mov r0, r5
	strh r1, [r8, #0xc2]
	bl OS_RestoreInterrupts
	cmp r4, #0
	beq _027E2B5C
	ldr r0, _027E2E60 ; =0x0000FFFF
	bl WMSP_CleanSendQueue
_027E2B5C:
	cmp sl, #0
	movne r0, #0
	strneh r0, [r8, #0xf6]
	cmp sb, #0
	beq _027E2BB8
	mov r7, #0
	add r5, r8, #0x128
	add r4, r8, #0x8a
	mov r6, #1
	mov fp, #6
_027E2B84:
	tst sb, r6, lsl r7
	beq _027E2BAC
	cmp r7, #0
	addeq r2, r4, #0x100
	subne r0, r7, #1
	mlane r2, r0, fp, r5
	mov r1, r7, lsl #0x10
	mov r0, sl
	mov r1, r1, lsr #0x10
	bl WMSP_IndicateDisconnectionFromMyself
_027E2BAC:
	add r7, r7, #1
	cmp r7, #0x10
	blt _027E2B84
_027E2BB8:
	add r0, r8, #0x128
	mov r1, #0
	mov r2, #0x5a
	bl MI_CpuFill8
	add r0, sp, #0x10
	bl WMSP_WL_DevGetStationState
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E2BE8
	mov r0, #0x308
	bl WmspError_Reset__dup
	b _027E2E50
_027E2BE8:
	ldrh r4, [r0, #6]
	add r0, sp, #0x10
	bl WMSP_WL_ParamGetMode
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E2C0C
	mov r0, #0x284
	bl WmspError_Reset__dup
	b _027E2E50
_027E2C0C:
	ldrh r1, [r0, #6]
	cmp r4, #0x20
	bgt _027E2C50
	bge _027E2D24
	cmp r4, #0
	bgt _027E2C2C
	beq _027E2D48
	b _027E2E28
_027E2C2C:
	cmp r4, #0x12
	bgt _027E2E28
	cmp r4, #0x10
	blt _027E2E28
	beq _027E2D68
	cmp r4, #0x11
	cmpne r4, #0x12
	beq _027E2DC0
	b _027E2E28
_027E2C50:
	cmp r4, #0x30
	bgt _027E2C60
	beq _027E2C68
	b _027E2E28
_027E2C60:
	cmp r4, #0x40
	bne _027E2E28
_027E2C68:
	add r0, r1, #0xfe
	add r0, r0, #0xff00
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	cmp r0, #1
	bhi _027E2CEC
	add r0, r8, #0x8a
	add r1, sp, #0xa
	add r0, r0, #0x100
	mov r2, #6
	bl MI_CpuCopy8
	mov r6, #0
	add r5, sp, #0xa
	mov r4, #3
	b _027E2CE0
_027E2CA4:
	add r0, sp, #0x10
	mov r1, r5
	mov r2, r4
	bl WMSP_WL_MlmeDeAuthenticate
	ldrh r0, [r0, #4]
	cmp r0, #0
	beq _027E2CD0
	cmp r0, #7
	cmpne r0, #0xc
	beq _027E2CDC
	b _027E2D24
_027E2CD0:
	mov r0, #3
	strh r0, [r8]
	b _027E2D24
_027E2CDC:
	add r6, r6, #1
_027E2CE0:
	cmp r6, #2
	blt _027E2CA4
	b _027E2D24
_027E2CEC:
	cmp r1, #1
	bne _027E2D24
	add r0, sp, #4
	mov r1, #0xff
	mov r2, #6
	bl MI_CpuFill8
	add r1, sp, #4
	add r0, sp, #0x10
	mov r2, #3
	bl WMSP_WL_MlmeDeAuthenticate
	ldrh r0, [r0, #4]
	cmp r0, #0
	moveq r0, #3
	streqh r0, [r8]
_027E2D24:
	add r0, sp, #0x10
	mov r1, #1
	bl WMSP_WL_MlmeReset
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E2D48
	mov r0, #0
	bl WmspError_Reset__dup
	b _027E2E50
_027E2D48:
	add r0, sp, #0x10
	bl WMSP_WL_DevIdle
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E2D68
	ldr r0, _027E2E64 ; =0x00000302
	bl WmspError_Reset__dup
	b _027E2E50
_027E2D68:
	add r0, r8, #0x100
	ldrh r0, [r0, #0xee]
	cmp r0, #0
	bne _027E2DA8
	add r0, sp, #0x10
	mov r1, #1
	bl WMSP_WL_ParamSetPreambleType
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E2D9C
	ldr r0, _027E2E68 ; =0x0000020E
	bl WmspError_Reset__dup
	b _027E2E50
_027E2D9C:
	add r0, r8, #0x100
	mov r1, #1
	strh r1, [r0, #0xee]
_027E2DA8:
	mov r0, #2
	strh r0, [r8]
	mov r0, #0
	str r0, [r8, #0x198]
	bl WMSP_ResetSizeVars
	b _027E2E38
_027E2DC0:
	cmp r1, #0
	bne _027E2DFC
	mov r0, #1
	mov r1, #0
	str r0, [sp]
	add r0, sp, #0x10
	mov r2, r1
	mov r3, #0x14
	bl WMSP_WL_DevTestSignal
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E2DFC
	ldr r0, _027E2E6C ; =0x00000309
	bl WmspError_Reset__dup
	b _027E2E50
_027E2DFC:
	add r0, sp, #0x10
	bl WMSP_WL_DevIdle
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E2E1C
	ldr r0, _027E2E64 ; =0x00000302
	bl WmspError_Reset__dup
	b _027E2E50
_027E2E1C:
	mov r0, #2
	strh r0, [r8]
	b _027E2E38
_027E2E28:
	mov r0, #0x308
	mov r1, #0
	bl WmspError_Reset__dup
	b _027E2E50
_027E2E38:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #1
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E2E50:
	add sp, sp, #0x210
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027E2E5C: .word _027F8878
_027E2E60: .word 0x0000FFFF
_027E2E64: .word 0x00000302
_027E2E68: .word 0x0000020E
_027E2E6C: .word 0x00000309
	arm_func_end WMSP_Reset

	arm_func_start WmspError_Reset__dup
WmspError_Reset__dup: ; 0x027E2E70
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #1
	strh r1, [r0]
	strh r1, [r0, #2]
	strh r5, [r0, #4]
	strh r4, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end WmspError_Reset__dup
