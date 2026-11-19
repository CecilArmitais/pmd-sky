	.include "asm/macros.inc"
	.include "overlay_02_sceneSetRakuComplete.inc"

	.text

	arm_func_start DWCi_SceneSetRakuComplete
DWCi_SceneSetRakuComplete: ; 0x02343230
	stmdb sp!, {r3, lr}
	ldr r0, _02343264 ; =ov02_0235AB00
	mov r1, #0
	strb r1, [r0]
	bl SceneSetRakuComplete_InitGraphics
	bl DWCi_HLlLoadSet
	mov r0, #0x26
	bl DWCi_CMNlMsgDraw
	mov r0, #0x10
	bl DWCi_SNDlPlay
	ldr r0, _02343268 ; =SceneSetRakuComplete_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343264: .word ov02_0235AB00
_02343268: .word SceneSetRakuComplete_ProcInit
	arm_func_end DWCi_SceneSetRakuComplete

	arm_func_start SceneSetRakuComplete_InitGraphics
SceneSetRakuComplete_InitGraphics: ; 0x0234326C
	stmdb sp!, {r3, lr}
	ldr r0, _023432DC ; =ov02_02353AEC
	ldr r1, _023432E0 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _023432E4 ; =0x04001008
	ldr r1, _023432E8 ; =0x0400000A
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
_023432DC: .word ov02_02353AEC
_023432E0: .word GX_LoadBG2Scr
_023432E4: .word 0x04001008
_023432E8: .word 0x0400000A
	arm_func_end SceneSetRakuComplete_InitGraphics

	arm_func_start SceneSetRakuComplete_ProcInit
SceneSetRakuComplete_ProcInit: ; 0x023432EC
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlVisible
	ldr r0, _0234331C ; =SceneSetRakuComplete_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234331C: .word SceneSetRakuComplete_ProcInit1
	arm_func_end SceneSetRakuComplete_ProcInit

	arm_func_start SceneSetRakuComplete_ProcInit1
SceneSetRakuComplete_ProcInit1: ; 0x02343320
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02343340 ; =SceneSetRakuComplete_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343340: .word SceneSetRakuComplete_ProcScene
	arm_func_end SceneSetRakuComplete_ProcInit1

	arm_func_start SceneSetRakuComplete_ProcScene
SceneSetRakuComplete_ProcScene: ; 0x02343344
	stmdb sp!, {r3, lr}
	bl SceneSetRakuComplete_Wait
	bl SceneSetRakuComplete_Draw
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetRakuComplete_ProcScene

	arm_func_start SceneSetRakuComplete_Draw
SceneSetRakuComplete_Draw: ; 0x02343354
	bx lr
	arm_func_end SceneSetRakuComplete_Draw

	arm_func_start SceneSetRakuComplete_EndScene
SceneSetRakuComplete_EndScene: ; 0x02343358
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
	ldr r0, _02343390 ; =SceneSetRakuComplete_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343390: .word SceneSetRakuComplete_EndScene1
	arm_func_end SceneSetRakuComplete_EndScene

	arm_func_start SceneSetRakuComplete_EndScene1
SceneSetRakuComplete_EndScene1: ; 0x02343394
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
	ldr r0, _02343400 ; =DWCi_SceneSetTestConfirm
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343400: .word DWCi_SceneSetTestConfirm
	arm_func_end SceneSetRakuComplete_EndScene1

	arm_func_start SceneSetRakuComplete_Wait
SceneSetRakuComplete_Wait: ; 0x02343404
	stmdb sp!, {r3, lr}
	ldr r0, _02343430 ; =ov02_0235AB00
	ldrb r1, [r0]
	add r2, r1, #1
	and r1, r2, #0xff
	strb r2, [r0]
	cmp r1, #0x78
	ldmloia sp!, {r3, pc}
	ldr r0, _02343434 ; =SceneSetRakuComplete_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343430: .word ov02_0235AB00
_02343434: .word SceneSetRakuComplete_EndScene
	arm_func_end SceneSetRakuComplete_Wait

	arm_func_start Dwci_IsFold__02343C64
Dwci_IsFold__02343C64: ; 0x02343438
	ldr r0, _02343454 ; =0x027FFFA8
	ldrh r0, [r0]
	and r0, r0, #0x8000
	movs r0, r0, asr #0xf
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_02343454: .word 0x027FFFA8
	arm_func_end Dwci_IsFold__02343C64
