	.include "asm/macros.inc"
	.include "overlay_02_sceneSetTestConfirm.inc"

	.text

	arm_func_start DWCi_SceneSetTestConfirm
DWCi_SceneSetTestConfirm: ; 0x02345968
	stmdb sp!, {r3, lr}
	bl DWCi_SEARCHlEnd
	add r1, sp, #0
	mov r0, #0
	bl DWCi_GetParam2_
	bl SceneSetTestConfirm_InitGraphics
	mov r0, #0x31
	sub r1, r0, #0x32
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	ldr r0, [sp]
	cmp r0, #2
	beq _023459A0
	bl DWCi_HLlLoadSet
_023459A0:
	ldr r0, [sp]
	cmp r0, #1
	bne _023459B0
	bl DWCi_SETTINGlSet
_023459B0:
	ldr r0, _023459BC ; =SceneSetTestConfirm_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023459BC: .word SceneSetTestConfirm_ProcInit
	arm_func_end DWCi_SceneSetTestConfirm

	arm_func_start SceneSetTestConfirm_InitGraphics
SceneSetTestConfirm_InitGraphics: ; 0x023459C0
	stmdb sp!, {r3, lr}
	ldr r0, _02345A1C ; =ov02_02353C94
	ldr r1, _02345A20 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r2, _02345A24 ; =0x04001008
	ldr r1, _02345A28 ; =0x0400000A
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
_02345A1C: .word ov02_02353C94
_02345A20: .word GX_LoadBG2Scr
_02345A24: .word 0x04001008
_02345A28: .word 0x0400000A
	arm_func_end SceneSetTestConfirm_InitGraphics

	arm_func_start SceneSetTestConfirm_ProcInit
SceneSetTestConfirm_ProcInit: ; 0x02345A2C
	stmdb sp!, {r3, lr}
	mov r1, #1
	mov r2, r1
	mov r0, #2
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #2
	mov r1, #0
	mov r2, #0x14
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlVisible
	mov r0, #0
	mov r1, #0x14
	bl DWCi_GXlVisible
	ldr r0, _02345A7C ; =SceneSetTestConfirm_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345A7C: .word SceneSetTestConfirm_ProcInit1
	arm_func_end SceneSetTestConfirm_ProcInit

	arm_func_start SceneSetTestConfirm_ProcInit1
SceneSetTestConfirm_ProcInit1: ; 0x02345A80
	stmdb sp!, {lr}
	sub sp, sp, #0x14
	ldr r0, _02345B00 ; =ov02_02352D60
	add r3, sp, #8
	ldmia r0, {r0, r1, r2}
	stmia r3, {r0, r1, r2}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	addne sp, sp, #0x14
	ldmneia sp!, {pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	addne sp, sp, #0x14
	ldmneia sp!, {pc}
	add r1, sp, #4
	mov r0, #0
	bl DWCi_GetParam2_
	mov r0, #0
	str r0, [sp]
	mov r1, #1
	ldr r3, [sp, #4]
	add r0, sp, #8
	ldr r0, [r0, r3, lsl #2]
	mov r2, r1
	sub r3, r1, #2
	bl DWCi_WINlInitEx
	ldr r0, _02345B04 ; =SceneSetTestConfirm_ProcScene
	bl DWCi_ChangeScene
	add sp, sp, #0x14
	ldmia sp!, {pc}
	.align 2, 0
_02345B00: .word ov02_02352D60
_02345B04: .word SceneSetTestConfirm_ProcScene
	arm_func_end SceneSetTestConfirm_ProcInit1

	arm_func_start SceneSetTestConfirm_ProcScene
SceneSetTestConfirm_ProcScene: ; 0x02345B08
	stmdb sp!, {r3, lr}
	bl SceneSetTestConfirm_Input
	bl SceneSetTestConfirm_Draw
	bl DWCi_WINlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl DWCi_SNDlPlay
	bl DWCi_WINlEnd
	mov r0, #6
	bl DWCi_SNDlPlay
	ldr r0, _02345B40 ; =SceneSetTestConfirm_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345B40: .word SceneSetTestConfirm_EndScene
	arm_func_end SceneSetTestConfirm_ProcScene

	arm_func_start SceneSetTestConfirm_Input
SceneSetTestConfirm_Input: ; 0x02345B44
	bx lr
	arm_func_end SceneSetTestConfirm_Input

	arm_func_start SceneSetTestConfirm_Draw
SceneSetTestConfirm_Draw: ; 0x02345B48
	bx lr
	arm_func_end SceneSetTestConfirm_Draw

	arm_func_start SceneSetTestConfirm_EndScene
SceneSetTestConfirm_EndScene: ; 0x02345B4C
	stmdb sp!, {r3, lr}
	bl DWCi_WINlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #3
	mov r1, #0
	mov r2, #0x14
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _02345B7C ; =SceneSetTestConfirm_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345B7C: .word SceneSetTestConfirm_EndScene1
	arm_func_end SceneSetTestConfirm_EndScene

	arm_func_start SceneSetTestConfirm_EndScene1
SceneSetTestConfirm_EndScene1: ; 0x02345B80
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	mov r1, #0x14
	bl DWCi_GXlInvisible
	mov r0, #0
	mov r1, #1
	bl DWCi_SetParam_
	ldr r0, _02345BB8 ; =DWCi_SceneSetTest
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345BB8: .word DWCi_SceneSetTest
	arm_func_end SceneSetTestConfirm_EndScene1
