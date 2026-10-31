	.include "asm/macros.inc"
	.include "asm/include/wm_wmsp_indicate.inc"

	.text

	arm_func_start WmspFreeBufOfWL
WmspFreeBufOfWL: ; 0x027E1A08
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	ldr r1, _027E1A3C ; =_027F8878
	mov r4, r0
	ldr r0, [r1, #0x544]
	ldr r1, [r1, #0x548]
	mov r2, r5
	bl OS_FreeToHeap
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E1A3C: .word _027F8878
	arm_func_end WmspFreeBufOfWL

	arm_func_start WMSP_GetRssi8
WMSP_GetRssi8: ; 0x027E1A40
	tst r0, #2
	mov r0, r0, asr #2
	addeq r0, r0, #0x19
	and r0, r0, #0xff
	bx lr
	arm_func_end WMSP_GetRssi8

	arm_func_start WMSP_RequestResumeMP
WMSP_RequestResumeMP: ; 0x027E1A54
	stmdb sp!, {r4, lr}
	ldr r0, _027E1ACC ; =_027F8878
	ldr r4, [r0, #0x550]
	bl WMSP_GetInternalRequestBuf
	movs r1, r0
	moveq r0, #0
	beq _027E1A8C
	mov r0, #0x2d
	str r0, [r1]
	ldrh r3, [r4, #0x68]
	ldr r0, _027E1AD0 ; =_027F7900
	mov r2, #0
	str r3, [r1, #4]
	bl OS_SendMessage
_027E1A8C:
	cmp r0, #0
	movne r0, #1
	strneh r0, [r4, #0x66]
	bne _027E1AC4
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r1, #0x16
	strh r1, [r0, #4]
	mov r1, #0x2d
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
_027E1AC4:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E1ACC: .word _027F8878
_027E1AD0: .word _027F7900
	arm_func_end WMSP_RequestResumeMP

	arm_func_start WmspMPParentIntervalAlarmCallback
WmspMPParentIntervalAlarmCallback: ; 0x027E1AD4
	ldr ip, _027E1AE4 ; =WmspKickMPParent
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bx ip
	.align 2, 0
_027E1AE4: .word WmspKickMPParent
	arm_func_end WmspMPParentIntervalAlarmCallback

	arm_func_start WmspKickMPParent
WmspKickMPParent: ; 0x027E1AE8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl WMSP_GetInternalRequestBuf
	movs r1, r0
	ldr r4, _027E1B64 ; =_027F7878
	moveq r0, #0
	beq _027E1B1C
	mov r0, #0x2b
	str r0, [r1]
	add r0, r4, #0x88
	mov r2, #0
	str r5, [r1, #4]
	bl OS_SendMessage
_027E1B1C:
	cmp r0, #0
	bne _027E1B5C
	add r0, r4, #0x1000
	ldr r0, [r0, #0x54c]
	cmp r0, #0
	beq _027E1B5C
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r1, #0x16
	strh r1, [r0, #4]
	mov r1, #0x2b
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
_027E1B5C:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E1B64: .word _027F7878
	arm_func_end WmspKickMPParent

	arm_func_start WmspMaMultiPollAckAlarmCallback
WmspMaMultiPollAckAlarmCallback: ; 0x027E1B68
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _027E1BF0 ; =_027F8878
	mov r2, #0x40
	ldr r0, [r1, #0x544]
	ldr r1, [r1, #0x548]
	ldr r5, _027E1BF4 ; =_027F7878
	bl OS_AllocFromHeap
	mov r4, r0
	ldr r1, _027E1BF8 ; =0x00000185
	ldr r0, _027E1BFC ; =_027F78A0
	strh r1, [r4, #0xc]
	mov r2, #0
	mov r1, r4
	strh r2, [r4, #0xe]
	bl OS_SendMessage
	cmp r0, #0
	bne _027E1BE8
	mov r0, r4
	bl WmspFreeBufOfWL
	add r0, r5, #0x1000
	ldr r0, [r0, #0x54c]
	cmp r0, #0
	beq _027E1BE8
	bl WMSP_GetBuffer4Callback2Wm9
	mov r2, #0x80
	strh r2, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r1, #0x16
	strh r1, [r0, #4]
	strh r2, [r0, #6]
	bl WMSP_ReturnResult2Wm9
_027E1BE8:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E1BF0: .word _027F8878
_027E1BF4: .word _027F7878
_027E1BF8: .word 0x00000185
_027E1BFC: .word _027F78A0
	arm_func_end WmspMaMultiPollAckAlarmCallback

	arm_func_start WmspMPChildIntervalAlarmCallback
WmspMPChildIntervalAlarmCallback: ; 0x027E1C00
	ldr ip, _027E1C08 ; =WmspKickMPChild
	bx ip
	.align 2, 0
_027E1C08: .word WmspKickMPChild
	arm_func_end WmspMPChildIntervalAlarmCallback

	arm_func_start WmspKickMPChild
WmspKickMPChild: ; 0x027E1C0C
	stmdb sp!, {r4, lr}
	bl WMSP_GetInternalRequestBuf
	ldr r2, _027E1C94 ; =_027F8878
	movs r1, r0
	ldr r0, [r2, #0x550]
	mov r2, #0
	strh r2, [r0, #0x5e]
	strh r2, [r0, #0x60]
	ldr r4, _027E1C98 ; =_027F7878
	strh r2, [r0, #0x88]
	beq _027E1C4C
	mov r3, #0x2c
	add r0, r4, #0x88
	str r3, [r1]
	bl OS_SendMessage
	mov r2, r0
_027E1C4C:
	cmp r2, #0
	bne _027E1C8C
	add r0, r4, #0x1000
	ldr r0, [r0, #0x54c]
	cmp r0, #0
	beq _027E1C8C
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r1, #0x16
	strh r1, [r0, #4]
	mov r1, #0x2c
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
_027E1C8C:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E1C94: .word _027F8878
_027E1C98: .word _027F7878
	arm_func_end WmspKickMPChild

	arm_func_start WMSP_InitAlarm
WMSP_InitAlarm: ; 0x027E1C9C
	stmdb sp!, {r3, lr}
	ldr r0, _027E1CB8 ; =_0380B434
	bl sub_037FD3A0
	ldr r0, _027E1CBC ; =_0380B408
	bl sub_037FD3A0
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E1CB8: .word _0380B434
_027E1CBC: .word _0380B408
	arm_func_end WMSP_InitAlarm
