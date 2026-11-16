	.include "asm/macros.inc"
	.include "overlay_02_sceneOptErase.inc"

	.text

	arm_func_start DWCi_SceneOptErase
DWCi_SceneOptErase: ; 0x02339E44
	stmdb sp!, {r3, lr}
	ldr r0, _02339E84 ; =ov02_0235AAA4
	mov r1, #0
	strb r1, [r0]
	bl SceneOptErase_InitGraphics
	mov r0, #0x12
	bl DWCi_HLlLoad
	mov r0, #0x3b
	sub r1, r0, #0x3c
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	mov r0, #0x17
	bl DWCi_CMNlMsgDraw
	ldr r0, _02339E88 ; =SceneOptErase_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339E84: .word ov02_0235AAA4
_02339E88: .word SceneOptErase_ProcInit
	arm_func_end DWCi_SceneOptErase

	arm_func_start SceneOptErase_InitGraphics
SceneOptErase_InitGraphics: ; 0x02339E8C
	stmdb sp!, {r3, lr}
	ldr r0, _02339EFC ; =ov02_02353764
	ldr r1, _02339F00 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _02339F04 ; =0x04001008
	ldr r1, _02339F08 ; =0x0400000A
	ldrh r0, [r3]
	sub r2, r3, #0x1000
	bic r0, r0, #3
	orr r0, r0, #3
	strh r0, [r3]
	ldrh r0, [r3, #2]
	bic r0, r0, #3
	orr r0, r0, #3
	strh r0, [r3, #2]
	ldrh r0, [r2]
	bic r0, r0, #3
	orr r0, r0, #3
	strh r0, [r2]
	ldrh r0, [r1]
	bic r0, r0, #3
	orr r0, r0, #3
	strh r0, [r1]
	ldrh r0, [r1, #2]
	bic r0, r0, #3
	orr r0, r0, #3
	strh r0, [r1, #2]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339EFC: .word ov02_02353764
_02339F00: .word GX_LoadBG2Scr
_02339F04: .word 0x04001008
_02339F08: .word 0x0400000A
	arm_func_end SceneOptErase_InitGraphics

	arm_func_start SceneOptErase_ProcInit
SceneOptErase_ProcInit: ; 0x02339F0C
	stmdb sp!, {r3, lr}
	mov r1, #1
	mov r2, r1
	mov r0, #2
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlVisible
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlVisible
	ldr r0, _02339F5C ; =SceneOptErase_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339F5C: .word SceneOptErase_ProcInit1
	arm_func_end SceneOptErase_ProcInit

	arm_func_start SceneOptErase_ProcInit1
SceneOptErase_ProcInit1: ; 0x02339F60
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #3
	bl DWCi_CMNlButton
	ldr r0, _02339F98 ; =SceneOptErase_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339F98: .word SceneOptErase_ProcInit2
	arm_func_end SceneOptErase_ProcInit1

	arm_func_start SceneOptErase_ProcInit2
SceneOptErase_ProcInit2: ; 0x02339F9C
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _02339FC0 ; =SceneOptErase_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339FC0: .word SceneOptErase_ProcScene
	arm_func_end SceneOptErase_ProcInit2

	arm_func_start SceneOptErase_ProcScene
SceneOptErase_ProcScene: ; 0x02339FC4
	stmdb sp!, {r3, lr}
	bl SceneOptErase_Input
	bl SceneOptErase_Draw
	bl SceneOptErase_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptErase_ProcScene

	arm_func_start SceneOptErase_Input
SceneOptErase_Input: ; 0x02339FD8
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _02339FF4
	mov r0, #1
	bl DWCi_BTNlSet
_02339FF4:
	mov r0, #2
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptErase_Input

	arm_func_start SceneOptErase_Draw
SceneOptErase_Draw: ; 0x0233A010
	bx lr
	arm_func_end SceneOptErase_Draw

	arm_func_start SceneOptErase_Button
SceneOptErase_Button: ; 0x0233A014
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	beq _0233A030
	cmp r0, #1
	beq _0233A044
	ldmia sp!, {r3, pc}
_0233A030:
	mov r0, #7
	bl DWCi_SNDlPlay
	ldr r0, _0233A074 ; =SceneOptErase_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_0233A044:
	mov r0, #6
	bl DWCi_SNDlPlay
	mov r2, #1
	mov r1, #0
	sub r3, r2, #2
	mov r0, #0x18
	str r1, [sp]
	bl DWCi_WINlInitEx
	bl DWCi_BTNlDisable
	ldr r0, _0233A078 ; =procConfirm
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A074: .word SceneOptErase_EndScene
_0233A078: .word procConfirm
	arm_func_end SceneOptErase_Button

	arm_func_start SceneOptErase_EndScene
SceneOptErase_EndScene: ; 0x0233A07C
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _0233A098 ; =SceneOptErase_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A098: .word SceneOptErase_EndScene1
	arm_func_end SceneOptErase_EndScene

	arm_func_start SceneOptErase_EndScene1
SceneOptErase_EndScene1: ; 0x0233A09C
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_BTNlEnd
	ldr r0, _0233A0F8 ; =ov02_0235AAA4
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233A0D8
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
_0233A0D8:
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _0233A0FC ; =SceneOptErase_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A0F8: .word ov02_0235AAA4
_0233A0FC: .word SceneOptErase_EndScene2
	arm_func_end SceneOptErase_EndScene1

	arm_func_start SceneOptErase_EndScene2
SceneOptErase_EndScene2: ; 0x0233A100
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233A1AC ; =ov02_0235AAA4
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233A134
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
_0233A134:
	bl DWCi_BTNlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_FNTlDeleteBgLcd
	ldr r0, _0233A1AC ; =ov02_0235AAA4
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233A168
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
_0233A168:
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlInvisible
	ldr r0, _0233A1AC ; =ov02_0235AAA4
	mov r1, #1
	ldrb r0, [r0]
	cmp r0, #0
	mov r0, #0
	bne _0233A19C
	bl DWCi_SetParam_
	ldr r0, _0233A1B0 ; =DWCi_SceneOptMenu
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_0233A19C:
	bl DWCi_SetParam_
	ldr r0, _0233A1B4 ; =DWCi_SceneOptErase1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A1AC: .word ov02_0235AAA4
_0233A1B0: .word DWCi_SceneOptMenu
_0233A1B4: .word DWCi_SceneOptErase1
	arm_func_end SceneOptErase_EndScene2

	arm_func_start procConfirm
procConfirm: ; 0x0233A1B8
	stmdb sp!, {r3, lr}
	bl DWCi_WINlGet
	cmp r0, #0
	beq _0233A1E8
	cmp r0, #1
	ldmneia sp!, {r3, pc}
	mov r0, #0xe
	bl DWCi_SNDlPlay
	ldr r0, _0233A200 ; =ov02_0235AAA4
	mov r1, #1
	strb r1, [r0]
	b _0233A1F0
_0233A1E8:
	mov r0, #7
	bl DWCi_SNDlPlay
_0233A1F0:
	bl DWCi_WINlEnd
	ldr r0, _0233A204 ; =procConfirm1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A200: .word ov02_0235AAA4
_0233A204: .word procConfirm1
	arm_func_end procConfirm

	arm_func_start procConfirm1
procConfirm1: ; 0x0233A208
	stmdb sp!, {r3, lr}
	bl DWCi_WINlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233A224 ; =SceneOptErase_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A224: .word SceneOptErase_EndScene
	arm_func_end procConfirm1
