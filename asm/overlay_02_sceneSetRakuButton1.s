	.include "asm/macros.inc"
	.include "overlay_02_sceneSetRakuButton1.inc"

	.text

	arm_func_start DWCi_IsFold__0234360C
DWCi_IsFold__0234360C: ; 0x02342DE0
	ldr r0, _02342DFC ; =0x027FFFA8
	ldrh r0, [r0]
	and r0, r0, #0x8000
	movs r0, r0, asr #0xf
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_02342DFC: .word 0x027FFFA8
	arm_func_end DWCi_IsFold__0234360C

	arm_func_start DWCi_SceneSetRakuButton1
DWCi_SceneSetRakuButton1: ; 0x02342E00
	stmdb sp!, {r3, lr}
	ldr r0, _02342E34 ; =ov02_0235AAFC
	mov r1, #0
	strb r1, [r0]
	bl SceneSetRakuButton1_InitGraphics
	bl DWCi_HLlLoadSet
	mov r0, #0x2a
	bl DWCi_CMNlMsgDraw
	mov r0, #2
	bl DWCi_ANIMElInitEx
	ldr r0, _02342E38 ; =SceneSetRakuButton1_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342E34: .word ov02_0235AAFC
_02342E38: .word SceneSetRakuButton1_ProcInit
	arm_func_end DWCi_SceneSetRakuButton1

	arm_func_start SceneSetRakuButton1_InitGraphics
SceneSetRakuButton1_InitGraphics: ; 0x02342E3C
	stmdb sp!, {r3, lr}
	ldr r0, _02342EAC ; =ov02_02353AD8
	ldr r1, _02342EB0 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _02342EB4 ; =0x04001008
	ldr r1, _02342EB8 ; =0x0400000A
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
_02342EAC: .word ov02_02353AD8
_02342EB0: .word GX_LoadBG2Scr
_02342EB4: .word 0x04001008
_02342EB8: .word 0x0400000A
	arm_func_end SceneSetRakuButton1_InitGraphics

	arm_func_start SceneSetRakuButton1_ProcInit
SceneSetRakuButton1_ProcInit: ; 0x02342EBC
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlVisible
	ldr r0, _02342EEC ; =SceneSetRakuButton1_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342EEC: .word SceneSetRakuButton1_ProcInit1
	arm_func_end SceneSetRakuButton1_ProcInit

	arm_func_start SceneSetRakuButton1_ProcInit1
SceneSetRakuButton1_ProcInit1: ; 0x02342EF0
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #1
	bl DWCi_CMNlButton
	ldr r0, _02342F18 ; =SceneSetRakuButton1_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342F18: .word SceneSetRakuButton1_ProcInit2
	arm_func_end SceneSetRakuButton1_ProcInit1

	arm_func_start SceneSetRakuButton1_ProcInit2
SceneSetRakuButton1_ProcInit2: ; 0x02342F1C
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _02342F40 ; =SceneSetRakuButton1_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342F40: .word SceneSetRakuButton1_ProcScene
	arm_func_end SceneSetRakuButton1_ProcInit2

	arm_func_start SceneSetRakuButton1_ProcScene
SceneSetRakuButton1_ProcScene: ; 0x02342F44
	stmdb sp!, {r3, lr}
	mov r0, #0xa
	bl OS_Sleep
	bl SceneSetRakuButton1_CheckRaku
	bl SceneSetRakuButton1_Input
	bl SceneSetRakuButton1_Draw
	bl SceneSetRakuButton1_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetRakuButton1_ProcScene

	arm_func_start SceneSetRakuButton1_Input
SceneSetRakuButton1_Input: ; 0x02342F64
	stmdb sp!, {r3, lr}
	mov r0, #2
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _02342F84
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
_02342F84:
	bl DWCi_IsFold__0234360C
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetRakuButton1_Input

	arm_func_start SceneSetRakuButton1_Draw
SceneSetRakuButton1_Draw: ; 0x02342F9C
	bx lr
	arm_func_end SceneSetRakuButton1_Draw

	arm_func_start SceneSetRakuButton1_Button
SceneSetRakuButton1_Button: ; 0x02342FA0
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_SNDlStop
	mov r0, #7
	bl DWCi_SNDlPlay
	ldr r0, _02342FC8 ; =SceneSetRakuButton1_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342FC8: .word SceneSetRakuButton1_EndScene
	arm_func_end SceneSetRakuButton1_Button

	arm_func_start SceneSetRakuButton1_EndScene
