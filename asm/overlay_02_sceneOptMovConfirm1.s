	.include "asm/macros.inc"
	.include "overlay_02_sceneOptMovConfirm1.inc"

	.text

	arm_func_start DWCi_SceneOptMovConfirm1
DWCi_SceneOptMovConfirm1: ; 0x0233B6D0
	stmdb sp!, {r3, lr}
	ldr r0, _0233B710 ; =ov02_0235AAB8
	mov r1, #0
	strb r1, [r0]
	bl SceneOptMovConfirm1_InitGraphics
	mov r0, #0x13
	bl DWCi_HLlLoad
	mov r0, #0x3c
	sub r1, r0, #0x3d
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	mov r0, #0x1b
	bl DWCi_CMNlMsgDraw
	ldr r0, _0233B714 ; =SceneOptMovConfirm1_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B710: .word ov02_0235AAB8
_0233B714: .word SceneOptMovConfirm1_ProcInit
	arm_func_end DWCi_SceneOptMovConfirm1

	arm_func_start SceneOptMovConfirm1_InitGraphics
SceneOptMovConfirm1_InitGraphics: ; 0x0233B718
	stmdb sp!, {r3, lr}
	ldr r0, _0233B788 ; =ov02_0235382C
	ldr r1, _0233B78C ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _0233B790 ; =0x04001008
	ldr r1, _0233B794 ; =0x0400000A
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
_0233B788: .word ov02_0235382C
_0233B78C: .word GX_LoadBG2Scr
_0233B790: .word 0x04001008
_0233B794: .word 0x0400000A
	arm_func_end SceneOptMovConfirm1_InitGraphics

	arm_func_start SceneOptMovConfirm1_ProcInit
SceneOptMovConfirm1_ProcInit: ; 0x0233B798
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
	ldr r0, _0233B7E8 ; =SceneOptMovConfirm1_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B7E8: .word SceneOptMovConfirm1_ProcInit1
	arm_func_end SceneOptMovConfirm1_ProcInit

	arm_func_start SceneOptMovConfirm1_ProcInit1
SceneOptMovConfirm1_ProcInit1: ; 0x0233B7EC
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #3
	bl DWCi_CMNlButton
	ldr r0, _0233B814 ; =SceneOptMovConfirm1_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B814: .word SceneOptMovConfirm1_ProcInit2
	arm_func_end SceneOptMovConfirm1_ProcInit1

	arm_func_start SceneOptMovConfirm1_ProcInit2
SceneOptMovConfirm1_ProcInit2: ; 0x0233B818
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _0233B83C ; =SceneOptMovConfirm1_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B83C: .word SceneOptMovConfirm1_ProcScene
	arm_func_end SceneOptMovConfirm1_ProcInit2

	arm_func_start SceneOptMovConfirm1_ProcScene
SceneOptMovConfirm1_ProcScene: ; 0x0233B840
	stmdb sp!, {r3, lr}
	bl SceneOptMovConfirm1_Input
	bl SceneOptMovConfirm1_Draw
	bl SceneOptMovConfirm1_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptMovConfirm1_ProcScene

	arm_func_start SceneOptMovConfirm1_Input
SceneOptMovConfirm1_Input: ; 0x0233B854
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _0233B870
	mov r0, #1
	bl DWCi_BTNlSet
_0233B870:
	mov r0, #2
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptMovConfirm1_Input

	arm_func_start SceneOptMovConfirm1_Draw
SceneOptMovConfirm1_Draw: ; 0x0233B88C
	bx lr
	arm_func_end SceneOptMovConfirm1_Draw

	arm_func_start SceneOptMovConfirm1_Button
SceneOptMovConfirm1_Button: ; 0x0233B890
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	beq _0233B8AC
	cmp r0, #1
	beq _0233B8B8
	ldmia sp!, {r3, pc}
_0233B8AC:
	mov r0, #7
	bl DWCi_SNDlPlay
	b _0233B8CC
_0233B8B8:
	mov r0, #6
	bl DWCi_SNDlPlay
	ldr r0, _0233B8D8 ; =ov02_0235AAB8
	mov r1, #1
	strb r1, [r0]
_0233B8CC:
	ldr r0, _0233B8DC ; =SceneOptMovConfirm1_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B8D8: .word ov02_0235AAB8
_0233B8DC: .word SceneOptMovConfirm1_EndScene
	arm_func_end SceneOptMovConfirm1_Button

	arm_func_start SceneOptMovConfirm1_EndScene
SceneOptMovConfirm1_EndScene: ; 0x0233B8E0
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _0233B8FC ; =SceneOptMovConfirm1_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B8FC: .word SceneOptMovConfirm1_EndScene1
	arm_func_end SceneOptMovConfirm1_EndScene

	arm_func_start SceneOptMovConfirm1_EndScene1
SceneOptMovConfirm1_EndScene1: ; 0x0233B900
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_BTNlEnd
	ldr r0, _0233B95C ; =ov02_0235AAB8
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233B93C
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
_0233B93C:
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _0233B960 ; =SceneOptMovConfirm1_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B95C: .word ov02_0235AAB8
_0233B960: .word SceneOptMovConfirm1_EndScene2
	arm_func_end SceneOptMovConfirm1_EndScene1

	arm_func_start SceneOptMovConfirm1_EndScene2
SceneOptMovConfirm1_EndScene2: ; 0x0233B964
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233BA10 ; =ov02_0235AAB8
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233B998
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
_0233B998:
	bl DWCi_BTNlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_FNTlDeleteBgLcd
	ldr r0, _0233BA10 ; =ov02_0235AAB8
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233B9CC
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
_0233B9CC:
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlInvisible
	ldr r0, _0233BA10 ; =ov02_0235AAB8
	mov r1, #1
	ldrb r0, [r0]
	cmp r0, #0
	mov r0, #0
	bne _0233BA00
	bl DWCi_SetParam_
	ldr r0, _0233BA14 ; =DWCi_SceneOptMenu
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_0233BA00:
	bl DWCi_SetParam_
	ldr r0, _0233BA18 ; =DWCi_SceneOptMovConfirm
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BA10: .word ov02_0235AAB8
_0233BA14: .word DWCi_SceneOptMenu
_0233BA18: .word DWCi_SceneOptMovConfirm
	arm_func_end SceneOptMovConfirm1_EndScene2
