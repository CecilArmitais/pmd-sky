	.include "asm/macros.inc"
	.include "overlay_02_sceneOptErase1.inc"

	.text

	arm_func_start DWCi_SceneOptErase1
DWCi_SceneOptErase1: ; 0x0233A228
	stmdb sp!, {r3, lr}
	bl SceneOptErase1_InitGraphics
	mov r0, #0x19
	bl DWCi_CMNlMsgDraw
	bl DWCi_SETTINGlEraseAll
	ldr r0, _0233A248 ; =SceneOptErase1_ProcInit
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A248: .word SceneOptErase1_ProcInit
	arm_func_end DWCi_SceneOptErase1

	arm_func_start SceneOptErase1_InitGraphics
SceneOptErase1_InitGraphics: ; 0x0233A24C
	stmdb sp!, {r3, lr}
	ldr r0, _0233A2BC ; =ov02_02353778
	ldr r1, _0233A2C0 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _0233A2C4 ; =0x04001008
	ldr r1, _0233A2C8 ; =0x0400000A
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
_0233A2BC: .word ov02_02353778
_0233A2C0: .word GX_LoadBG2Scr
_0233A2C4: .word 0x04001008
_0233A2C8: .word 0x0400000A
	arm_func_end SceneOptErase1_InitGraphics

	arm_func_start SceneOptErase1_ProcInit
SceneOptErase1_ProcInit: ; 0x0233A2CC
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl Dwci_EfflFade
	mov r0, #0
	mov r1, #0x15
	bl Dwci_GXlVisible
	ldr r0, _0233A2FC ; =SceneOptErase1_ProcInit1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A2FC: .word SceneOptErase1_ProcInit1
	arm_func_end SceneOptErase1_ProcInit

	arm_func_start SceneOptErase1_ProcInit1
SceneOptErase1_ProcInit1: ; 0x0233A300
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #5
	bl DWCi_CMNlButton
	ldr r0, _0233A328 ; =SceneOptErase1_ProcInit2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A328: .word SceneOptErase1_ProcInit2
	arm_func_end SceneOptErase1_ProcInit1

	arm_func_start SceneOptErase1_ProcInit2
SceneOptErase1_ProcInit2: ; 0x0233A32C
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _0233A350 ; =SceneOptErase1_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A350: .word SceneOptErase1_ProcScene
	arm_func_end SceneOptErase1_ProcInit2

	arm_func_start SceneOptErase1_ProcScene
SceneOptErase1_ProcScene: ; 0x0233A354
	stmdb sp!, {r3, lr}
	bl SceneOptErase1_Input
	bl SceneOptErase1_Draw
	bl SceneOptErase1_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptErase1_ProcScene

	arm_func_start SceneOptErase1_Input
SceneOptErase1_Input: ; 0x0233A368
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptErase1_Input

	arm_func_start SceneOptErase1_Draw
SceneOptErase1_Draw: ; 0x0233A388
	bx lr
	arm_func_end SceneOptErase1_Draw

	arm_func_start SceneOptErase1_Button
SceneOptErase1_Button: ; 0x0233A38C
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl Dwci_SndlPlay
	ldr r0, _0233A3B0 ; =SceneOptErase1_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A3B0: .word SceneOptErase1_EndScene
	arm_func_end SceneOptErase1_Button

	arm_func_start SceneOptErase1_EndScene
SceneOptErase1_EndScene: ; 0x0233A3B4
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl Dwci_EfflWait
	ldr r0, _0233A3D0 ; =SceneOptErase1_EndScene1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A3D0: .word SceneOptErase1_EndScene1
	arm_func_end SceneOptErase1_EndScene

	arm_func_start SceneOptErase1_EndScene1
SceneOptErase1_EndScene1: ; 0x0233A3D4
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #3
	mov r1, #1
	mov r2, #0x3f
	mov r3, #0x40
	bl Dwci_EfflFade
	mov r0, #3
	mov r1, #0
	mov r2, #0x3f
	mov r3, #0x40
	bl Dwci_EfflFade
	ldr r0, _0233A41C ; =SceneOptErase1_EndScene2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A41C: .word SceneOptErase1_EndScene2
	arm_func_end SceneOptErase1_EndScene1

	arm_func_start SceneOptErase1_EndScene2
SceneOptErase1_EndScene2: ; 0x0233A420
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0x1000000
	bl OS_SpinWait
	bl PM_ForceToPowerOff
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptErase1_EndScene2
