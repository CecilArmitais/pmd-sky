	.include "asm/macros.inc"
	.include "overlay_02_sceneOptMenu.inc"

	.text

	arm_func_start DWCi_SceneOptMenu
DWCi_SceneOptMenu: ; 0x0233A904
	stmdb sp!, {r4, lr}
	ldr r0, _0233A9B0 ; =ov02_0235AAA8
	mov r1, #0
	strb r1, [r0, #1]
	bl SceneOptMenu_InitGraphics
	mov r0, #0x10
	bl DWCi_HLlLoad
	mov r0, #3
	bl DWCi_STEPlChangeScr
	mov r0, #0x39
	sub r1, r0, #0x3a
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	mov r0, #0
	mov r1, #0x5b
	bl DWCi_CEINlSetExObj
	ldr r2, _0233A9B0 ; =ov02_0235AAA8
	ldr r1, _0233A9B4 ; =0xFE00FF00
	str r0, [r2, #8]
	ldr r3, [r0]
	ldr lr, _0233A9B8 ; =SceneOptMenu_R_FOCUS
	and r1, r3, r1
	orr r1, r1, #0x84
	orr r1, r1, #0xe00000
	str r1, [r0]
	ldr r4, [r2, #8]
	ldr r1, _0233A9BC ; =ov02_02352992
	ldrh r0, [r4, #4]
	ldr ip, _0233A9C0 ; =ov02_02352990
	ldr r3, _0233A9C4 ; =ov02_02352994
	bic r0, r0, #0xc00
	orr r0, r0, #0xc00
	strh r0, [r4, #4]
	ldrb r0, [r2]
	mov r4, r0, lsl #3
	ldrh r0, [lr, r4]
	ldrh r1, [r1, r4]
	ldrh r2, [ip, r4]
	ldrh r3, [r3, r4]
	bl DWCi_FOCUSlDisp4
	ldr r0, _0233A9C8 ; =SceneOptMenu_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r4, pc}
	.align 2, 0
_0233A9B0: .word ov02_0235AAA8
_0233A9B4: .word 0xFE00FF00
_0233A9B8: .word SceneOptMenu_R_FOCUS
_0233A9BC: .word ov02_02352992
_0233A9C0: .word ov02_02352990
_0233A9C4: .word ov02_02352994
_0233A9C8: .word SceneOptMenu_ProcInit
	arm_func_end DWCi_SceneOptMenu

	arm_func_start SceneOptMenu_InitGraphics
SceneOptMenu_InitGraphics: ; 0x0233A9CC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x44
	ldr r4, _0233AB44 ; =ov02_02352948
	add r3, sp, #0x2b
	mov r2, #0xb
_0233A9E0:
	ldrb r1, [r4]
	ldrb r0, [r4, #1]
	add r4, r4, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _0233A9E0
	ldr r4, _0233AB48 ; =ov02_0235295E
	add r3, sp, #0x14
	mov r2, #0xb
_0233AA0C:
	ldrb r1, [r4]
	ldrb r0, [r4, #1]
	add r4, r4, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _0233AA0C
	ldrb r2, [r4]
	ldr r0, _0233AB4C ; =ov02_023537E8
	ldr r1, _0233AB50 ; =GX_LoadBG2Char
	strb r2, [r3]
	bl DWCi_CMNlLoadResource
	ldr r0, _0233AB54 ; =ov02_02353800
	ldr r1, _0233AB58 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	add r0, sp, #0x14
	bl DWCi_Char
	mov r1, #0
	mov r2, #4
	bl DWCi_ARClReadEx
	ldr r1, _0233AB5C ; =ov02_0235AAA8
	str r0, [r1, #4]
	add r0, sp, #0x2b
	bl DWCi_Char
	mov r1, #0
	mov r2, #4
	bl DWCi_ARClReadEx
	mov r8, r0
	add r0, sp, #0
	bl DWCi_BM_GetWiFiInfo
	ldr r0, [sp, #4]
	ldr r1, [sp]
	cmp r0, #0
	mov r7, #0
	cmpeq r1, #0
	bne _0233AAD0
	add r5, r8, #0xc0
	add r6, r8, #0x40
	mov r4, #0x20
_0233AAAC:
	mov r0, r5
	mov r1, r6
	mov r2, r4
	bl MI_CpuCopy8
	add r7, r7, #1
	cmp r7, #2
	add r5, r5, #0x20
	add r6, r6, #0x20
	blt _0233AAAC
_0233AAD0:
	mov r0, r8
	mov r1, #0x200
	bl DC_FlushRange
	mov r0, r8
	mov r1, #0
	mov r2, #0x200
	bl GX_LoadBGPltt
	mov r0, r8
	bl DWCi_ARClRelease
	ldr r2, _0233AB60 ; =0x04001008
	ldr r1, _0233AB64 ; =0x0400000A
	ldrh r0, [r2]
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
	add sp, sp, #0x44
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0233AB44: .word ov02_02352948
_0233AB48: .word ov02_0235295E
_0233AB4C: .word ov02_023537E8
_0233AB50: .word GX_LoadBG2Char
_0233AB54: .word ov02_02353800
_0233AB58: .word GX_LoadBG2Scr
_0233AB5C: .word ov02_0235AAA8
_0233AB60: .word 0x04001008
_0233AB64: .word 0x0400000A
	arm_func_end SceneOptMenu_InitGraphics

	arm_func_start SceneOptMenu_ProcInit
SceneOptMenu_ProcInit: ; 0x0233AB68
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
	ldr r0, _0233ABB8 ; =SceneOptMenu_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233ABB8: .word SceneOptMenu_ProcInit1
	arm_func_end SceneOptMenu_ProcInit

	arm_func_start SceneOptMenu_ProcInit1
SceneOptMenu_ProcInit1: ; 0x0233ABBC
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
	ldr r0, _0233ABF4 ; =SceneOptMenu_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233ABF4: .word SceneOptMenu_ProcInit2
	arm_func_end SceneOptMenu_ProcInit1

	arm_func_start SceneOptMenu_ProcInit2
SceneOptMenu_ProcInit2: ; 0x0233ABF8
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _0233AC1C ; =SceneOptMenu_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233AC1C: .word SceneOptMenu_ProcScene
	arm_func_end SceneOptMenu_ProcInit2

	arm_func_start SceneOptMenu_ProcScene
SceneOptMenu_ProcScene: ; 0x0233AC20
	stmdb sp!, {r3, lr}
	bl SceneOptMenu_Input
	bl SceneOptMenu_Draw
	bl SceneOptMenu_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptMenu_ProcScene

	arm_func_start SceneOptMenu_Input
SceneOptMenu_Input: ; 0x0233AC34
	stmdb sp!, {r3, r4, r5, lr}
	ldr r5, _0233AD10 ; =SceneOptMenu_R_TOUCH
	mov r4, #0
_0233AC40:
	mov r0, r5
	bl DWCi_TPlCheckTrigger
	cmp r0, #0
	beq _0233AC90
	mov r0, #1
	bl DWCi_BTNlSet
	and r1, r4, #0xff
	mov lr, r1, lsl #3
	ldr r0, _0233AD14 ; =SceneOptMenu_R_FOCUS
	ldr r1, _0233AD18 ; =ov02_02352992
	ldr r2, _0233AD1C ; =ov02_02352990
	ldr r3, _0233AD20 ; =ov02_02352994
	ldr ip, _0233AD24 ; =ov02_0235AAA8
	ldrh r0, [r0, lr]
	ldrh r1, [r1, lr]
	ldrh r2, [r2, lr]
	ldrh r3, [r3, lr]
	strb r4, [ip]
	bl DWCi_FOCUSlDisp4
	ldmia sp!, {r3, r4, r5, pc}
_0233AC90:
	add r4, r4, #1
	cmp r4, #3
	add r5, r5, #8
	blo _0233AC40
	mov r0, #1
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _0233ACBC
	mov r0, #1
	bl DWCi_BTNlSet
	ldmia sp!, {r3, r4, r5, pc}
_0233ACBC:
	mov r0, #2
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _0233ACD8
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, r4, r5, pc}
_0233ACD8:
	mov r0, #0x40
	bl DWCi_IPTlCheckRepeat
	cmp r0, #0
	beq _0233ACF4
	mov r0, #1
	bl SceneOptMenu_MoveFocus
	ldmia sp!, {r3, r4, r5, pc}
_0233ACF4:
	mov r0, #0x80
	bl DWCi_IPTlCheckRepeat
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, #3
	bl SceneOptMenu_MoveFocus
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0233AD10: .word SceneOptMenu_R_TOUCH
_0233AD14: .word SceneOptMenu_R_FOCUS
_0233AD18: .word ov02_02352992
_0233AD1C: .word ov02_02352990
_0233AD20: .word ov02_02352994
_0233AD24: .word ov02_0235AAA8
	arm_func_end SceneOptMenu_Input

	arm_func_start SceneOptMenu_Draw
SceneOptMenu_Draw: ; 0x0233AD28
	bx lr
	arm_func_end SceneOptMenu_Draw

	arm_func_start SceneOptMenu_Button
SceneOptMenu_Button: ; 0x0233AD2C
	stmdb sp!, {lr}
	sub sp, sp, #0x14
	bl DWCi_BTNlGet
	cmp r0, #0
	beq _0233AD50
	cmp r0, #1
	beq _0233AD5C
	add sp, sp, #0x14
	ldmia sp!, {pc}
_0233AD50:
	mov r0, #7
	bl DWCi_SNDlPlay
	b _0233ADB8
_0233AD5C:
	add r0, sp, #0
	bl DWCi_BM_GetWiFiInfo
	ldr r0, _0233ADC8 ; =ov02_0235AAA8
	ldrb r0, [r0]
	cmp r0, #0
	beq _0233ADA0
	ldr r0, [sp, #4]
	ldr r1, [sp]
	cmp r0, #0
	cmpeq r1, #0
	bne _0233ADA0
	mov r0, #9
	bl DWCi_SNDlPlay
	mvn r0, #0
	bl DWCi_BTNlSetForce
	add sp, sp, #0x14
	ldmia sp!, {pc}
_0233ADA0:
	mov r0, #6
	bl DWCi_SNDlPlay
	bl SceneOptMenu_DispPush
	ldr r0, _0233ADC8 ; =ov02_0235AAA8
	mov r1, #1
	strb r1, [r0, #1]
_0233ADB8:
	ldr r0, _0233ADCC ; =SceneOptMenu_EndScene
	bl DWCi_ChangeScene
	add sp, sp, #0x14
	ldmia sp!, {pc}
	.align 2, 0
_0233ADC8: .word ov02_0235AAA8
_0233ADCC: .word SceneOptMenu_EndScene
	arm_func_end SceneOptMenu_Button

	arm_func_start SceneOptMenu_EndScene
SceneOptMenu_EndScene: ; 0x0233ADD0
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _0233ADEC ; =SceneOptMenu_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233ADEC: .word SceneOptMenu_EndScene1
	arm_func_end SceneOptMenu_EndScene

	arm_func_start SceneOptMenu_EndScene1
SceneOptMenu_EndScene1: ; 0x0233ADF0
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233AE4C ; =ov02_0235AAA8
	ldrb r0, [r0, #1]
	cmp r0, #0
	beq _0233AE18
	bl DWCi_BTNlEnd
_0233AE18:
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #3
	mov r1, #0
	mov r2, #0x14
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _0233AE50 ; =SceneOptMenu_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233AE4C: .word ov02_0235AAA8
_0233AE50: .word SceneOptMenu_EndScene2
	arm_func_end SceneOptMenu_EndScene1

	arm_func_start SceneOptMenu_EndScene2
SceneOptMenu_EndScene2: ; 0x0233AE54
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
	ldr r0, _0233AF4C ; =ov02_0235AAA8
	ldr r0, [r0, #8]
	bl DWCi_OBJlDelete
	bl DWCi_FOCUSlDelete
	bl DWCi_COMMENTlDelete
	ldr r0, _0233AF4C ; =ov02_0235AAA8
	ldr r0, [r0, #4]
	bl DWCi_ARClRelease
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
	mov r0, #0
	mov r1, #0x14
	bl DWCi_GXlInvisible
	ldr r0, _0233AF4C ; =ov02_0235AAA8
	ldrb r1, [r0, #1]
	cmp r1, #0
	bne _0233AEE4
	mov r0, #0
	mov r1, r0
	bl DWCi_SetParam_
	ldr r0, _0233AF50 ; =DWCi_SceneMenu
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_0233AEE4:
	ldrb r0, [r0]
	cmp r0, #0
	beq _0233AF04
	cmp r0, #1
	beq _0233AF1C
	cmp r0, #2
	beq _0233AF34
	ldmia sp!, {r3, pc}
_0233AF04:
	mov r0, #0
	mov r1, #1
	bl DWCi_SetParam_
	ldr r0, _0233AF54 ; =DWCi_SceneOptInfo
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_0233AF1C:
	mov r0, #0
	mov r1, #1
	bl DWCi_SetParam_
	ldr r0, _0233AF58 ; =DWCi_SceneOptErase
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_0233AF34:
	mov r0, #0
	mov r1, #1
	bl DWCi_SetParam_
	ldr r0, _0233AF5C ; =DWCi_SceneOptMovConfirm1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233AF4C: .word ov02_0235AAA8
_0233AF50: .word DWCi_SceneMenu
_0233AF54: .word DWCi_SceneOptInfo
_0233AF58: .word DWCi_SceneOptErase
_0233AF5C: .word DWCi_SceneOptMovConfirm1
	arm_func_end SceneOptMenu_EndScene2

	arm_func_start SceneOptMenu_MoveFocus
SceneOptMenu_MoveFocus: ; 0x0233AF60
	stmdb sp!, {r3, lr}
	cmp r0, #1
	mov r1, #3
	bne _0233AF88
	ldr r0, _0233AFDC ; =ov02_0235AAA8
	ldrb r0, [r0]
	add r0, r0, #2
	bl FX_ModS32
	ldr r1, _0233AFDC ; =ov02_0235AAA8
	b _0233AF9C
_0233AF88:
	ldr r0, _0233AFDC ; =ov02_0235AAA8
	ldrb r0, [r0]
	add r0, r0, #1
	bl FX_ModS32
	ldr r1, _0233AFDC ; =ov02_0235AAA8
_0233AF9C:
	strb r0, [r1]
	mov r0, #8
	bl DWCi_SNDlPlay
	ldr r0, _0233AFDC ; =ov02_0235AAA8
	ldr ip, _0233AFE0 ; =SceneOptMenu_R_FOCUS
	ldrb r0, [r0]
	ldr r1, _0233AFE4 ; =ov02_02352992
	ldr r2, _0233AFE8 ; =ov02_02352990
	mov lr, r0, lsl #3
	ldr r3, _0233AFEC ; =ov02_02352994
	ldrh r0, [ip, lr]
	ldrh r1, [r1, lr]
	ldrh r2, [r2, lr]
	ldrh r3, [r3, lr]
	bl DWCi_FOCUSlDisp4
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233AFDC: .word ov02_0235AAA8
_0233AFE0: .word SceneOptMenu_R_FOCUS
_0233AFE4: .word ov02_02352992
_0233AFE8: .word ov02_02352990
_0233AFEC: .word ov02_02352994
	arm_func_end SceneOptMenu_MoveFocus

	arm_func_start SceneOptMenu_DispPush
SceneOptMenu_DispPush: ; 0x0233AFF0
	ldr r0, _0233B010 ; =ov02_0235AAA8
	ldr r1, _0233B014 ; =SceneOptMenu_PALETTE_NUM
	ldrb r2, [r0]
	ldr ip, _0233B018 ; =DWCi_SCREENlCopyPalette
	ldr r0, [r0, #4]
	ldrb r1, [r1, r2]
	mov r2, r1
	bx ip
	.align 2, 0
_0233B010: .word ov02_0235AAA8
_0233B014: .word SceneOptMenu_PALETTE_NUM
_0233B018: .word DWCi_SCREENlCopyPalette
	arm_func_end SceneOptMenu_DispPush
