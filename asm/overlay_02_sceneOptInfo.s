	.include "asm/macros.inc"
	.include "overlay_02_sceneOptInfo.inc"

	.text

	arm_func_start Dwci_SceneOptInfo
Dwci_SceneOptInfo: ; 0x0233A454
	stmdb sp!, {r3, lr}
	bl SceneOptInfo_InitGraphics
	mov r0, #0x11
	bl Dwci_HLlLoad
	mov r0, #0x3a
	sub r1, r0, #0x3b
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	bl SceneOptInfo_DrawInfo
	ldr r0, _0233A484 ; =SceneOptInfo_ProcInit
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A484: .word SceneOptInfo_ProcInit
	arm_func_end Dwci_SceneOptInfo

	arm_func_start SceneOptInfo_InitGraphics
SceneOptInfo_InitGraphics: ; 0x0233A488
	stmdb sp!, {r3, lr}
	ldr r0, _0233A4F8 ; =ov02_0235378C
	ldr r1, _0233A4FC ; =GX_LoadBG2Scr
	bl Dwci_CmnlLoadResource
	ldr r3, _0233A500 ; =0x04001008
	ldr r1, _0233A504 ; =0x0400000A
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
_0233A4F8: .word ov02_0235378C
_0233A4FC: .word GX_LoadBG2Scr
_0233A500: .word 0x04001008
_0233A504: .word 0x0400000A
	arm_func_end SceneOptInfo_InitGraphics

	arm_func_start SceneOptInfo_DrawInfo
