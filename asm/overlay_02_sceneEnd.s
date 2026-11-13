	.include "asm/macros.inc"
	.include "overlay_02_sceneEnd.inc"

	.text

	arm_func_start DWCi_SceneEnd
DWCi_SceneEnd: ; 0x0233958C
	stmdb sp!, {r3, lr}
	mov r0, #3
	mov r1, #1
	mov r2, #0x3f
	mov r3, #0x14
	bl DWCi_EFFlFade
	mov r0, #3
	mov r1, #0
	mov r2, #0x3f
	mov r3, #0x14
	bl DWCi_EFFlFade
	ldr r0, _023395C4 ; =SceneEnd_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023395C4: .word SceneEnd_EndScene
	arm_func_end DWCi_SceneEnd

	arm_func_start SceneEnd_EndScene
SceneEnd_EndScene: ; 0x023395C8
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
	mov r1, r0
	bl Dwci_TsklOperate
	mov r0, #1
	mov r1, #0
	bl Dwci_TsklOperate
	mov r0, #1
	bl Dwci_CeinlRelease
	mov r0, #0
	bl Dwci_CeinlRelease
	bl DWCi_HLlEnd
	bl DWCi_FOCUSlEnd
	ldr r0, _02339638 ; =DWCiMsgCmn
	ldr r0, [r0]
	bl DWCi_MSGlRelease
	bl DWCi_MSGlEnd
	bl DWCi_SETTIGNlEnd
	bl Dwci_EndUtility
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339638: .word DWCiMsgCmn
	arm_func_end SceneEnd_EndScene
