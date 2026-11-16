	.include "asm/macros.inc"
	.include "overlay_02_sceneMenu.inc"

	.text

	arm_func_start DWCi_SceneMenu
DWCi_SceneMenu: ; 0x023398CC
	stmdb sp!, {r3, lr}
	bl SceneMenu_InitGraphics
	mov r0, #0
	bl DWCi_HLlLoad
	mov r0, #0x2e
	sub r1, r0, #0x2f
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	mov r0, #4
	bl DWCi_STEPlChangeScr
	ldr r0, _02339930 ; =ov02_0235AA9C
	ldr r3, _02339934 ; =SceneMenu_R_FOCUS
	ldrb r0, [r0]
	ldr r1, _02339938 ; =ov02_0235291E
	ldr r2, _0233993C ; =ov02_0235291C
	mov ip, r0, lsl #3
	ldrh r0, [r3, ip]
	ldrh r1, [r1, ip]
	ldrh r2, [r2, ip]
	ldr r3, _02339940 ; =ov02_02352920
	ldrh r3, [r3, ip]
	bl DWCi_FOCUSlDisp4
	ldr r0, _02339944 ; =SceneMenu_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339930: .word ov02_0235AA9C
_02339934: .word SceneMenu_R_FOCUS
_02339938: .word ov02_0235291E
_0233993C: .word ov02_0235291C
_02339940: .word ov02_02352920
_02339944: .word SceneMenu_ProcInit
	arm_func_end DWCi_SceneMenu

	arm_func_start SceneMenu_InitGraphics
SceneMenu_InitGraphics: ; 0x02339948
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x18
	ldr ip, _02339A0C ; =ov02_0235292A
	add r3, sp, #0
	mov r2, #0xb