SceneSetRakuButton1_EndScene: ; 0x02342FCC
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _02342FE8 ; =SceneSetRakuButton1_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342FE8: .word SceneSetRakuButton1_EndScene1
	arm_func_end SceneSetRakuButton1_EndScene

	arm_func_start SceneSetRakuButton1_EndScene1
SceneSetRakuButton1_EndScene1: ; 0x02342FEC
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_BTNlEnd
	ldr r0, _02343048 ; =ov02_0235AAFC
	ldrb r0, [r0]
	cmp r0, #0
	bne _02343028
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
_02343028:
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _0234304C ; =SceneSetRakuButton1_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343048: .word ov02_0235AAFC
_0234304C: .word SceneSetRakuButton1_EndScene2
	arm_func_end SceneSetRakuButton1_EndScene1

	arm_func_start SceneSetRakuButton1_EndScene2
SceneSetRakuButton1_EndScene2: ; 0x02343050
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02343100 ; =ov02_0235AAFC
	ldrb r0, [r0]
	cmp r0, #0
	bne _02343084
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
_02343084:
	bl DWCi_BTNlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl DWCi_ANIMElEnd
	mov r0, #0
	bl DWCi_FNTlDeleteBgLcd
	ldr r0, _02343100 ; =ov02_0235AAFC
	ldrb r0, [r0]
	cmp r0, #0
	bne _023430BC
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
_023430BC:
	bl DWCi_RAKUlEnd
	ldr r0, _02343100 ; =ov02_0235AAFC
	ldrb r0, [r0]
	cmp r0, #0
	bne _023430E8
	mov r0, #2
	mov r1, #1
	bl DWCi_SetParam_
	ldr r0, _02343104 ; =DWCi_SceneSetSelectWay
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_023430E8:
	mov r0, #0
	mov r1, r0
	bl DWCi_SetParam_
	ldr r0, _02343108 ; =DWCi_SceneSetRakuComplete
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343100: .word ov02_0235AAFC
_02343104: .word DWCi_SceneSetSelectWay
_02343108: .word DWCi_SceneSetRakuComplete
	arm_func_end SceneSetRakuButton1_EndScene2

	arm_func_start SceneSetRakuButton1_CheckRaku
SceneSetRakuButton1_CheckRaku: ; 0x0234310C
	stmdb sp!, {r3, lr}
	bl DWCi_RAKUlGetState
	cmp r0, #3
	beq _02343130
	cmp r0, #4
	beq _02343150
	cmp r0, #5
	beq _02343194
	ldmia sp!, {r3, pc}
_02343130:
	ldr r0, _023431D8 ; =ov02_0235AAFC
	mov r1, #1
	strb r1, [r0]
	bl DWCi_SNDlStop
	bl DWCi_RAKUlSetResult
	ldr r0, _023431DC ; =SceneSetRakuButton1_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_02343150:
	ldr r0, _023431D8 ; =ov02_0235AAFC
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
	ldr r0, _023431E0 ; =SceneSetRakuButton1_ProcError
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_02343194:
	ldr r0, _023431D8 ; =ov02_0235AAFC
	mov r1, #0
	strb r1, [r0]
	bl DWCi_SNDlStop
	mov r0, #0x12
	bl DWCi_SNDlPlay
	mov r1, #1
	mov ip, #0
	mov r2, r1
	sub r3, r1, #2
	mov r0, #0xe
	str ip, [sp]
	bl DWCi_WINlInitEx
	bl DWCi_BTNlDisable
	ldr r0, _023431E0 ; =SceneSetRakuButton1_ProcError
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023431D8: .word ov02_0235AAFC
_023431DC: .word SceneSetRakuButton1_EndScene
_023431E0: .word SceneSetRakuButton1_ProcError
	arm_func_end SceneSetRakuButton1_CheckRaku

	arm_func_start SceneSetRakuButton1_ProcError
SceneSetRakuButton1_ProcError: ; 0x023431E4
	stmdb sp!, {r3, lr}
	bl DWCi_WINlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl DWCi_SNDlPlay
	bl DWCi_WINlEnd
	ldr r0, _0234320C ; =SceneSetRakuButton1_ProcError1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234320C: .word SceneSetRakuButton1_ProcError1
	arm_func_end SceneSetRakuButton1_ProcError

	arm_func_start SceneSetRakuButton1_ProcError1
SceneSetRakuButton1_ProcError1: ; 0x02343210
	stmdb sp!, {r3, lr}
	bl DWCi_WINlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0234322C ; =SceneSetRakuButton1_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234322C: .word SceneSetRakuButton1_EndScene
	arm_func_end SceneSetRakuButton1_ProcError1
