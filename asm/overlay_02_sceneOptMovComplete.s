	.include "asm/macros.inc"
	.include "overlay_02_sceneOptMovComplete.inc"

	.text

	arm_func_start DWCi_SceneOptMovComplete
DWCi_SceneOptMovComplete: ; 0x0233B294
	stmdb sp!, {r3, lr}
	bl SceneOptMovComplete_InitGraphics
	mov r0, #0x1f
	bl DWCi_CMNlMsgDraw
	ldr r0, _0233B2B0 ; =SceneOptMovComplete_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B2B0: .word SceneOptMovComplete_ProcInit
	arm_func_end DWCi_SceneOptMovComplete

	arm_func_start SceneOptMovComplete_InitGraphics
SceneOptMovComplete_InitGraphics: ; 0x0233B2B4
	ldr r3, _0233B314 ; =0x04001008
	ldr r1, _0233B318 ; =0x0400000A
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
_0233B314: .word 0x04001008
_0233B318: .word 0x0400000A
	arm_func_end SceneOptMovComplete_InitGraphics

	arm_func_start SceneOptMovComplete_ProcInit
SceneOptMovComplete_ProcInit: ; 0x0233B31C
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlVisible
	ldr r0, _0233B34C ; =SceneOptMovComplete_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B34C: .word SceneOptMovComplete_ProcInit1
	arm_func_end SceneOptMovComplete_ProcInit

	arm_func_start SceneOptMovComplete_ProcInit1
SceneOptMovComplete_ProcInit1: ; 0x0233B350
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #5
	bl DWCi_CMNlButton
	ldr r0, _0233B378 ; =SceneOptMovComplete_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B378: .word SceneOptMovComplete_ProcInit2
	arm_func_end SceneOptMovComplete_ProcInit1

	arm_func_start SceneOptMovComplete_ProcInit2
SceneOptMovComplete_ProcInit2: ; 0x0233B37C
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _0233B3A0 ; =SceneOptMovComplete_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B3A0: .word SceneOptMovComplete_ProcScene
	arm_func_end SceneOptMovComplete_ProcInit2

	arm_func_start SceneOptMovComplete_ProcScene
SceneOptMovComplete_ProcScene: ; 0x0233B3A4
	stmdb sp!, {r3, lr}
	bl SceneOptMovComplete_Input
	bl SceneOptMovComplete_Draw
	bl SceneOptMovComplete_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptMovComplete_ProcScene

	arm_func_start SceneOptMovComplete_Input
SceneOptMovComplete_Input: ; 0x0233B3B8
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptMovComplete_Input

	arm_func_start SceneOptMovComplete_Draw
SceneOptMovComplete_Draw: ; 0x0233B3D8
	bx lr
	arm_func_end SceneOptMovComplete_Draw

	arm_func_start SceneOptMovComplete_Button
SceneOptMovComplete_Button: ; 0x0233B3DC
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl DWCi_SNDlPlay
	ldr r0, _0233B400 ; =SceneOptMovComplete_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B400: .word SceneOptMovComplete_EndScene
	arm_func_end SceneOptMovComplete_Button

	arm_func_start SceneOptMovComplete_EndScene
SceneOptMovComplete_EndScene: ; 0x0233B404
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _0233B420 ; =SceneOptMovComplete_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B420: .word SceneOptMovComplete_EndScene1
	arm_func_end SceneOptMovComplete_EndScene

	arm_func_start SceneOptMovComplete_EndScene1
SceneOptMovComplete_EndScene1: ; 0x0233B424
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #3
	mov r1, #1
	mov r2, #0x3f
	mov r3, #0x40
	bl DWCi_EFFlFade
	mov r0, #3
	mov r1, #0
	mov r2, #0x3f
	mov r3, #0x40
	bl DWCi_EFFlFade
	ldr r0, _0233B46C ; =SceneOptMovComplete_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B46C: .word SceneOptMovComplete_EndScene2
	arm_func_end SceneOptMovComplete_EndScene1

	arm_func_start SceneOptMovComplete_EndScene2
SceneOptMovComplete_EndScene2: ; 0x0233B470
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0x1000000
	bl OS_SpinWait
	bl PM_ForceToPowerOff
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptMovComplete_EndScene2
