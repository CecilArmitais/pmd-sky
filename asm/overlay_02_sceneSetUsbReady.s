	.include "asm/macros.inc"
	.include "overlay_02_sceneSetUsbReady.inc"

	.text

	arm_func_start DWCi_SceneSetUsbReady
DWCi_SceneSetUsbReady: ; 0x02345DC8
	stmdb sp!, {r3, lr}
	ldr r0, _02345E10 ; =ov02_0235AB2C
	mov r1, #0
	strb r1, [r0]
	bl SceneSetUsbReady_InitGraphics
	mov r0, #8
	bl DWCi_HLlLoad
	mov r0, #0x38
	sub r1, r0, #0x39
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	mov r0, #1
	bl DWCi_CMNlStep
	mov r0, #0x27
	bl DWCi_CMNlMsgDraw
	ldr r0, _02345E14 ; =SceneSetUsbReady_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345E10: .word ov02_0235AB2C
_02345E14: .word SceneSetUsbReady_ProcInit
	arm_func_end DWCi_SceneSetUsbReady

	arm_func_start SceneSetUsbReady_InitGraphics
SceneSetUsbReady_InitGraphics: ; 0x02345E18
	stmdb sp!, {r3, lr}
	ldr r0, _02345EA0 ; =ov02_02353CBC
	ldr r1, _02345EA4 ; =GX_LoadBG2Char
	bl DWCi_CMNlLoadResource
	ldr r0, _02345EA8 ; =ov02_02353CD4
	ldr r1, _02345EAC ; =GX_LoadBGPltt
	bl DWCi_CMNlLoadResource
	ldr r0, _02345EB0 ; =ov02_02353CEC
	ldr r1, _02345EB4 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _02345EB8 ; =0x04001008
	ldr r1, _02345EBC ; =0x0400000A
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
_02345EA0: .word ov02_02353CBC
_02345EA4: .word GX_LoadBG2Char
_02345EA8: .word ov02_02353CD4
_02345EAC: .word GX_LoadBGPltt
_02345EB0: .word ov02_02353CEC
_02345EB4: .word GX_LoadBG2Scr
_02345EB8: .word 0x04001008
_02345EBC: .word 0x0400000A
	arm_func_end SceneSetUsbReady_InitGraphics

	arm_func_start SceneSetUsbReady_ProcInit
SceneSetUsbReady_ProcInit: ; 0x02345EC0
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
	ldr r0, _02345F10 ; =SceneSetUsbReady_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345F10: .word SceneSetUsbReady_ProcInit1
	arm_func_end SceneSetUsbReady_ProcInit

	arm_func_start SceneSetUsbReady_ProcInit1
SceneSetUsbReady_ProcInit1: ; 0x02345F14
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl DWCi_CMNlButton
	ldr r0, _02345F4C ; =SceneSetUsbReady_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345F4C: .word SceneSetUsbReady_ProcInit2
	arm_func_end SceneSetUsbReady_ProcInit1

	arm_func_start SceneSetUsbReady_ProcInit2
SceneSetUsbReady_ProcInit2: ; 0x02345F50
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _02345F74 ; =SceneSetUsbReady_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345F74: .word SceneSetUsbReady_ProcScene
	arm_func_end SceneSetUsbReady_ProcInit2

	arm_func_start SceneSetUsbReady_ProcScene
SceneSetUsbReady_ProcScene: ; 0x02345F78
	stmdb sp!, {r3, lr}
	bl SceneSetUsbReady_Input
	bl SceneSetUsbReady_Draw
	bl SceneSetUsbReady_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetUsbReady_ProcScene

	arm_func_start SceneSetUsbReady_Input
SceneSetUsbReady_Input: ; 0x02345F8C
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _02345FA8
	mov r0, #1
	bl DWCi_BTNlSet
_02345FA8:
	mov r0, #2
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetUsbReady_Input

	arm_func_start SceneSetUsbReady_Draw
SceneSetUsbReady_Draw: ; 0x02345FC4
	bx lr
	arm_func_end SceneSetUsbReady_Draw

	arm_func_start SceneSetUsbReady_Button
SceneSetUsbReady_Button: ; 0x02345FC8
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	beq _02345FE4
	cmp r0, #1
	beq _02345FF0
	ldmia sp!, {r3, pc}
_02345FE4:
	mov r0, #7
	bl DWCi_SNDlPlay
	b _02346004
_02345FF0:
	mov r0, #6
	bl DWCi_SNDlPlay
	ldr r0, _02346010 ; =ov02_0235AB2C
	mov r1, #1
	strb r1, [r0]
_02346004:
	ldr r0, _02346014 ; =SceneSetUsbReady_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02346010: .word ov02_0235AB2C
_02346014: .word SceneSetUsbReady_EndScene
	arm_func_end SceneSetUsbReady_Button

	arm_func_start SceneSetUsbReady_EndScene
SceneSetUsbReady_EndScene: ; 0x02346018
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _02346034 ; =SceneSetUsbReady_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02346034: .word SceneSetUsbReady_EndScene1
	arm_func_end SceneSetUsbReady_EndScene

	arm_func_start SceneSetUsbReady_EndScene1
SceneSetUsbReady_EndScene1: ; 0x02346038
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_BTNlEnd
	ldr r0, _02346094 ; =ov02_0235AB2C
	ldrb r0, [r0]
	cmp r0, #0
	bne _02346074
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
_02346074:
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _02346098 ; =SceneSetUsbReady_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02346094: .word ov02_0235AB2C
_02346098: .word SceneSetUsbReady_EndScene2
	arm_func_end SceneSetUsbReady_EndScene1

	arm_func_start SceneSetUsbReady_EndScene2
SceneSetUsbReady_EndScene2: ; 0x0234609C
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02346148 ; =ov02_0235AB2C
	ldrb r0, [r0]
	cmp r0, #0
	bne _023460D0
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
_023460D0:
	bl DWCi_BTNlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_FNTlDeleteBgLcd
	ldr r0, _02346148 ; =ov02_0235AB2C
	ldrb r0, [r0]
	cmp r0, #0
	bne _02346104
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
_02346104:
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlInvisible
	ldr r0, _02346148 ; =ov02_0235AB2C
	mov r1, #1
	ldrb r0, [r0]
	cmp r0, #0
	mov r0, #2
	bne _02346138
	bl DWCi_SetParam_
	ldr r0, _0234614C ; =DWCi_SceneSetSelectAp
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_02346138:
	bl DWCi_SetParam_
	ldr r0, _02346150 ; =DWCi_SceneSetUsbReady1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02346148: .word ov02_0235AB2C
_0234614C: .word DWCi_SceneSetSelectAp
_02346150: .word DWCi_SceneSetUsbReady1
	arm_func_end SceneSetUsbReady_EndScene2

	arm_func_start Dwci_IsFold__02346980
Dwci_IsFold__02346980: ; 0x02346154
	ldr r0, _02346170 ; =0x027FFFA8
	ldrh r0, [r0]
	and r0, r0, #0x8000
	movs r0, r0, asr #0xf
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_02346170: .word 0x027FFFA8
	arm_func_end Dwci_IsFold__02346980
