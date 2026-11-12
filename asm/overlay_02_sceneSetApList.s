	.include "asm/macros.inc"
	.include "overlay_02_sceneSetApList.inc"

	.text

	arm_func_start DWCi_SceneSetApList
DWCi_SceneSetApList: ; 0x0233CEEC
	stmdb sp!, {r3, lr}
	mov r0, #0x5c
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	ldr r2, _0233CFB8 ; =ov02_0235AAD8
	mov r1, #0
	str r0, [r2, #4]
	add r0, sp, #0
	bl Dwci_GetParam2
	ldr r0, [sp]
	cmp r0, #0
	bne _0233CF2C
	ldr r0, _0233CFB8 ; =ov02_0235AAD8
	mov r1, #0
	strb r1, [r0]
	strh r1, [r0, #2]
_0233CF2C:
	ldr r0, _0233CFB8 ; =ov02_0235AAD8
	ldr r0, [r0, #4]
	bl Dwci_SearchlGetApInfo
	ldr r1, _0233CFB8 ; =ov02_0235AAD8
	ldr r1, [r1, #4]
	strb r0, [r1, #0x51]
	bl SceneSetApList_InitGraphics
	bl Dwci_HLlLoadSet
	mov r0, #0x34
	sub r1, r0, #0x35
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	mov r0, #2
	bl Dwci_CmnlStep
	bl initScrollBar
	bl getCharName
	mov r0, #0
	mov r1, r0
	bl Dwci_FntlFormBgEx
	ldr r2, _0233CFB8 ; =ov02_0235AAD8
	ldr r1, _0233CFBC ; =SceneSetApList_TaskVBlank
	ldr r3, [r2, #4]
	mov r2, #0
	str r0, [r3, #0xc]
	mov r0, #1
	mov r3, #0x6e
	bl Dwci_TsklForm
	ldr r1, _0233CFB8 ; =ov02_0235AAD8
	ldr r1, [r1, #4]
	str r0, [r1, #0x3c]
	bl drawApInfo
	bl SceneSetApList_DispFocus
	ldr r0, _0233CFC0 ; =SceneSetApList_ProcInit
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233CFB8: .word ov02_0235AAD8
_0233CFBC: .word SceneSetApList_TaskVBlank
_0233CFC0: .word SceneSetApList_ProcInit
	arm_func_end DWCi_SceneSetApList

	arm_func_start SceneSetApList_InitGraphics
SceneSetApList_InitGraphics: ; 0x0233CFC4
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x30
	ldr r3, _0233D0FC ; =ov02_023529BF
	add lr, sp, #0x16
	mov r2, #0xc
_0233CFD8:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [lr]
	strb r0, [lr, #1]
	add lr, lr, #2
	subs r2, r2, #1
	bne _0233CFD8
	ldrb r0, [r3]
	ldr ip, _0233D100 ; =ov02_023529A9
	add r3, sp, #0
	strb r0, [lr]
	mov r2, #0xb
_0233D00C:
	ldrb r1, [ip]
	ldrb r0, [ip, #1]
	add ip, ip, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _0233D00C
	ldr r0, _0233D104 ; =ov02_023538E8
	ldr r1, _0233D108 ; =GX_LoadBG3Scr
	bl Dwci_CmnlLoadResource
	add r0, sp, #0x16
	bl Dwci_Char
	mov r1, #0
	mov r2, #4
	bl Dwci_ArclReadEx
	ldr r1, _0233D10C ; =ov02_0235AAD8
	ldr r2, [r1, #4]
	str r0, [r2, #4]
	ldr r0, [r1, #4]
	ldr r0, [r0, #4]
	bl Dwci_ScreenlInit
	bl Dwci_ScreenlRenew
	add r0, sp, #0
	bl Dwci_Char
	mov r1, #0
	mov r2, #4
	bl Dwci_ArclReadEx
	ldr r1, _0233D10C ; =ov02_0235AAD8
	ldr r3, _0233D110 ; =0x04001008
	ldr r1, [r1, #4]
	sub r2, r3, #0x1000
	str r0, [r1, #8]
	ldrh r0, [r3]
	ldr r1, _0233D114 ; =0x0400000A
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
	orr r0, r0, #2
	strh r0, [r1]
	ldrh r0, [r1, #2]
	bic r0, r0, #3
	orr r0, r0, #3
	strh r0, [r1, #2]
	ldrh r0, [r1, #4]
	bic r0, r0, #3
	orr r0, r0, #2
	strh r0, [r1, #4]
	add sp, sp, #0x30
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233D0FC: .word ov02_023529BF
_0233D100: .word ov02_023529A9
_0233D104: .word ov02_023538E8
_0233D108: .word GX_LoadBG3Scr
_0233D10C: .word ov02_0235AAD8
_0233D110: .word 0x04001008
_0233D114: .word 0x0400000A
	arm_func_end SceneSetApList_InitGraphics

	arm_func_start initScrollBar
initScrollBar: ; 0x0233D118
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r2, _0233D1BC ; =ov02_0235AAD8
	mov r1, #0x1c
	ldr ip, [r2, #4]
	mov r0, #0
	ldrb r3, [ip, #0x51]
	sub r3, r3, #4
	mul r1, r3, r1
	strh r1, [ip, #0x40]
	ldr r2, [r2, #4]
	ldrb r1, [r2, #0x51]
	cmp r1, #4
	movls r4, r0
	strlsb r0, [r2, #0x53]
	bls _0233D178
	cmp r1, #8
	movhi r1, #0x37
	strhib r1, [r2, #0x53]
	movhi r4, #2
	bhi _0233D178
	mov r1, #0x1f
	strb r1, [r2, #0x53]
	mov r4, #1
_0233D178:
	cmp r4, #0
	beq _0233D19C
	ldr r0, _0233D1BC ; =ov02_0235AAD8
	ldr r1, [r0, #4]
	ldrh r2, [r0, #2]
	ldrb r0, [r1, #0x53]
	ldrh r1, [r1, #0x40]
	mul r0, r2, r0
	bl FX_DivS32
_0233D19C:
	str r0, [sp]
	mov r0, r4
	mov r1, #0x55
	mov r2, #0xec
	mov r3, #0x3f
	bl Dwci_SBlInit
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_0233D1BC: .word ov02_0235AAD8
	arm_func_end initScrollBar

	arm_func_start getCharName
getCharName: ; 0x0233D1C0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r0, _0233D324 ; =ov02_0235AAD8
	mov sb, #0
	ldr r0, [r0, #4]
	ldrb r8, [r0, #0x51]
	cmp r8, #5
	movgt r8, #5
	cmp r8, #0
	ble _0233D234
	ldr sl, _0233D324 ; =ov02_0235AAD8
	mov r7, sb
	mov r6, #0x2e
	mov r5, sb
	mov r4, #0x18
_0233D1F8:
	mov r0, r7
	mov r1, r6
	bl Dwci_CeinlSetExObj
	ldr r2, [sl, #4]
	mov r1, r4
	add r2, r2, sb, lsl #2
	str r0, [r2, #0x10]
	mov r0, r5
	bl Dwci_CeinlSetExObj
	ldr r1, [sl, #4]
	add r1, r1, sb, lsl #2
	add sb, sb, #1
	str r0, [r1, #0x24]
	cmp sb, r8
	blt _0233D1F8
_0233D234:
	mov r6, #0
	ldr r5, _0233D328 ; =CELL_WEP
	ldr sb, _0233D324 ; =ov02_0235AAD8
	ldr r7, _0233D32C ; =0x000003FF
	mov r4, r6
_0233D248:
	ldr r0, [sb, #4]
	ldrb r1, [r5], #1
	ldr r2, [r0, #0x10]
	mov r0, r4
	bl Dwci_CeinlSet
	ldr r0, [sb, #4]
	ldr r1, [r0, #0x10]
	add r0, r0, r6, lsl #1
	ldrh r1, [r1, #4]
	add r6, r6, #1
	cmp r6, #3
	and r1, r1, r7
	strh r1, [r0, #0x42]
	blo _0233D248
	mov r6, #0
	ldr r5, _0233D330 ; =CELL_LV
	ldr sb, _0233D324 ; =ov02_0235AAD8
	ldr r7, _0233D32C ; =0x000003FF
	mov r4, r6
_0233D294:
	ldr r0, [sb, #4]
	ldrb r1, [r5], #1
	ldr r2, [r0, #0x24]
	mov r0, r4
	bl Dwci_CeinlSet
	ldr r0, [sb, #4]
	ldr r1, [r0, #0x24]
	add r0, r0, r6, lsl #1
	ldrh r1, [r1, #4]
	add r6, r6, #1
	cmp r6, #4
	and r1, r1, r7
	strh r1, [r0, #0x48]
	blo _0233D294
	cmp r8, #0
	mov r0, #0
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, _0233D324 ; =ov02_0235AAD8
_0233D2DC:
	ldr r2, [r1, #4]
	add r2, r2, r0, lsl #2
	ldr r3, [r2, #0x10]
	ldrh r2, [r3, #4]
	bic r2, r2, #0xc00
	orr r2, r2, #0xc00
	strh r2, [r3, #4]
	ldr r2, [r1, #4]
	add r2, r2, r0, lsl #2
	ldr r3, [r2, #0x24]
	add r0, r0, #1
	ldrh r2, [r3, #4]
	cmp r0, r8
	bic r2, r2, #0xc00
	orr r2, r2, #0xc00
	strh r2, [r3, #4]
	blt _0233D2DC
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_0233D324: .word ov02_0235AAD8
_0233D328: .word CELL_WEP
_0233D32C: .word 0x000003FF
_0233D330: .word CELL_LV
	arm_func_end getCharName

	arm_func_start SceneSetApList_ProcInit
SceneSetApList_ProcInit: ; 0x0233D334
	stmdb sp!, {r3, lr}
	mov r1, #1
	mov r2, r1
	mov r0, #2
	mov r3, #8
	bl Dwci_EfflFade
	mov r0, #2
	mov r1, #0
	mov r2, #0x1d
	mov r3, #8
	bl Dwci_EfflFade
	mov r0, #1
	mov r1, r0
	bl Dwci_GXlVisible
	mov r0, #0
	mov r1, #0x1d
	bl Dwci_GXlVisible
	ldr r0, _0233D384 ; =SceneSetApList_ProcInit1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233D384: .word SceneSetApList_ProcInit1
	arm_func_end SceneSetApList_ProcInit

	arm_func_start SceneSetApList_ProcInit1
SceneSetApList_ProcInit1: ; 0x0233D388
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_CmnlButton
	ldr r0, _0233D3C0 ; =SceneSetApList_ProcInit2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233D3C0: .word SceneSetApList_ProcInit2
	arm_func_end SceneSetApList_ProcInit1

	arm_func_start SceneSetApList_ProcInit2
SceneSetApList_ProcInit2: ; 0x0233D3C4
	stmdb sp!, {r3, lr}
	bl Dwci_BtnlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl Dwci_BtnlEnable
	ldr r0, _0233D3E8 ; =SceneSetApList_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233D3E8: .word SceneSetApList_ProcScene
	arm_func_end SceneSetApList_ProcInit2

	arm_func_start SceneSetApList_ProcScene
SceneSetApList_ProcScene: ; 0x0233D3EC
	stmdb sp!, {r3, lr}
	bl SceneSetApList_Input
	bl SceneSetApList_Draw
	bl SceneSetApList_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetApList_ProcScene

	arm_func_start SceneSetApList_Input
SceneSetApList_Input: ; 0x0233D400
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _0233D648 ; =ov02_0235AAD8
	ldr r1, [r0, #4]
	ldr r0, [r1, #0x38]
	cmp r0, #0
	ldreqb r0, [r1, #0x57]
	cmpeq r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, _0233D64C ; =DWCi_R_SCR
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	beq _0233D498
	ldr r0, _0233D648 ; =ov02_0235AAD8
	mvn r1, #0
	ldr r0, [r0, #4]
	ldr r5, _0233D650 ; =SceneSetApList_R_TOUCH
	strb r1, [r0, #0x50]
	mov r4, #0
_0233D448:
	mov r0, r5
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	beq _0233D488
	cmp r4, #4
	bge _0233D470
	ldr r0, _0233D648 ; =ov02_0235AAD8
	ldr r0, [r0, #4]
	strb r4, [r0, #0x50]
	b _0233D498
_0233D470:
	mov r0, #1
	bl Dwci_BtnlSet
	ldr r0, _0233D648 ; =ov02_0235AAD8
	strb r4, [r0]
	bl SceneSetApList_DispFocus
	ldmia sp!, {r3, r4, r5, pc}
_0233D488:
	add r4, r4, #1
	cmp r4, #5
	add r5, r5, #8
	blo _0233D448
_0233D498:
	ldr r0, _0233D64C ; =DWCi_R_SCR
	bl Dwci_TPlCheckRelease
	cmp r0, #0
	beq _0233D514
	ldr r4, _0233D650 ; =SceneSetApList_R_TOUCH
	mov r5, #0
_0233D4B0:
	mov r0, r4
	bl Dwci_TPlCheckRelease
	cmp r0, #0
	beq _0233D504
	ldr r0, _0233D648 ; =ov02_0235AAD8
	ldr r1, [r0, #4]
	ldrsb r0, [r1, #0x50]
	cmp r0, r5
	bne _0233D514
	ldrb r0, [r1, #0x51]
	cmp r5, r0
	blt _0233D4EC
	mov r0, #9
	bl Dwci_SndlPlay
	b _0233D514
_0233D4EC:
	mov r0, #1
	bl Dwci_BtnlSet
	ldr r0, _0233D648 ; =ov02_0235AAD8
	strb r5, [r0]
	bl SceneSetApList_DispFocus
	ldmia sp!, {r3, r4, r5, pc}
_0233D504:
	add r5, r5, #1
	cmp r5, #4
	add r4, r4, #8
	blt _0233D4B0
_0233D514:
	mov r0, #1
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	beq _0233D534
	mov r0, #1
	bl Dwci_BtnlSet
	bl Dwci_SBlDisable
	ldmia sp!, {r3, r4, r5, pc}
_0233D534:
	mov r0, #2
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	beq _0233D550
	mov r0, #0
	bl Dwci_BtnlSet
	ldmia sp!, {r3, r4, r5, pc}
_0233D550:
	mov r0, #0x200
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _0233D568
	bl scrollDown
	ldmia sp!, {r3, r4, r5, pc}
_0233D568:
	mov r0, #0x200
	bl Dwci_IptlCheckRelease
	cmp r0, #0
	beq _0233D58C
	ldr r0, _0233D648 ; =ov02_0235AAD8
	mov r1, #0
	ldr r0, [r0, #4]
	strb r1, [r0, #0x59]
	ldmia sp!, {r3, r4, r5, pc}
_0233D58C:
	mov r0, #0x100
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _0233D5A4
	bl scrollUp
	ldmia sp!, {r3, r4, r5, pc}
_0233D5A4:
	mov r0, #0x100
	bl Dwci_IptlCheckRelease
	cmp r0, #0
	beq _0233D5C8
	ldr r0, _0233D648 ; =ov02_0235AAD8
	mov r1, #0
	ldr r0, [r0, #4]
	strb r1, [r0, #0x59]
	ldmia sp!, {r3, r4, r5, pc}
_0233D5C8:
	mov r0, #0x40
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _0233D5E4
	mov r0, #1
	bl SceneSetApList_MoveFocus
	ldmia sp!, {r3, r4, r5, pc}
_0233D5E4:
	mov r0, #0x40
	bl Dwci_IptlCheckRelease
	cmp r0, #0
	beq _0233D608
	ldr r0, _0233D648 ; =ov02_0235AAD8
	mov r1, #0
	ldr r0, [r0, #4]
	strb r1, [r0, #0x59]
	ldmia sp!, {r3, r4, r5, pc}
_0233D608:
	mov r0, #0x80
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _0233D624
	mov r0, #3
	bl SceneSetApList_MoveFocus
	ldmia sp!, {r3, r4, r5, pc}
_0233D624:
	mov r0, #0x80
	bl Dwci_IptlCheckRelease
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, _0233D648 ; =ov02_0235AAD8
	mov r1, #0
	ldr r0, [r0, #4]
	strb r1, [r0, #0x59]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0233D648: .word ov02_0235AAD8
_0233D64C: .word DWCi_R_SCR
_0233D650: .word SceneSetApList_R_TOUCH
	arm_func_end SceneSetApList_Input

	arm_func_start SceneSetApList_Draw
SceneSetApList_Draw: ; 0x0233D654
	stmdb sp!, {r3, lr}
	ldr r0, _0233D8B8 ; =ov02_0235AAD8
	ldr r1, [r0, #4]
	ldr r0, [r1, #0x38]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldrb r0, [r1, #0x55]
	cmp r0, #0
	subne r0, r0, #1
	strneb r0, [r1, #0x55]
	bl Dwci_SBlGetState
	cmp r0, #7
	addls pc, pc, r0, lsl #2
	ldmia sp!, {r3, pc}
_0233D68C: ; jump table
	ldmia sp!, {r3, pc} ; case 0
	b _0233D6AC ; case 1
	b _0233D6C4 ; case 2
	b _0233D718 ; case 3
	b _0233D7C4 ; case 4
	b _0233D8A4 ; case 5
	b _0233D82C ; case 6
	b _0233D8A4 ; case 7
_0233D6AC:
	ldr r0, _0233D8B8 ; =ov02_0235AAD8
	mov r1, #1
	ldr r0, [r0, #4]
	strb r1, [r0, #0x57]
	bl Dwci_BtnlDisable
	ldmia sp!, {r3, pc}
_0233D6C4:
	ldr r0, _0233D8B8 ; =ov02_0235AAD8
	ldr r0, [r0, #4]
	ldrb r0, [r0, #0x55]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_FOCUSlDelete
	bl Dwci_SBlGet
	ldr r1, _0233D8B8 ; =ov02_0235AAD8
	ldr r1, [r1, #4]
	ldrh r2, [r1, #0x40]
	ldrb r1, [r1, #0x53]
	mul r0, r2, r0
	bl FX_DivS32
	ldr r1, _0233D8B8 ; =ov02_0235AAD8
	strh r0, [r1, #2]
	bl drawApInfo
	ldr r0, _0233D8B8 ; =ov02_0235AAD8
	mov r1, #4
	ldr r0, [r0, #4]
	strb r1, [r0, #0x55]
	ldmia sp!, {r3, pc}
_0233D718:
	ldr r0, _0233D8B8 ; =ov02_0235AAD8
	mov r1, #0
	ldr r0, [r0, #4]
	strb r1, [r0, #0x57]
	bl Dwci_BtnlEnable
	bl Dwci_SBlGet
	ldr r1, _0233D8B8 ; =ov02_0235AAD8
	ldr r1, [r1, #4]
	ldrh r2, [r1, #0x40]
	ldrb r1, [r1, #0x53]
	mul r0, r2, r0
	bl FX_DivS32
	ldr r1, _0233D8B8 ; =ov02_0235AAD8
	strh r0, [r1, #2]
	mov r0, #0x13
	bl Dwci_SndlPlay
	bl drawApInfo
	ldr r0, _0233D8B8 ; =ov02_0235AAD8
	mov r1, #0x1c
	ldrh r0, [r0, #2]
	bl FX_ModS32
	cmp r0, #0
	bne _0233D77C
	bl SceneSetApList_DispFocus
	ldmia sp!, {r3, pc}
_0233D77C:
	cmp r0, #0xe
	mov r0, #0
	mov r3, #0x78
	bge _0233D7A8
	ldr r1, _0233D8BC ; =SceneSetApList_TaskUp
	mov r2, r0
	bl Dwci_TsklForm
	ldr r1, _0233D8B8 ; =ov02_0235AAD8
	ldr r1, [r1, #4]
	str r0, [r1, #0x38]
	ldmia sp!, {r3, pc}
_0233D7A8:
	ldr r1, _0233D8C0 ; =SceneSetApList_TaskDown
	mov r2, r0
	bl Dwci_TsklForm
	ldr r1, _0233D8B8 ; =ov02_0235AAD8
	ldr r1, [r1, #4]
	str r0, [r1, #0x38]
	ldmia sp!, {r3, pc}
_0233D7C4:
	ldr r0, _0233D8B8 ; =ov02_0235AAD8
	ldrh r1, [r0, #2]
	cmp r1, #0
	bne _0233D800
	ldr r0, [r0, #4]
	ldrb r0, [r0, #0x58]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _0233D8B8 ; =ov02_0235AAD8
	mov r1, #1
	ldr r0, [r0, #4]
	strb r1, [r0, #0x58]
	ldmia sp!, {r3, pc}
_0233D800:
	mov r0, #0x13
	bl Dwci_SndlPlay
	mov r0, #0
	ldr r1, _0233D8BC ; =SceneSetApList_TaskUp
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _0233D8B8 ; =ov02_0235AAD8
	ldr r1, [r1, #4]
	str r0, [r1, #0x38]
	ldmia sp!, {r3, pc}
_0233D82C:
	ldr r0, _0233D8B8 ; =ov02_0235AAD8
	ldr r2, [r0, #4]
	ldrb r1, [r2, #0x51]
	cmp r1, #4
	bls _0233D850
	ldrh r1, [r0, #2]
	ldrh r0, [r2, #0x40]
	cmp r1, r0
	bne _0233D878
_0233D850:
	ldrb r0, [r2, #0x58]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _0233D8B8 ; =ov02_0235AAD8
	mov r1, #1
	ldr r0, [r0, #4]
	strb r1, [r0, #0x58]
	ldmia sp!, {r3, pc}
_0233D878:
	mov r0, #0x13
	bl Dwci_SndlPlay
	mov r0, #0
	ldr r1, _0233D8C0 ; =SceneSetApList_TaskDown
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _0233D8B8 ; =ov02_0235AAD8
	ldr r1, [r1, #4]
	str r0, [r1, #0x38]
	ldmia sp!, {r3, pc}
_0233D8A4:
	ldr r0, _0233D8B8 ; =ov02_0235AAD8
	mov r1, #0
	ldr r0, [r0, #4]
	strb r1, [r0, #0x58]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233D8B8: .word ov02_0235AAD8
_0233D8BC: .word SceneSetApList_TaskUp
_0233D8C0: .word SceneSetApList_TaskDown
	arm_func_end SceneSetApList_Draw

	arm_func_start SceneSetApList_Button
SceneSetApList_Button: ; 0x0233D8C4
	stmdb sp!, {r3, lr}
	ldr r0, _0233D9C4 ; =ov02_0235AAD8
	ldr r1, [r0, #4]
	ldr r0, [r1, #0x38]
	cmp r0, #0
	ldreqb r0, [r1, #0x57]
	cmpeq r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_BtnlGet
	cmp r0, #0
	beq _0233D8FC
	cmp r0, #1
	beq _0233D908
	ldmia sp!, {r3, pc}
_0233D8FC:
	mov r0, #7
	bl Dwci_SndlPlay
	b _0233D9B8
_0233D908:
	ldr r0, _0233D9C4 ; =ov02_0235AAD8
	ldrb r1, [r0]
	cmp r1, #4
	bne _0233D934
	ldr r1, [r0, #4]
	mov r2, #1
	mov r0, #6
	strb r2, [r1, #0x54]
	bl Dwci_SndlPlay
	bl SceneSetApList_DispPushButton
	b _0233D9B8
_0233D934:
	ldrh r0, [r0, #2]
	mov r1, #0x1c
	bl FX_DivS32
	ldr r2, _0233D9C4 ; =ov02_0235AAD8
	mov r1, #0x2a
	ldrb lr, [r2]
	ldr ip, [r2, #4]
	ldr r3, [ip]
	add lr, lr, r0
	mla r0, lr, r1, r3
	ldrb r0, [r0, #0x28]
	cmp r0, #2
	bne _0233D9A0
	mov r0, #9
	bl Dwci_SndlPlay
	bl Dwci_SBlDisable
	bl Dwci_BtnlDisable
	mov r1, #1
	mov r0, #0
	str r0, [sp]
	mov r2, r1
	mov r0, #0xe
	sub r3, r1, #2
	bl Dwci_WinlInitEx
	ldr r0, _0233D9C8 ; =SceneSetApList_ProcError
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_0233D9A0:
	mov r0, #1
	strb r0, [ip, #0x54]
	ldr r1, [r2, #4]
	mov r0, #6
	strb lr, [r1, #0x52]
	bl Dwci_SndlPlay
_0233D9B8:
	ldr r0, _0233D9CC ; =SceneSetApList_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233D9C4: .word ov02_0235AAD8
_0233D9C8: .word SceneSetApList_ProcError
_0233D9CC: .word SceneSetApList_EndScene
	arm_func_end SceneSetApList_Button

	arm_func_start SceneSetApList_EndScene
SceneSetApList_EndScene: ; 0x0233D9D0
	stmdb sp!, {r3, lr}
	bl Dwci_BtnlDisable
	mov r0, #8
	bl Dwci_EfflWait
	ldr r0, _0233D9EC ; =SceneSetApList_EndScene1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233D9EC: .word SceneSetApList_EndScene1
	arm_func_end SceneSetApList_EndScene

	arm_func_start SceneSetApList_EndScene1
SceneSetApList_EndScene1: ; 0x0233D9F0
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233DA58 ; =ov02_0235AAD8
	ldr r0, [r0, #4]
	ldrb r0, [r0, #0x54]
	cmp r0, #0
	beq _0233DA20
	bl Dwci_BtnlEnd
	b _0233DA24
_0233DA20:
	bl Dwci_BtnlDisable
_0233DA24:
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl Dwci_EfflFade
	mov r0, #3
	mov r1, #0
	mov r2, #0x1d
	mov r3, #8
	bl Dwci_EfflFade
	ldr r0, _0233DA5C ; =SceneSetApList_EndScene2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233DA58: .word ov02_0235AAD8
_0233DA5C: .word SceneSetApList_EndScene2
	arm_func_end SceneSetApList_EndScene1

	arm_func_start SceneSetApList_EndScene2
SceneSetApList_EndScene2: ; 0x0233DA60
	stmdb sp!, {r3, r4, r5, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	bl Dwci_BtnlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, _0233DC40 ; =ov02_0235AAD8
	mov r0, #1
	ldr r1, [r1, #4]
	ldr r1, [r1, #0x3c]
	bl Dwci_TsklDeleteEx
	ldr r4, _0233DC40 ; =ov02_0235AAD8
	mov r5, #0
_0233DAAC:
	ldr r0, [r4, #4]
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0x10]
	cmp r0, #0
	beq _0233DAC4
	bl DWCi_OBJlDelete
_0233DAC4:
	ldr r0, [r4, #4]
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0x24]
	cmp r0, #0
	beq _0233DADC
	bl DWCi_OBJlDelete
_0233DADC:
	add r5, r5, #1
	cmp r5, #5
	blt _0233DAAC
	ldr r0, _0233DC40 ; =ov02_0235AAD8
	ldr r0, [r0, #4]
	ldr r0, [r0, #0xc]
	bl Dwci_FntlDeleteBg
	bl Dwci_SBlEnd
	bl DWCi_FOCUSlDelete
	bl DWCi_COMMENTlDelete
	bl Dwci_ScreenlEnd
	ldr r0, _0233DC40 ; =ov02_0235AAD8
	ldr r0, [r0, #4]
	ldr r0, [r0, #4]
	bl Dwci_ArclRelease
	ldr r0, _0233DC40 ; =ov02_0235AAD8
	ldr r0, [r0, #4]
	ldr r0, [r0, #8]
	bl Dwci_ArclRelease
	mov r0, #1
	mov r1, r0
	bl Dwci_GXlInvisible
	mov r0, #0
	mov r1, #0x1d
	bl Dwci_GXlInvisible
	mov r2, #0
	ldr r1, _0233DC44 ; =0x04000010
	ldr r0, _0233DC40 ; =ov02_0235AAD8
	str r2, [r1]
	str r2, [r1, #8]
	ldr r2, [r0, #4]
	ldrb r1, [r2, #0x54]
	cmp r1, #0
	bne _0233DB8C
	bl Dwci_SearchlEnd
	bl DWCi_SETTIGNlGet
	ldrb r0, [r0, #0xf4]
	bl DWCi_SETTINGlSetSetting
	mov r0, #2
	mov r1, #0
	bl Dwci_SetParam
	ldr r0, _0233DC48 ; =Dwci_SceneSetSelectWay
	bl Dwci_ChangeScene
	b _0233DC34
_0233DB8C:
	ldrb r0, [r0]
	cmp r0, #4
	bne _0233DBB4
	bl Dwci_SearchlEnd
	mov r0, #0
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _0233DC4C ; =Dwci_SceneSetSearch
	bl Dwci_ChangeScene
	b _0233DC34
_0233DBB4:
	ldrb r1, [r2, #0x52]
	ldr r2, [r2]
	mov r0, #0x2a
	mla r0, r1, r0, r2
	bl DWCi_SETTINGlSetSsid
	mov r0, #0
	mov r1, r0
	bl Dwci_SetParam
	ldr r1, _0233DC40 ; =ov02_0235AAD8
	mov r0, #0x2a
	ldr r2, [r1, #4]
	ldrb r1, [r2, #0x52]
	ldr r2, [r2]
	mla r0, r1, r0, r2
	ldrb r0, [r0, #0x28]
	mov r1, #1
	cmp r0, #0
	mov r0, #0
	beq _0233DC1C
	bl Dwci_SetParam
	mov r0, #1
	mov r1, r0
	bl Dwci_SetParam2
	ldr r0, _0233DC50 ; =Dwci_SceneSetEdit32
	bl Dwci_ChangeScene
	b _0233DC34
_0233DC1C:
	bl Dwci_SetParam
	mov r0, #0
	mov r1, #1
	bl Dwci_SetParam2
	ldr r0, _0233DC54 ; =Dwci_SceneSetTestConfirm
	bl Dwci_ChangeScene
_0233DC34:
	ldr r0, _0233DC58 ; =MemSsal
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0233DC40: .word ov02_0235AAD8
_0233DC44: .word 0x04000010
_0233DC48: .word Dwci_SceneSetSelectWay
_0233DC4C: .word Dwci_SceneSetSearch
_0233DC50: .word Dwci_SceneSetEdit32
_0233DC54: .word Dwci_SceneSetTestConfirm
_0233DC58: .word MemSsal
	arm_func_end SceneSetApList_EndScene2

	arm_func_start drawApInfo
drawApInfo: ; 0x0233DC5C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r0, _0233DD00 ; =ov02_0235AAD8
	mov r1, #0x1c
	ldrh r0, [r0, #2]
	bl FX_DivS32
	ldr r1, _0233DD00 ; =ov02_0235AAD8
	mov r7, r0
	ldr r0, [r1, #4]
	mov r1, #0
	ldrb r4, [r0, #0x51]
	ldr r0, [r0, #0xc]
	bl Dwci_FntlClear
	cmp r4, #5
	movgt r4, #5
	mov r5, r7
	cmp r4, #0
	mov r6, #0
	ble _0233DCC0
_0233DCA4:
	mov r0, r5
	mov r1, r6
	bl drawAp
	add r6, r6, #1
	cmp r6, r4
	add r5, r5, #1
	blt _0233DCA4
_0233DCC0:
	cmp r4, #0
	mov r5, #0
	ble _0233DCE8
_0233DCCC:
	mov r0, r7
	mov r1, r5
	bl drapApObj
	add r5, r5, #1
	cmp r5, r4
	add r7, r7, #1
	blt _0233DCCC
_0233DCE8:
	ldr r0, _0233DD00 ; =ov02_0235AAD8
	ldr r0, [r0, #4]
	ldr r0, [r0, #0xc]
	bl Dwci_FntlRenewBg
	bl SceneSetApList_SetOffset
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0233DD00: .word ov02_0235AAD8
	arm_func_end drawApInfo

	arm_func_start drawAp
drawAp: ; 0x0233DD04
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x30
	mov r7, r0
	mov r0, #0x2a
	ldr r2, _0233DE78 ; =ov02_0235AAD8
	mul r6, r7, r0
	ldr r0, [r2, #4]
	mov r4, r1
	ldr r0, [r0]
	mov r1, #0x20
	add r0, r0, r6
	bl Dwci_StrlNLen
	ldr r2, _0233DE78 ; =ov02_0235AAD8
	mov r1, #0x1c
	mul r5, r4, r1
	ldr r2, [r2, #4]
	mov r4, r0
	ldrb r1, [r2, #0x51]
	cmp r7, r1
	addge sp, sp, #0x30
	ldmgeia sp!, {r3, r4, r5, r6, r7, pc}
	add r0, sp, #0xc
	cmp r4, #0x10
	mov r1, #0
	mov r2, #0x22
	addle r5, r5, #6
	bl MI_CpuFill8
	cmp r4, #0x10
	movle ip, r4
	movgt ip, #0x10
	cmp ip, #0
	mov r3, #0
	ble _0233DDB4
	ldr r0, _0233DE78 ; =ov02_0235AAD8
	ldr r7, [r0, #4]
	add r0, sp, #0xc
_0233DD94:
	ldr r2, [r7]
	mov r1, r3, lsl #1
	add r2, r6, r2
	ldrb r2, [r3, r2]
	add r3, r3, #1
	cmp r3, ip
	strh r2, [r0, r1]
	blt _0233DD94
_0233DDB4:
	mov r1, #0xa
	add r0, sp, #0xc
	str r1, [sp]
	str r0, [sp, #4]
	mov r2, #1
	str r2, [sp, #8]
	ldr r0, _0233DE78 ; =ov02_0235AAD8
	mov r2, r5
	ldr r0, [r0, #4]
	mov r3, #2
	ldr r0, [r0, #0xc]
	bl Dwci_FntlDrawStringEx
	cmp r4, #0x10
	addle sp, sp, #0x30
	ldmleia sp!, {r3, r4, r5, r6, r7, pc}
	add r0, sp, #0xc
	mov r1, #0
	mov r2, #0x22
	bl MI_CpuFill8
	sub r3, r4, #0x10
	cmp r3, #0
	mov r7, #0
	ble _0233DE40
	ldr r0, _0233DE78 ; =ov02_0235AAD8
	ldr r4, [r0, #4]
	add r0, sp, #0xc
_0233DE1C:
	ldr r2, [r4]
	mov r1, r7, lsl #1
	add r2, r6, r2
	add r2, r7, r2
	ldrb r2, [r2, #0x10]
	add r7, r7, #1
	cmp r7, r3
	strh r2, [r0, r1]
	blt _0233DE1C
_0233DE40:
	mov r1, #0xa
	add r0, sp, #0xc
	str r1, [sp]
	str r0, [sp, #4]
	mov r2, #1
	str r2, [sp, #8]
	ldr r0, _0233DE78 ; =ov02_0235AAD8
	add r2, r5, #0xc
	ldr r0, [r0, #4]
	mov r3, #2
	ldr r0, [r0, #0xc]
	bl Dwci_FntlDrawStringEx
	add sp, sp, #0x30
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0233DE78: .word ov02_0235AAD8
	arm_func_end drawAp

	arm_func_start drapApObj
drapApObj: ; 0x0233DE7C
	stmdb sp!, {r4, lr}
	ldr r3, _0233DF04 ; =ov02_0235AAD8
	ldr lr, [r3, #4]
	ldrb r2, [lr, #0x51]
	cmp r0, r2
	ldmgeia sp!, {r4, pc}
	mov r2, #0x2a
	mul r2, r0, r2
	ldr r0, [lr]
	add r4, lr, r1, lsl #2
	add r0, r0, r2
	ldrb ip, [r0, #0x28]
	ldr r4, [r4, #0x10]
	mov r0, #0x400
	add ip, lr, ip, lsl #1
	ldrh lr, [r4, #4]
	rsb r0, r0, #0
	ldrh ip, [ip, #0x42]
	and lr, lr, r0
	orr ip, lr, ip
	strh ip, [r4, #4]
	ldr lr, [r3, #4]
	ldr r3, [lr]
	add ip, lr, r1, lsl #2
	add r1, r3, r2
	ldrh r1, [r1, #0x26]
	ldr r3, [ip, #0x24]
	add r1, lr, r1, lsl #1
	ldrh r2, [r3, #4]
	ldrh r1, [r1, #0x48]
	and r0, r2, r0
	orr r0, r0, r1
	strh r0, [r3, #4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_0233DF04: .word ov02_0235AAD8
	arm_func_end drapApObj

	arm_func_start SceneSetApList_SetOffset
SceneSetApList_SetOffset: ; 0x0233DF08
	stmdb sp!, {r4, r5, r6, lr}
	ldr r0, _0233DFBC ; =ov02_0235AAD8
	mov r1, #0x1c
	ldrh r0, [r0, #2]
	bl FX_ModS32
	ldr r1, _0233DFBC ; =ov02_0235AAD8
	rsb r0, r0, #0x36
	ldr r1, [r1, #4]
	mov r2, #0
	ldrb r1, [r1, #0x51]
	cmp r1, #5
	movgt r1, #5
	cmp r1, #0
	ble _0233DFA8
	ldr ip, _0233DFBC ; =ov02_0235AAD8
	ldr r3, _0233DFC0 ; =0xFE00FF00
_0233DF48:
	ldr r5, [ip, #4]
	sub r4, r0, #2
	add r5, r5, r2, lsl #2
	ldr r6, [r5, #0x10]
	add lr, r0, #1
	ldr r5, [r6]
	and r4, r4, #0xff
	and r5, r5, r3
	orr r4, r5, r4
	orr r4, r4, #0xb30000
	str r4, [r6]
	ldr r4, [ip, #4]
	and lr, lr, #0xff
	add r4, r4, r2, lsl #2
	ldr r5, [r4, #0x24]
	add r2, r2, #1
	ldr r4, [r5]
	cmp r2, r1
	and r4, r4, r3
	orr r4, r4, lr
	orr r4, r4, #0xd20000
	str r4, [r5]
	add r0, r0, #0x1c
	blt _0233DF48
_0233DFA8:
	ldr r0, _0233DFBC ; =ov02_0235AAD8
	mov r1, #1
	ldr r0, [r0, #4]
	strb r1, [r0, #0x56]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0233DFBC: .word ov02_0235AAD8
_0233DFC0: .word 0xFE00FF00
	arm_func_end SceneSetApList_SetOffset

	arm_func_start SceneSetApList_TaskUp
SceneSetApList_TaskUp: ; 0x0233DFC4
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	bl Dwci_SBlDisable
	bl DWCi_FOCUSlDelete
	ldr r0, _0233E07C ; =ov02_0235AAD8
	ldrh r1, [r0, #2]
	cmp r1, #4
	subhi r1, r1, #4
	movls r1, #0
	strh r1, [r0, #2]
	ldr r0, _0233E07C ; =ov02_0235AAD8
	mov r1, #0x1c
	ldrh r0, [r0, #2]
	bl FX_ModS32
	mov r5, r0
	cmp r5, #0x18
	bne _0233E010
	bl drawApInfo
	ldmia sp!, {r3, r4, r5, pc}
_0233E010:
	ble _0233E02C
	ldr r0, _0233E07C ; =ov02_0235AAD8
	rsb r1, r5, #0x1c
	ldrh r2, [r0, #2]
	mov r5, #0
	add r1, r2, r1
	strh r1, [r0, #2]
_0233E02C:
	bl SceneSetApList_SetOffset
	cmp r5, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, _0233E07C ; =ov02_0235AAD8
	ldr r1, [r0, #4]
	ldrh r2, [r0, #2]
	ldrb r0, [r1, #0x53]
	ldrh r1, [r1, #0x40]
	mul r0, r2, r0
	bl FX_DivS32
	bl Scrollbar_Disp__023472CC
	bl Dwci_SBlEnable
	bl SceneSetApList_DispFocus
	ldr r0, _0233E07C ; =ov02_0235AAD8
	mov r1, r4
	ldr r2, [r0, #4]
	mov r0, #0
	str r0, [r2, #0x38]
	bl Dwci_TsklDelete
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0233E07C: .word ov02_0235AAD8
	arm_func_end SceneSetApList_TaskUp

	arm_func_start SceneSetApList_TaskDown
SceneSetApList_TaskDown: ; 0x0233E080
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl Dwci_SBlDisable
	bl DWCi_FOCUSlDelete
	ldr r0, _0233E114 ; =ov02_0235AAD8
	mov r1, #0x1c
	ldrh r2, [r0, #2]
	add r2, r2, #4
	strh r2, [r0, #2]
	ldrh r0, [r0, #2]
	bl FX_ModS32
	cmp r0, #4
	blt _0233E0BC
	bl SceneSetApList_SetOffset
	ldmia sp!, {r4, pc}
_0233E0BC:
	ldr r1, _0233E114 ; =ov02_0235AAD8
	ldrh r2, [r1, #2]
	sub r0, r2, r0
	strh r0, [r1, #2]
	bl drawApInfo
	ldr r0, _0233E114 ; =ov02_0235AAD8
	ldr r1, [r0, #4]
	ldrh r2, [r0, #2]
	ldrb r0, [r1, #0x53]
	ldrh r1, [r1, #0x40]
	mul r0, r2, r0
	bl FX_DivS32
	bl Scrollbar_Disp__023472CC
	bl Dwci_SBlEnable
	bl SceneSetApList_DispFocus
	ldr r0, _0233E114 ; =ov02_0235AAD8
	mov r1, r4
	ldr r2, [r0, #4]
	mov r0, #0
	str r0, [r2, #0x38]
	bl Dwci_TsklDelete
	ldmia sp!, {r4, pc}
	.align 2, 0
_0233E114: .word ov02_0235AAD8
	arm_func_end SceneSetApList_TaskDown

	arm_func_start SceneSetApList_TaskVBlank
SceneSetApList_TaskVBlank: ; 0x0233E118
	stmdb sp!, {r3, lr}
	ldr r0, _0233E168 ; =ov02_0235AAD8
	ldr r1, [r0, #4]
	ldrb r1, [r1, #0x56]
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	ldrh r0, [r0, #2]
	mov r1, #0x1c
	bl FX_ModS32
	ldr r1, _0233E16C ; =0x01FF0000
	sub r0, r0, #0x32
	ldr r2, _0233E170 ; =0x04000010
	and r1, r1, r0, lsl #16
	str r1, [r2]
	ldr r0, _0233E168 ; =ov02_0235AAD8
	str r1, [r2, #8]
	ldr r0, [r0, #4]
	mov r1, #0
	strb r1, [r0, #0x56]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233E168: .word ov02_0235AAD8
_0233E16C: .word 0x01FF0000
_0233E170: .word 0x04000010
	arm_func_end SceneSetApList_TaskVBlank

	arm_func_start SceneSetApList_DispFocus
SceneSetApList_DispFocus: ; 0x0233E174
	stmdb sp!, {r3, lr}
	ldr r0, _0233E1B0 ; =ov02_0235AAD8
	ldr r1, _0233E1B4 ; =SceneSetApList_R_FOCUS
	ldrb r2, [r0]
	ldr r3, _0233E1B8 ; =ov02_02352A02
	mov ip, r2, lsl #3
	cmp r2, #4
	ldr r2, _0233E1BC ; =ov02_02352A04
	movlo r0, #2
	ldrh r1, [r1, ip]
	ldrh r2, [r2, ip]
	ldrh r3, [r3, ip]
	movhs r0, #3
	bl DWCi_FOCUSlDisp
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233E1B0: .word ov02_0235AAD8
_0233E1B4: .word SceneSetApList_R_FOCUS
_0233E1B8: .word ov02_02352A02
_0233E1BC: .word ov02_02352A04
	arm_func_end SceneSetApList_DispFocus

	arm_func_start SceneSetApList_MoveFocus
SceneSetApList_MoveFocus: ; 0x0233E1C0
	stmdb sp!, {r4, lr}
	ldr r1, _0233E304 ; =ov02_0235AAD8
	mov r4, #1
	ldrb r3, [r1]
	cmp r3, #4
	addls pc, pc, r3, lsl #2
	b _0233E2BC
_0233E1DC: ; jump table
	b _0233E1F0 ; case 0
	b _0233E254 ; case 1
	b _0233E254 ; case 2
	b _0233E280 ; case 3
	b _0233E298 ; case 4
_0233E1F0:
	cmp r0, #1
	bne _0233E238
	ldrh r0, [r1, #2]
	cmp r0, #0
	moveq r0, #4
	streqb r0, [r1]
	beq _0233E2BC
	mov r0, #0x13
	bl Dwci_SndlPlay
	mov r0, #0
	ldr r1, _0233E308 ; =SceneSetApList_TaskUp
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _0233E304 ; =ov02_0235AAD8
	ldr r1, [r1, #4]
	str r0, [r1, #0x38]
	ldmia sp!, {r4, pc}
_0233E238:
	ldr r0, [r1, #4]
	ldrb r0, [r0, #0x51]
	cmp r0, #1
	addhi r0, r3, #1
	strhib r0, [r1]
	movls r4, #0
	b _0233E2BC
_0233E254:
	cmp r0, #1
	subeq r0, r3, #1
	streqb r0, [r1]
	beq _0233E2BC
	ldr r2, [r1, #4]
	add r0, r3, #1
	ldrb r2, [r2, #0x51]
	cmp r2, r0
	strgtb r0, [r1]
	movle r4, #0
	b _0233E2BC
_0233E280:
	cmp r0, #1
	subeq r0, r3, #1
	streqb r0, [r1]
	beq _0233E2BC
	bl scrollDown
	ldmia sp!, {r4, pc}
_0233E298:
	cmp r0, #1
	moveq r4, #0
	beq _0233E2BC
	mov r0, #0
	strh r0, [r1, #2]
	strb r0, [r1]
	bl drawApInfo
	mov r0, #0
	bl Scrollbar_Disp__023472CC
_0233E2BC:
	cmp r4, #0
	bne _0233E2F4
	ldr r0, _0233E304 ; =ov02_0235AAD8
	ldr r0, [r0, #4]
	ldrb r0, [r0, #0x59]
	cmp r0, #0
	ldmneia sp!, {r4, pc}
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _0233E304 ; =ov02_0235AAD8
	mov r1, #1
	ldr r0, [r0, #4]
	strb r1, [r0, #0x59]
	ldmia sp!, {r4, pc}
_0233E2F4:
	mov r0, #8
	bl Dwci_SndlPlay
	bl SceneSetApList_DispFocus
	ldmia sp!, {r4, pc}
	.align 2, 0
_0233E304: .word ov02_0235AAD8
_0233E308: .word SceneSetApList_TaskUp
	arm_func_end SceneSetApList_MoveFocus

	arm_func_start scrollUp
scrollUp: ; 0x0233E30C
	stmdb sp!, {r3, lr}
	ldr r0, _0233E378 ; =ov02_0235AAD8
	ldrh r1, [r0, #2]
	cmp r1, #0
	bne _0233E34C
	ldr r0, [r0, #4]
	ldrb r0, [r0, #0x59]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _0233E378 ; =ov02_0235AAD8
	mov r1, #1
	ldr r0, [r0, #4]
	strb r1, [r0, #0x59]
	ldmia sp!, {r3, pc}
_0233E34C:
	mov r0, #0x13
	bl Dwci_SndlPlay
	mov r0, #0
	ldr r1, _0233E37C ; =SceneSetApList_TaskUp
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _0233E378 ; =ov02_0235AAD8
	ldr r1, [r1, #4]
	str r0, [r1, #0x38]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233E378: .word ov02_0235AAD8
_0233E37C: .word SceneSetApList_TaskUp
	arm_func_end scrollUp

	arm_func_start scrollDown
scrollDown: ; 0x0233E380
	stmdb sp!, {r3, lr}
	ldr r0, _0233E3FC ; =ov02_0235AAD8
	ldr r2, [r0, #4]
	ldrh r1, [r0, #2]
	ldrh r0, [r2, #0x40]
	cmp r1, r0
	beq _0233E3A8
	ldrb r0, [r2, #0x51]
	cmp r0, #4
	bhi _0233E3D0
_0233E3A8:
	ldrb r0, [r2, #0x59]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _0233E3FC ; =ov02_0235AAD8
	mov r1, #1
	ldr r0, [r0, #4]
	strb r1, [r0, #0x59]
	ldmia sp!, {r3, pc}
_0233E3D0:
	mov r0, #0x13
	bl Dwci_SndlPlay
	mov r0, #0
	ldr r1, _0233E400 ; =SceneSetApList_TaskDown
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _0233E3FC ; =ov02_0235AAD8
	ldr r1, [r1, #4]
	str r0, [r1, #0x38]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233E3FC: .word ov02_0235AAD8
_0233E400: .word SceneSetApList_TaskDown
	arm_func_end scrollDown

	arm_func_start SceneSetApList_DispPushButton
SceneSetApList_DispPushButton: ; 0x0233E404
	stmdb sp!, {r3, lr}
	ldr r1, _0233E42C ; =ov02_023529A8
	ldr r0, _0233E430 ; =ov02_0235AAD8
	ldrb r1, [r1]
	ldr r0, [r0, #4]
	ldr r0, [r0, #8]
	mov r2, r1
	strb r1, [sp]
	bl Dwci_ScreenlCopyPalette
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233E42C: .word ov02_023529A8
_0233E430: .word ov02_0235AAD8
	arm_func_end SceneSetApList_DispPushButton

	arm_func_start SceneSetApList_ProcError
SceneSetApList_ProcError: ; 0x0233E434
	stmdb sp!, {r3, lr}
	bl Dwci_WinlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl Dwci_SndlPlay
	bl Dwci_WinlEnd
	ldr r0, _0233E45C ; =SceneSetApList_ProcError1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233E45C: .word SceneSetApList_ProcError1
	arm_func_end SceneSetApList_ProcError

	arm_func_start SceneSetApList_ProcError1
SceneSetApList_ProcError1: ; 0x0233E460
	stmdb sp!, {r3, lr}
	bl Dwci_WinlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_BtnlEnable
	bl Dwci_SBlEnable
	ldr r0, _0233E484 ; =SceneSetApList_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233E484: .word SceneSetApList_ProcScene
	arm_func_end SceneSetApList_ProcError1
