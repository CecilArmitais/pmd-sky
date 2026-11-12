	.include "asm/macros.inc"
	.include "overlay_02_sceneSetEdit32.inc"

	.text

	arm_func_start Dwci_SceneSetEdit32
Dwci_SceneSetEdit32: ; 0x0233E488
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	ldr r1, _0233E5B0 ; =ov02_02352A30
	mov r0, #0x2c
	ldrb r3, [r1]
	ldrb r2, [r1, #1]
	mov r1, #4
	strb r3, [sp]
	strb r2, [sp, #1]
	bl DWCi_HEAPlAllocEx
	ldr r2, _0233E5B4 ; =ov02_0235AAE0
	add r1, sp, #4
	str r0, [r2]
	add r0, sp, #8
	bl Dwci_GetParam2
	ldr r0, [sp, #8]
	cmp r0, #0
	bne _0233E500
	ldr r0, _0233E5B4 ; =ov02_0235AAE0
	ldr r0, [r0]
	add r0, r0, #8
	bl Dwci_SettinglGetSsid
	ldr r0, _0233E5B4 ; =ov02_0235AAE0
	mov r1, #0x20
	ldr r0, [r0]
	add r0, r0, #8
	bl Dwci_StrlNLen
	ldr r1, _0233E5B4 ; =ov02_0235AAE0
	ldr r1, [r1]
	strb r0, [r1, #0x29]
_0233E500:
	bl SceneSetEdit32_InitGraphics
	ldr r0, [sp, #8]
	add r0, r0, #9
	bl Dwci_HLlLoad
	ldr r0, [sp, #4]
	cmp r0, #1
	bne _0233E530
	mov r0, #0x35
	sub r1, r0, #0x36
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	b _0233E548
_0233E530:
	ldr r2, [sp, #8]
	add r0, sp, #0
	ldrb r0, [r0, r2]
	mvn r1, #0
	mov r2, #0
	bl DWCi_COMMENTlDispEx
_0233E548:
	mov r0, #2
	bl Dwci_CmnlStep
	mov r0, #0
	mov r1, r0
	bl Dwci_FntlFormBgEx
	ldr r2, _0233E5B4 ; =ov02_0235AAE0
	mov r1, #0x3e
	ldr r2, [r2]
	str r0, [r2]
	mov r0, #0
	bl Dwci_CeinlSetExObj
	ldr r1, _0233E5B4 ; =ov02_0235AAE0
	ldr r2, [r1]
	str r0, [r2, #4]
	ldr r0, [r1]
	ldr r1, [r0, #4]
	ldrh r0, [r1, #4]
	bic r0, r0, #0xc00
	orr r0, r0, #0xc00
	strh r0, [r1, #4]
	bl SceneSetEdit32_DispCaret
	bl DrawSsid
	ldr r0, _0233E5B8 ; =SceneSetEdit32_ProcInit
	bl Dwci_ChangeScene
	add sp, sp, #0xc
	ldmia sp!, {pc}
	.align 2, 0
_0233E5B0: .word ov02_02352A30
_0233E5B4: .word ov02_0235AAE0
_0233E5B8: .word SceneSetEdit32_ProcInit
	arm_func_end Dwci_SceneSetEdit32

	arm_func_start SceneSetEdit32_InitGraphics
SceneSetEdit32_InitGraphics: ; 0x0233E5BC
	stmdb sp!, {r3, lr}
	ldr r0, _0233E650 ; =ov02_02353900
	ldr r1, _0233E654 ; =GX_LoadOBJPltt
	bl Dwci_CmnlLoadResource
	ldr r0, _0233E658 ; =ov02_02353914
	ldr r1, _0233E65C ; =GX_LoadBG2Char
	bl Dwci_CmnlLoadResource
	ldr r0, _0233E660 ; =ov02_0235392C
	ldr r1, _0233E664 ; =GX_LoadBGPltt
	bl Dwci_CmnlLoadResource
	ldr r0, _0233E668 ; =ov02_02353944
	ldr r1, _0233E66C ; =GX_LoadBG2Scr
	bl Dwci_CmnlLoadResource
	ldr r3, _0233E670 ; =0x04001008
	ldr r1, _0233E674 ; =0x0400000A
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
	orr r0, r0, #2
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
_0233E650: .word ov02_02353900
_0233E654: .word GX_LoadOBJPltt
_0233E658: .word ov02_02353914
_0233E65C: .word GX_LoadBG2Char
_0233E660: .word ov02_0235392C
_0233E664: .word GX_LoadBGPltt
_0233E668: .word ov02_02353944
_0233E66C: .word GX_LoadBG2Scr
_0233E670: .word 0x04001008
_0233E674: .word 0x0400000A
	arm_func_end SceneSetEdit32_InitGraphics

	arm_func_start SceneSetEdit32_ProcInit
SceneSetEdit32_ProcInit: ; 0x0233E678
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
	ldr r0, _0233E6C8 ; =SceneSetEdit32_ProcInit1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233E6C8: .word SceneSetEdit32_ProcInit1
	arm_func_end SceneSetEdit32_ProcInit

	arm_func_start SceneSetEdit32_ProcInit1
SceneSetEdit32_ProcInit1: ; 0x0233E6CC
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_KBlInit
	mov r0, #0x14
	bl Dwci_SndlPlay
	ldr r0, _0233E740 ; =ov02_0235AAE0
	ldr r0, [r0]
	ldrb r0, [r0, #0x29]
	cmp r0, #0
	bne _0233E718
	mov r0, #0
	bl Dwci_KBlSetErase
_0233E718:
	ldr r0, _0233E740 ; =ov02_0235AAE0
	ldr r0, [r0]
	ldrb r0, [r0, #0x29]
	cmp r0, #0x20
	bne _0233E734
	mov r0, #0
	bl Dwci_KBlSetInput
_0233E734:
	ldr r0, _0233E744 ; =SceneSetEdit32_ProcInit2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233E740: .word ov02_0235AAE0
_0233E744: .word SceneSetEdit32_ProcInit2
	arm_func_end SceneSetEdit32_ProcInit1

	arm_func_start SceneSetEdit32_ProcInit2
SceneSetEdit32_ProcInit2: ; 0x0233E748
	stmdb sp!, {r3, lr}
	bl Dwci_KBlGet
	cmp r0, #0xff
	ldmeqia sp!, {r3, pc}
	ldr r0, _0233E764 ; =SceneSetEdit32_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233E764: .word SceneSetEdit32_ProcScene
	arm_func_end SceneSetEdit32_ProcInit2

	arm_func_start SceneSetEdit32_ProcScene
SceneSetEdit32_ProcScene: ; 0x0233E768
	stmdb sp!, {r3, lr}
	bl SceneSetEdit32_Input
	bl SceneSetEdit32_Draw
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetEdit32_ProcScene

	arm_func_start SceneSetEdit32_Input
SceneSetEdit32_Input: ; 0x0233E778
	stmdb sp!, {r4, lr}
	bl Dwci_KBlGet
	mov r4, r0
	cmp r4, #0x83
	bgt _0233E7B8
	cmp r4, #0x80
	blt _0233E7AC
	beq _0233E7C4
	cmp r4, #0x82
	beq _0233E828
	cmp r4, #0x83
	beq _0233E84C
	b _0233E8B8
_0233E7AC:
	cmp r4, #0
	beq _0233E91C
	b _0233E8B8
_0233E7B8:
	ldr r0, _0233E928 ; =0x0000E01D
	cmp r4, r0
	b _0233E8B8
_0233E7C4:
	ldr r0, _0233E92C ; =ov02_0235AAE0
	ldr r0, [r0]
	ldrb r0, [r0, #0x29]
	cmp r0, #0
	beq _0233E91C
	mov r0, #3
	bl Dwci_SndlPlay
	ldr r1, _0233E92C ; =ov02_0235AAE0
	mov r0, #0
	ldr r3, [r1]
	ldrb r2, [r3, #0x29]
	sub r2, r2, #1
	strb r2, [r3, #0x29]
	ldr r3, [r1]
	ldrb r2, [r3, #0x29]
	add r2, r3, r2
	strb r0, [r2, #8]
	ldr r1, [r1]
	ldrb r1, [r1, #0x29]
	cmp r1, #0
	bne _0233E81C
	bl Dwci_KBlSetErase
_0233E81C:
	mov r0, #1
	bl Dwci_KBlSetInput
	b _0233E91C
_0233E828:
	mov r0, #7
	bl Dwci_SndlPlay
	ldr r1, _0233E92C ; =ov02_0235AAE0
	ldr r0, _0233E930 ; =SceneSetEdit32_EndScene
	ldr r1, [r1]
	mov r2, #0
	strb r2, [r1, #0x2a]
	bl Dwci_ChangeScene
	ldmia sp!, {r4, pc}
_0233E84C:
	bl SceneSetEdit32_IsCorrect
	cmp r0, #0
	beq _0233E874
	mov r0, #6
	bl Dwci_SndlPlay
	ldr r0, _0233E92C ; =ov02_0235AAE0
	mov r1, #1
	ldr r0, [r0]
	strb r1, [r0, #0x2a]
	b _0233E88C
_0233E874:
	ldr r0, _0233E92C ; =ov02_0235AAE0
	mov r2, #2
	ldr r1, [r0]
	mov r0, #9
	strb r2, [r1, #0x2a]
	bl Dwci_SndlPlay
_0233E88C:
	ldr r0, _0233E92C ; =ov02_0235AAE0
	ldr r1, _0233E934 ; =0xC1FFFCFF
	ldr r2, [r0]
	ldr r0, _0233E930 ; =SceneSetEdit32_EndScene
	ldr r3, [r2, #4]
	ldr r2, [r3]
	and r1, r2, r1
	orr r1, r1, #0x200
	str r1, [r3]
	bl Dwci_ChangeScene
	ldmia sp!, {r4, pc}
_0233E8B8:
	ldr r0, _0233E92C ; =ov02_0235AAE0
	ldr r0, [r0]
	ldrb r0, [r0, #0x29]
	cmp r0, #0x20
	beq _0233E91C
	mov r0, #1
	bl Dwci_SndlPlay
	ldr r1, _0233E92C ; =ov02_0235AAE0
	mov r0, #1
	ldr r3, [r1]
	ldrb r2, [r3, #0x29]
	add r2, r3, r2
	strb r4, [r2, #8]
	ldr r2, [r1]
	ldrb r1, [r2, #0x29]
	add r1, r1, #1
	strb r1, [r2, #0x29]
	bl Dwci_KBlSetErase
	ldr r0, _0233E92C ; =ov02_0235AAE0
	ldr r0, [r0]
	ldrb r0, [r0, #0x29]
	cmp r0, #0x20
	bne _0233E91C
	mov r0, #0
	bl Dwci_KBlSetInput
_0233E91C:
	bl DrawSsid
	bl SceneSetEdit32_DispCaret
	ldmia sp!, {r4, pc}
	.align 2, 0
_0233E928: .word 0x0000E01D
_0233E92C: .word ov02_0235AAE0
_0233E930: .word SceneSetEdit32_EndScene
_0233E934: .word 0xC1FFFCFF
	arm_func_end SceneSetEdit32_Input

	arm_func_start SceneSetEdit32_Draw
SceneSetEdit32_Draw: ; 0x0233E938
	bx lr
	arm_func_end SceneSetEdit32_Draw

	arm_func_start SceneSetEdit32_EndScene
SceneSetEdit32_EndScene: ; 0x0233E93C
	stmdb sp!, {r3, lr}
	mov r0, #8
	bl Dwci_EfflWait
	ldr r0, _0233E954 ; =SceneSetEdit32_EndScene1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233E954: .word SceneSetEdit32_EndScene1
	arm_func_end SceneSetEdit32_EndScene

	arm_func_start SceneSetEdit32_EndScene1
SceneSetEdit32_EndScene1: ; 0x0233E958
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_KBlEnd
	mov r0, #0x15
	bl Dwci_SndlPlay
	ldr r0, _0233E984 ; =SceneSetEdit32_EndScene2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233E984: .word SceneSetEdit32_EndScene2
	arm_func_end SceneSetEdit32_EndScene1

	arm_func_start SceneSetEdit32_EndScene2
SceneSetEdit32_EndScene2: ; 0x0233E988
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x10
	ldr r0, _0233EA4C ; =ov02_02352A30
	ldr r1, [r0, #8]
	ldr r0, [r0, #0xc]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	bl Dwci_KBlIsInit
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, pc}
	ldr r0, _0233EA50 ; =ov02_0235AAE0
	ldr r0, [r0]
	ldrb r0, [r0, #0x2a]
	cmp r0, #0
	bne _0233E9D8
	ldr r0, _0233EA54 ; =SceneSetEdit32_EndScene3
	bl Dwci_ChangeScene
	add sp, sp, #0x10
	ldmia sp!, {r3, pc}
_0233E9D8:
	cmp r0, #2
	bne _0233EA0C
	mov r2, #1
	mov ip, #0
	sub r3, r2, #2
	mov r0, #6
	mov r1, #3
	str ip, [sp]
	bl Dwci_WinlInitEx
	ldr r0, _0233EA58 ; =SceneSetEdit32_ProcError
	bl Dwci_ChangeScene
	add sp, sp, #0x10
	ldmia sp!, {r3, pc}
_0233EA0C:
	add r1, sp, #4
	mov r0, #0
	bl Dwci_GetParam2
	mov r0, #0
	str r0, [sp]
	mov r2, #1
	ldr r1, [sp, #4]
	add r0, sp, #8
	ldr r0, [r0, r1, lsl #2]
	sub r3, r2, #2
	mov r1, #2
	bl Dwci_WinlInitEx
	ldr r0, _0233EA5C ; =SceneSetEdit32_ProcWin
	bl Dwci_ChangeScene
	add sp, sp, #0x10
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233EA4C: .word ov02_02352A30
_0233EA50: .word ov02_0235AAE0
_0233EA54: .word SceneSetEdit32_EndScene3
_0233EA58: .word SceneSetEdit32_ProcError
_0233EA5C: .word SceneSetEdit32_ProcWin
	arm_func_end SceneSetEdit32_EndScene2

	arm_func_start SceneSetEdit32_EndScene3
SceneSetEdit32_EndScene3: ; 0x0233EA60
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	bl DWCi_COMMENTlDelete
	ldr r0, _0233EB48 ; =ov02_0235AAE0
	ldr r0, [r0]
	ldr r0, [r0, #4]
	bl DWCi_OBJlDelete
	mov r0, #0
	bl Dwci_FntlDeleteBgLcd
	ldr r0, _0233EB4C ; =ov02_02353958
	ldr r1, _0233EB50 ; =GX_LoadOBJPltt
	bl Dwci_CmnlLoadResource
	mov r0, #1
	mov r1, r0
	bl Dwci_GXlInvisible
	mov r0, #0
	mov r1, #0x15
	bl Dwci_GXlInvisible
	add r0, sp, #4
	add r1, sp, #0
	bl Dwci_GetParam2
	ldr r0, [sp]
	cmp r0, #0
	bne _0233EAE4
	mov r0, #2
	mov r1, #1
	bl Dwci_SetParam
	ldr r1, [sp, #4]
	mov r0, #0
	bl Dwci_SetParam2
	ldr r0, _0233EB54 ; =Dwci_SceneSetList
	bl Dwci_ChangeScene
	b _0233EB38
_0233EAE4:
	ldr r0, _0233EB48 ; =ov02_0235AAE0
	ldr r0, [r0]
	ldrb r0, [r0, #0x2a]
	cmp r0, #0
	mov r0, #0
	bne _0233EB1C
	mov r1, #1
	bl Dwci_SetParam
	mov r0, #1
	mov r1, #0
	bl Dwci_SetParam2
	ldr r0, _0233EB58 ; =Dwci_SceneSetApList
	bl Dwci_ChangeScene
	b _0233EB38
_0233EB1C:
	mov r1, r0
	bl Dwci_SetParam
	mov r0, #0
	mov r1, #1
	bl Dwci_SetParam2
	ldr r0, _0233EB5C ; =Dwci_SceneSetTestConfirm
	bl Dwci_ChangeScene
_0233EB38:
	ldr r0, _0233EB60 ; =ov02_0235AAE0
	bl DWCi_HEAPlFree_
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233EB48: .word ov02_0235AAE0
_0233EB4C: .word ov02_02353958
_0233EB50: .word GX_LoadOBJPltt
_0233EB54: .word Dwci_SceneSetList
_0233EB58: .word Dwci_SceneSetApList
_0233EB5C: .word Dwci_SceneSetTestConfirm
_0233EB60: .word ov02_0235AAE0
	arm_func_end SceneSetEdit32_EndScene3

	arm_func_start DrawSsid
DrawSsid: ; 0x0233EB64
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x1c
	ldr r0, _0233EC4C ; =ov02_0235AAE0
	add r5, sp, #0x14
	mov r1, #0
	strh r1, [r5, #2]
	mov r4, #0x20
	strh r1, [r5, #4]
	mov r3, #0xe
	strh r1, [r5, #6]
	mov r2, #0x10
	ldr r0, [r0]
	strh r1, [r5]
	strh r4, [sp, #0x16]
	strh r3, [sp, #0x18]
	strh r2, [sp, #0x1a]
	ldr r0, [r0]
	bl Dwci_FntlClear
	mov sl, #0
	ldr r7, _0233EC50 ; =0x0000E01D
	ldr r6, _0233EC54 ; =ov02_02352A4C
	mov sb, sl
	strh sl, [sp, #0x12]
	mov r8, #0x31
	mov r5, #2
	mov r4, #0x480
	add fp, sp, #0x10
_0233EBD0:
	ldr r0, _0233EC4C ; =ov02_0235AAE0
	cmp sl, #0x10
	ldr r0, [r0]
	moveq sb, #0
	streqh r8, [sp, #0x16]
	add r1, r0, sl
	ldrb r1, [r1, #8]
	ldrb r2, [r6, sb]
	cmp r1, #0x20
	streqh r7, [sp, #0x10]
	strneh r1, [sp, #0x10]
	ldrh r1, [sp, #0x1a]
	strh r2, [sp, #0x14]
	stmia sp, {r1, r5}
	str r4, [sp, #8]
	str fp, [sp, #0xc]
	ldrh r1, [sp, #0x14]
	ldrh r2, [sp, #0x16]
	ldrh r3, [sp, #0x18]
	ldr r0, [r0]
	bl Dwci_FntlDrawRect
	add sl, sl, #1
	cmp sl, #0x20
	add sb, sb, #1
	blt _0233EBD0
	ldr r0, _0233EC4C ; =ov02_0235AAE0
	ldr r0, [r0]
	ldr r0, [r0]
	bl Dwci_FntlRenewBg
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0233EC4C: .word ov02_0235AAE0
_0233EC50: .word 0x0000E01D
_0233EC54: .word ov02_02352A4C
	arm_func_end DrawSsid

	arm_func_start SceneSetEdit32_DispCaret
SceneSetEdit32_DispCaret: ; 0x0233EC58
	stmdb sp!, {r3, lr}
	ldr r0, _0233ECB0 ; =ov02_0235AAE0
	ldr r1, [r0]
	ldrb r0, [r1, #0x29]
	ldr ip, [r1, #4]
	ldr r1, _0233ECB4 ; =ov02_02352A48
	cmp r0, #0x20
	and r2, r0, #0xf
	mov lr, r0, asr #4
	movhs lr, #1
	ldr r0, _0233ECB8 ; =ov02_02352A4C
	movhs r2, #0xf
	ldrb r3, [r0, r2]
	ldr r2, [ip]
	ldr r0, _0233ECBC ; =0xFE00FF00
	ldrb r1, [r1, lr]
	and r0, r2, r0
	mov r2, r3, lsl #0x17
	orr r0, r0, r1
	orr r0, r0, r2, lsr #7
	str r0, [ip]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233ECB0: .word ov02_0235AAE0
_0233ECB4: .word ov02_02352A48
_0233ECB8: .word ov02_02352A4C
_0233ECBC: .word 0xFE00FF00
	arm_func_end SceneSetEdit32_DispCaret

	arm_func_start SceneSetEdit32_ProcWin
SceneSetEdit32_ProcWin: ; 0x0233ECC0
	stmdb sp!, {r3, lr}
	bl Dwci_WinlGet
	ldr r1, _0233ED14 ; =ov02_0235AAE0
	ldr r2, [r1]
	strb r0, [r2, #0x2a]
	ldr r0, [r1]
	ldrb r0, [r0, #0x2a]
	cmp r0, #0
	beq _0233ECF0
	cmp r0, #1
	beq _0233ECFC
	ldmia sp!, {r3, pc}
_0233ECF0:
	mov r0, #7
	bl Dwci_SndlPlay
	b _0233ED04
_0233ECFC:
	mov r0, #0xe
	bl Dwci_SndlPlay
_0233ED04:
	bl Dwci_WinlEnd
	ldr r0, _0233ED18 ; =SceneSetEdit32_ProcWin1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233ED14: .word ov02_0235AAE0
_0233ED18: .word SceneSetEdit32_ProcWin1
	arm_func_end SceneSetEdit32_ProcWin

	arm_func_start SceneSetEdit32_ProcWin1
SceneSetEdit32_ProcWin1: ; 0x0233ED1C
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	ldr r0, _0233EDB8 ; =ov02_02352A30
	ldr r1, [r0, #0x10]
	ldr r0, [r0, #0x14]
	str r1, [sp, #4]
	str r0, [sp, #8]
	bl Dwci_WinlIsInit
	cmp r0, #0
	addne sp, sp, #0xc
	ldmneia sp!, {pc}
	ldr r0, _0233EDBC ; =ov02_0235AAE0
	ldr r1, [r0]
	ldrb r0, [r1, #0x2a]
	cmp r0, #0
	bne _0233ED80
	ldr r3, [r1, #4]
	ldr r1, _0233EDC0 ; =0xC1FFFCFF
	ldr r2, [r3]
	ldr r0, _0233EDC4 ; =SceneSetEdit32_ProcInit1
	and r1, r2, r1
	str r1, [r3]
	bl Dwci_ChangeScene
	add sp, sp, #0xc
	ldmia sp!, {pc}
_0233ED80:
	add r0, sp, #0
	mov r1, #0
	bl Dwci_GetParam2
	ldr r0, _0233EDBC ; =ov02_0235AAE0
	ldr r2, [sp]
	add r1, sp, #4
	ldr r0, [r0]
	ldr r1, [r1, r2, lsl #2]
	add r0, r0, #8
	blx r1
	ldr r0, _0233EDC8 ; =SceneSetEdit32_EndScene3
	bl Dwci_ChangeScene
	add sp, sp, #0xc
	ldmia sp!, {pc}
	.align 2, 0
_0233EDB8: .word ov02_02352A30
_0233EDBC: .word ov02_0235AAE0
_0233EDC0: .word 0xC1FFFCFF
_0233EDC4: .word SceneSetEdit32_ProcInit1
_0233EDC8: .word SceneSetEdit32_EndScene3
	arm_func_end SceneSetEdit32_ProcWin1

	arm_func_start SceneSetEdit32_IsCorrect
SceneSetEdit32_IsCorrect: ; 0x0233EDCC
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	add r0, sp, #4
	add r1, sp, #0
	bl Dwci_GetParam2
	ldr r0, [sp]
	cmp r0, #1
	bne _0233EDFC
	mov r0, #0x35
	sub r1, r0, #0x36
	mov r2, #0
	bl DWCi_COMMENTlDispEx
_0233EDFC:
	add r0, sp, #4
	add r1, sp, #0
	bl Dwci_GetParam2
	ldr r0, [sp, #4]
	cmp r0, #0
	bne _0233EE34
	ldr r0, _0233EF54 ; =ov02_0235AAE0
	add sp, sp, #8
	ldr r0, [r0]
	ldrb r0, [r0, #8]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
_0233EE34:
	ldr r0, [sp]
	cmp r0, #1
	bne _0233EE5C
	ldr r0, _0233EF54 ; =ov02_0235AAE0
	ldr r0, [r0]
	ldrb r0, [r0, #8]
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
_0233EE5C:
	ldr r0, _0233EF54 ; =ov02_0235AAE0
	mov r1, #0x20
	ldr r0, [r0]
	add r0, r0, #8
	bl Dwci_StrlNLen
	cmp r0, #0x10
	bgt _0233EEB0
	cmp r0, #0xa
	blt _0233EE94
	beq _0233EED8
	cmp r0, #0xd
	cmpne r0, #0x10
	beq _0233EECC
	b _0233EF48
_0233EE94:
	cmp r0, #0
	bgt _0233EEA4
	beq _0233EECC
	b _0233EF48
_0233EEA4:
	cmp r0, #5
	beq _0233EECC
	b _0233EF48
_0233EEB0:
	cmp r0, #0x1a
	bgt _0233EEC0
	beq _0233EED8
	b _0233EF48
_0233EEC0:
	cmp r0, #0x20
	beq _0233EED8
	b _0233EF48
_0233EECC:
	add sp, sp, #8
	mov r0, #1
	ldmia sp!, {r3, pc}
_0233EED8:
	cmp r0, #0
	mov r2, #0
	ble _0233EF3C
	ldr r1, _0233EF54 ; =ov02_0235AAE0
	ldr r3, [r1]
_0233EEEC:
	ldrb r1, [r3, #8]
	cmp r1, #0x30
	blo _0233EF00
	cmp r1, #0x39
	bls _0233EF2C
_0233EF00:
	cmp r1, #0x41
	blo _0233EF10
	cmp r1, #0x46
	bls _0233EF2C
_0233EF10:
	cmp r1, #0x61
	blo _0233EF20
	cmp r1, #0x66
	bls _0233EF2C
_0233EF20:
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r3, pc}
_0233EF2C:
	add r2, r2, #1
	cmp r2, r0
	add r3, r3, #1
	blt _0233EEEC
_0233EF3C:
	add sp, sp, #8
	mov r0, #1
	ldmia sp!, {r3, pc}
_0233EF48:
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233EF54: .word ov02_0235AAE0
	arm_func_end SceneSetEdit32_IsCorrect

	arm_func_start SceneSetEdit32_ProcError
SceneSetEdit32_ProcError: ; 0x0233EF58
	stmdb sp!, {r3, lr}
	bl Dwci_WinlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl Dwci_SndlPlay
	bl Dwci_WinlEnd
	ldr r0, _0233EF80 ; =SceneSetEdit32_ProcError1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233EF80: .word SceneSetEdit32_ProcError1
	arm_func_end SceneSetEdit32_ProcError

	arm_func_start SceneSetEdit32_ProcError1
SceneSetEdit32_ProcError1: ; 0x0233EF84
	stmdb sp!, {r3, lr}
	bl Dwci_WinlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233EFBC ; =ov02_0235AAE0
	ldr r1, _0233EFC0 ; =0xC1FFFCFF
	ldr r2, [r0]
	ldr r0, _0233EFC4 ; =SceneSetEdit32_ProcInit1
	ldr r3, [r2, #4]
	ldr r2, [r3]
	and r1, r2, r1
	str r1, [r3]
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233EFBC: .word ov02_0235AAE0
_0233EFC0: .word 0xC1FFFCFF
_0233EFC4: .word SceneSetEdit32_ProcInit1
	arm_func_end SceneSetEdit32_ProcError1
