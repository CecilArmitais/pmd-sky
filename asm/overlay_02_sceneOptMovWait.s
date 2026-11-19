	.include "asm/macros.inc"
	.include "overlay_02_sceneOptMovWait.inc"

	.text

	arm_func_start Dwci_IsFold__0233CB70
Dwci_IsFold__0233CB70: ; 0x0233C344
	ldr r0, _0233C360 ; =0x027FFFA8
	ldrh r0, [r0]
	and r0, r0, #0x8000
	movs r0, r0, asr #0xf
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_0233C360: .word 0x027FFFA8
	arm_func_end Dwci_IsFold__0233CB70

	arm_func_start DWCi_SceneOptMovWait
DWCi_SceneOptMovWait: ; 0x0233C364
	stmdb sp!, {r3, lr}
	ldr r0, _0233C3A4 ; =SceneOptMovWait_CbMov
	bl DWCi_MOVlInit
	ldr r0, _0233C3A8 ; =ov02_0235AAC8
	mov r1, #0
	strb r1, [r0]
	bl SceneOptMovWait_InitGraphics
	mov r0, #0x1c
	bl DWCi_CMNlMsgDraw
	mov r0, #0
	bl DWCi_ANIMElInitEx
	mov r0, #0xb
	bl DWCi_SNDlPlay
	ldr r0, _0233C3AC ; =SceneOptMovWait_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C3A4: .word SceneOptMovWait_CbMov
_0233C3A8: .word ov02_0235AAC8
_0233C3AC: .word SceneOptMovWait_ProcInit
	arm_func_end DWCi_SceneOptMovWait

	arm_func_start SceneOptMovWait_InitGraphics
SceneOptMovWait_InitGraphics: ; 0x0233C3B0
	stmdb sp!, {r3, lr}
	ldr r0, _0233C420 ; =ov02_0235387C
	ldr r1, _0233C424 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _0233C428 ; =0x04001008
	ldr r1, _0233C42C ; =0x0400000A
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
_0233C420: .word ov02_0235387C
_0233C424: .word GX_LoadBG2Scr
_0233C428: .word 0x04001008
_0233C42C: .word 0x0400000A
	arm_func_end SceneOptMovWait_InitGraphics

	arm_func_start SceneOptMovWait_ProcInit
SceneOptMovWait_ProcInit: ; 0x0233C430
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlVisible
	ldr r0, _0233C460 ; =SceneOptMovWait_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C460: .word SceneOptMovWait_ProcInit1
	arm_func_end SceneOptMovWait_ProcInit

	arm_func_start SceneOptMovWait_ProcInit1
SceneOptMovWait_ProcInit1: ; 0x0233C464
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #1
	bl DWCi_CMNlButton
	ldr r0, _0233C48C ; =SceneOptMovWait_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C48C: .word SceneOptMovWait_ProcInit2
	arm_func_end SceneOptMovWait_ProcInit1

	arm_func_start SceneOptMovWait_ProcInit2
SceneOptMovWait_ProcInit2: ; 0x0233C490
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	ldr r0, _0233C4B0 ; =SceneOptMovWait_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C4B0: .word SceneOptMovWait_ProcScene
	arm_func_end SceneOptMovWait_ProcInit2

	arm_func_start SceneOptMovWait_ProcScene
SceneOptMovWait_ProcScene: ; 0x0233C4B4
	stmdb sp!, {r3, lr}
	bl SceneOptMovWait_Input
	bl SceneOptMovWait_Draw
	bl SceneOptMovWait_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptMovWait_ProcScene

	arm_func_start SceneOptMovWait_Input
SceneOptMovWait_Input: ; 0x0233C4C8
	stmdb sp!, {r3, lr}
	mov r0, #2
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _0233C4E8
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
_0233C4E8:
	bl Dwci_IsFold__0233CB70
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptMovWait_Input

	arm_func_start SceneOptMovWait_Draw
SceneOptMovWait_Draw: ; 0x0233C500
	bx lr
	arm_func_end SceneOptMovWait_Draw

	arm_func_start SceneOptMovWait_Button
