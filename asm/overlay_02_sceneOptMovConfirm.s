	.include "asm/macros.inc"
	.include "overlay_02_sceneOptMovConfirm.inc"

	.text

	arm_func_start DWCi_SceneOptMovConfirm
DWCi_SceneOptMovConfirm: ; 0x0233B4A4
	stmdb sp!, {r3, lr}
	bl SceneOptMovConfirm_InitGraphics
	mov r0, #0x1a
	bl DWCi_CMNlMsgDraw
	ldr r0, _0233B4C0 ; =SceneOptMovConfirm_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B4C0: .word SceneOptMovConfirm_ProcInit
	arm_func_end DWCi_SceneOptMovConfirm

	arm_func_start SceneOptMovConfirm_InitGraphics
SceneOptMovConfirm_InitGraphics: ; 0x0233B4C4
	ldr r3, _0233B524 ; =0x04001008
	ldr r1, _0233B528 ; =0x0400000A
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
	bx lr
	.align 2, 0
_0233B524: .word 0x04001008
_0233B528: .word 0x0400000A
	arm_func_end SceneOptMovConfirm_InitGraphics

	arm_func_start SceneOptMovConfirm_ProcInit
SceneOptMovConfirm_ProcInit: ; 0x0233B52C
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlVisible
	ldr r0, _0233B55C ; =SceneOptMovConfirm_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B55C: .word SceneOptMovConfirm_ProcInit1
	arm_func_end SceneOptMovConfirm_ProcInit

	arm_func_start SceneOptMovConfirm_ProcInit1
SceneOptMovConfirm_ProcInit1: ; 0x0233B560
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #4
	bl DWCi_CMNlButton
	ldr r0, _0233B598 ; =SceneOptMovConfirm_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B598: .word SceneOptMovConfirm_ProcInit2
	arm_func_end SceneOptMovConfirm_ProcInit1

	arm_func_start SceneOptMovConfirm_ProcInit2
SceneOptMovConfirm_ProcInit2: ; 0x0233B59C
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _0233B5C0 ; =SceneOptMovConfirm_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B5C0: .word SceneOptMovConfirm_ProcScene
	arm_func_end SceneOptMovConfirm_ProcInit2

	arm_func_start SceneOptMovConfirm_ProcScene
SceneOptMovConfirm_ProcScene: ; 0x0233B5C4
	stmdb sp!, {r3, lr}
	bl SceneOptMovConfirm_Input
	bl SceneOptMovConfirm_Draw
	bl SceneOptMovConfirm_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptMovConfirm_ProcScene

	arm_func_start SceneOptMovConfirm_Input
SceneOptMovConfirm_Input: ; 0x0233B5D8
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptMovConfirm_Input

	arm_func_start SceneOptMovConfirm_Draw
SceneOptMovConfirm_Draw: ; 0x0233B5F8
	bx lr
	arm_func_end SceneOptMovConfirm_Draw

	arm_func_start SceneOptMovConfirm_Button
SceneOptMovConfirm_Button: ; 0x0233B5FC
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl DWCi_SNDlPlay
	ldr r0, _0233B620 ; =SceneOptMovConfirm_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B620: .word SceneOptMovConfirm_EndScene
	arm_func_end SceneOptMovConfirm_Button

	arm_func_start SceneOptMovConfirm_EndScene
SceneOptMovConfirm_EndScene: ; 0x0233B624
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _0233B640 ; =SceneOptMovConfirm_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B640: .word SceneOptMovConfirm_EndScene1
	arm_func_end SceneOptMovConfirm_EndScene

	arm_func_start SceneOptMovConfirm_EndScene1
SceneOptMovConfirm_EndScene1: ; 0x0233B644
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_BTNlEnd
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _0233B67C ; =SceneOptMovConfirm_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B67C: .word SceneOptMovConfirm_EndScene2
	arm_func_end SceneOptMovConfirm_EndScene1

	arm_func_start SceneOptMovConfirm_EndScene2
SceneOptMovConfirm_EndScene2: ; 0x0233B680
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_BTNlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_FNTlDeleteBgLcd
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlInvisible
	mov r0, #0
	mov r1, #1
	bl DWCi_SetParam_
	ldr r0, _0233B6CC ; =DWCi_SceneOptMovWait
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B6CC: .word DWCi_SceneOptMovWait
	arm_func_end SceneOptMovConfirm_EndScene2
