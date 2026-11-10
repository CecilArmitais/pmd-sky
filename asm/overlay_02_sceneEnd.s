	.include "asm/macros.inc"
	.include "overlay_02_sceneEnd.inc"

	.text

	arm_func_start Dwci_SceneEnd
Dwci_SceneEnd: ; 0x0233958C
	stmdb sp!, {r3, lr}
	mov r0, #3
	mov r1, #1
	mov r2, #0x3f
	mov r3, #0x14
	bl Dwci_EfflFade
	mov r0, #3
	mov r1, #0
	mov r2, #0x3f
	mov r3, #0x14
	bl Dwci_EfflFade
	ldr r0, _023395C4 ; =SceneEnd_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023395C4: .word SceneEnd_EndScene
	arm_func_end Dwci_SceneEnd

	arm_func_start SceneEnd_EndScene
SceneEnd_EndScene: ; 0x023395C8
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_EfflCheck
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
	bl Dwci_HLlEnd
	bl Dwci_FocuslEnd
	ldr r0, _02339638 ; =ov02_0235AA98
	ldr r0, [r0]
	bl Dwci_MsglRelease
	bl Dwci_MsglEnd
	bl Dwci_SettignlEnd
	bl Dwci_EndUtility
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339638: .word ov02_0235AA98
	arm_func_end SceneEnd_EndScene
