	.include "asm/macros.inc"
	.include "overlay_02_sceneSetRakuButton.inc"

	.text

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

	arm_func_start DWCi_SceneSetRakuButton
DWCi_SceneSetRakuButton: ; 0x023429E8
	stmdb sp!, {r3, lr}
	ldr r0, _02342A1C ; =ov02_0235AAF8
	mov r1, #0
	strb r1, [r0]
	bl SceneSetRakuButton_InitGraphics
	bl DWCi_HLlLoadSet
	mov r0, #0x25
	bl DWCi_CMNlMsgDraw
	mov r0, #1
	bl DWCi_ANIMElInitEx
	ldr r0, _02342A20 ; =SceneSetRakuButton_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342A1C: .word ov02_0235AAF8
_02342A20: .word SceneSetRakuButton_ProcInit
	arm_func_end DWCi_SceneSetRakuButton

	arm_func_start SceneSetRakuButton_InitGraphics
SceneSetRakuButton_InitGraphics: ; 0x02342A24
	stmdb sp!, {r3, lr}
	ldr r0, _02342A94 ; =ov02_02353AC4
	ldr r1, _02342A98 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _02342A9C ; =0x04001008
	ldr r1, _02342AA0 ; =0x0400000A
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
_02342A94: .word ov02_02353AC4
_02342A98: .word GX_LoadBG2Scr
_02342A9C: .word 0x04001008
_02342AA0: .word 0x0400000A
	arm_func_end SceneSetRakuButton_InitGraphics

	arm_func_start SceneSetRakuButton_ProcInit
SceneSetRakuButton_ProcInit: ; 0x02342AA4
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlVisible
	ldr r0, _02342AD4 ; =SceneSetRakuButton_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342AD4: .word SceneSetRakuButton_ProcInit1
	arm_func_end SceneSetRakuButton_ProcInit

	arm_func_start SceneSetRakuButton_ProcInit1
SceneSetRakuButton_ProcInit1: ; 0x02342AD8
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #1
	bl DWCi_CMNlButton
	ldr r0, _02342B00 ; =SceneSetRakuButton_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342B00: .word SceneSetRakuButton_ProcInit2
	arm_func_end SceneSetRakuButton_ProcInit1

	arm_func_start SceneSetRakuButton_ProcInit2
SceneSetRakuButton_ProcInit2: ; 0x02342B04
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _02342B28 ; =SceneSetRakuButton_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342B28: .word SceneSetRakuButton_ProcScene
	arm_func_end SceneSetRakuButton_ProcInit2

	arm_func_start SceneSetRakuButton_ProcScene
SceneSetRakuButton_ProcScene: ; 0x02342B2C
	stmdb sp!, {r3, lr}
	mov r0, #0xa
	bl OS_Sleep
	bl SceneSetRakuButton_CheckRaku
	bl SceneSetRakuButton_Input
	bl SceneSetRakuButton_Draw
	bl SceneSetRakuButton_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetRakuButton_ProcScene

	arm_func_start SceneSetRakuButton_Input
SceneSetRakuButton_Input: ; 0x02342B4C
	stmdb sp!, {r3, lr}
	mov r0, #2
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _02342B6C
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
_02342B6C:
	bl Dwci_IsFold__023431F4
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetRakuButton_Input

	arm_func_start SceneSetRakuButton_Draw
SceneSetRakuButton_Draw: ; 0x02342B84
	bx lr
	arm_func_end SceneSetRakuButton_Draw

	arm_func_start SceneSetRakuButton_Button
SceneSetRakuButton_Button: ; 0x02342B88
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_SNDlStop
	mov r0, #7
	bl DWCi_SNDlPlay
	ldr r0, _02342BB0 ; =SceneSetRakuButton_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342BB0: .word SceneSetRakuButton_EndScene
	arm_func_end SceneSetRakuButton_Button

	arm_func_start SceneSetRakuButton_EndScene
SceneSetRakuButton_EndScene: ; 0x02342BB4
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _02342BD0 ; =SceneSetRakuButton_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342BD0: .word SceneSetRakuButton_EndScene1
	arm_func_end SceneSetRakuButton_EndScene

	arm_func_start SceneSetRakuButton_EndScene1