SceneOptInfo_DrawInfo: ; 0x0233A508
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x7c
	mov r0, #0
	mov r1, r0
	bl Dwci_FntlFormBgEx
	mov fp, r0
	add r0, sp, #0x14
	bl OS_GetMacAddress
	ldrb r1, [sp, #0x15]
	ldr r2, _0233A6FC ; =ov02_023537A0
	add r0, sp, #0x1a
	str r1, [sp]
	ldrb r3, [sp, #0x16]
	mov r1, #0x14
	str r3, [sp, #4]
	ldrb r3, [sp, #0x17]
	str r3, [sp, #8]
	ldrb r3, [sp, #0x18]
	str r3, [sp, #0xc]
	ldrb r3, [sp, #0x19]
	str r3, [sp, #0x10]
	ldrb r3, [sp, #0x14]
	bl OS_SNPrintf
	add r0, sp, #0x2e
	add r1, sp, #0x1a
	mov r2, #0x14
	bl swprintf_subroutine
	mov r0, #0x1c
	str r0, [sp]
	mov r0, #2
	str r0, [sp, #4]
	mov r0, #0x480
	str r0, [sp, #8]
	add r1, sp, #0x2e
	str r1, [sp, #0xc]
	mov r0, fp
	mov r1, #8
	mov r2, #0x40
	mov r3, #0xf0
	bl Dwci_FntlDrawRect
	add r0, sp, #0x68
	bl DWCi_BM_GetWiFiInfo
	ldr sl, [sp, #0x6c]
	ldr r8, [sp, #0x68]
	cmp sl, #0
	mov r3, #0
	cmpeq r8, #0
	beq _0233A698
	mov r0, r8
	mov r1, sl
	mov r2, #0xa
	bl _ull_mod
	mov r1, #0x3e8
	umull r4, r1, r0, r1
	mov r0, r8
	mov r1, sl
	mov r3, #0
	mov r2, #0xa
	str r4, [sp, #0x64]
	bl _ll_udiv
	mov sb, #0
	ldr r7, _0233A700 ; =0x00002710
	mov r8, r0
	mov sl, r1
	mov r6, sb
	add r5, sp, #0x58
	mov r4, sb
_0233A614:
	mov r0, r8
	mov r1, sl
	mov r2, r7
	mov r3, r6
	bl _ull_mod
	rsb r1, sb, #2
	str r0, [r5, r1, lsl #2]
	mov r0, r8
	mov r1, sl
	mov r2, r7
	mov r3, r4
	bl _ll_udiv
	mov r8, r0
	mov sl, r1
	add sb, sb, #1
	cmp sb, #3
	blt _0233A614
	ldr r1, [sp, #0x5c]
	ldr r0, [sp, #0x60]
	str r1, [sp]
	str r0, [sp, #4]
	ldr r4, [sp, #0x64]
	ldr r3, [sp, #0x58]
	ldr r2, _0233A704 ; =ov02_023537C0
	add r0, sp, #0x1a
	mov r1, #0x14
	str r4, [sp, #8]
	bl OS_SNPrintf
	add r0, sp, #0x2e
	add r1, sp, #0x1a
	mov r2, #0x14
	bl swprintf_subroutine
	b _0233A6B8
_0233A698:
	ldr r2, _0233A708 ; =ov02_023537D4
	add r0, sp, #0x1a
	mov r1, #0x14
	bl OS_SNPrintf
	add r0, sp, #0x2e
	add r1, sp, #0x1a
	mov r2, #0x14
	bl swprintf_subroutine
_0233A6B8:
	mov r0, #0x1c
	str r0, [sp]
	mov r0, #2
	str r0, [sp, #4]
	mov r0, #0x480
	str r0, [sp, #8]
	add r4, sp, #0x2e
	mov r0, fp
	mov r1, #8
	mov r2, #0x78
	mov r3, #0xf0
	str r4, [sp, #0xc]
	bl Dwci_FntlDrawRect
	mov r0, fp
	bl Dwci_FntlRenewBg
	add sp, sp, #0x7c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0233A6FC: .word ov02_023537A0
_0233A700: .word 0x00002710
_0233A704: .word ov02_023537C0
_0233A708: .word ov02_023537D4
	arm_func_end SceneOptInfo_DrawInfo

	arm_func_start SceneOptInfo_ProcInit
SceneOptInfo_ProcInit: ; 0x0233A70C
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
	ldr r0, _0233A75C ; =SceneOptInfo_ProcInit1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A75C: .word SceneOptInfo_ProcInit1
	arm_func_end SceneOptInfo_ProcInit

	arm_func_start SceneOptInfo_ProcInit1
SceneOptInfo_ProcInit1: ; 0x0233A760
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #2
	bl Dwci_CmnlButton
	ldr r0, _0233A798 ; =SceneOptInfo_ProcInit2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A798: .word SceneOptInfo_ProcInit2
	arm_func_end SceneOptInfo_ProcInit1

	arm_func_start SceneOptInfo_ProcInit2
SceneOptInfo_ProcInit2: ; 0x0233A79C
	stmdb sp!, {r3, lr}
	bl Dwci_BtnlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl Dwci_BtnlEnable
	ldr r0, _0233A7C0 ; =SceneOptInfo_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A7C0: .word SceneOptInfo_ProcScene
	arm_func_end SceneOptInfo_ProcInit2

	arm_func_start SceneOptInfo_ProcScene
SceneOptInfo_ProcScene: ; 0x0233A7C4
	stmdb sp!, {r3, lr}
	bl SceneOptInfo_Input
	bl SceneOptInfo_Draw
	bl SceneOptInfo_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptInfo_ProcScene

	arm_func_start SceneOptInfo_Input
SceneOptInfo_Input: ; 0x0233A7D8
	stmdb sp!, {r3, lr}
	mov r0, #2
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_BtnlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptInfo_Input

	arm_func_start SceneOptInfo_Draw
SceneOptInfo_Draw: ; 0x0233A7F8
	bx lr
	arm_func_end SceneOptInfo_Draw

	arm_func_start SceneOptInfo_Button
SceneOptInfo_Button: ; 0x0233A7FC
	stmdb sp!, {r3, lr}
	bl Dwci_BtnlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #7
	bl Dwci_SndlPlay
	ldr r0, _0233A820 ; =SceneOptInfo_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A820: .word SceneOptInfo_EndScene
	arm_func_end SceneOptInfo_Button

	arm_func_start SceneOptInfo_EndScene
SceneOptInfo_EndScene: ; 0x0233A824
	stmdb sp!, {r3, lr}
	bl Dwci_BtnlDisable
	mov r0, #8
	bl Dwci_EfflWait
	ldr r0, _0233A840 ; =SceneOptInfo_EndScene1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A840: .word SceneOptInfo_EndScene1
	arm_func_end SceneOptInfo_EndScene

	arm_func_start SceneOptInfo_EndScene1
SceneOptInfo_EndScene1: ; 0x0233A844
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
	ldr r0, _0233A890 ; =SceneOptInfo_EndScene2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A890: .word SceneOptInfo_EndScene2
	arm_func_end SceneOptInfo_EndScene1

	arm_func_start SceneOptInfo_EndScene2
SceneOptInfo_EndScene2: ; 0x0233A894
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
	mov r0, #0
	bl Dwci_FntlDeleteBgLcd
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl Dwci_GXlInvisible
	mov r0, #0
	mov r1, #0x15
	bl Dwci_GXlInvisible
	mov r0, #0
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _0233A900 ; =Dwci_SceneOptMenu
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233A900: .word Dwci_SceneOptMenu
	arm_func_end SceneOptInfo_EndScene2
