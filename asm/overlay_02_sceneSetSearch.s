	.include "asm/macros.inc"
	.include "overlay_02_sceneSetSearch.inc"

	.text

	arm_func_start DWCi_SceneSetSearch
DWCi_SceneSetSearch: ; 0x023438CC
	stmdb sp!, {r3, lr}
	ldr r0, _0234392C ; =ov02_0235AB08
	mov r1, #0
	strh r1, [r0, #2]
	strb r1, [r0]
	bl SceneSetSearch_InitGraphics
	mov r0, #0x33
	sub r1, r0, #0x34
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	bl DWCi_HLlLoadSet
	mov r0, #2
	bl DWCi_CMNlStep
	mov r0, #0x33
	bl DWCi_CMNlMsgDraw
	mov r0, #0
	bl DWCi_ANIMElInitEx
	bl DWCi_SEARCHlInit
	bl DWCi_SEARCHlBegin
	mov r0, #0xa
	bl DWCi_SNDlPlay
	ldr r0, _02343930 ; =SceneSetSearch_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234392C: .word ov02_0235AB08
_02343930: .word SceneSetSearch_ProcInit
	arm_func_end DWCi_SceneSetSearch

	arm_func_start SceneSetSearch_InitGraphics
SceneSetSearch_InitGraphics: ; 0x02343934
	stmdb sp!, {r3, lr}
	ldr r0, _023439BC ; =ov02_02353B44
	ldr r1, _023439C0 ; =GX_LoadBG2Char
	bl DWCi_CMNlLoadResource
	ldr r0, _023439C4 ; =ov02_02353B5C
	ldr r1, _023439C8 ; =GX_LoadBGPltt
	bl DWCi_CMNlLoadResource
	ldr r0, _023439CC ; =ov02_02353B74
	ldr r1, _023439D0 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _023439D4 ; =0x04001008
	ldr r1, _023439D8 ; =0x0400000A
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
_023439BC: .word ov02_02353B44
_023439C0: .word GX_LoadBG2Char
_023439C4: .word ov02_02353B5C
_023439C8: .word GX_LoadBGPltt
_023439CC: .word ov02_02353B74
_023439D0: .word GX_LoadBG2Scr
_023439D4: .word 0x04001008
_023439D8: .word 0x0400000A
	arm_func_end SceneSetSearch_InitGraphics

	arm_func_start SceneSetSearch_ProcInit
SceneSetSearch_ProcInit: ; 0x023439DC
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
	ldr r0, _02343A2C ; =SceneSetSearch_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343A2C: .word SceneSetSearch_ProcInit1
	arm_func_end SceneSetSearch_ProcInit

	arm_func_start SceneSetSearch_ProcInit1
SceneSetSearch_ProcInit1: ; 0x02343A30
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #1
	bl DWCi_CMNlButton
	ldr r0, _02343A68 ; =SceneSetSearch_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343A68: .word SceneSetSearch_ProcInit2
	arm_func_end SceneSetSearch_ProcInit1

	arm_func_start SceneSetSearch_ProcInit2
SceneSetSearch_ProcInit2: ; 0x02343A6C
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _02343A90 ; =SceneSetSearch_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343A90: .word SceneSetSearch_ProcScene
	arm_func_end SceneSetSearch_ProcInit2

	arm_func_start SceneSetSearch_ProcScene
SceneSetSearch_ProcScene: ; 0x02343A94
	stmdb sp!, {r3, lr}
	bl SceneSetSearch_Input
	bl SceneSetSearch_Draw
	bl SceneSetSearch_Button
	bl isEnd
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetSearch_ProcScene

	arm_func_start isEnd
isEnd: ; 0x02343AAC
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r0, _02343BC8 ; =ov02_0235AB08
	ldrh r1, [r0, #2]
	add r1, r1, #1
	strh r1, [r0, #2]
	ldrh r0, [r0, #2]
	cmp r0, #0x12c
	addlo sp, sp, #8
	ldmloia sp!, {r3, pc}
	bl DWCi_SNDlStop
	add r0, sp, #4
	bl DWCi_SEARCHlGetApInfo
	cmp r0, #0
	bne _02343B2C
	ldr r0, _02343BC8 ; =ov02_0235AB08
	mov r1, #1
	mov r3, #2
	strb r3, [r0]
	mov ip, #0
	mov r2, r1
	sub r3, r1, #2
	mov r0, #0xf
	str ip, [sp]
	bl DWCi_WINlInitEx
	mov r0, #0x12
	bl DWCi_SNDlPlay
	bl DWCi_BTNlDisable
	ldr r0, _02343BCC ; =SceneSetSearch_ProcError
	bl DWCi_ChangeScene
	add sp, sp, #8
	ldmia sp!, {r3, pc}
_02343B2C:
	cmp r0, #0
	mov r2, #0
	ble _02343B58
	ldr r3, [sp, #4]
_02343B3C:
	ldrb r1, [r3, #0x28]
	cmp r1, #2
	bne _02343B58
	add r2, r2, #1
	cmp r2, r0
	add r3, r3, #0x2a
	blt _02343B3C
_02343B58:
	cmp r2, r0
	bne _02343BA4
	ldr r0, _02343BC8 ; =ov02_0235AB08
	mov r1, #1
	mov r3, #3
	strb r3, [r0]
	mov ip, #0
	mov r2, r1
	sub r3, r1, #2
	mov r0, #0xe
	str ip, [sp]
	bl DWCi_WINlInitEx
	mov r0, #0x12
	bl DWCi_SNDlPlay
	bl DWCi_BTNlDisable
	ldr r0, _02343BCC ; =SceneSetSearch_ProcError
	bl DWCi_ChangeScene
	add sp, sp, #8
	ldmia sp!, {r3, pc}
_02343BA4:
	ldr r1, _02343BC8 ; =ov02_0235AB08
	mov r2, #1
	mov r0, #0xf
	strb r2, [r1]
	bl DWCi_SNDlPlay
	ldr r0, _02343BD0 ; =SceneSetSearch_EndScene
	bl DWCi_ChangeScene
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343BC8: .word ov02_0235AB08
_02343BCC: .word SceneSetSearch_ProcError
_02343BD0: .word SceneSetSearch_EndScene
	arm_func_end isEnd

	arm_func_start SceneSetSearch_Input
SceneSetSearch_Input: ; 0x02343BD4
	stmdb sp!, {r3, lr}
	mov r0, #2
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl DWCi_SNDlStop
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetSearch_Input

	arm_func_start SceneSetSearch_Draw
SceneSetSearch_Draw: ; 0x02343BF8
	bx lr
	arm_func_end SceneSetSearch_Draw

	arm_func_start SceneSetSearch_Button
SceneSetSearch_Button: ; 0x02343BFC
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_SNDlStop
	mov r0, #7
	bl DWCi_SNDlPlay
	ldr r0, _02343C24 ; =SceneSetSearch_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343C24: .word SceneSetSearch_EndScene
	arm_func_end SceneSetSearch_Button

	arm_func_start SceneSetSearch_EndScene
SceneSetSearch_EndScene: ; 0x02343C28
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _02343C44 ; =SceneSetSearch_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343C44: .word SceneSetSearch_EndScene1
	arm_func_end SceneSetSearch_EndScene

	arm_func_start SceneSetSearch_EndScene1
SceneSetSearch_EndScene1: ; 0x02343C48
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_BTNlEnd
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
	ldr r0, _02343C94 ; =SceneSetSearch_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343C94: .word SceneSetSearch_EndScene2
	arm_func_end SceneSetSearch_EndScene1

	arm_func_start SceneSetSearch_EndScene2
SceneSetSearch_EndScene2: ; 0x02343C98
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_BTNlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
_02343CC8:
	bl DWCi_SEARCHlStop
	cmp r0, #0
	beq _02343CC8
	bl DWCi_ANIMElEnd
	mov r0, #0
	bl DWCi_FNTlDeleteBgLcd
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlInvisible
	ldr r0, _02343D58 ; =ov02_0235AB08
	ldrb r0, [r0]
	cmp r0, #1
	beq _02343D34
	bl DWCi_SEARCHlEnd
	bl DWCi_SETTIGNlGet
	ldrb r0, [r0, #0xf4]
	bl DWCi_SETTINGlSetSetting
	mov r0, #2
	mov r1, #1
	bl DWCi_SetParam_
	ldr r0, _02343D5C ; =DWCi_SceneSetSelectWay
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_02343D34:
	mov r0, #0
	mov r1, #1
	bl DWCi_SetParam_
	mov r0, #0
	mov r1, r0
	bl DWCi_SetParam2_
	ldr r0, _02343D60 ; =DWCi_SceneSetApList
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343D58: .word ov02_0235AB08
_02343D5C: .word DWCi_SceneSetSelectWay
_02343D60: .word DWCi_SceneSetApList
	arm_func_end SceneSetSearch_EndScene2

	arm_func_start SceneSetSearch_ProcError
SceneSetSearch_ProcError: ; 0x02343D64
	stmdb sp!, {r3, lr}
	bl DWCi_WINlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl DWCi_SNDlPlay
	bl DWCi_WINlEnd
	ldr r0, _02343D8C ; =SceneSetSearch_ProcError1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343D8C: .word SceneSetSearch_ProcError1
	arm_func_end SceneSetSearch_ProcError

	arm_func_start SceneSetSearch_ProcError1
SceneSetSearch_ProcError1: ; 0x02343D90
	stmdb sp!, {r3, lr}
	bl DWCi_WINlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02343DAC ; =SceneSetSearch_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343DAC: .word SceneSetSearch_EndScene
	arm_func_end SceneSetSearch_ProcError1