SceneSetRakuButton_EndScene1: ; 0x02342BD4
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02342C40 ; =ov02_0235AAF8
	ldrb r0, [r0]
	cmp r0, #0
	bne _02342BFC
	bl DWCi_BTNlEnd
_02342BFC:
	ldr r0, _02342C40 ; =ov02_0235AAF8
	ldrb r0, [r0]
	cmp r0, #0
	bne _02342C20
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
_02342C20:
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _02342C44 ; =SceneSetRakuButton_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342C40: .word ov02_0235AAF8
_02342C44: .word SceneSetRakuButton_EndScene2
	arm_func_end SceneSetRakuButton_EndScene1

	arm_func_start SceneSetRakuButton_EndScene2
SceneSetRakuButton_EndScene2: ; 0x02342C48
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02342D04 ; =ov02_0235AAF8
	ldrb r0, [r0]
	cmp r0, #0
	bne _02342C7C
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
_02342C7C:
	bl DWCi_BTNlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl DWCi_ANIMElEnd
	mov r0, #0
	bl DWCi_FNTlDeleteBgLcd
	ldr r0, _02342D04 ; =ov02_0235AAF8
	ldrb r0, [r0]
	cmp r0, #0
	bne _02342CB4
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
_02342CB4:
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlInvisible
	ldr r0, _02342D04 ; =ov02_0235AAF8
	ldrb r0, [r0]
	cmp r0, #0
	bne _02342CEC
	bl DWCi_RAKUlEnd
	mov r0, #2
	mov r1, #1
	bl DWCi_SetParam_
	ldr r0, _02342D08 ; =DWCi_SceneSetSelectWay
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_02342CEC:
	mov r0, #0
	mov r1, r0
	bl DWCi_SetParam_
	ldr r0, _02342D0C ; =DWCi_SceneSetRakuButton1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342D04: .word ov02_0235AAF8
_02342D08: .word DWCi_SceneSetSelectWay
_02342D0C: .word DWCi_SceneSetRakuButton1
	arm_func_end SceneSetRakuButton_EndScene2

	arm_func_start SceneSetRakuButton_CheckRaku
SceneSetRakuButton_CheckRaku: ; 0x02342D10
	stmdb sp!, {r3, lr}
	bl DWCi_RAKUlGetState
	cmp r0, #2
	beq _02342D2C
	cmp r0, #4
	beq _02342D44
	ldmia sp!, {r3, pc}
_02342D2C:
	ldr r1, _02342D88 ; =ov02_0235AAF8
	mov r2, #1
	ldr r0, _02342D8C ; =SceneSetRakuButton_EndScene
	strb r2, [r1]
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_02342D44:
	ldr r0, _02342D88 ; =ov02_0235AAF8
	mov r1, #0
	strb r1, [r0]
	bl DWCi_SNDlStop
	mov r0, #9
	bl DWCi_SNDlPlay
	mov r1, #1
	mov ip, #0
	mov r2, r1
	sub r3, r1, #2
	mov r0, #0xd
	str ip, [sp]
	bl DWCi_WINlInitEx
	bl DWCi_BTNlDisable
	ldr r0, _02342D90 ; =SceneSetRakuButton_ProcError
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342D88: .word ov02_0235AAF8
_02342D8C: .word SceneSetRakuButton_EndScene
_02342D90: .word SceneSetRakuButton_ProcError
	arm_func_end SceneSetRakuButton_CheckRaku

	arm_func_start SceneSetRakuButton_ProcError
SceneSetRakuButton_ProcError: ; 0x02342D94
	stmdb sp!, {r3, lr}
	bl DWCi_WINlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl DWCi_SNDlPlay
	bl DWCi_WINlEnd
	ldr r0, _02342DBC ; =SceneSetRakuButton_ProcError1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342DBC: .word SceneSetRakuButton_ProcError1
	arm_func_end SceneSetRakuButton_ProcError

	arm_func_start SceneSetRakuButton_ProcError1
SceneSetRakuButton_ProcError1: ; 0x02342DC0
	stmdb sp!, {r3, lr}
	bl DWCi_WINlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02342DDC ; =SceneSetRakuButton_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342DDC: .word SceneSetRakuButton_EndScene
	arm_func_end SceneSetRakuButton_ProcError1