_0233995C:
	ldrb r1, [ip]
	ldrb r0, [ip, #1]
	add ip, ip, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _0233995C
	ldr r0, _02339A10 ; =ov02_02353720
	ldr r1, _02339A14 ; =GX_LoadBG2Char
	bl DWCi_CMNlLoadResource
	ldr r0, _02339A18 ; =ov02_02353738
	ldr r1, _02339A1C ; =GX_LoadBGPltt
	bl DWCi_CMNlLoadResource
	ldr r0, _02339A20 ; =ov02_02353750
	ldr r1, _02339A24 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	add r0, sp, #0
	bl DWCi_Char
	mov r1, #0
	mov r2, #4
	bl DWCi_ARClReadEx
	ldr r1, _02339A28 ; =ov02_0235AA9C
	ldr r2, _02339A2C ; =0x04001008
	str r0, [r1, #4]
	ldrh r0, [r2]
	ldr r1, _02339A30 ; =0x0400000A
	bic r0, r0, #3
	orr r0, r0, #3
	strh r0, [r2]
	ldrh r0, [r2, #2]
	bic r0, r0, #3
	orr r0, r0, #3
	strh r0, [r2, #2]
	ldrh r0, [r1]
	bic r0, r0, #3
	orr r0, r0, #3
	strh r0, [r1]
	ldrh r0, [r1, #2]
	bic r0, r0, #3
	orr r0, r0, #3
	strh r0, [r1, #2]
	add sp, sp, #0x18
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339A0C: .word ov02_0235292A
_02339A10: .word ov02_02353720
_02339A14: .word GX_LoadBG2Char
_02339A18: .word ov02_02353738
_02339A1C: .word GX_LoadBGPltt
_02339A20: .word ov02_02353750
_02339A24: .word GX_LoadBG2Scr
_02339A28: .word ov02_0235AA9C
_02339A2C: .word 0x04001008
_02339A30: .word 0x0400000A
	arm_func_end SceneMenu_InitGraphics

	arm_func_start SceneMenu_ProcInit
SceneMenu_ProcInit: ; 0x02339A34
	stmdb sp!, {r3, lr}
	mov r1, #1
	mov r2, r1
	mov r0, #2
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #2
	mov r1, #0
	mov r2, #0x14
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlVisible
	mov r0, #0
	mov r1, #0x14
	bl DWCi_GXlVisible
	ldr r0, _02339A84 ; =SceneMenu_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339A84: .word SceneMenu_ProcInit1
	arm_func_end SceneMenu_ProcInit

	arm_func_start SceneMenu_ProcInit1
SceneMenu_ProcInit1: ; 0x02339A88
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
	bl DWCi_CMNlButton
	ldr r0, _02339AC0 ; =SceneMenu_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339AC0: .word SceneMenu_ProcInit2
	arm_func_end SceneMenu_ProcInit1

	arm_func_start SceneMenu_ProcInit2
SceneMenu_ProcInit2: ; 0x02339AC4
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _02339AE8 ; =SceneMenu_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339AE8: .word SceneMenu_ProcScene
	arm_func_end SceneMenu_ProcInit2

	arm_func_start SceneMenu_ProcScene
SceneMenu_ProcScene: ; 0x02339AEC
	stmdb sp!, {r3, lr}
	bl SceneMenu_Input
	bl SceneMenu_Draw
	bl SceneMenu_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneMenu_ProcScene

	arm_func_start SceneMenu_Input
SceneMenu_Input: ; 0x02339B00
	stmdb sp!, {r3, r4, r5, lr}
	ldr r5, _02339C14 ; =SceneMenu_R_TOUCH
	mov r4, #0
_02339B0C:
	mov r0, r5
	bl DWCi_TPlCheckTrigger
	cmp r0, #0
	beq _02339B5C
	mov r0, #1
	bl DWCi_BTNlSet
	and r1, r4, #0xff
	mov lr, r1, lsl #3
	ldr r0, _02339C18 ; =SceneMenu_R_FOCUS
	ldr r1, _02339C1C ; =ov02_0235291E
	ldr r2, _02339C20 ; =ov02_0235291C
	ldr r3, _02339C24 ; =ov02_02352920
	ldr ip, _02339C28 ; =ov02_0235AA9C
	ldrh r0, [r0, lr]
	ldrh r1, [r1, lr]
	ldrh r2, [r2, lr]
	ldrh r3, [r3, lr]
	strb r4, [ip]
	bl DWCi_FOCUSlDisp4
	ldmia sp!, {r3, r4, r5, pc}
_02339B5C:
	add r4, r4, #1
	cmp r4, #2
	add r5, r5, #8
	blo _02339B0C
	mov r0, #1
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _02339B88
	mov r0, #1
	bl DWCi_BTNlSet
	ldmia sp!, {r3, r4, r5, pc}
_02339B88:
	mov r0, #2
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _02339BA4
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, r4, r5, pc}
_02339BA4:
	mov r0, #0x40
	bl DWCi_IPTlCheckRepeat
	cmp r0, #0
	beq _02339BC0
	mov r0, #1
	bl SceneMenu_MoveFocus
	ldmia sp!, {r3, r4, r5, pc}
_02339BC0:
	mov r0, #0x80
	bl DWCi_IPTlCheckRepeat
	cmp r0, #0
	beq _02339BDC
	mov r0, #3
	bl SceneMenu_MoveFocus
	ldmia sp!, {r3, r4, r5, pc}
_02339BDC:
	mov r0, #0x20
	bl DWCi_IPTlCheckRepeat
	cmp r0, #0
	beq _02339BF8
	mov r0, #0
	bl SceneMenu_MoveFocus
	ldmia sp!, {r3, r4, r5, pc}
_02339BF8:
	mov r0, #0x10
	bl DWCi_IPTlCheckRepeat
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, #2
	bl SceneMenu_MoveFocus
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02339C14: .word SceneMenu_R_TOUCH
_02339C18: .word SceneMenu_R_FOCUS
_02339C1C: .word ov02_0235291E
_02339C20: .word ov02_0235291C
_02339C24: .word ov02_02352920
_02339C28: .word ov02_0235AA9C
	arm_func_end SceneMenu_Input

	arm_func_start SceneMenu_Draw
SceneMenu_Draw: ; 0x02339C2C
	bx lr
	arm_func_end SceneMenu_Draw

	arm_func_start SceneMenu_Button
SceneMenu_Button: ; 0x02339C30
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	beq _02339C4C
	cmp r0, #1
	beq _02339C60
	ldmia sp!, {r3, pc}
_02339C4C:
	mov r0, #7
	bl DWCi_SNDlPlay
	ldr r0, _02339C78 ; =DWCi_SceneEnd
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_02339C60:
	mov r0, #6
	bl DWCi_SNDlPlay
	bl SceneMenu_DispPushButton
	ldr r0, _02339C7C ; =SceneMenu_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339C78: .word DWCi_SceneEnd
_02339C7C: .word SceneMenu_EndScene
	arm_func_end SceneMenu_Button

	arm_func_start SceneMenu_EndScene
SceneMenu_EndScene: ; 0x02339C80
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _02339C9C ; =SceneMenu_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339C9C: .word SceneMenu_EndScene1
	arm_func_end SceneMenu_EndScene

	arm_func_start SceneMenu_EndScene1
SceneMenu_EndScene1: ; 0x02339CA0
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #3
	mov r1, #0
	mov r2, #0x16
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _02339CE8 ; =SceneMenu_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339CE8: .word SceneMenu_EndScene2
	arm_func_end SceneMenu_EndScene1

	arm_func_start SceneMenu_EndScene2
SceneMenu_EndScene2: ; 0x02339CEC
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_FOCUSlDelete
	bl DWCi_COMMENTlDelete
	ldr r0, _02339D88 ; =ov02_0235AA9C
	ldr r0, [r0, #4]
	bl DWCi_ARClRelease
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
	mov r0, #0
	mov r1, #0x14
	bl DWCi_GXlInvisible
	ldr r0, _02339D88 ; =ov02_0235AA9C
	ldrb r0, [r0]
	cmp r0, #0
	beq _02339D58
	cmp r0, #1
	beq _02339D70
	ldmia sp!, {r3, pc}
_02339D58:
	mov r0, #1
	mov r1, #0
	bl DWCi_SetParam_
	ldr r0, _02339D8C ; =DWCi_SceneSetSelectAp
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_02339D70:
	mov r0, #0
	mov r1, r0
	bl DWCi_SetParam_
	ldr r0, _02339D90 ; =DWCi_SceneOptMenu
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339D88: .word ov02_0235AA9C
_02339D8C: .word DWCi_SceneSetSelectAp
_02339D90: .word DWCi_SceneOptMenu
	arm_func_end SceneMenu_EndScene2

	arm_func_start SceneMenu_MoveFocus
SceneMenu_MoveFocus: ; 0x02339D94
	stmdb sp!, {r3, lr}
	cmp r0, #1
	cmpne r0, #3
	ldmeqia sp!, {r3, pc}
	ldr r1, _02339DF0 ; =ov02_0235AA9C
	mov r0, #8
	ldrb r2, [r1]
	eor r2, r2, #1
	strb r2, [r1]
	bl DWCi_SNDlPlay
	ldr r0, _02339DF0 ; =ov02_0235AA9C
	ldr ip, _02339DF4 ; =SceneMenu_R_FOCUS
	ldrb r0, [r0]
	ldr r1, _02339DF8 ; =ov02_0235291E
	ldr r2, _02339DFC ; =ov02_0235291C
	mov lr, r0, lsl #3
	ldr r3, _02339E00 ; =ov02_02352920
	ldrh r0, [ip, lr]
	ldrh r1, [r1, lr]
	ldrh r2, [r2, lr]
	ldrh r3, [r3, lr]
	bl DWCi_FOCUSlDisp4
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339DF0: .word ov02_0235AA9C
_02339DF4: .word SceneMenu_R_FOCUS
_02339DF8: .word ov02_0235291E
_02339DFC: .word ov02_0235291C
_02339E00: .word ov02_02352920
	arm_func_end SceneMenu_MoveFocus

	arm_func_start SceneMenu_DispPushButton
SceneMenu_DispPushButton: ; 0x02339E04
	stmdb sp!, {r3, lr}
	ldr r1, _02339E3C ; =ov02_02352908
	ldr r0, _02339E40 ; =ov02_0235AA9C
	ldrb r3, [r1]
	ldrb r2, [r1, #1]
	ldrb r1, [r0]
	add ip, sp, #0
	strb r3, [sp]
	strb r2, [sp, #1]
	ldrb r1, [ip, r1]
	ldr r0, [r0, #4]
	mov r2, r1
	bl DWCi_SCREENlCopyPalette
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339E3C: .word ov02_02352908
_02339E40: .word ov02_0235AA9C
	arm_func_end SceneMenu_DispPushButton
