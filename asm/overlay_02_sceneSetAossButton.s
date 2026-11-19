	.include "asm/macros.inc"
	.include "overlay_02_sceneSetAossButton.inc"

	.text

	arm_func_start DWCi_IsFold__0233CF68
DWCi_IsFold__0233CF68: ; 0x0233C73C
	ldr r0, _0233C758 ; =0x027FFFA8
	ldrh r0, [r0]
	and r0, r0, #0x8000
	movs r0, r0, asr #0xf
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_0233C758: .word 0x027FFFA8
	arm_func_end DWCi_IsFold__0233CF68

	arm_func_start DWCi_SceneSetAossButton
DWCi_SceneSetAossButton: ; 0x0233C75C
	stmdb sp!, {r3, lr}
	ldr r0, _0233C7B4 ; =ov02_0235AACC
	mov r1, #0
	strh r1, [r0, #2]
	bl SceneSetAossButton_InitGraphics
	bl DWCi_HLlLoadSet
	mov r0, #0x36
	sub r1, r0, #0x37
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	mov r0, #2
	bl DWCi_CMNlStep
	mov r0, #0x22
	bl DWCi_CMNlMsgDraw
	mov r0, #0
	bl DWCi_ANIMElInitEx
	bl DWCi_AOSSlInit
	mov r0, #0xb
	bl DWCi_SNDlPlay
	ldr r0, _0233C7B8 ; =SceneSetAossButton_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C7B4: .word ov02_0235AACC
_0233C7B8: .word SceneSetAossButton_ProcInit
	arm_func_end DWCi_SceneSetAossButton

	arm_func_start SceneSetAossButton_InitGraphics
SceneSetAossButton_InitGraphics: ; 0x0233C7BC
	stmdb sp!, {r3, lr}
	ldr r0, _0233C844 ; =ov02_02353890
	ldr r1, _0233C848 ; =GX_LoadBG2Char
	bl DWCi_CMNlLoadResource
	ldr r0, _0233C84C ; =ov02_023538A8
	ldr r1, _0233C850 ; =GX_LoadBGPltt
	bl DWCi_CMNlLoadResource
	ldr r0, _0233C854 ; =ov02_023538C0
	ldr r1, _0233C858 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _0233C85C ; =0x04001008
	ldr r1, _0233C860 ; =0x0400000A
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
_0233C844: .word ov02_02353890
_0233C848: .word GX_LoadBG2Char
_0233C84C: .word ov02_023538A8
_0233C850: .word GX_LoadBGPltt
_0233C854: .word ov02_023538C0
_0233C858: .word GX_LoadBG2Scr
_0233C85C: .word 0x04001008
_0233C860: .word 0x0400000A
	arm_func_end SceneSetAossButton_InitGraphics

	arm_func_start SceneSetAossButton_ProcInit
SceneSetAossButton_ProcInit: ; 0x0233C864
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
	ldr r0, _0233C8B4 ; =SceneSetAossButton_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C8B4: .word SceneSetAossButton_ProcInit1
	arm_func_end SceneSetAossButton_ProcInit

	arm_func_start SceneSetAossButton_ProcInit1
SceneSetAossButton_ProcInit1: ; 0x0233C8B8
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
	ldr r0, _0233C8F0 ; =SceneSetAossButton_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C8F0: .word SceneSetAossButton_ProcInit2
	arm_func_end SceneSetAossButton_ProcInit1

	arm_func_start SceneSetAossButton_ProcInit2
SceneSetAossButton_ProcInit2: ; 0x0233C8F4
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	ldr r1, _0233C930 ; =SceneSetAossButton_TaskVBlank
	mov r0, #1
	mov r2, #0
	mov r3, #0x78
	bl DWCi_TSKlForm
	ldr r1, _0233C934 ; =ov02_0235AACC
	str r0, [r1, #4]
	ldr r0, _0233C938 ; =SceneSetAossButton_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C930: .word SceneSetAossButton_TaskVBlank
_0233C934: .word ov02_0235AACC
_0233C938: .word SceneSetAossButton_ProcScene
	arm_func_end SceneSetAossButton_ProcInit2

	arm_func_start SceneSetAossButton_ProcScene
SceneSetAossButton_ProcScene: ; 0x0233C93C
	stmdb sp!, {r3, lr}
	bl SceneSetAossButton_Input
	bl SceneSetAossButton_Draw
	bl SceneSetAossButton_Button
	bl DWCi_AOSSlStart
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	cmp r0, #1
	beq _0233C96C
	cmp r0, #2
	beq _0233C9A0
	ldmia sp!, {r3, pc}
_0233C96C:
	ldr r2, _0233CA04 ; =ov02_0235AACC
	ldr r1, [r2, #4]
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #1
	strb r0, [r2]
	bl DWCi_TSKlDeleteEx
	ldr r1, _0233CA04 ; =ov02_0235AACC
	mov r2, #0
	ldr r0, _0233CA08 ; =SceneSetAossButton_ProcWait
	str r2, [r1, #4]
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_0233C9A0:
	ldr r0, _0233CA04 ; =ov02_0235AACC
	ldr r0, [r0, #4]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl DWCi_SNDlStop
	mov r1, #1
	mov ip, #0
	mov r2, r1
	sub r3, r1, #2
	mov r0, #0xc
	str ip, [sp]
	bl DWCi_WINlInitEx
	mov r0, #9
	bl DWCi_SNDlPlay
	bl DWCi_BTNlDisable
	ldr r1, _0233CA04 ; =ov02_0235AACC
	mov r0, #1
	ldr r1, [r1, #4]
	bl DWCi_TSKlDeleteEx
	ldr r1, _0233CA04 ; =ov02_0235AACC
	mov r2, #0
	ldr r0, _0233CA0C ; =SceneSetAossButton_ProcError
	str r2, [r1, #4]
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CA04: .word ov02_0235AACC
_0233CA08: .word SceneSetAossButton_ProcWait
_0233CA0C: .word SceneSetAossButton_ProcError
	arm_func_end SceneSetAossButton_ProcScene

	arm_func_start SceneSetAossButton_Input
SceneSetAossButton_Input: ; 0x0233CA10
	stmdb sp!, {r3, lr}
	mov r0, #2
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _0233CA30
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
_0233CA30:
	bl DWCi_IsFold__0233CF68
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetAossButton_Input

	arm_func_start SceneSetAossButton_Draw
SceneSetAossButton_Draw: ; 0x0233CA48
	bx lr
	arm_func_end SceneSetAossButton_Draw

	arm_func_start SceneSetAossButton_Button
SceneSetAossButton_Button: ; 0x0233CA4C
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233CA90 ; =ov02_0235AACC
	ldr r1, [r0, #4]
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #1
	bl DWCi_TSKlDelete
	ldr r0, _0233CA90 ; =ov02_0235AACC
	mov r1, #0
	str r1, [r0, #4]
	bl DWCi_BTNlDisable
	ldr r0, _0233CA94 ; =procCancel
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CA90: .word ov02_0235AACC
_0233CA94: .word procCancel
	arm_func_end SceneSetAossButton_Button

	arm_func_start SceneSetAossButton_EndScene
SceneSetAossButton_EndScene: ; 0x0233CA98
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	ldr r0, _0233CACC ; =ov02_0235AACC
	ldr r1, [r0, #4]
	cmp r1, #0
	beq _0233CAB8
	mov r0, #1
	bl DWCi_TSKlDeleteEx
_0233CAB8:
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _0233CAD0 ; =SceneSetAossButton_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CACC: .word ov02_0235AACC
_0233CAD0: .word SceneSetAossButton_EndScene1
	arm_func_end SceneSetAossButton_EndScene

	arm_func_start SceneSetAossButton_EndScene1
SceneSetAossButton_EndScene1: ; 0x0233CAD4
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_BTNlEnd
	ldr r0, _0233CB30 ; =ov02_0235AACC
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233CB10
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
_0233CB10:
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _0233CB34 ; =SceneSetAossButton_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CB30: .word ov02_0235AACC
_0233CB34: .word SceneSetAossButton_EndScene2
	arm_func_end SceneSetAossButton_EndScene1

	arm_func_start SceneSetAossButton_EndScene2
SceneSetAossButton_EndScene2: ; 0x0233CB38
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233CC08 ; =ov02_0235AACC
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233CB6C
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
_0233CB6C:
	bl DWCi_BTNlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r0, _0233CC08 ; =ov02_0235AACC
	ldrb r0, [r0]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	bl DWCi_AOSSlEnd
	bl DWCi_ANIMElEnd
	mov r0, #0
	bl DWCi_FNTlDeleteBgLcd
	ldr r0, _0233CC08 ; =ov02_0235AACC
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233CBBC
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
_0233CBBC:
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlInvisible
	ldr r0, _0233CC08 ; =ov02_0235AACC
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233CBF0
	mov r0, #2
	mov r1, #1
	bl DWCi_SetParam_
	ldr r0, _0233CC0C ; =DWCi_SceneSetSelectWay
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_0233CBF0:
	mov r0, #0
	mov r1, r0
	bl DWCi_SetParam_
	ldr r0, _0233CC10 ; =DWCi_SceneSetAossComplete
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CC08: .word ov02_0235AACC
_0233CC0C: .word DWCi_SceneSetSelectWay
_0233CC10: .word DWCi_SceneSetAossComplete
	arm_func_end SceneSetAossButton_EndScene2

	arm_func_start SceneSetAossButton_TaskVBlank
SceneSetAossButton_TaskVBlank: ; 0x0233CC14
	stmdb sp!, {r3, lr}
	bl DWCi_IPTlRead
	mov r0, #0
	bl DWCi_TSKlAct
	bl SceneSetAossButton_Input
	bl SceneSetAossButton_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetAossButton_TaskVBlank

	arm_func_start SceneSetAossButton_ProcError
SceneSetAossButton_ProcError: ; 0x0233CC30
	stmdb sp!, {r3, lr}
	bl DWCi_WINlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl DWCi_SNDlPlay
	bl DWCi_WINlEnd
	ldr r0, _0233CC58 ; =SceneSetAossButton_ProcError1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CC58: .word SceneSetAossButton_ProcError1
	arm_func_end SceneSetAossButton_ProcError

	arm_func_start SceneSetAossButton_ProcError1
SceneSetAossButton_ProcError1: ; 0x0233CC5C
	stmdb sp!, {r3, lr}
	bl DWCi_WINlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233CC78 ; =SceneSetAossButton_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CC78: .word SceneSetAossButton_EndScene
	arm_func_end SceneSetAossButton_ProcError1

	arm_func_start SceneSetAossButton_ProcWait
SceneSetAossButton_ProcWait: ; 0x0233CC7C
	stmdb sp!, {r3, lr}
	bl SceneSetAossButton_Input
	bl SceneSetAossButton_Draw
	bl SceneSetAossButton_Button
	ldr r1, _0233CCBC ; =ov02_0235AACC
	ldr r0, _0233CCC0 ; =0x00000438
	ldrh r2, [r1, #2]
	add r2, r2, #1
	strh r2, [r1, #2]
	ldrh r1, [r1, #2]
	cmp r1, r0
	ldmloia sp!, {r3, pc}
	bl DWCi_SNDlStop
	ldr r0, _0233CCC4 ; =SceneSetAossButton_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CCBC: .word ov02_0235AACC
_0233CCC0: .word 0x00000438
_0233CCC4: .word SceneSetAossButton_EndScene
	arm_func_end SceneSetAossButton_ProcWait

	arm_func_start procCancel
procCancel: ; 0x0233CCC8
	stmdb sp!, {r3, lr}
	bl DWCi_SNDlStop
	mov r0, #7
	bl DWCi_SNDlPlay
	ldr r1, _0233CCF0 ; =ov02_0235AACC
	mov r2, #0
	ldr r0, _0233CCF4 ; =SceneSetAossButton_EndScene
	strb r2, [r1]
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CCF0: .word ov02_0235AACC
_0233CCF4: .word SceneSetAossButton_EndScene
	arm_func_end procCancel