SceneOptMovWait_Button: ; 0x0233C504
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_SNDlStop
	mov r0, #7
	bl DWCi_SNDlPlay
	ldr r0, _0233C52C ; =SceneOptMovWait_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C52C: .word SceneOptMovWait_EndScene
	arm_func_end SceneOptMovWait_Button

	arm_func_start SceneOptMovWait_EndScene
SceneOptMovWait_EndScene: ; 0x0233C530
	stmdb sp!, {r3, lr}
	ldr r0, _0233C560 ; =ov02_0235AAC8
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233C548
	bl DWCi_MOVlEnd
_0233C548:
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _0233C564 ; =SceneOptMovWait_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C560: .word ov02_0235AAC8
_0233C564: .word SceneOptMovWait_EndScene1
	arm_func_end SceneOptMovWait_EndScene

	arm_func_start SceneOptMovWait_EndScene1
SceneOptMovWait_EndScene1: ; 0x0233C568
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233C5E0 ; =ov02_0235AAC8
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233C598
	bl DWCi_MOVlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
_0233C598:
	bl DWCi_BTNlEnd
	ldr r0, _0233C5E0 ; =ov02_0235AAC8
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233C5C0
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
_0233C5C0:
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _0233C5E4 ; =SceneOptMovWait_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C5E0: .word ov02_0235AAC8
_0233C5E4: .word SceneOptMovWait_EndScene2
	arm_func_end SceneOptMovWait_EndScene1

	arm_func_start SceneOptMovWait_EndScene2
SceneOptMovWait_EndScene2: ; 0x0233C5E8
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233C6D0 ; =ov02_0235AAC8
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233C61C
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
_0233C61C:
	bl DWCi_BTNlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r0, _0233C6D0 ; =ov02_0235AAC8
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233C644
	bl DWCi_MOVlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
_0233C644:
	bl DWCi_ANIMElEnd
	mov r0, #0
	bl DWCi_FNTlDeleteBgLcd
	ldr r0, _0233C6D0 ; =ov02_0235AAC8
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233C670
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
_0233C670:
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlInvisible
	ldr r0, _0233C6D0 ; =ov02_0235AAC8
	mov r1, #1
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233C6A4
	mov r0, #0
	bl DWCi_SetParam_
	ldr r0, _0233C6D4 ; =DWCi_SceneOptMenu
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_0233C6A4:
	cmp r0, #2
	mov r0, #0
	bne _0233C6C0
	bl DWCi_SetParam_
	ldr r0, _0233C6D8 ; =DWCi_SceneOptMovFailure
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_0233C6C0:
	bl DWCi_SetParam_
	ldr r0, _0233C6DC ; =DWCi_SceneOptMovUser
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C6D0: .word ov02_0235AAC8
_0233C6D4: .word DWCi_SceneOptMenu
_0233C6D8: .word DWCi_SceneOptMovFailure
_0233C6DC: .word DWCi_SceneOptMovUser
	arm_func_end SceneOptMovWait_EndScene2

	arm_func_start SceneOptMovWait_CbMov
SceneOptMovWait_CbMov: ; 0x0233C6E0
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl DWCi_SNDlStop
	cmp r4, #0
	bne _0233C70C
	ldr r1, _0233C734 ; =ov02_0235AAC8
	mov r2, #1
	mov r0, #0x10
	strb r2, [r1]
	bl DWCi_SNDlPlay
	b _0233C720
_0233C70C:
	ldr r1, _0233C734 ; =ov02_0235AAC8
	mov r2, #2
	mov r0, #0x12
	strb r2, [r1]
	bl DWCi_SNDlPlay
_0233C720:
	mov r0, #0
	bl DWCi_MOVlChangeCallback
	ldr r0, _0233C738 ; =SceneOptMovWait_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r4, pc}
	.align 2, 0
_0233C734: .word ov02_0235AAC8
_0233C738: .word SceneOptMovWait_EndScene
	arm_func_end SceneOptMovWait_CbMov
