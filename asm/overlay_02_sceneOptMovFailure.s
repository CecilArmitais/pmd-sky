	.include "asm/macros.inc"
	.include "overlay_02_sceneOptMovFailure.inc"

	.text

	arm_func_start DWCi_SceneOptMovFailure
DWCi_SceneOptMovFailure: ; 0x0233BC04
	stmdb sp!, {r3, lr}
	bl SceneOptMovFailure_InitGraphics
	mov r0, #0x20
	bl DWCi_CMNlMsgDraw
	mov r0, #0x3c
	sub r1, r0, #0x3d
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	ldr r1, _0233BC38 ; =ov02_0235AAC0
	strb r0, [r1]
	ldr r0, _0233BC3C ; =SceneOptMovFailure_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BC38: .word ov02_0235AAC0
_0233BC3C: .word SceneOptMovFailure_ProcInit
	arm_func_end DWCi_SceneOptMovFailure

	arm_func_start SceneOptMovFailure_InitGraphics
SceneOptMovFailure_InitGraphics: ; 0x0233BC40
	stmdb sp!, {r3, lr}
	ldr r0, _0233BCB0 ; =ov02_02353854
	ldr r1, _0233BCB4 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _0233BCB8 ; =0x04001008
	ldr r1, _0233BCBC ; =0x0400000A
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
_0233BCB0: .word ov02_02353854
_0233BCB4: .word GX_LoadBG2Scr
_0233BCB8: .word 0x04001008
_0233BCBC: .word 0x0400000A
	arm_func_end SceneOptMovFailure_InitGraphics

	arm_func_start SceneOptMovFailure_ProcInit
SceneOptMovFailure_ProcInit: ; 0x0233BCC0
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlVisible
	ldr r0, _0233BD20 ; =ov02_0235AAC0
	ldrb r0, [r0]
	cmp r0, #0
	beq _0233BD14
	mov r1, #1
	mov r2, r1
	mov r0, #2
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlVisible
_0233BD14:
	ldr r0, _0233BD24 ; =SceneOptMovFailure_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BD20: .word ov02_0235AAC0
_0233BD24: .word SceneOptMovFailure_ProcInit1
	arm_func_end SceneOptMovFailure_ProcInit

	arm_func_start SceneOptMovFailure_ProcInit1
SceneOptMovFailure_ProcInit1: ; 0x0233BD28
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
	ldr r0, _0233BD60 ; =SceneOptMovFailure_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BD60: .word SceneOptMovFailure_ProcInit2
	arm_func_end SceneOptMovFailure_ProcInit1

	arm_func_start SceneOptMovFailure_ProcInit2
SceneOptMovFailure_ProcInit2: ; 0x0233BD64
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_MOVlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _0233BD94 ; =SceneOptMovFailure_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BD94: .word SceneOptMovFailure_ProcScene
	arm_func_end SceneOptMovFailure_ProcInit2

	arm_func_start SceneOptMovFailure_ProcScene
SceneOptMovFailure_ProcScene: ; 0x0233BD98
	stmdb sp!, {r3, lr}
	bl SceneOptMovFailure_Input
	bl SceneOptMovFailure_Draw
	bl SceneOptMovFailure_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptMovFailure_ProcScene

	arm_func_start SceneOptMovFailure_Input
SceneOptMovFailure_Input: ; 0x0233BDAC
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _0233BDC8
	mov r0, #1
	bl DWCi_BTNlSet
_0233BDC8:
	mov r0, #2
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptMovFailure_Input

	arm_func_start SceneOptMovFailure_Draw
SceneOptMovFailure_Draw: ; 0x0233BDE4
	bx lr
	arm_func_end SceneOptMovFailure_Draw

	arm_func_start SceneOptMovFailure_Button
SceneOptMovFailure_Button: ; 0x0233BDE8
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	beq _0233BE18
	cmp r0, #1
	ldmneia sp!, {r3, pc}
	ldr r1, _0233BE38 ; =ov02_0235AAC0
	mov r2, #1
	mov r0, #6
	strb r2, [r1, #1]
	bl DWCi_SNDlPlay
	b _0233BE2C
_0233BE18:
	ldr r1, _0233BE38 ; =ov02_0235AAC0
	mov r2, #0
	mov r0, #7
	strb r2, [r1, #1]
	bl DWCi_SNDlPlay
_0233BE2C:
	ldr r0, _0233BE3C ; =SceneOptMovFailure_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BE38: .word ov02_0235AAC0
_0233BE3C: .word SceneOptMovFailure_EndScene
	arm_func_end SceneOptMovFailure_Button

	arm_func_start SceneOptMovFailure_EndScene
SceneOptMovFailure_EndScene: ; 0x0233BE40
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _0233BE5C ; =SceneOptMovFailure_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BE5C: .word SceneOptMovFailure_EndScene1
	arm_func_end SceneOptMovFailure_EndScene

	arm_func_start SceneOptMovFailure_EndScene1
SceneOptMovFailure_EndScene1: ; 0x0233BE60
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_BTNlEnd
	ldr r0, _0233BEBC ; =ov02_0235AAC0
	ldrb r0, [r0, #1]
	cmp r0, #0
	bne _0233BE9C
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
_0233BE9C:
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _0233BEC0 ; =SceneOptMovFailure_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BEBC: .word ov02_0235AAC0
_0233BEC0: .word SceneOptMovFailure_EndScene2
	arm_func_end SceneOptMovFailure_EndScene1

	arm_func_start SceneOptMovFailure_EndScene2
SceneOptMovFailure_EndScene2: ; 0x0233BEC4
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_BTNlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_FNTlDeleteBgLcd
	ldr r0, _0233BF60 ; =ov02_0235AAC0
	ldrb r0, [r0, #1]
	cmp r0, #0
	bne _0233BF1C
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
_0233BF1C:
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlInvisible
	ldr r0, _0233BF60 ; =ov02_0235AAC0
	mov r1, #1
	ldrb r0, [r0, #1]
	cmp r0, #0
	mov r0, #0
	bne _0233BF50
	bl DWCi_SetParam_
	ldr r0, _0233BF64 ; =DWCi_SceneOptMenu
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_0233BF50:
	bl DWCi_SetParam_
	ldr r0, _0233BF68 ; =DWCi_SceneOptMovWait
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BF60: .word ov02_0235AAC0
_0233BF64: .word DWCi_SceneOptMenu
_0233BF68: .word DWCi_SceneOptMovWait
	arm_func_end SceneOptMovFailure_EndScene2
