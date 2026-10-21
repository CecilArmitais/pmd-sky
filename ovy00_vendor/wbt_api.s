	.include "asm/macros.inc"
	.include "include/wbt_api.inc"

	.text

	arm_func_start WBT_PrintBTList
WBT_PrintBTList: ; 0x022C2D18
	ldr r0, _022C2D38 ; =ov00_0231EE88
	ldr r0, [r0, #0x440]
	cmp r0, #0
	bxeq lr
_022C2D28:
	ldr r0, [r0, #0x28]
	cmp r0, #0
	bne _022C2D28
	bx lr
	.align 2, 0
_022C2D38: .word ov00_0231EE88
	arm_func_end WBT_PrintBTList

	arm_func_start WBT_AidbitmapToAid
WBT_AidbitmapToAid: ; 0x022C2D3C
	cmp r0, #0
	mvneq r0, #0
	bxeq lr
	mvn r1, r0
	sub r0, r0, #1
	and r0, r1, r0
	clz r0, r0
	rsb r0, r0, #0x20
	bx lr
	arm_func_end WBT_AidbitmapToAid

	arm_func_start WBT_InitParent
WBT_InitParent: ; 0x022C2D60
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	bl OS_DisableInterrupts
	ldr r3, _022C2E0C ; =ov00_0231EE88
	mov r4, r0
	ldr r0, [r3]
	cmp r0, #0
	bne _022C2E00
	mov r1, #0
	mov ip, #1
	ldr r0, _022C2E10 ; =ov00_0231EFD4
	mov r2, r1
	str ip, [r3]
	bl WBT_InitContext
	ldr r3, _022C2E0C ; =ov00_0231EE88
	ldr r0, _022C2E14 ; =ov00_0231EE8C
	mov r1, #0
	mov r2, #0x148
	str r5, [r3, #0x16c]
	bl MI_CpuFill8
	mov r0, #2
	sub r2, r0, #1
	ldr r3, _022C2E14 ; =ov00_0231EE8C
	ldr r0, _022C2E0C ; =ov00_0231EE88
_022C2DC8:
	ldr r1, [r0, #0x150]
	subs r2, r2, #1
	str r1, [r3]
	str r3, [r0, #0x150]
	add r3, r3, #0xa4
	bpl _022C2DC8
	ldr r1, _022C2E0C ; =ov00_0231EE88
	mov r2, #0
	ldr r0, _022C2E18 ; =ov00_0231F288
	str r2, [r1, #0x438]
	sub r1, r7, #0xe
	strh r1, [r0, #0x3e]
	sub r1, r6, #0xe
	strh r1, [r0, #0x3c]
_022C2E00:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C2E0C: .word ov00_0231EE88
_022C2E10: .word ov00_0231EFD4
_022C2E14: .word ov00_0231EE8C
_022C2E18: .word ov00_0231F288
	arm_func_end WBT_InitParent

	arm_func_start WBT_InitChild
WBT_InitChild: ; 0x022C2E1C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	ldr r3, _022C2EA0 ; =ov00_0231EE88
	mov r4, r0
	ldr r0, [r3]
	cmp r0, #0
	bne _022C2E94
	mov r1, #0
	mov ip, #1
	ldr r0, _022C2EA4 ; =ov00_0231EFD4
	mov r2, r1
	str ip, [r3]
	bl WBT_InitContext
	ldr r3, _022C2EA0 ; =ov00_0231EE88
	ldr r0, _022C2EA8 ; =ov00_0231EE8C
	mov r1, #0
	mov r2, #0x148
	str r5, [r3, #0x16c]
	bl MI_CpuFill8
	mov r0, #2
	sub r2, r0, #1
	ldr r3, _022C2EA8 ; =ov00_0231EE8C
	ldr r0, _022C2EA0 ; =ov00_0231EE88
_022C2E7C:
	ldr r1, [r0, #0x150]
	subs r2, r2, #1
	str r1, [r3]
	str r3, [r0, #0x150]
	add r3, r3, #0xa4
	bpl _022C2E7C
_022C2E94:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022C2EA0: .word ov00_0231EE88
_022C2EA4: .word ov00_0231EFD4
_022C2EA8: .word ov00_0231EE8C
	arm_func_end WBT_InitChild

	arm_func_start WBT_End
WBT_End: ; 0x022C2EAC
	stmdb sp!, {r4, lr}
	bl OS_DisableInterrupts
	ldr r2, _022C2EE8 ; =ov00_0231EE88
	mov r4, r0
	ldr r0, [r2]
	cmp r0, #0
	beq _022C2EDC
	mov r1, #0
	str r1, [r2]
	ldr r0, _022C2EEC ; =ov00_0231EFD4
	str r1, [r2, #0x16c]
	bl WBT_ResetContext
_022C2EDC:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, pc}
	.align 2, 0
_022C2EE8: .word ov00_0231EE88
_022C2EEC: .word ov00_0231EFD4
	arm_func_end WBT_End

	arm_func_start WBT_SetOwnAid
WBT_SetOwnAid: ; 0x022C2EF0
	ldr r3, _022C2F1C ; =ov00_0231EFD4
	mvn r1, #0
	ldr r2, [r3, #0x2ec]
	cmp r2, r1
	bxne lr
	add r1, r3, #0x200
	mov r2, #0
	strh r2, [r1, #0xf2]
	strh r2, [r1, #0xf0]
	str r0, [r3, #0x2ec]
	bx lr
	.align 2, 0
_022C2F1C: .word ov00_0231EFD4
	arm_func_end WBT_SetOwnAid

	arm_func_start WBT_MpParentSendHook
WBT_MpParentSendHook: ; 0x022C2F20
	ldr ip, _022C2F3C ; =WBT_CallPacketSendHook
	mov r3, r0
	mov r2, r1
	mov r1, r3
	ldr r0, _022C2F40 ; =ov00_0231EFD4
	mov r3, #1
	bx ip
	.align 2, 0
_022C2F3C: .word WBT_CallPacketSendHook
_022C2F40: .word ov00_0231EFD4
	arm_func_end WBT_MpParentSendHook

	arm_func_start WBT_MpChildSendHook
WBT_MpChildSendHook: ; 0x022C2F44
	ldr ip, _022C2F60 ; =WBT_CallPacketSendHook
	mov r3, r0
	mov r2, r1
	mov r1, r3
	ldr r0, _022C2F64 ; =ov00_0231EFD4
	mov r3, #0
	bx ip
	.align 2, 0
_022C2F60: .word WBT_CallPacketSendHook
_022C2F64: .word ov00_0231EFD4
	arm_func_end WBT_MpChildSendHook

	arm_func_start WBT_MpParentRecvHook
WBT_MpParentRecvHook: ; 0x022C2F68
	stmdb sp!, {r3, lr}
	mov ip, r0
	mov r3, r1
	mov r1, r2
	ldr r0, _022C2F88 ; =ov00_0231EFD4
	mov r2, ip
	bl WBT_CallPacketRecvHook
	ldmia sp!, {r3, pc}
	.align 2, 0
_022C2F88: .word ov00_0231EFD4
	arm_func_end WBT_MpParentRecvHook

	arm_func_start WBT_MpChildRecvHook
WBT_MpChildRecvHook: ; 0x022C2F8C
	ldr ip, _022C2FA4 ; =WBT_CallPacketRecvHook
	mov r2, r0
	mov r3, r1
	ldr r0, _022C2FA8 ; =ov00_0231EFD4
	mov r1, #0
	bx ip
	.align 2, 0
_022C2FA4: .word WBT_CallPacketRecvHook
_022C2FA8: .word ov00_0231EFD4
	arm_func_end WBT_MpChildRecvHook

	arm_func_start WBT_RegisterBlock
WBT_RegisterBlock: ; 0x022C2FAC
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r5, r0
	mov r4, r1
	mov lr, r2
	str r3, [sp]
	ldr ip, [sp, #0x18]
	ldr r0, _022C2FEC ; =ov00_0231EFD4
	mov r1, r5
	mov r2, r4
	mov r3, lr
	str ip, [sp, #4]
	bl WBT_RegisterBlockInfo
	mov r0, #1
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022C2FEC: .word ov00_0231EFD4
	arm_func_end WBT_RegisterBlock

	arm_func_start WBT_UnregisterBlock
WBT_UnregisterBlock: ; 0x022C2FF0
	ldr ip, _022C3000 ; =WBT_UnregisterBlockInfo
	mov r1, r0
	ldr r0, _022C3004 ; =ov00_0231EFD4
	bx ip
	.align 2, 0
_022C3000: .word WBT_UnregisterBlockInfo
_022C3004: .word ov00_0231EFD4
	arm_func_end WBT_UnregisterBlock

	arm_func_start WBT_RequestSync
WBT_RequestSync: ; 0x022C3008
	stmdb sp!, {r4, lr}
	ldr r3, _022C3064 ; =ov00_0231EE88
	mov r2, r0
	ldr r4, [r3, #0x150]
	cmp r4, #0
	beq _022C3030
	ldr ip, [r4]
	mov r0, #0
	str ip, [r3, #0x150]
	str r0, [r4]
_022C3030:
	cmp r4, #0
	beq _022C3054
	ldr r0, _022C3068 ; =ov00_0231EFD4
	str r1, [r4, #0x14]
	mov ip, #2
	mov r1, r4
	mov r3, #0
	str ip, [r4, #4]
	bl WBT_PostCommand
_022C3054:
	cmp r4, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022C3064: .word ov00_0231EE88
_022C3068: .word ov00_0231EFD4
	arm_func_end WBT_RequestSync

	arm_func_start WBT_GetBlockInfo
WBT_GetBlockInfo: ; 0x022C306C
	stmdb sp!, {r3, r4, r5, lr}
	ldr lr, _022C3104 ; =ov00_0231EE88
	mov ip, r0
	ldr r4, [lr, #0x150]
	cmp r4, #0
	beq _022C3094
	ldr r5, [r4]
	mov r0, #0
	str r5, [lr, #0x150]
	str r0, [r4]
_022C3094:
	cmp r4, #0
	beq _022C30F4
	str r3, [r4, #0x14]
	str r1, [r4, #0x18]
	add r5, r4, #0x18
	mov r0, #0x28
	ldr lr, _022C3108 ; =ov00_0231F2E4
	str r0, [r5, #4]
	mov r3, #0
_022C30B8:
	add r1, r5, r3, lsl #2
	str lr, [r1, #0x48]
	ldr r0, [r2, r3, lsl #2]
	add r3, r3, #1
	str r0, [r1, #8]
	cmp r3, #0x10
	add lr, lr, #0x28
	blt _022C30B8
	ldr r0, _022C310C ; =ov00_0231EFD4
	mov lr, #6
	mov r1, r4
	mov r2, ip
	mov r3, #0
	str lr, [r4, #4]
	bl WBT_PostCommand
_022C30F4:
	cmp r4, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022C3104: .word ov00_0231EE88
_022C3108: .word ov00_0231F2E4
_022C310C: .word ov00_0231EFD4
	arm_func_end WBT_GetBlockInfo

	arm_func_start WBT_GetBlock
WBT_GetBlock: ; 0x022C3110
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r5, _022C31CC ; =ov00_0231EE88
	mov lr, r0
	ldr r4, [r5, #0x150]
	mov ip, r2
	cmp r4, #0
	beq _022C313C
	ldr r2, [r4]
	mov r0, #0
	str r2, [r5, #0x150]
	str r0, [r4]
_022C313C:
	cmp r4, #0
	beq _022C31BC
	ldr r0, [sp, #0x1c]
	add r8, r4, #0x20
	str r0, [r4, #0x14]
	str r1, [r4, #0x18]
	str r3, [r4, #0x1c]
	ldmia ip!, {r0, r1, r2, r3}
	stmia r8!, {r0, r1, r2, r3}
	ldmia ip!, {r0, r1, r2, r3}
	stmia r8!, {r0, r1, r2, r3}
	ldr r7, [sp, #0x18]
	add r6, r4, #0x60
	mov r5, #4
	ldmia ip!, {r0, r1, r2, r3}
	stmia r8!, {r0, r1, r2, r3}
	ldmia ip, {r0, r1, r2, r3}
	stmia r8, {r0, r1, r2, r3}
	ldmia r7!, {r0, r1, r2, r3}
	stmia r6!, {r0, r1, r2, r3}
	ldmia r7!, {r0, r1, r2, r3}
	stmia r6!, {r0, r1, r2, r3}
	ldmia r7!, {r0, r1, r2, r3}
	stmia r6!, {r0, r1, r2, r3}
	ldmia r7, {r0, r1, r2, r3}
	stmia r6, {r0, r1, r2, r3}
	str r5, [r4, #4]
	mov r2, lr
	ldr r0, _022C31D0 ; =ov00_0231EFD4
	mov r1, r4
	mov r3, #0
	bl WBT_PostCommand
_022C31BC:
	cmp r4, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022C31CC: .word ov00_0231EE88
_022C31D0: .word ov00_0231EFD4
	arm_func_end WBT_GetBlock

	arm_func_start WBT_PutUserData
WBT_PutUserData: ; 0x022C31D4
	stmdb sp!, {r3, r4, r5, lr}
	ldr ip, _022C3244 ; =ov00_0231EE88
	mov r5, r0
	ldr r4, [ip, #0x150]
	cmp r4, #0
	beq _022C31FC
	ldr lr, [r4]
	mov r0, #0
	str lr, [ip, #0x150]
	str r0, [r4]
_022C31FC:
	cmp r4, #0
	beq _022C3234
	mov r0, r1
	str r3, [r4, #0x14]
	add r1, r4, #0x18
	strb r2, [r4, #0x21]
	bl MI_CpuCopy8
	mov ip, #0xa
	ldr r0, _022C3248 ; =ov00_0231EFD4
	mov r1, r4
	mov r2, r5
	mov r3, #0
	str ip, [r4, #4]
	bl WBT_PostCommand
_022C3234:
	cmp r4, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022C3244: .word ov00_0231EE88
_022C3248: .word ov00_0231EFD4
	arm_func_end WBT_PutUserData

	arm_func_start Wbt_CancelCurrentCommand
Wbt_CancelCurrentCommand: ; 0x022C324C
	stmdb sp!, {r3, lr}
	mov r1, r0
	ldr r0, _022C326C ; =ov00_0231EFD4
	bl WBT_CancelCommand
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022C326C: .word ov00_0231EFD4
	arm_func_end Wbt_CancelCurrentCommand

