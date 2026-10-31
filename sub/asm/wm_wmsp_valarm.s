	.include "asm/macros.inc"
	.include "asm/include/wm_wmsp_valarm.inc"

	.text

	arm_func_start WMSP_InitVAlarm
WMSP_InitVAlarm: ; 0x027E5B78
	ldr ip, _027E5B84 ; =OS_CreateVAlarm
	ldr r0, _027E5B88 ; =_0380B460
	bx ip
	.align 2, 0
_027E5B84: .word OS_CreateVAlarm
_027E5B88: .word _0380B460
	arm_func_end WMSP_InitVAlarm

	arm_func_start WMSP_CancelVAlarm
WMSP_CancelVAlarm: ; 0x027E5B8C
	ldr ip, _027E5B98 ; =OS_CancelVAlarm
	ldr r0, _027E5B9C ; =_0380B460
	bx ip
	.align 2, 0
_027E5B98: .word OS_CancelVAlarm
_027E5B9C: .word _0380B460
	arm_func_end WMSP_CancelVAlarm

	arm_func_start WMSP_SetVAlarm
WMSP_SetVAlarm: ; 0x027E5BA0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r1, _027E5C40 ; =_027F8878
	ldr r0, _027E5C44 ; =_0380B460
	ldr r4, [r1, #0x550]
	ldrh r1, [r4, #0xe6]
	cmp r1, #1
	bne _027E5BF0
	ldr r1, [r0]
	cmp r1, #0
	beq _027E5BD0
	bl OS_CancelVAlarm
_027E5BD0:
	ldr r0, _027E5C44 ; =_0380B460
	mov r1, #0xcb
	mov ip, #3
	ldr r3, _027E5C48 ; =WmspParentAdjustVSync
	add r2, r1, #0x3c
	str ip, [sp]
	bl OS_SetVAlarm
	b _027E5C34
_027E5BF0:
	cmp r1, #2
	bne _027E5C34
	mov r1, #0
	str r1, [r4, #0x1c]
	ldr r1, [r0]
	cmp r1, #0
	beq _027E5C10
	bl OS_CancelVAlarm
_027E5C10:
	ldr r0, _027E5C44 ; =_0380B460
	mov r2, #1
	mov r1, #0xc8
	ldr r3, _027E5C4C ; =WmspChildAdjustVSync1
	str r2, [sp]
	add r2, r1, #0x3f
	bl OS_SetVAlarm
	mov r0, #0
	str r0, [r4, #0xd8]
_027E5C34:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	.align 2, 0
_027E5C40: .word _027F8878
_027E5C44: .word _0380B460
_027E5C48: .word WmspParentAdjustVSync
_027E5C4C: .word WmspChildAdjustVSync1
	arm_func_end WMSP_SetVAlarm

	arm_func_start WmspChildAdjustVSync1
WmspChildAdjustVSync1: ; 0x027E5C50
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r1, _027E5D8C ; =_027F8878
	ldr r2, _027E5D90 ; =0x0380FFF0
	ldr r0, [r1, #0x550]
	ldrh r3, [r2]
	str r3, [r0, #0xd0]
	ldr r2, [r0, #0xd4]
	cmp r2, r3
	beq _027E5D30
	str r3, [r0, #0xd4]
	ldr r1, [r1, #0x550]
	ldr r3, _027E5D94 ; =0x048080F8
	ldr r2, [r1, #0xd0]
	mov r2, r2, lsl #6
	str r2, [r1, #0xd0]
	ldrh r2, [r3]
	ldrh lr, [r3, #2]
	ldrh r4, [r3]
	cmp r2, r4
	ldrhih lr, [r3, #2]
	ldr r3, _027E5D98 ; =0x04000006
	ldr r2, _027E5D9C ; =0x00000107
	ldrh ip, [r3]
	ldr r3, _027E5DA0 ; =0x003FFFC0
	sub ip, r2, ip
	orr lr, r4, lr, lsl #16
	ldr r2, [r1, #0xd0]
	and lr, lr, r3
	rsb ip, ip, ip, lsl #7
	add ip, ip, lr, lsl #1
	and lr, r3, ip, lsr #1
	cmp r2, lr
	movhi r2, #0
	strhi r2, [r1, #0xd8]
	bhi _027E5D30
	mov ip, #1
	b _027E5D20
_027E5CE8:
	ldr r2, [r1, #0xd0]
	add r2, r2, #0x4b
	add r3, r2, #0x4100
	str r3, [r1, #0xd0]
	cmp r3, lr
	bls _027E5D1C
	ldr r2, _027E5DA4 ; =0x0000400E
	sub r3, r3, lr
	cmp r3, r2
	str r3, [r1, #0xd8]
	movhi r2, #0
	strhi r2, [r1, #0xd8]
	b _027E5D30
_027E5D1C:
	add ip, ip, #1
_027E5D20:
	cmp ip, #0x1e
	blt _027E5CE8
	mov r2, #0
	str r2, [r1, #0xd8]
_027E5D30:
	ldr r1, [r0, #0xd8]
	cmp r1, #0x7f
	bls _027E5D5C
	ldr r0, _027E5DA8 ; =_0380B460
	mov r1, #0xd0
	mov ip, #2
	ldr r3, _027E5DAC ; =WmspChildAdjustVSync2
	add r2, r1, #0x37
	str ip, [sp]
	bl OS_SetVAlarm
	b _027E5D80
_027E5D5C:
	mov r2, #1
	str r2, [r0, #0x1c]
	mov r1, #4
	str r1, [sp]
	ldrsh r1, [r0, #0x42]
	ldr r0, _027E5DA8 ; =_0380B460
	ldr r3, _027E5DB0 ; =WmspChildVAlarmMP
	rsb r2, r2, #0x108
	bl OS_SetVAlarm
_027E5D80:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	.align 2, 0
_027E5D8C: .word _027F8878
_027E5D90: .word 0x0380FFF0
_027E5D94: .word 0x048080F8
_027E5D98: .word 0x04000006
_027E5D9C: .word 0x00000107
_027E5DA0: .word 0x003FFFC0
_027E5DA4: .word 0x0000400E
_027E5DA8: .word _0380B460
_027E5DAC: .word WmspChildAdjustVSync2
_027E5DB0: .word WmspChildVAlarmMP
	arm_func_end WmspChildAdjustVSync1

	arm_func_start WmspChildAdjustVSync2
WmspChildAdjustVSync2: ; 0x027E5DB4
	stmdb sp!, {r3, lr}
	ldr r1, _027E5E60 ; =0x04000006
	ldr r0, _027E5E64 ; =_027F8878
	ldrh ip, [r1]
	ldr r0, [r0, #0x550]
	cmp ip, #0xd0
	blt _027E5E2C
	cmp ip, #0xd2
	bge _027E5E2C
	ldr r1, [r0, #0xd8]
	cmp r1, #0x7f
	blo _027E5E2C
	mov r3, #1
	b _027E5E04
_027E5DEC:
	ldr r2, [r0, #0xd8]
	rsb r1, r3, r3, lsl #6
	add r1, r1, #0x7f
	cmp r2, r1
	blo _027E5E0C
	add r3, r3, #1
_027E5E04:
	cmp r3, #7
	blt _027E5DEC
_027E5E0C:
	ldr r1, _027E5E60 ; =0x04000006
	rsb r2, r3, #1
	add r2, ip, r2
	strh r2, [r1]
	ldr r2, [r0, #0xd8]
	rsb r1, r3, r3, lsl #6
	sub r1, r2, r1
	str r1, [r0, #0xd8]
_027E5E2C:
	ldr r1, [r0, #0xd8]
	ldr r2, _027E5E68 ; =0x00000107
	cmp r1, #0x7f
	movhs r1, #0
	strhs r1, [r0, #0x1c]
	mov r1, #4
	str r1, [sp]
	ldrsh r1, [r0, #0x42]
	ldr r0, _027E5E6C ; =_0380B460
	ldr r3, _027E5E70 ; =WmspChildVAlarmMP
	bl OS_SetVAlarm
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E5E60: .word 0x04000006
_027E5E64: .word _027F8878
_027E5E68: .word 0x00000107
_027E5E6C: .word _0380B460
_027E5E70: .word WmspChildVAlarmMP
	arm_func_end WmspChildAdjustVSync2

	arm_func_start WmspChildVAlarmMP
WmspChildVAlarmMP: ; 0x027E5E74
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r0, _027E5F78 ; =_027F8878
	ldr r4, [r0, #0x550]
	ldr r0, [r4, #0xc]
	cmp r0, #1
	bne _027E5F6C
	ldr r0, _027E5F7C ; =_0380B460
	mov r2, #1
	mov r1, #0xc8
	ldr r3, _027E5F80 ; =WmspChildAdjustVSync1
	str r2, [sp]
	add r2, r1, #0x3f
	bl OS_SetVAlarm
	ldr r0, [r4, #0x7bc]
	ldr r1, [r4, #0x7b8]
	cmp r0, #0
	cmpeq r1, #0
	beq _027E5F68
	bl OS_GetTick
	ldr r3, [r4, #0x73c]
	ldr ip, [r4, #0x738]
	cmp r3, #0
	cmpeq ip, #0
	orr lr, r1, #0
	orr r1, r0, #1
	mov r0, #0
	beq _027E5F68
	ldr r2, [r4, #0x7b8]
	subs ip, r1, ip
	ldr r1, [r4, #0x7bc]
	sbc r3, lr, r3
	cmp r3, r1
	cmpeq ip, r2
	bls _027E5F68
	str r0, [r4, #0x738]
	str r0, [r4, #0x73c]
	bl WMSP_GetInternalRequestBuf
	movs r1, r0
	moveq r0, #0
	beq _027E5F34
	mov r0, #0x25
	str r0, [r1]
	ldr r3, _027E5F84 ; =0x00008001
	mov r2, #0
	ldr r0, _027E5F88 ; =_027F7900
	stmib r1, {r2, r3}
	bl OS_SendMessage
_027E5F34:
	cmp r0, #0
	bne _027E5F6C
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r1, #0x16
	strh r1, [r0, #4]
	mov r1, #0x25
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E5F6C
_027E5F68:
	bl WmspFromVAlarmToWmspThread
_027E5F6C:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	.align 2, 0
_027E5F78: .word _027F8878
_027E5F7C: .word _0380B460
_027E5F80: .word WmspChildAdjustVSync1
_027E5F84: .word 0x00008001
_027E5F88: .word _027F7900
	arm_func_end WmspChildVAlarmMP

	arm_func_start WmspParentAdjustVSync
WmspParentAdjustVSync: ; 0x027E5F8C
	stmdb sp!, {r3, lr}
	ldr r0, _027E602C ; =_027F8878
	ldr r0, [r0, #0x550]
	ldrh r1, [r0, #0xdc]
	cmp r1, #0x3c
	blo _027E5FC8
	ldr r2, _027E6030 ; =0x04000006
	ldrh r1, [r2]
	cmp r1, #0xcb
	blt _027E5FD0
	cmp r1, #0xd2
	strlth r1, [r2]
	movlt r1, #0
	strlth r1, [r0, #0xdc]
	b _027E5FD0
_027E5FC8:
	add r1, r1, #1
	strh r1, [r0, #0xdc]
_027E5FD0:
	ldr r1, _027E6030 ; =0x04000006
	ldr r2, _027E6034 ; =0x048080F8
	ldrh lr, [r1]
	ldrh r1, [r2]
	ldrh r3, [r2, #2]
	ldrh ip, [r2]
	cmp r1, ip
	ldrhih r3, [r2, #2]
	ldr r1, _027E6038 ; =0x0380FFF0
	orr r3, ip, r3, lsl #16
	rsb r2, lr, lr, lsl #7
	rsb r2, r2, r3, lsl #1
	mov r3, r2, lsr #7
	strh r3, [r1]
	mov r2, #5
	str r2, [sp]
	ldrsh r1, [r0, #0x40]
	ldr r0, _027E603C ; =_0380B460
	ldr r3, _027E6040 ; =WmspParentVAlarmMP
	rsb r2, r2, #0x10c
	bl OS_SetVAlarm
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E602C: .word _027F8878
_027E6030: .word 0x04000006
_027E6034: .word 0x048080F8
_027E6038: .word 0x0380FFF0
_027E603C: .word _0380B460
_027E6040: .word WmspParentVAlarmMP
	arm_func_end WmspParentAdjustVSync

	arm_func_start WmspParentVAlarmMP
WmspParentVAlarmMP: ; 0x027E6044
	stmdb sp!, {r3, lr}
	ldr r0, _027E6084 ; =_027F8878
	ldr r0, [r0, #0x550]
	ldr r0, [r0, #0xc]
	cmp r0, #1
	bne _027E607C
	ldr r0, _027E6088 ; =_0380B460
	mov r1, #0xcb
	mov ip, #3
	ldr r3, _027E608C ; =WmspParentAdjustVSync
	add r2, r1, #0x3c
	str ip, [sp]
	bl OS_SetVAlarm
	bl WmspFromVAlarmToWmspThread
_027E607C:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E6084: .word _027F8878
_027E6088: .word _0380B460
_027E608C: .word WmspParentAdjustVSync
	arm_func_end WmspParentVAlarmMP

	arm_func_start WmspFromVAlarmToWmspThread
WmspFromVAlarmToWmspThread: ; 0x027E6090
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _027E6138 ; =_027F8878
	ldr r4, _027E613C ; =_027F7878
	ldr r5, [r0, #0x550]
	bl OS_DisableInterrupts
	ldrh r1, [r5, #0xce]
	cmp r1, #1
	bne _027E60B8
	bl OS_RestoreInterrupts
	b _027E6130
_027E60B8:
	mov r1, #1
	strh r1, [r5, #0xce]
	bl OS_RestoreInterrupts
	bl WMSP_GetInternalRequestBuf
	movs r1, r0
	moveq r0, #0
	beq _027E60E8
	mov r3, #0x1c
	add r0, r4, #0x88
	mov r2, #0
	str r3, [r1]
	bl OS_SendMessage
_027E60E8:
	cmp r0, #0
	bne _027E6130
	mov r0, #0
	strh r0, [r5, #0xce]
	add r0, r4, #0x1000
	ldr r0, [r0, #0x54c]
	cmp r0, #0
	beq _027E6130
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r1, #0x16
	strh r1, [r0, #4]
	mov r1, #0x1c
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
_027E6130:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E6138: .word _027F8878
_027E613C: .word _027F7878
	arm_func_end WmspFromVAlarmToWmspThread
