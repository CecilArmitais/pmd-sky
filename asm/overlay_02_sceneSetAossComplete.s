	.include "asm/macros.inc"
	.include "overlay_02_sceneSetAossComplete.inc"

	.text

	arm_func_start DWCi_SceneSetAossComplete
DWCi_SceneSetAossComplete: ; 0x0233CCF8
	stmdb sp!, {r3, lr}
	ldr r0, _0233CD2C ; =ov02_0235AAD4
	mov r1, #0
	strb r1, [r0]
	bl SceneSetAossComplete_InitGraphics
	bl DWCi_HLlLoadSet
	mov r0, #0x23
	bl DWCi_CMNlMsgDraw
	mov r0, #0x10
	bl DWCi_SNDlPlay
	ldr r0, _0233CD30 ; =SceneSetAossComplete_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CD2C: .word ov02_0235AAD4
_0233CD30: .word SceneSetAossComplete_ProcInit
	arm_func_end DWCi_SceneSetAossComplete

	arm_func_start SceneSetAossComplete_InitGraphics
SceneSetAossComplete_InitGraphics: ; 0x0233CD34
	stmdb sp!, {r3, lr}
	ldr r0, _0233CD90 ; =ov02_023538D4
	ldr r1, _0233CD94 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r2, _0233CD98 ; =0x04001008
	ldr r1, _0233CD9C ; =0x0400000A
	ldrh r0, [r2]
	bic r0, r0, #3
	orr r0, r0, #3
	strh r0, [r2]
	ldrh r0, [r2, #2]
	bic r0, r0, #3
	orr r0, r0, #3
	strh r0, [r2, #2]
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
_0233CD90: .word ov02_023538D4
_0233CD94: .word GX_LoadBG2Scr
_0233CD98: .word 0x04001008
_0233CD9C: .word 0x0400000A
	arm_func_end SceneSetAossComplete_InitGraphics

	arm_func_start SceneSetAossComplete_ProcInit
SceneSetAossComplete_ProcInit: ; 0x0233CDA0
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlVisible
	ldr r0, _0233CDD0 ; =SceneSetAossComplete_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CDD0: .word SceneSetAossComplete_ProcInit1
	arm_func_end SceneSetAossComplete_ProcInit

	arm_func_start SceneSetAossComplete_ProcInit1
SceneSetAossComplete_ProcInit1: ; 0x0233CDD4
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233CDF4 ; =SceneSetAossComplete_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CDF4: .word SceneSetAossComplete_ProcScene
	arm_func_end SceneSetAossComplete_ProcInit1

	arm_func_start SceneSetAossComplete_ProcScene
SceneSetAossComplete_ProcScene: ; 0x0233CDF8
	stmdb sp!, {r3, lr}
	bl SceneSetAossComplete_Wait
	bl SceneSetAossComplete_Draw
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetAossComplete_ProcScene

	arm_func_start SceneSetAossComplete_Draw
SceneSetAossComplete_Draw: ; 0x0233CE08
	bx lr
	arm_func_end SceneSetAossComplete_Draw

	arm_func_start SceneSetAossComplete_EndScene
SceneSetAossComplete_EndScene: ; 0x0233CE0C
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
	ldr r0, _0233CE44 ; =SceneSetAossComplete_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CE44: .word SceneSetAossComplete_EndScene1
	arm_func_end SceneSetAossComplete_EndScene

	arm_func_start SceneSetAossComplete_EndScene1
SceneSetAossComplete_EndScene1: ; 0x0233CE48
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
	mov r1, #1
	bl DWCi_SetParam2_
	ldr r0, _0233CEB4 ; =DWCi_SceneSetTestConfirm
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CEB4: .word DWCi_SceneSetTestConfirm
	arm_func_end SceneSetAossComplete_EndScene1

	arm_func_start SceneSetAossComplete_Wait
SceneSetAossComplete_Wait: ; 0x0233CEB8
	stmdb sp!, {r3, lr}
	ldr r0, _0233CEE4 ; =ov02_0235AAD4
	ldrb r1, [r0]
	add r2, r1, #1
	and r1, r2, #0xff
	strb r2, [r0]
	cmp r1, #0x78
	ldmloia sp!, {r3, pc}
	ldr r0, _0233CEE8 ; =SceneSetAossComplete_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CEE4: .word ov02_0235AAD4
_0233CEE8: .word SceneSetAossComplete_EndScene
	arm_func_end SceneSetAossComplete_Wait
