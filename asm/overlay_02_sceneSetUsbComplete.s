	.include "asm/macros.inc"
	.include "overlay_02_sceneSetUsbComplete.inc"

	.text

	arm_func_start DWCi_SceneSetUsbComplete
DWCi_SceneSetUsbComplete: ; 0x02345BBC
	stmdb sp!, {r3, lr}
	ldr r0, _02345BF4 ; =ov02_0235AB28
	mov r1, #0
	strb r1, [r0]
	bl SceneSetUsbComplete_InitGraphics
	mov r0, #8
	bl DWCi_HLlLoad
	mov r0, #0x29
	bl DWCi_CMNlMsgDraw
	mov r0, #0x10
	bl DWCi_SNDlPlay
	ldr r0, _02345BF8 ; =SceneSetUsbComplete_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345BF4: .word ov02_0235AB28
_02345BF8: .word SceneSetUsbComplete_ProcInit
	arm_func_end DWCi_SceneSetUsbComplete

	arm_func_start SceneSetUsbComplete_InitGraphics
SceneSetUsbComplete_InitGraphics: ; 0x02345BFC
	stmdb sp!, {r3, lr}
	ldr r0, _02345C6C ; =ov02_02353CA8
	ldr r1, _02345C70 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _02345C74 ; =0x04001008
	ldr r1, _02345C78 ; =0x0400000A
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
_02345C6C: .word ov02_02353CA8
_02345C70: .word GX_LoadBG2Scr
_02345C74: .word 0x04001008
_02345C78: .word 0x0400000A
	arm_func_end SceneSetUsbComplete_InitGraphics

	arm_func_start SceneSetUsbComplete_ProcInit
SceneSetUsbComplete_ProcInit: ; 0x02345C7C
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlVisible
	ldr r0, _02345CAC ; =SceneSetUsbComplete_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345CAC: .word SceneSetUsbComplete_ProcInit1
	arm_func_end SceneSetUsbComplete_ProcInit

	arm_func_start SceneSetUsbComplete_ProcInit1
SceneSetUsbComplete_ProcInit1: ; 0x02345CB0
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02345CD0 ; =SceneSetUsbComplete_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345CD0: .word SceneSetUsbComplete_ProcScene
	arm_func_end SceneSetUsbComplete_ProcInit1

	arm_func_start SceneSetUsbComplete_ProcScene
SceneSetUsbComplete_ProcScene: ; 0x02345CD4
	stmdb sp!, {r3, lr}
	bl SceneSetUsbComplete_Wait
	bl SceneSetUsbComplete_Draw
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetUsbComplete_ProcScene

	arm_func_start SceneSetUsbComplete_Draw
SceneSetUsbComplete_Draw: ; 0x02345CE4
	bx lr
	arm_func_end SceneSetUsbComplete_Draw

	arm_func_start SceneSetUsbComplete_EndScene
SceneSetUsbComplete_EndScene: ; 0x02345CE8
	stmdb sp!, {r3, lr}
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _02345D20 ; =SceneSetUsbComplete_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345D20: .word SceneSetUsbComplete_EndScene1
	arm_func_end SceneSetUsbComplete_EndScene

	arm_func_start SceneSetUsbComplete_EndScene1
SceneSetUsbComplete_EndScene1: ; 0x02345D24
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_FNTlDeleteBgLcd
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlInvisible
	mov r0, #0
	mov r1, r0
	bl DWCi_SetParam_
	mov r0, #0
	mov r1, #2
	bl DWCi_SetParam2_
	ldr r0, _02345D90 ; =DWCi_SceneSetTestConfirm
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345D90: .word DWCi_SceneSetTestConfirm
	arm_func_end SceneSetUsbComplete_EndScene1

	arm_func_start SceneSetUsbComplete_Wait
SceneSetUsbComplete_Wait: ; 0x02345D94
	stmdb sp!, {r3, lr}
	ldr r0, _02345DC0 ; =ov02_0235AB28
	ldrb r1, [r0]
	add r2, r1, #1
	and r1, r2, #0xff
	strb r2, [r0]
	cmp r1, #0x78
	ldmloia sp!, {r3, pc}
	ldr r0, _02345DC4 ; =SceneSetUsbComplete_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345DC0: .word ov02_0235AB28
_02345DC4: .word SceneSetUsbComplete_EndScene
	arm_func_end SceneSetUsbComplete_Wait
