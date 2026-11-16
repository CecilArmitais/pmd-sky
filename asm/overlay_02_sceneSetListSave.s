	.include "asm/macros.inc"
	.include "overlay_02_sceneSetListSave.inc"

	.text

	arm_func_start DWCi_SceneSetListSave
DWCi_SceneSetListSave: ; 0x023427A8
	stmdb sp!, {r3, lr}
	bl SceneSetListSave_InitGraphics
	bl DWCi_HLlLoadSet
	bl DWCi_SETTINGlSet
	ldr r0, _023427C4 ; =SceneSetListSave_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023427C4: .word SceneSetListSave_ProcInit
	arm_func_end DWCi_SceneSetListSave

	arm_func_start SceneSetListSave_InitGraphics
SceneSetListSave_InitGraphics: ; 0x023427C8
	stmdb sp!, {r3, lr}
	ldr r0, _0234283C ; =ov02_02353A80
	ldr r1, _02342840 ; =GX_LoadBG2Char
	bl DWCi_CMNlLoadResource
	ldr r0, _02342844 ; =ov02_02353A98
	ldr r1, _02342848 ; =GX_LoadBGPltt
	bl DWCi_CMNlLoadResource
	ldr r0, _0234284C ; =ov02_02353AB0
	ldr r1, _02342850 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r2, _02342854 ; =0x04001008
	ldr r1, _02342858 ; =0x0400000A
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
_0234283C: .word ov02_02353A80
_02342840: .word GX_LoadBG2Char
_02342844: .word ov02_02353A98
_02342848: .word GX_LoadBGPltt
_0234284C: .word ov02_02353AB0
_02342850: .word GX_LoadBG2Scr
_02342854: .word 0x04001008
_02342858: .word 0x0400000A
	arm_func_end SceneSetListSave_InitGraphics

	arm_func_start SceneSetListSave_ProcInit
SceneSetListSave_ProcInit: ; 0x0234285C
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
	ldr r0, _023428AC ; =SceneSetListSave_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023428AC: .word SceneSetListSave_ProcInit1
	arm_func_end SceneSetListSave_ProcInit

	arm_func_start SceneSetListSave_ProcInit1
SceneSetListSave_ProcInit1: ; 0x023428B0
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r2, #1
	mov ip, #0
	sub r3, r2, #2
	mov r0, #0x44
	mov r1, #5
	str ip, [sp]
	bl DWCi_WINlInitEx
	ldr r0, _023428FC ; =SceneSetListSave_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023428FC: .word SceneSetListSave_ProcScene
	arm_func_end SceneSetListSave_ProcInit1

	arm_func_start SceneSetListSave_ProcScene
SceneSetListSave_ProcScene: ; 0x02342900
	stmdb sp!, {r3, lr}
	bl SceneSetListSave_Input
	bl SceneSetListSave_Draw
	bl DWCi_WINlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02342924 ; =SceneSetListSave_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342924: .word SceneSetListSave_EndScene
	arm_func_end SceneSetListSave_ProcScene

	arm_func_start SceneSetListSave_Input
SceneSetListSave_Input: ; 0x02342928
	bx lr
	arm_func_end SceneSetListSave_Input

	arm_func_start SceneSetListSave_Draw
SceneSetListSave_Draw: ; 0x0234292C
	bx lr
	arm_func_end SceneSetListSave_Draw

	arm_func_start SceneSetListSave_EndScene
SceneSetListSave_EndScene: ; 0x02342930
	stmdb sp!, {r3, lr}
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #3
	mov r1, #0
	mov r2, #0x14
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _02342968 ; =SceneSetListSave_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342968: .word SceneSetListSave_EndScene1
	arm_func_end SceneSetListSave_EndScene

	arm_func_start SceneSetListSave_EndScene1
SceneSetListSave_EndScene1: ; 0x0234296C
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
	mov r0, #0
	mov r1, #0x14
	bl DWCi_GXlInvisible
	mov r0, #2
	mov r1, #1
	bl DWCi_SetParam_
	ldr r0, _023429C4 ; =DWCi_SceneSetSelectAp
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023429C4: .word DWCi_SceneSetSelectAp
	arm_func_end SceneSetListSave_EndScene1

	arm_func_start Dwci_IsFold__023431F4
Dwci_IsFold__023431F4: ; 0x023429C8
	ldr r0, _023429E4 ; =0x027FFFA8
	ldrh r0, [r0]
	and r0, r0, #0x8000
	movs r0, r0, asr #0xf
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_023429E4: .word 0x027FFFA8
	arm_func_end Dwci_IsFold__023431F4
