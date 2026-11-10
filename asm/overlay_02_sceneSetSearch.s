	.include "asm/macros.inc"
	.include "overlay_02_sceneSetSearch.inc"

	.text

	arm_func_start Dwci_SceneSetSearch
Dwci_SceneSetSearch: ; 0x023438CC
	stmdb sp!, {r3, lr}
	ldr r0, _0234392C ; =ov02_0235AB08
	mov r1, #0
	strh r1, [r0, #2]
	strb r1, [r0]
	bl SceneSetSearch_InitGraphics
	mov r0, #0x33
	sub r1, r0, #0x34
	mov r2, #0
	bl Dwci_CommentlDispEx
	bl Dwci_HLlLoadSet
	mov r0, #2
	bl Dwci_CmnlStep
	mov r0, #0x33
	bl Dwci_CmnlMsgDraw
	mov r0, #0
	bl Dwci_AnimelInitEx
	bl Dwci_SearchlInit
	bl Dwci_SearchlBegin
	mov r0, #0xa
	bl Dwci_SndlPlay
	ldr r0, _02343930 ; =SceneSetSearch_ProcInit
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234392C: .word ov02_0235AB08
_02343930: .word SceneSetSearch_ProcInit
	arm_func_end Dwci_SceneSetSearch

	arm_func_start SceneSetSearch_InitGraphics
SceneSetSearch_InitGraphics: ; 0x02343934
	stmdb sp!, {r3, lr}
	ldr r0, _023439BC ; =ov02_02353B44
	ldr r1, _023439C0 ; =GX_LoadBG2Char
	bl Dwci_CmnlLoadResource
	ldr r0, _023439C4 ; =ov02_02353B5C
	ldr r1, _023439C8 ; =GX_LoadBGPltt
	bl Dwci_CmnlLoadResource
	ldr r0, _023439CC ; =ov02_02353B74
	ldr r1, _023439D0 ; =GX_LoadBG2Scr
	bl Dwci_CmnlLoadResource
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
	bl Dwci_EfflFade
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl Dwci_EfflFade
	mov r0, #1
	mov r1, r0
	bl Dwci_GXlVisible
	mov r0, #0
	mov r1, #0x15
	bl Dwci_GXlVisible
	ldr r0, _02343A2C ; =SceneSetSearch_ProcInit1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343A2C: .word SceneSetSearch_ProcInit1
	arm_func_end SceneSetSearch_ProcInit

	arm_func_start SceneSetSearch_ProcInit1
SceneSetSearch_ProcInit1: ; 0x02343A30
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #1
	bl Dwci_CmnlButton
	ldr r0, _02343A68 ; =SceneSetSearch_ProcInit2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343A68: .word SceneSetSearch_ProcInit2
	arm_func_end SceneSetSearch_ProcInit1

	arm_func_start SceneSetSearch_ProcInit2
SceneSetSearch_ProcInit2: ; 0x02343A6C
	stmdb sp!, {r3, lr}
	bl Dwci_BtnlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl Dwci_BtnlEnable
	ldr r0, _02343A90 ; =SceneSetSearch_ProcScene
	bl Dwci_ChangeScene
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
	bl SceneSetSearch_IsEnd
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetSearch_ProcScene

	arm_func_start SceneSetSearch_IsEnd
SceneSetSearch_IsEnd: ; 0x02343AAC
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
	bl Dwci_SndlStop
	add r0, sp, #4
	bl Dwci_SearchlGetApInfo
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
	bl Dwci_WinlInitEx
	mov r0, #0x12
	bl Dwci_SndlPlay
	bl Dwci_BtnlDisable
	ldr r0, _02343BCC ; =SceneSetSearch_ProcError
	bl Dwci_ChangeScene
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
	bl Dwci_WinlInitEx
	mov r0, #0x12
	bl Dwci_SndlPlay
	bl Dwci_BtnlDisable
	ldr r0, _02343BCC ; =SceneSetSearch_ProcError
	bl Dwci_ChangeScene
	add sp, sp, #8
	ldmia sp!, {r3, pc}
_02343BA4:
	ldr r1, _02343BC8 ; =ov02_0235AB08
	mov r2, #1
	mov r0, #0xf
	strb r2, [r1]
	bl Dwci_SndlPlay
	ldr r0, _02343BD0 ; =SceneSetSearch_EndScene
	bl Dwci_ChangeScene
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343BC8: .word ov02_0235AB08
_02343BCC: .word SceneSetSearch_ProcError
_02343BD0: .word SceneSetSearch_EndScene
	arm_func_end SceneSetSearch_IsEnd

	arm_func_start SceneSetSearch_Input
SceneSetSearch_Input: ; 0x02343BD4
	stmdb sp!, {r3, lr}
	mov r0, #2
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl Dwci_SndlStop
	mov r0, #0
	bl Dwci_BtnlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetSearch_Input

	arm_func_start SceneSetSearch_Draw
SceneSetSearch_Draw: ; 0x02343BF8
	bx lr
	arm_func_end SceneSetSearch_Draw

	arm_func_start SceneSetSearch_Button
SceneSetSearch_Button: ; 0x02343BFC
	stmdb sp!, {r3, lr}
	bl Dwci_BtnlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_SndlStop
	mov r0, #7
	bl Dwci_SndlPlay
	ldr r0, _02343C24 ; =SceneSetSearch_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343C24: .word SceneSetSearch_EndScene
	arm_func_end SceneSetSearch_Button

	arm_func_start SceneSetSearch_EndScene
SceneSetSearch_EndScene: ; 0x02343C28
	stmdb sp!, {r3, lr}
	bl Dwci_BtnlDisable
	mov r0, #8
	bl Dwci_EfflWait
	ldr r0, _02343C44 ; =SceneSetSearch_EndScene1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343C44: .word SceneSetSearch_EndScene1
	arm_func_end SceneSetSearch_EndScene

	arm_func_start SceneSetSearch_EndScene1
SceneSetSearch_EndScene1: ; 0x02343C48
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_BtnlEnd
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl Dwci_EfflFade
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl Dwci_EfflFade
	ldr r0, _02343C94 ; =SceneSetSearch_EndScene2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343C94: .word SceneSetSearch_EndScene2
	arm_func_end SceneSetSearch_EndScene1

	arm_func_start SceneSetSearch_EndScene2
SceneSetSearch_EndScene2: ; 0x02343C98
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_BtnlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
_02343CC8:
	bl Dwci_SearchlStop
	cmp r0, #0
	beq _02343CC8
	bl Dwci_AnimelEnd
	mov r0, #0
	bl Dwci_FntlDeleteBgLcd
	bl Dwci_CommentlDelete
	mov r0, #1
	mov r1, r0
	bl Dwci_GXlInvisible
	mov r0, #0
	mov r1, #0x15
	bl Dwci_GXlInvisible
	ldr r0, _02343D58 ; =ov02_0235AB08
	ldrb r0, [r0]
	cmp r0, #1
	beq _02343D34
	bl Dwci_SearchlEnd
	bl Dwci_SettignlGet
	ldrb r0, [r0, #0xf4]
	bl Dwci_SettinglSetSetting
	mov r0, #2
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _02343D5C ; =Dwci_SceneSetSelectWay
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_02343D34:
	mov r0, #0
	mov r1, #1
	bl Dwci_SetParam
	mov r0, #0
	mov r1, r0
	bl Dwci_SetParam2
	ldr r0, _02343D60 ; =Dwci_SceneSetApList
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343D58: .word ov02_0235AB08
_02343D5C: .word Dwci_SceneSetSelectWay
_02343D60: .word Dwci_SceneSetApList
	arm_func_end SceneSetSearch_EndScene2

	arm_func_start SceneSetSearch_ProcError
SceneSetSearch_ProcError: ; 0x02343D64
	stmdb sp!, {r3, lr}
	bl Dwci_WinlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl Dwci_SndlPlay
	bl Dwci_WinlEnd
	ldr r0, _02343D8C ; =SceneSetSearch_ProcError1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343D8C: .word SceneSetSearch_ProcError1
	arm_func_end SceneSetSearch_ProcError

	arm_func_start SceneSetSearch_ProcError1
SceneSetSearch_ProcError1: ; 0x02343D90
	stmdb sp!, {r3, lr}
	bl Dwci_WinlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02343DAC ; =SceneSetSearch_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343DAC: .word SceneSetSearch_EndScene
	arm_func_end SceneSetSearch_ProcError1
