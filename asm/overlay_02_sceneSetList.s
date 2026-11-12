	.include "asm/macros.inc"
	.include "overlay_02_sceneSetList.inc"

	.text

	arm_func_start Dwci_SceneSetList
Dwci_SceneSetList: ; 0x023402CC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #4
	bl Dwci_SettignlGet
	mov r4, r0
	mov r0, #0x48
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	ldr r1, _023404B0 ; =ov02_0235AAEC
	mov r2, #0xc
	str r0, [r1, #8]
	ldrb r3, [r4, #0xf6]
	strb r3, [r0, #0x43]
	ldr r0, [r1, #8]
	strb r2, [r0, #0x42]
	bl CalcParam
	bl SceneSetList_InitGraphics
	ldr r0, _023404B0 ; =ov02_0235AAEC
	ldrb r0, [r0, #1]
	cmp r0, #0
	bne _0234033C
	bl Dwci_Language__0233961C
	ldr r1, _023404B4 ; =ov02_02352BB0
	ldrb r2, [r4, #0xf4]
	ldrsb r1, [r1, r0]
	mov r0, #0x30
	add r2, r2, #1
	bl DWCi_COMMENTlDispEx
	b _0234034C
_0234033C:
	mov r0, #0x45
	sub r1, r0, #0x46
	mov r2, #0
	bl DWCi_COMMENTlDispEx
_0234034C:
	mov r0, #1
	bl Dwci_CmnlStep
	bl Dwci_HLlLoadList
	ldr r0, _023404B0 ; =ov02_0235AAEC
	mov r1, #0x37
	ldrh r3, [r0, #4]
	ldr r2, _023404B8 ; =0xE1FC780F
	mov r0, #2
	mul r5, r3, r1
	smull r1, r3, r2, r5
	add r3, r5, r3
	mov r1, r5, lsr #0x1f
	add r3, r1, r3, asr #7
	str r3, [sp]
	mov r1, #0x55
	mov r2, #0xf1
	mov r3, #0x41
	bl Dwci_SBlInit
	mov r0, #0
	mov r1, #1
	bl Dwci_FntlFormBgEx
	ldr r6, _023404B0 ; =ov02_0235AAEC
	mov r5, #0
	ldr r1, [r6, #8]
	mov r8, r5
	str r0, [r1, #0x14]
	mov r7, #0x29
_023403B8:
	mov r0, r8
	mov r1, r7
	bl Dwci_CeinlSetExObj
	ldr r1, [r6, #8]
	add r1, r1, r5, lsl #2
	add r5, r5, #1
	str r0, [r1, #0x18]
	cmp r5, #7
	blt _023403B8
	ldrb r0, [r4, #0xe7]
	cmp r0, #1
	beq _023403F4
	cmp r0, #2
	beq _02340428
	b _02340458
_023403F4:
	mov r0, #0
	mov r1, #0x50
	bl Dwci_CeinlSetExObj
	ldr r1, _023404B0 ; =ov02_0235AAEC
	ldr r2, [r1, #8]
	str r0, [r2, #0x34]
	ldr r0, [r1, #8]
	ldr r1, [r0, #0x34]
	ldrh r0, [r1, #4]
	bic r0, r0, #0xc00
	orr r0, r0, #0xc00
	strh r0, [r1, #4]
	b _02340458
_02340428:
	mov r0, #0
	mov r1, #0x51
	bl Dwci_CeinlSetExObj
	ldr r1, _023404B0 ; =ov02_0235AAEC
	ldr r2, [r1, #8]
	str r0, [r2, #0x34]
	ldr r0, [r1, #8]
	ldr r1, [r0, #0x34]
	ldrh r0, [r1, #4]
	bic r0, r0, #0xc00
	orr r0, r0, #0xc00
	strh r0, [r1, #4]
_02340458:
	ldr r1, _023404BC ; =SceneSetList_TaskVBlank
	mov r0, #1
	mov r2, #0
	mov r3, #0x6e
	bl Dwci_TsklForm
	ldr r2, _023404B0 ; =ov02_0235AAEC
	ldr r1, _023404C0 ; =SceneSetList_TaskPushCount
	ldr r2, [r2, #8]
	mov r3, #0x78
	str r0, [r2, #0x3c]
	mov r0, #0
	mov r2, r0
	bl Dwci_TsklForm
	ldr r1, _023404B0 ; =ov02_0235AAEC
	ldr r1, [r1, #8]
	str r0, [r1]
	bl SceneSetList_DrawWindow
	bl SceneSetList_DispFocus
	ldr r0, _023404C4 ; =SceneSetList_ProcInit
	bl Dwci_ChangeScene
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_023404B0: .word ov02_0235AAEC
_023404B4: .word ov02_02352BB0
_023404B8: .word 0xE1FC780F
_023404BC: .word SceneSetList_TaskVBlank
_023404C0: .word SceneSetList_TaskPushCount
_023404C4: .word SceneSetList_ProcInit
	arm_func_end Dwci_SceneSetList

	arm_func_start SceneSetList_InitGraphics
SceneSetList_InitGraphics: ; 0x023404C8
	stmdb sp!, {lr}
	sub sp, sp, #0x44
	ldr r3, _0234069C ; =ov02_02352B4F
	add ip, sp, #0x2b
	mov r2, #0xb
_023404DC:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	subs r2, r2, #1
	bne _023404DC
	ldrb r0, [r3]
	ldr r3, _023406A0 ; =ov02_02352B24
	add lr, sp, #0x16
	strb r0, [ip]
	mov r2, #0xa
_02340510:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [lr]
	strb r0, [lr, #1]
	add lr, lr, #2
	subs r2, r2, #1
	bne _02340510
	ldrb r0, [r3]
	ldr ip, _023406A4 ; =ov02_02352B39
	add r3, sp, #0
	strb r0, [lr]
	mov r2, #0xb
_02340544:
	ldrb r1, [ip]
	ldrb r0, [ip, #1]
	add ip, ip, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _02340544
	ldr r3, _023406A8 ; =0x0400000C
	ldr r0, _023406AC ; =ov02_02353A00
	ldrh r2, [r3]
	ldr r1, _023406B0 ; =GX_LoadOBJPltt
	and r2, r2, #0x43
	orr r2, r2, #0x218
	orr r2, r2, #0xc00
	strh r2, [r3]
	bl Dwci_CmnlLoadResource
	ldr r0, _023406B4 ; =ov02_02353A14
	ldr r1, _023406B8 ; =GX_LoadBG3Char
	bl Dwci_CmnlLoadResource
	ldr r0, _023406BC ; =ov02_02353A2C
	ldr r1, _023406C0 ; =GX_LoadBG2Char
	bl Dwci_CmnlLoadResource
	ldr r1, _023406C4 ; =GX_LoadBGPltt
	add r0, sp, #0x16
	bl Dwci_CmnlLoadResource
	ldr r0, _023406C8 ; =ov02_02353A44
	ldr r1, _023406CC ; =GX_LoadBG3Scr
	bl Dwci_CmnlLoadResource
	add r0, sp, #0x2b
	bl Dwci_Char
	mov r1, #0
	mov r2, #4
	bl Dwci_ArclReadEx
	ldr r1, _023406D0 ; =ov02_0235AAEC
	ldr r2, [r1, #8]
	str r0, [r2, #8]
	ldr r0, [r1, #8]
	ldr r0, [r0, #8]
	bl Dwci_ScreenlInit
	bl Dwci_ScreenlRenew
	add r0, sp, #0x16
	bl Dwci_Char
	mov r1, #0
	mov r2, #4
	bl Dwci_ArclReadEx
	ldr r1, _023406D0 ; =ov02_0235AAEC
	ldr r1, [r1, #8]
	str r0, [r1, #0xc]
	add r0, sp, #0
	bl Dwci_Char
	mov r1, #0
	mov r2, #4
	bl Dwci_ArclReadEx
	ldr r1, _023406D0 ; =ov02_0235AAEC
	ldr r2, _023406D4 ; =0x04001008
	ldr r1, [r1, #8]
	str r0, [r1, #0x10]
	ldrh r0, [r2]
	bic r0, r0, #3
	orr r0, r0, #3
	strh r0, [r2]
	ldrh r0, [r2, #2]
	bic r0, r0, #3
	orr r0, r0, #3
	strh r0, [r2, #2]
	sub r2, r2, #0x1000
	ldrh r0, [r2]
	ldr r1, _023406D8 ; =0x0400000A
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
	add sp, sp, #0x44
	ldmia sp!, {pc}
	.align 2, 0
_0234069C: .word ov02_02352B4F
_023406A0: .word ov02_02352B24
_023406A4: .word ov02_02352B39
_023406A8: .word 0x0400000C
_023406AC: .word ov02_02353A00
_023406B0: .word GX_LoadOBJPltt
_023406B4: .word ov02_02353A14
_023406B8: .word GX_LoadBG3Char
_023406BC: .word ov02_02353A2C
_023406C0: .word GX_LoadBG2Char
_023406C4: .word GX_LoadBGPltt
_023406C8: .word ov02_02353A44
_023406CC: .word GX_LoadBG3Scr
_023406D0: .word ov02_0235AAEC
_023406D4: .word 0x04001008
_023406D8: .word 0x0400000A
	arm_func_end SceneSetList_InitGraphics

	arm_func_start CalcParam
CalcParam: ; 0x023406DC
	stmdb sp!, {r3, lr}
	bl Dwci_SettignlGet
	add r1, sp, #0
	mov r0, #0
	bl Dwci_GetParam2
	ldr r0, [sp]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02340714 ; =ov02_0235AAEC
	mov r1, #0
	strh r1, [r0, #4]
	strb r1, [r0]
	strb r1, [r0, #2]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02340714: .word ov02_0235AAEC
	arm_func_end CalcParam

	arm_func_start SceneSetList_ProcInit
SceneSetList_ProcInit: ; 0x02340718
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
	ldr r0, _02340768 ; =SceneSetList_ProcInit1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02340768: .word SceneSetList_ProcInit1
	arm_func_end SceneSetList_ProcInit

	arm_func_start SceneSetList_ProcInit1
SceneSetList_ProcInit1: ; 0x0234076C
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0234079C ; =SceneSetList_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234079C: .word SceneSetList_ProcScene
	arm_func_end SceneSetList_ProcInit1

	arm_func_start SceneSetList_ProcScene
SceneSetList_ProcScene: ; 0x023407A0
	stmdb sp!, {r3, lr}
	bl SceneSetList_Input
	bl SceneSetList_Draw
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetList_ProcScene

	arm_func_start SceneSetList_Input
SceneSetList_Input: ; 0x023407B0
	stmdb sp!, {r3, lr}
	ldr r0, _02340A20 ; =ov02_0235AAEC
	ldr r1, [r0, #8]
	ldr r0, [r1, #0x38]
	cmp r0, #0
	ldreqb r0, [r1, #0x45]
	cmpeq r0, #0
	ldmneia sp!, {r3, pc}
	bl InputWinButton
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #1
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	beq _023407FC
	ldr r0, _02340A20 ; =ov02_0235AAEC
	ldrb r0, [r0]
	bl PushWinButton
	ldmia sp!, {r3, pc}
_023407FC:
	mov r0, #2
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	beq _02340830
	mov r0, #7
	bl Dwci_SndlPlay
	ldr r1, _02340A20 ; =ov02_0235AAEC
	ldr r0, _02340A24 ; =SceneSetList_EndScene
	ldr r1, [r1, #8]
	mov r2, #0xd
	strb r2, [r1, #0x40]
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_02340830:
	mov r0, #0x200
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _023408A8
	ldr r0, _02340A20 ; =ov02_0235AAEC
	ldrh r1, [r0, #4]
	cmp r1, #0x91
	bne _0234087C
	ldr r0, [r0, #8]
	ldrb r0, [r0, #0x47]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _02340A20 ; =ov02_0235AAEC
	mov r1, #1
	ldr r0, [r0, #8]
	strb r1, [r0, #0x47]
	ldmia sp!, {r3, pc}
_0234087C:
	mov r0, #0x13
	bl Dwci_SndlPlay
	mov r0, #0
	ldr r1, _02340A28 ; =SceneSetList_TaskDown
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _02340A20 ; =ov02_0235AAEC
	ldr r1, [r1, #8]
	str r0, [r1, #0x38]
	ldmia sp!, {r3, pc}
_023408A8:
	mov r0, #0x200
	bl Dwci_IptlCheckRelease
	cmp r0, #0
	beq _023408CC
	ldr r0, _02340A20 ; =ov02_0235AAEC
	mov r1, #0
	ldr r0, [r0, #8]
	strb r1, [r0, #0x47]
	ldmia sp!, {r3, pc}
_023408CC:
	mov r0, #0x100
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _02340944
	ldr r0, _02340A20 ; =ov02_0235AAEC
	ldrh r1, [r0, #4]
	cmp r1, #0
	bne _02340918
	ldr r0, [r0, #8]
	ldrb r0, [r0, #0x47]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _02340A20 ; =ov02_0235AAEC
	mov r1, #1
	ldr r0, [r0, #8]
	strb r1, [r0, #0x47]
	ldmia sp!, {r3, pc}
_02340918:
	mov r0, #0x13
	bl Dwci_SndlPlay
	mov r0, #0
	ldr r1, _02340A2C ; =SceneSetList_TaskUp
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _02340A20 ; =ov02_0235AAEC
	ldr r1, [r1, #8]
	str r0, [r1, #0x38]
	ldmia sp!, {r3, pc}
_02340944:
	mov r0, #0x100
	bl Dwci_IptlCheckRelease
	cmp r0, #0
	beq _02340968
	ldr r0, _02340A20 ; =ov02_0235AAEC
	mov r1, #0
	ldr r0, [r0, #8]
	strb r1, [r0, #0x47]
	ldmia sp!, {r3, pc}
_02340968:
	mov r0, #0x40
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _02340984
	mov r0, #1
	bl SceneSetList_MoveFocus
	ldmia sp!, {r3, pc}
_02340984:
	mov r0, #0x40
	bl Dwci_IptlCheckRelease
	cmp r0, #0
	beq _023409A8
	ldr r0, _02340A20 ; =ov02_0235AAEC
	mov r1, #0
	ldr r0, [r0, #8]
	strb r1, [r0, #0x47]
	ldmia sp!, {r3, pc}
_023409A8:
	mov r0, #0x80
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _023409C4
	mov r0, #3
	bl SceneSetList_MoveFocus
	ldmia sp!, {r3, pc}
_023409C4:
	mov r0, #0x80
	bl Dwci_IptlCheckRelease
	cmp r0, #0
	beq _023409E8
	ldr r0, _02340A20 ; =ov02_0235AAEC
	mov r1, #0
	ldr r0, [r0, #8]
	strb r1, [r0, #0x47]
	ldmia sp!, {r3, pc}
_023409E8:
	mov r0, #0x20
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _02340A04
	mov r0, #0
	bl SceneSetList_MoveFocus
	ldmia sp!, {r3, pc}
_02340A04:
	mov r0, #0x10
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #2
	bl SceneSetList_MoveFocus
	ldmia sp!, {r3, pc}
	.align 2, 0
_02340A20: .word ov02_0235AAEC
_02340A24: .word SceneSetList_EndScene
_02340A28: .word SceneSetList_TaskDown
_02340A2C: .word SceneSetList_TaskUp
	arm_func_end SceneSetList_Input

	arm_func_start InputWinButton
InputWinButton: ; 0x02340A30
	stmdb sp!, {r4, lr}
	bl Dwci_SettignlGet
	bl SceneSetList_IsPush
	mov r4, r0
	cmp r4, #0xe
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	bl SceneSetList_IsEnablePush
	cmp r0, #0
	bne _02340A68
	mov r0, #9
	bl Dwci_SndlPlay
	mov r0, #1
	ldmia sp!, {r4, pc}
_02340A68:
	mov r0, r4
	bl SceneSetList_ApplyForcus1
	cmp r4, #8
	addls pc, pc, r4, lsl #2
	b _02340AA4
_02340A7C: ; jump table
	b _02340AA4 ; case 0
	b _02340AA4 ; case 1
	b _02340AA0 ; case 2
	b _02340AA0 ; case 3
	b _02340AA4 ; case 4
	b _02340AA4 ; case 5
	b _02340AA4 ; case 6
	b _02340AA0 ; case 7
	b _02340AA0 ; case 8
_02340AA0:
	bl SceneSetList_PushButtonYesNo
_02340AA4:
	mov r0, r4
	bl PushWinButton
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end InputWinButton

	arm_func_start PushWinButton
PushWinButton: ; 0x02340AB4
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	bl SceneSetList_IsEnablePush
	cmp r0, #0
	bne _02340ADC
	mov r0, #9
	bl Dwci_SndlPlay
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_02340ADC:
	cmp r4, #8
	addls pc, pc, r4, lsl #2
	b _02340B54
_02340AE8: ; jump table
	b _02340B54 ; case 0
	b _02340B54 ; case 1
	b _02340B0C ; case 2
	b _02340B0C ; case 3
	b _02340B54 ; case 4
	b _02340B54 ; case 5
	b _02340B54 ; case 6
	b _02340B30 ; case 7
	b _02340B30 ; case 8
_02340B0C:
	mov r0, #6
	bl Dwci_SndlPlay
	sub r0, r4, #2
	teq r0, #1
	movne r0, #1
	moveq r0, #0
	bl SceneSetList_PushIpAuto
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_02340B30:
	mov r0, #6
	bl Dwci_SndlPlay
	sub r0, r4, #7
	teq r0, #1
	movne r0, #1
	moveq r0, #0
	bl SceneSetList_PushDnsAuto
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_02340B54:
	ldr r0, _02340C24 ; =ov02_0235AAEC
	sub r1, r4, #0xb
	ldr r0, [r0, #8]
	cmp r1, #1
	strb r4, [r0, #0x40]
	bhi _02340BD0
	bl SceneSetList_DispPushButton
	bl SceneSetList_IsCorrect
	cmp r0, #0
	bne _02340BB0
	mov r0, #9
	bl Dwci_SndlPlay
	mov r1, #1
	mov ip, #0
	mov r2, r1
	sub r3, r1, #2
	mov r0, #6
	str ip, [sp]
	bl Dwci_WinlInitEx
	ldr r0, _02340C28 ; =SceneSetList_ProcError
	bl Dwci_ChangeScene
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_02340BB0:
	cmp r4, #0xb
	bne _02340BC4
	mov r0, #6
	bl Dwci_SndlPlay
	b _02340C10
_02340BC4:
	mov r0, #0xe
	bl Dwci_SndlPlay
	b _02340C10
_02340BD0:
	cmp r4, #0xd
	bne _02340BE8
	bl SceneSetList_DispPushButton
	mov r0, #7
	bl Dwci_SndlPlay
	b _02340C10
_02340BE8:
	mov r0, #6
	bl Dwci_SndlPlay
	ldr r0, _02340C2C ; =ov02_02352BD0
	ldrb r0, [r0, r4]
	bl SceneSetList_CalcColumnIdx
	mov r2, r0
	mov r0, #0
	mov r1, #1
	bl SceneSetList_DispObj
	bl SceneSetList_SetOffset
_02340C10:
	bl Dwci_SBlDisable
	ldr r0, _02340C30 ; =SceneSetList_EndScene
	bl Dwci_ChangeScene
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_02340C24: .word ov02_0235AAEC
_02340C28: .word SceneSetList_ProcError
_02340C2C: .word ov02_02352BD0
_02340C30: .word SceneSetList_EndScene
	arm_func_end PushWinButton

	arm_func_start SceneSetList_PushIpAuto
SceneSetList_PushIpAuto: ; 0x02340C34
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	bl Dwci_SettignlGet
	ldrb r1, [r0, #0xf5]
	cmp r1, r4
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r4, #0
	beq _02340C70
	ldr r0, _02340C9C ; =ov02_0235AAEC
	ldr r0, [r0, #8]
	ldrb r0, [r0, #0x43]
	cmp r0, #0
	movne r5, #1
	moveq r5, #0
	b _02340C84
_02340C70:
	ldr r1, _02340C9C ; =ov02_0235AAEC
	ldrb r2, [r0, #0xf6]
	ldr r0, [r1, #8]
	mov r5, #0
	strb r2, [r0, #0x43]
_02340C84:
	mov r0, r4
	bl Dwci_SettinglSetIpAuto
	mov r0, r5
	bl Dwci_SettinglSetDnsAuto
	bl SceneSetList_DrawWindow
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02340C9C: .word ov02_0235AAEC
	arm_func_end SceneSetList_PushIpAuto

	arm_func_start SceneSetList_PushDnsAuto
SceneSetList_PushDnsAuto: ; 0x02340CA0
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl Dwci_SettignlGet
	ldrb r0, [r0, #0xf6]
	cmp r0, r4
	ldmeqia sp!, {r4, pc}
	ldr r1, _02340CD4 ; =ov02_0235AAEC
	mov r0, r4
	ldr r1, [r1, #8]
	strb r4, [r1, #0x43]
	bl Dwci_SettinglSetDnsAuto
	bl SceneSetList_DrawWindow
	ldmia sp!, {r4, pc}
	.align 2, 0
_02340CD4: .word ov02_0235AAEC
	arm_func_end SceneSetList_PushDnsAuto

	arm_func_start SceneSetList_Draw
SceneSetList_Draw: ; 0x02340CD8
	stmdb sp!, {r3, lr}
	ldr r0, _02340F24 ; =ov02_0235AAEC
	ldr r1, [r0, #8]
	ldr r0, [r1, #0x38]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldrb r0, [r1, #0x41]
	cmp r0, #0
	subne r0, r0, #1
	strneb r0, [r1, #0x41]
	bl Dwci_SBlGetState
	cmp r0, #7
	addls pc, pc, r0, lsl #2
	ldmia sp!, {r3, pc}
_02340D10: ; jump table
	ldmia sp!, {r3, pc} ; case 0
	b _02340D30 ; case 1
	b _02340D44 ; case 2
	b _02340D98 ; case 3
	b _02340E40 ; case 4
	b _02340F10 ; case 5
	b _02340EA8 ; case 6
	b _02340F10 ; case 7
_02340D30:
	ldr r0, _02340F24 ; =ov02_0235AAEC
	mov r1, #1
	ldr r0, [r0, #8]
	strb r1, [r0, #0x45]
	ldmia sp!, {r3, pc}
_02340D44:
	ldr r0, _02340F24 ; =ov02_0235AAEC
	ldr r0, [r0, #8]
	ldrb r0, [r0, #0x41]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_FOCUSlDelete
	bl Dwci_SBlGet
	mov r1, #0x91
	mul r1, r0, r1
	ldr r2, _02340F28 ; =0x094F2095
	mov r0, r1, lsr #0x1f
	smull r1, r3, r2, r1
	ldr r1, _02340F24 ; =ov02_0235AAEC
	add r3, r0, r3, asr #1
	strh r3, [r1, #4]
	bl SceneSetList_DrawWindow
	ldr r0, _02340F24 ; =ov02_0235AAEC
	mov r1, #4
	ldr r0, [r0, #8]
	strb r1, [r0, #0x41]
	ldmia sp!, {r3, pc}
_02340D98:
	ldr r0, _02340F24 ; =ov02_0235AAEC
	mov r1, #0
	ldr r0, [r0, #8]
	strb r1, [r0, #0x45]
	bl Dwci_SBlGet
	mov r1, #0x91
	mul r1, r0, r1
	ldr r2, _02340F28 ; =0x094F2095
	mov r0, r1, lsr #0x1f
	smull r1, r3, r2, r1
	ldr r1, _02340F24 ; =ov02_0235AAEC
	add r3, r0, r3, asr #1
	mov r0, #0x13
	strh r3, [r1, #4]
	bl Dwci_SndlPlay
	bl SceneSetList_DrawWindow
	ldr r0, _02340F24 ; =ov02_0235AAEC
	mov r1, #0x1d
	ldrh r0, [r0, #4]
	bl FX_ModS32
	cmp r0, #0
	bne _02340DF8
	bl SceneSetList_ApplyForcus
	ldmia sp!, {r3, pc}
_02340DF8:
	cmp r0, #0x10
	mov r0, #0
	mov r3, #0x78
	bge _02340E24
	ldr r1, _02340F2C ; =SceneSetList_TaskUp
	mov r2, r0
	bl Dwci_TsklForm
	ldr r1, _02340F24 ; =ov02_0235AAEC
	ldr r1, [r1, #8]
	str r0, [r1, #0x38]
	ldmia sp!, {r3, pc}
_02340E24:
	ldr r1, _02340F30 ; =SceneSetList_TaskDown
	mov r2, r0
	bl Dwci_TsklForm
	ldr r1, _02340F24 ; =ov02_0235AAEC
	ldr r1, [r1, #8]
	str r0, [r1, #0x38]
	ldmia sp!, {r3, pc}
_02340E40:
	ldr r0, _02340F24 ; =ov02_0235AAEC
	ldrh r1, [r0, #4]
	cmp r1, #0
	bne _02340E7C
	ldr r0, [r0, #8]
	ldrb r0, [r0, #0x46]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _02340F24 ; =ov02_0235AAEC
	mov r1, #1
	ldr r0, [r0, #8]
	strb r1, [r0, #0x46]
	ldmia sp!, {r3, pc}
_02340E7C:
	mov r0, #0x13
	bl Dwci_SndlPlay
	mov r0, #0
	ldr r1, _02340F2C ; =SceneSetList_TaskUp
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _02340F24 ; =ov02_0235AAEC
	ldr r1, [r1, #8]
	str r0, [r1, #0x38]
	ldmia sp!, {r3, pc}
_02340EA8:
	ldr r0, _02340F24 ; =ov02_0235AAEC
	ldrh r1, [r0, #4]
	cmp r1, #0x91
	bne _02340EE4
	ldr r0, [r0, #8]
	ldrb r0, [r0, #0x46]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _02340F24 ; =ov02_0235AAEC
	mov r1, #1
	ldr r0, [r0, #8]
	strb r1, [r0, #0x46]
	ldmia sp!, {r3, pc}
_02340EE4:
	mov r0, #0x13
	bl Dwci_SndlPlay
	mov r0, #0
	ldr r1, _02340F30 ; =SceneSetList_TaskDown
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _02340F24 ; =ov02_0235AAEC
	ldr r1, [r1, #8]
	str r0, [r1, #0x38]
	ldmia sp!, {r3, pc}
_02340F10:
	ldr r0, _02340F24 ; =ov02_0235AAEC
	mov r1, #0
	ldr r0, [r0, #8]
	strb r1, [r0, #0x46]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02340F24: .word ov02_0235AAEC
_02340F28: .word 0x094F2095
_02340F2C: .word SceneSetList_TaskUp
_02340F30: .word SceneSetList_TaskDown
	arm_func_end SceneSetList_Draw

	arm_func_start SceneSetList_EndScene
SceneSetList_EndScene: ; 0x02340F34
	stmdb sp!, {r3, lr}
	bl Dwci_SBlDisable
	mov r0, #8
	bl Dwci_EfflWait
	ldr r0, _02340F50 ; =SceneSetList_EndScene1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02340F50: .word SceneSetList_EndScene1
	arm_func_end SceneSetList_EndScene

	arm_func_start SceneSetList_EndScene1
SceneSetList_EndScene1: ; 0x02340F54
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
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
	ldr r0, _02340F9C ; =SceneSetList_EndScene2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02340F9C: .word SceneSetList_EndScene2
	arm_func_end SceneSetList_EndScene1

	arm_func_start SceneSetList_EndScene2
SceneSetList_EndScene2: ; 0x02340FA0
	stmdb sp!, {r3, r4, r5, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, _02341268 ; =ov02_0235AAEC
	mov r0, #0
	ldr r1, [r1, #8]
	ldr r1, [r1]
	bl Dwci_TsklDeleteEx
	ldr r1, _02341268 ; =ov02_0235AAEC
	mov r0, #1
	ldr r1, [r1, #8]
	ldr r1, [r1, #0x3c]
	bl Dwci_TsklDeleteEx
	ldr r4, _02341268 ; =ov02_0235AAEC
	mov r5, #0
_02340FF4:
	ldr r0, [r4, #8]
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0x18]
	bl DWCi_OBJlDelete
	add r5, r5, #1
	cmp r5, #7
	blt _02340FF4
	ldr r0, _02341268 ; =ov02_0235AAEC
	ldr r0, [r0, #8]
	ldr r0, [r0, #0x34]
	cmp r0, #0
	beq _02341028
	bl DWCi_OBJlDelete
_02341028:
	bl Dwci_SBlEnd
	mov r0, #0
	bl Dwci_FntlDeleteBgLcd
	bl DWCi_FOCUSlDelete
	ldr r0, _02341268 ; =ov02_0235AAEC
	ldr r0, [r0, #8]
	ldrb r0, [r0, #0x40]
	cmp r0, #0xc
	beq _02341050
	bl DWCi_COMMENTlDelete
_02341050:
	bl Dwci_ScreenlEnd
	ldr r0, _02341268 ; =ov02_0235AAEC
	ldr r0, [r0, #8]
	ldr r0, [r0, #8]
	bl Dwci_ArclRelease
	ldr r4, _02341268 ; =ov02_0235AAEC
	mov r5, #0
_0234106C:
	ldr r0, [r4, #8]
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0xc]
	bl Dwci_ArclRelease
	add r5, r5, #1
	cmp r5, #2
	blt _0234106C
	ldr r0, _0234126C ; =ov02_02353A58
	ldr r1, _02341270 ; =GX_LoadOBJPltt
	bl Dwci_CmnlLoadResource
	mov r0, #1
	mov r1, r0
	bl Dwci_GXlInvisible
	mov r0, #0
	mov r1, #0x1d
	bl Dwci_GXlInvisible
	ldr r0, _02341274 ; =0x04000010
	mov r1, #0
	str r1, [r0]
	sub r3, r0, #4
	str r1, [r0, #8]
	ldrh r0, [r3]
	ldr r2, _02341268 ; =ov02_0235AAEC
	and r0, r0, #0x43
	orr r0, r0, #0xe10
	strh r0, [r3]
	ldr r0, [r2, #8]
	ldrb r0, [r0, #0x40]
	cmp r0, #0xd
	addls pc, pc, r0, lsl #2
	b _0234125C
_023410E8: ; jump table
	b _02341120 ; case 0
	b _02341120 ; case 1
	b _0234125C ; case 2
	b _0234125C ; case 3
	b _0234113C ; case 4
	b _0234113C ; case 5
	b _0234113C ; case 6
	b _0234125C ; case 7
	b _0234125C ; case 8
	b _0234113C ; case 9
	b _0234113C ; case 10
	b _0234116C ; case 11
	b _02341204 ; case 12
	b _02341218 ; case 13
_02341120:
	bl Dwci_SetParam2
	mov r0, #2
	mov r1, #0
	bl Dwci_SetParam
	ldr r0, _02341278 ; =Dwci_SceneSetEdit32
	bl Dwci_ChangeScene
	b _0234125C
_0234113C:
	sub r4, r0, #4
	cmp r0, #9
	subhs r4, r4, #2
	mov r0, #2
	mov r1, #0
	bl Dwci_SetParam
	mov r0, r4
	mov r1, #0
	bl Dwci_SetParam2
	ldr r0, _0234127C ; =Dwci_SceneSetEditAddress
	bl Dwci_ChangeScene
	b _0234125C
_0234116C:
	bl Dwci_SettignlGet
	mov r4, r0
	add r0, r4, #0xf0
	bl DWCi_BACKUPlConvMaskCidr
	strb r0, [r4, #0xd0]
	ldrb r0, [r4, #0xf5]
	cmp r0, #0
	beq _023411C4
	add r0, r4, #0xc0
	mov r1, #0
	mov r2, #4
	bl MI_CpuFill8
	add r0, r4, #0xc4
	mov r1, #0
	mov r2, #4
	bl MI_CpuFill8
	add r0, r4, #0xf0
	mov r1, #0
	mov r2, #4
	bl MI_CpuFill8
	mov r0, #0
	strb r0, [r4, #0xd0]
_023411C4:
	ldrb r0, [r4, #0xf6]
	cmp r0, #0
	beq _023411E0
	add r0, r4, #0xc8
	mov r1, #0
	mov r2, #8
	bl MI_CpuFill8
_023411E0:
	mov r0, #2
	mov r1, #0
	bl Dwci_SetParam
	mov r0, #0
	mov r1, r0
	bl Dwci_SetParam2
	ldr r0, _02341280 ; =Dwci_SceneSetTest
	bl Dwci_ChangeScene
	b _0234125C
_02341204:
	mov r0, r1
	bl Dwci_SetParam
	ldr r0, _02341284 ; =Dwci_SceneSetListSave
	bl Dwci_ChangeScene
	b _0234125C
_02341218:
	ldrb r0, [r2, #1]
	cmp r0, #0
	bne _0234123C
	mov r0, #2
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _02341288 ; =Dwci_SceneSetSelectAp
	bl Dwci_ChangeScene
	b _0234125C
_0234123C:
	bl Dwci_SettignlGet
	ldrb r0, [r0, #0xf4]
	bl Dwci_SettinglSetSetting
	mov r0, #0
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _0234128C ; =Dwci_SceneSetSelectWay
	bl Dwci_ChangeScene
_0234125C:
	ldr r0, _02341290 ; =ov02_0235AAF4
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02341268: .word ov02_0235AAEC
_0234126C: .word ov02_02353A58
_02341270: .word GX_LoadOBJPltt
_02341274: .word 0x04000010
_02341278: .word Dwci_SceneSetEdit32
_0234127C: .word Dwci_SceneSetEditAddress
_02341280: .word Dwci_SceneSetTest
_02341284: .word Dwci_SceneSetListSave
_02341288: .word Dwci_SceneSetSelectAp
_0234128C: .word Dwci_SceneSetSelectWay
_02341290: .word ov02_0235AAF4
	arm_func_end SceneSetList_EndScene2

	arm_func_start SceneSetList_DrawWindow
SceneSetList_DrawWindow: ; 0x02341294
	stmdb sp!, {r4, r5, r6, lr}
	ldr r0, _0234134C ; =ov02_0235AAEC
	mov r1, #0x1d
	ldrh r0, [r0, #4]
	bl FX_DivS32
	ldr r1, _0234134C ; =ov02_0235AAEC
	mov r4, r0
	ldr r0, [r1, #8]
	mov r1, #0
	ldr r0, [r0, #0x14]
	bl Dwci_FntlClear
	mov r5, r4
	mov r6, #0
_023412C8:
	mov r0, r5
	mov r1, r6
	bl SceneSetList_DrawColumnChar
	add r6, r6, #1
	cmp r6, #5
	add r5, r5, #1
	blt _023412C8
	ldr r0, _0234134C ; =ov02_0235AAEC
	ldr r1, _02341350 ; =ov02_02352B12
	mov r2, r4, lsl #1
	ldr r3, [r0, #8]
	ldrh r0, [r1, r2]
	ldr r2, [r3, #8]
	mov r1, #0
	add r0, r2, r0, lsl #1
	mov r2, #0x1e
	mov r3, #0x13
	bl Dwci_ScreenlCopy
	mov r5, #0
_02341314:
	mov r0, r4
	mov r1, r5
	bl SceneSetList_DrawColumnObj
	add r5, r5, #1
	cmp r5, #5
	add r4, r4, #1
	blt _02341314
	bl Dwci_ScreenlRenew
	ldr r0, _0234134C ; =ov02_0235AAEC
	ldr r0, [r0, #8]
	ldr r0, [r0, #0x14]
	bl Dwci_FntlRenewBg
	bl SceneSetList_SetOffset
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0234134C: .word ov02_0235AAEC
_02341350: .word ov02_02352B12
	arm_func_end SceneSetList_DrawWindow

	arm_func_start SceneSetList_DrawColumnChar
SceneSetList_DrawColumnChar: ; 0x02341354
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x24
	mov r6, r0
	mov r5, r1
	bl Dwci_SettignlGet
	cmp r6, #8
	addls pc, pc, r6, lsl #2
	b _023414E8
_02341374: ; jump table
	b _02341398 ; case 0
	b _023413AC ; case 1
	b _023414E8 ; case 2
	b _0234143C ; case 3
	b _02341460 ; case 4
	b _02341484 ; case 5
	b _023414E8 ; case 6
	b _023414A8 ; case 7
	b _023414CC ; case 8
_02341398:
	mov r1, r5
	add r0, r0, #0x40
	bl SceneSetList_DrawString
	add sp, sp, #0x24
	ldmia sp!, {r3, r4, r5, r6, pc}
_023413AC:
	ldrb r1, [r0, #0xe6]
	mov r1, r1, lsl #0x1e
	mov r1, r1, lsr #0x1e
	cmp r1, #3
	addls pc, pc, r1, lsl #2
	b _023413F0
_023413C4: ; jump table
	b _023413D4 ; case 0
	b _023413DC ; case 1
	b _023413E4 ; case 2
	b _023413EC ; case 3
_023413D4:
	add sp, sp, #0x24
	ldmia sp!, {r3, r4, r5, r6, pc}
_023413DC:
	mov r4, #0xa
	b _023413F0
_023413E4:
	mov r4, #0x1a
	b _023413F0
_023413EC:
	mov r4, #0x20
_023413F0:
	ldrb r0, [r0, #0xe6]
	mov r1, #0
	mov r2, #0x21
	mov r0, r0, lsl #0x18
	mov r0, r0, lsr #0x1a
	cmp r0, #1
	addeq r0, r4, r4, lsr #31
	moveq r4, r0, asr #1
	add r0, sp, #0
	bl MI_CpuFill8
	add r0, sp, #0
	mov r2, r4
	mov r1, #0x2a
	bl memset
	add r0, sp, #0
	mov r1, r5
	bl SceneSetList_DrawString
	add sp, sp, #0x24
	ldmia sp!, {r3, r4, r5, r6, pc}
_0234143C:
	ldrb r1, [r0, #0xf5]
	cmp r1, #0
	addne sp, sp, #0x24
	ldmneia sp!, {r3, r4, r5, r6, pc}
	mov r1, r5
	add r0, r0, #0xc0
	bl SceneSetList_DrawAddress
	add sp, sp, #0x24
	ldmia sp!, {r3, r4, r5, r6, pc}
_02341460:
	ldrb r1, [r0, #0xf5]
	cmp r1, #0
	addne sp, sp, #0x24
	ldmneia sp!, {r3, r4, r5, r6, pc}
	mov r1, r5
	add r0, r0, #0xf0
	bl SceneSetList_DrawAddress
	add sp, sp, #0x24
	ldmia sp!, {r3, r4, r5, r6, pc}
_02341484:
	ldrb r1, [r0, #0xf5]
	cmp r1, #0
	addne sp, sp, #0x24
	ldmneia sp!, {r3, r4, r5, r6, pc}
	mov r1, r5
	add r0, r0, #0xc4
	bl SceneSetList_DrawAddress
	add sp, sp, #0x24
	ldmia sp!, {r3, r4, r5, r6, pc}
_023414A8:
	ldrb r1, [r0, #0xf6]
	cmp r1, #0
	addne sp, sp, #0x24
	ldmneia sp!, {r3, r4, r5, r6, pc}
	mov r1, r5
	add r0, r0, #0xc8
	bl SceneSetList_DrawAddress
	add sp, sp, #0x24
	ldmia sp!, {r3, r4, r5, r6, pc}
_023414CC:
	ldrb r1, [r0, #0xf6]
	cmp r1, #0
	addne sp, sp, #0x24
	ldmneia sp!, {r3, r4, r5, r6, pc}
	mov r1, r5
	add r0, r0, #0xcc
	bl SceneSetList_DrawAddress
_023414E8:
	add sp, sp, #0x24
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end SceneSetList_DrawColumnChar

	arm_func_start SceneSetList_DrawColumnObj
SceneSetList_DrawColumnObj: ; 0x023414F0
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r0
	mov r6, r1
	bl Dwci_SettignlGet
	cmp r4, #8
	addls pc, pc, r4, lsl #2
	b _02341624
_0234150C: ; jump table
	b _02341530 ; case 0
	b _02341530 ; case 1
	b _0234154C ; case 2
	b _02341598 ; case 3
	b _02341598 ; case 4
	b _02341598 ; case 5
	b _023415B0 ; case 6
	b _0234160C ; case 7
	b _0234160C ; case 8
_02341530:
	mov r4, #0
	mov r0, r4
	mov r5, r4
	bl SceneSetList_IsEnablePush
	cmp r0, #0
	moveq r5, #2
	b _0234162C
_0234154C:
	ldr r2, _02341640 ; =ov02_0235AAEC
	ldrb r0, [r0, #0xf5]
	ldr r3, [r2, #8]
	mov r1, #0
	ldrb r2, [r3, #4]
	cmp r0, #0
	movne r4, #1
	movne r0, #4
	moveq r4, #2
	moveq r0, #3
	cmp r2, #0
	mov r5, r1
	ldrb r2, [r3, #5]
	movne r5, #1
	cmp r2, #0
	movne r1, #1
	mov r2, r6
	bl SceneSetList_DispObj
	b _0234162C
_02341598:
	ldrb r0, [r0, #0xf5]
	mov r4, #0
	cmp r0, #0
	movne r5, #2
	moveq r5, r4
	b _0234162C
_023415B0:
	ldrb r2, [r0, #0xf6]
	mov r1, #0
	mov r5, r1
	cmp r2, #0
	movne r4, #1
	movne r0, #4
	bne _023415E0
	ldrb r0, [r0, #0xf5]
	mov r4, #2
	cmp r0, #0
	moveq r5, #2
	mov r0, #3
_023415E0:
	ldr r2, _02341640 ; =ov02_0235AAEC
	ldr r3, [r2, #8]
	ldrb r2, [r3, #6]
	cmp r2, #0
	ldrb r2, [r3, #7]
	movne r5, #1
	cmp r2, #0
	movne r1, #1
	mov r2, r6
	bl SceneSetList_DispObj
	b _0234162C
_0234160C:
	ldrb r0, [r0, #0xf6]
	mov r4, #0
	cmp r0, #0
	movne r5, #2
	moveq r5, r4
	b _0234162C
_02341624:
	mov r4, #0
	mov r5, #2
_0234162C:
	mov r0, r4
	mov r1, r5
	mov r2, r6
	bl SceneSetList_DispObj
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02341640: .word ov02_0235AAEC
	arm_func_end SceneSetList_DrawColumnObj

	arm_func_start SceneSetList_IsEnablePush
SceneSetList_IsEnablePush: ; 0x02341644
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl Dwci_SettignlGet
	cmp r4, #0xa
	mov r1, #1
	addls pc, pc, r4, lsl #2
	b _023416D0
_02341660: ; jump table
	b _0234169C ; case 0
	b _0234169C ; case 1
	b _023416D0 ; case 2
	b _023416D0 ; case 3
	b _023416B4 ; case 4
	b _023416B4 ; case 5
	b _023416B4 ; case 6
	b _0234168C ; case 7
	b _023416D0 ; case 8
	b _023416C4 ; case 9
	b _023416C4 ; case 10
_0234168C:
	ldrb r0, [r0, #0xf5]
	cmp r0, #0
	moveq r1, #0
	b _023416D0
_0234169C:
	ldrb r0, [r0, #0xe7]
	add r0, r0, #0xff
	and r0, r0, #0xff
	cmp r0, #1
	movls r1, #0
	b _023416D0
_023416B4:
	ldrb r0, [r0, #0xf5]
	cmp r0, #0
	movne r1, #0
	b _023416D0
_023416C4:
	ldrb r0, [r0, #0xf6]
	cmp r0, #0
	movne r1, #0
_023416D0:
	mov r0, r1
	ldmia sp!, {r4, pc}
	arm_func_end SceneSetList_IsEnablePush

	arm_func_start SceneSetList_DispObj
SceneSetList_DispObj: ; 0x023416D8
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0xc
	ldr r3, _023417D0 ; =ov02_0235AAEC
	mov ip, #0xc0
	ldr r3, [r3, #8]
	mov r6, r0
	mov r4, #0x8f
	add r3, r3, #0x18
	sub r0, r6, #1
	mov lr, #0xcc
	mov r5, r1
	strh lr, [sp]
	strh ip, [sp, #2]
	strh ip, [sp, #4]
	strh r4, [sp, #6]
	strh r4, [sp, #8]
	cmp r0, #1
	add r4, r3, r2, lsl #2
	bhi _0234174C
	mov r0, r2
	bl SceneSetList_CalcIdxColumn
	cmp r0, #2
	ldrne r0, _023417D0 ; =ov02_0235AAEC
	ldrne r0, [r0, #8]
	addne r4, r0, #0x30
	bne _0234174C
	ldr r0, _023417D0 ; =ov02_0235AAEC
	ldr r0, [r0, #8]
	add r4, r0, #0x2c
_0234174C:
	ldr r0, _023417D4 ; =ov02_02352B02
	add r1, r6, r6, lsl #1
	add r0, r0, r1
	ldrb r1, [r5, r0]
	ldr r2, [r4]
	cmp r1, #0
	beq _023417B4
	mov r0, #0
	bl Dwci_CeinlSet
	add r0, sp, #0
	mov r1, r6, lsl #1
	ldrh r2, [r0, r1]
	ldr r3, [r4]
	ldr r0, _023417D8 ; =0xFE00FF00
	ldr r1, [r3]
	mov r2, r2, lsl #0x17
	and r0, r1, r0
	orr r0, r0, r2, lsr #7
	str r0, [r3]
	ldr r1, [r4]
	add sp, sp, #0xc
	ldrh r0, [r1, #4]
	bic r0, r0, #0xc00
	orr r0, r0, #0xc00
	strh r0, [r1, #4]
	ldmia sp!, {r3, r4, r5, r6, pc}
_023417B4:
	ldr r0, _023417D8 ; =0xFE00FF00
	ldr r1, [r2]
	and r0, r1, r0
	orr r0, r0, #0x1000000
	str r0, [r2]
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_023417D0: .word ov02_0235AAEC
_023417D4: .word ov02_02352B02
_023417D8: .word 0xFE00FF00
	arm_func_end SceneSetList_DispObj

	arm_func_start SceneSetList_DrawString
SceneSetList_DrawString: ; 0x023417DC
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x30
	mov r6, r0
	mov r5, r1
	add r0, sp, #0xc
	mov r1, #0
	mov r2, #0x22
	bl MI_CpuFill8
	mov r0, r6
	mov r1, #0x20
	bl Dwci_StrlNLen
	mov r4, r0
	cmp r4, #0x10
	movle lr, r4
	movgt lr, #0x10
	cmp lr, #0
	mov ip, #0
	ble _0234184C
	ldr r2, _02341928 ; =0x0000E01D
	add r1, sp, #0xc
_0234182C:
	ldrb r3, [r6, ip]
	mov r0, ip, lsl #1
	add ip, ip, #1
	cmp r3, #0x20
	streqh r2, [r1, r0]
	strneh r3, [r1, r0]
	cmp ip, lr
	blt _0234182C
_0234184C:
	mov r0, #0x1d
	mul r0, r5, r0
	mov r1, #8
	add r5, r0, #2
	str r1, [sp]
	add r0, sp, #0xc
	str r0, [sp, #4]
	mov r1, #1
	str r1, [sp, #8]
	ldr r0, _0234192C ; =ov02_0235AAEC
	cmp r4, #0x10
	ldr r0, [r0, #8]
	addle r5, r5, #5
	ldr r0, [r0, #0x14]
	mov r2, r5
	mov r1, #0x48
	mov r3, #2
	bl Dwci_FntlDrawStringEx
	cmp r4, #0x10
	addle sp, sp, #0x30
	ldmleia sp!, {r4, r5, r6, pc}
	add r0, sp, #0xc
	mov r1, #0
	mov r2, #0x22
	bl MI_CpuFill8
	sub r4, r4, #0x10
	cmp r4, #0
	mov ip, #0
	ble _023418EC
	ldr r2, _02341928 ; =0x0000E01D
	add r1, sp, #0xc
_023418C8:
	add r0, r6, ip
	ldrb r3, [r0, #0x10]
	mov r0, ip, lsl #1
	add ip, ip, #1
	cmp r3, #0x20
	streqh r2, [r1, r0]
	strneh r3, [r1, r0]
	cmp ip, r4
	blt _023418C8
_023418EC:
	mov r1, #8
	str r1, [sp]
	add r0, sp, #0xc
	str r0, [sp, #4]
	mov r1, #1
	str r1, [sp, #8]
	ldr r0, _0234192C ; =ov02_0235AAEC
	add r2, r5, #0xc
	ldr r0, [r0, #8]
	mov r1, #0x48
	ldr r0, [r0, #0x14]
	mov r3, #2
	bl Dwci_FntlDrawStringEx
	add sp, sp, #0x30
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02341928: .word 0x0000E01D
_0234192C: .word ov02_0235AAEC
	arm_func_end SceneSetList_DrawString

	arm_func_start SceneSetList_DrawAddress
SceneSetList_DrawAddress: ; 0x02341930
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x3c
	mov ip, r0
	ldrb r2, [ip, #1]
	mov r4, r1
	add r0, sp, #0xc
	str r2, [sp]
	ldrb r3, [ip, #2]
	ldr r2, _023419C0 ; =ov02_02353A70
	mov r1, #0x10
	str r3, [sp, #4]
	ldrb r3, [ip, #3]
	str r3, [sp, #8]
	ldrb r3, [ip]
	bl OS_SNPrintf
	add r0, sp, #0x1c
	add r1, sp, #0xc
	mov r2, #0x10
	bl swprintf_subroutine
	mov r2, #7
	mov r0, #0x1d
	mul r1, r4, r0
	str r2, [sp]
	add r0, sp, #0x1c
	str r0, [sp, #4]
	mov r2, #1
	str r2, [sp, #8]
	ldr r0, _023419C4 ; =ov02_0235AAEC
	add r2, r1, #8
	ldr r0, [r0, #8]
	mov r1, #0x5f
	ldr r0, [r0, #0x14]
	mov r3, #2
	bl Dwci_FntlDrawStringEx
	add sp, sp, #0x3c
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_023419C0: .word ov02_02353A70
_023419C4: .word ov02_0235AAEC
	arm_func_end SceneSetList_DrawAddress

	arm_func_start SceneSetList_SetOffset
SceneSetList_SetOffset: ; 0x023419C8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #8
	ldr r0, _02341BCC ; =ov02_0235AAEC
	mov r1, #0x1d
	ldrh r0, [r0, #4]
	bl FX_DivS32
	ldr r1, _02341BCC ; =ov02_0235AAEC
	mov r4, r0
	ldrh r0, [r1, #4]
	mov r1, #0x1d
	bl FX_ModS32
	ldr r1, _02341BCC ; =ov02_0235AAEC
	rsb ip, r0, #0x34
	ldr r1, [r1, #8]
	ldr r0, [r1, #0x34]
	cmp r0, #0
	beq _02341A48
	ldr r5, [r1, #0x34]
	cmp r4, #0
	moveq r0, #0x26
	streq r0, [sp, #4]
	movne r0, #0x100
	strne r0, [sp, #4]
	ldr r2, [r5]
	ldr r0, _02341BD0 ; =0xFE00FF00
	ldr r3, [sp, #4]
	and r0, r2, r0
	and r1, ip, #0xff
	mov r2, r3, lsl #0x17
	orr r0, r0, r1
	orr r0, r0, r2, lsr #7
	str r0, [r5]
_02341A48:
	ldr r8, _02341BCC ; =ov02_0235AAEC
	ldr r6, _02341BD4 ; =0x01FF0000
	ldr r7, _02341BD0 ; =0xFE00FF00
	mov lr, ip
	mov r5, #0
_02341A5C:
	ldr r0, [r8, #8]
	and sb, lr, #0xff
	add r0, r0, r5, lsl #2
	ldr r3, [r0, #0x18]
	add r5, r5, #1
	ldr r1, [r3]
	cmp r5, #5
	mov r0, r1
	and r2, r1, r6
	and sl, r0, r7
	mov r2, r2, lsr #0x10
	mov r0, r2, lsl #0x17
	orr sb, sl, sb
	orr r0, sb, r0, lsr #7
	str r0, [r3]
	and r0, r1, #0xff
	add lr, lr, #0x1d
	blt _02341A5C
	str r0, [sp]
	str r2, [sp, #4]
	cmp r4, #2
	bgt _02341B0C
	ldr r0, _02341BCC ; =ov02_0235AAEC
	rsb r2, r4, #2
	ldr r0, [r0, #8]
	mov r1, #0x1d
	ldr r0, [r0, #0x2c]
	mla r3, r2, r1, ip
	ldr r2, [r0]
	ldr r1, _02341BD4 ; =0x01FF0000
	and r6, r2, #0xff
	and r1, r2, r1
	mov r7, r1, lsr #0x10
	mov r5, r2
	ldr r1, _02341BD0 ; =0xFE00FF00
	and r2, r3, #0xff
	and r1, r5, r1
	mov r3, r7, lsl #0x17
	orr r1, r1, r2
	orr r1, r1, r3, lsr #7
	str r7, [sp, #4]
	str r6, [sp]
	str r1, [r0]
	b _02341B2C
_02341B0C:
	ldr r1, _02341BCC ; =ov02_0235AAEC
	ldr r0, _02341BD0 ; =0xFE00FF00
	ldr r1, [r1, #8]
	ldr r2, [r1, #0x2c]
	ldr r1, [r2]
	and r0, r1, r0
	orr r0, r0, #0x1000000
	str r0, [r2]
_02341B2C:
	cmp r4, #2
	blt _02341B94
	cmp r4, #6
	bgt _02341B94
	ldr r0, _02341BCC ; =ov02_0235AAEC
	rsb r2, r4, #6
	ldr r0, [r0, #8]
	mov r1, #0x1d
	ldr r0, [r0, #0x30]
	mla r3, r2, r1, ip
	ldr r2, [r0]
	ldr r1, _02341BD4 ; =0x01FF0000
	and r5, r2, #0xff
	and r1, r2, r1
	mov r6, r1, lsr #0x10
	mov r4, r2
	ldr r1, _02341BD0 ; =0xFE00FF00
	and r2, r3, #0xff
	and r1, r4, r1
	mov r3, r6, lsl #0x17
	orr r1, r1, r2
	orr r1, r1, r3, lsr #7
	str r6, [sp, #4]
	str r5, [sp]
	str r1, [r0]
	b _02341BB4
_02341B94:
	ldr r1, _02341BCC ; =ov02_0235AAEC
	ldr r0, _02341BD0 ; =0xFE00FF00
	ldr r1, [r1, #8]
	ldr r2, [r1, #0x30]
	ldr r1, [r2]
	and r0, r1, r0
	orr r0, r0, #0x1000000
	str r0, [r2]
_02341BB4:
	ldr r0, _02341BCC ; =ov02_0235AAEC
	mov r1, #1
	ldr r0, [r0, #8]
	strb r1, [r0, #0x44]
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_02341BCC: .word ov02_0235AAEC
_02341BD0: .word 0xFE00FF00
_02341BD4: .word 0x01FF0000
	arm_func_end SceneSetList_SetOffset

	arm_func_start SceneSetList_IsPush
SceneSetList_IsPush: ; 0x02341BD8
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	ldr r0, _02341E38 ; =ov02_02352F34
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0xe
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, _02341E3C ; =ov02_0235AAEC
	mov r1, #0x1d
	ldrh r0, [r0, #4]
	bl FX_DivS32
	ldr r1, _02341E40 ; =ov02_02352AD8
	mov r5, r0
	ldrh r3, [r1, #4]
	ldrh r2, [r1, #6]
	add r4, sp, #0
	strh r3, [sp]
	strh r2, [sp, #2]
	ldrh r2, [r1, #8]
	ldrh r0, [r1, #0xa]
	mov r6, #0
	strh r2, [sp, #4]
	strh r0, [sp, #6]
_02341C38:
	cmp r5, #2
	cmpne r5, #6
	beq _02341C60
	mov r0, r4
	bl Dwci_TPlCheckATrigger
	cmp r0, #0
	ldrne r0, _02341E44 ; =ov02_02352BB8
	addne sp, sp, #8
	ldrneb r0, [r0, r5]
	ldmneia sp!, {r4, r5, r6, pc}
_02341C60:
	ldrh r0, [sp, #2]
	add r6, r6, #1
	cmp r6, #4
	add r0, r0, #0x1d
	strh r0, [sp, #2]
	add r5, r5, #1
	blt _02341C38
	ldr r0, _02341E3C ; =ov02_0235AAEC
	mov r1, #0x1d
	ldrh r0, [r0, #4]
	bl FX_DivS32
	mov r3, #0
_02341C90:
	cmp r0, #2
	bne _02341D2C
	ldr r1, _02341E40 ; =ov02_02352AD8
	mov r0, #0x1d
	ldrh r5, [r1, #0x16]
	ldrh r2, [r1, #0x14]
	mul r4, r3, r0
	strh r2, [sp]
	strh r5, [sp, #2]
	ldrh r3, [r1, #0x18]
	ldrh r2, [r1, #0x1a]
	add r1, r5, r4
	add r0, sp, #0
	strh r3, [sp, #4]
	strh r2, [sp, #6]
	strh r1, [sp, #2]
	bl Dwci_TPlCheckATrigger
	cmp r0, #0
	addne sp, sp, #8
	movne r0, #2
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r1, _02341E40 ; =ov02_02352AD8
	add r0, sp, #0
	ldrh r5, [r1, #0xe]
	ldrh r2, [r1, #0xc]
	strh r5, [sp, #2]
	strh r2, [sp]
	ldrh r3, [r1, #0x10]
	ldrh r2, [r1, #0x12]
	add r1, r5, r4
	strh r3, [sp, #4]
	strh r2, [sp, #6]
	strh r1, [sp, #2]
	bl Dwci_TPlCheckATrigger
	cmp r0, #0
	beq _02341D3C
	add sp, sp, #8
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_02341D2C:
	add r3, r3, #1
	cmp r3, #4
	add r0, r0, #1
	blt _02341C90
_02341D3C:
	ldr r0, _02341E3C ; =ov02_0235AAEC
	mov r1, #0x1d
	ldrh r0, [r0, #4]
	bl FX_DivS32
	mov r3, #0
_02341D50:
	cmp r0, #6
	bne _02341DEC
	ldr r1, _02341E40 ; =ov02_02352AD8
	mov r0, #0x1d
	ldrh r5, [r1, #0x16]
	ldrh r2, [r1, #0x14]
	mul r4, r3, r0
	strh r2, [sp]
	strh r5, [sp, #2]
	ldrh r3, [r1, #0x18]
	ldrh r2, [r1, #0x1a]
	add r1, r5, r4
	add r0, sp, #0
	strh r3, [sp, #4]
	strh r2, [sp, #6]
	strh r1, [sp, #2]
	bl Dwci_TPlCheckATrigger
	cmp r0, #0
	addne sp, sp, #8
	movne r0, #7
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r1, _02341E40 ; =ov02_02352AD8
	add r0, sp, #0
	ldrh r5, [r1, #0xe]
	ldrh r2, [r1, #0xc]
	strh r5, [sp, #2]
	strh r2, [sp]
	ldrh r3, [r1, #0x10]
	ldrh r2, [r1, #0x12]
	add r1, r5, r4
	strh r3, [sp, #4]
	strh r2, [sp, #6]
	strh r1, [sp, #2]
	bl Dwci_TPlCheckATrigger
	cmp r0, #0
	beq _02341DFC
	add sp, sp, #8
	mov r0, #8
	ldmia sp!, {r4, r5, r6, pc}
_02341DEC:
	add r3, r3, #1
	cmp r3, #4
	add r0, r0, #1
	blt _02341D50
_02341DFC:
	ldr r4, _02341E48 ; =ov02_02352B66
	mov r5, #0
_02341E04:
	mov r0, r4
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	addne sp, sp, #8
	addne r0, r5, #0xb
	ldmneia sp!, {r4, r5, r6, pc}
	add r5, r5, #1
	cmp r5, #3
	add r4, r4, #8
	blt _02341E04
	mov r0, #0xe
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02341E38: .word ov02_02352F34
_02341E3C: .word ov02_0235AAEC
_02341E40: .word ov02_02352AD8
_02341E44: .word ov02_02352BB8
_02341E48: .word ov02_02352B66
	arm_func_end SceneSetList_IsPush

	arm_func_start SceneSetList_CalcColumnIdx
SceneSetList_CalcColumnIdx: ; 0x02341E4C
	stmdb sp!, {r4, lr}
	ldr r1, _02341E8C ; =ov02_0235AAEC
	mov r4, r0
	ldrh r0, [r1, #4]
	mov r1, #0x1d
	bl FX_DivS32
	mov r1, #0
_02341E68:
	cmp r0, r4
	moveq r0, r1
	ldmeqia sp!, {r4, pc}
	add r1, r1, #1
	cmp r1, #4
	add r0, r0, #1
	blt _02341E68
	mvn r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_02341E8C: .word ov02_0235AAEC
	arm_func_end SceneSetList_CalcColumnIdx

	arm_func_start SceneSetList_CalcIdxColumn
SceneSetList_CalcIdxColumn: ; 0x02341E90
	stmdb sp!, {r4, lr}
	ldr r1, _02341EB0 ; =ov02_0235AAEC
	mov r4, r0
	ldrh r0, [r1, #4]
	mov r1, #0x1d
	bl FX_DivS32
	add r0, r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_02341EB0: .word ov02_0235AAEC
	arm_func_end SceneSetList_CalcIdxColumn

	arm_func_start SceneSetList_TaskUp
SceneSetList_TaskUp: ; 0x02341EB4
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	bl Dwci_SBlDisable
	bl DWCi_FOCUSlDelete
	ldr r0, _02341F74 ; =ov02_0235AAEC
	ldrh r1, [r0, #4]
	cmp r1, #6
	subhi r1, r1, #6
	movls r1, #0
	strh r1, [r0, #4]
	ldr r0, _02341F74 ; =ov02_0235AAEC
	mov r1, #0x1d
	ldrh r0, [r0, #4]
	bl FX_ModS32
	mov r5, r0
	cmp r5, #0x17
	bne _02341F00
	bl SceneSetList_DrawWindow
	ldmia sp!, {r3, r4, r5, pc}
_02341F00:
	ble _02341F1C
	ldr r0, _02341F74 ; =ov02_0235AAEC
	rsb r1, r5, #0x1d
	ldrh r2, [r0, #4]
	mov r5, #0
	add r1, r2, r1
	strh r1, [r0, #4]
_02341F1C:
	bl SceneSetList_SetOffset
	cmp r5, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, _02341F74 ; =ov02_0235AAEC
	mov r0, #0x37
	ldrh r1, [r1, #4]
	ldr r2, _02341F78 ; =0xE1FC780F
	mul r3, r1, r0
	smull r1, r0, r2, r3
	add r0, r3, r0
	mov r1, r3, lsr #0x1f
	add r0, r1, r0, asr #7
	bl Scrollbar_Disp__023472CC
	bl Dwci_SBlEnable
	bl SceneSetList_ApplyForcus
	ldr r0, _02341F74 ; =ov02_0235AAEC
	mov r1, r4
	ldr r2, [r0, #8]
	mov r0, #0
	str r0, [r2, #0x38]
	bl Dwci_TsklDelete
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02341F74: .word ov02_0235AAEC
_02341F78: .word 0xE1FC780F
	arm_func_end SceneSetList_TaskUp

	arm_func_start SceneSetList_TaskDown
SceneSetList_TaskDown: ; 0x02341F7C
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl Dwci_SBlDisable
	bl DWCi_FOCUSlDelete
	ldr r0, _02342018 ; =ov02_0235AAEC
	mov r1, #0x1d
	ldrh r2, [r0, #4]
	add r2, r2, #6
	strh r2, [r0, #4]
	ldrh r0, [r0, #4]
	bl FX_ModS32
	cmp r0, #6
	blt _02341FB8
	bl SceneSetList_SetOffset
	ldmia sp!, {r4, pc}
_02341FB8:
	ldr r1, _02342018 ; =ov02_0235AAEC
	ldrh r2, [r1, #4]
	sub r0, r2, r0
	strh r0, [r1, #4]
	bl SceneSetList_DrawWindow
	ldr r1, _02342018 ; =ov02_0235AAEC
	mov r0, #0x37
	ldrh r1, [r1, #4]
	ldr r2, _0234201C ; =0xE1FC780F
	mul r3, r1, r0
	smull r1, r0, r2, r3
	add r0, r3, r0
	mov r1, r3, lsr #0x1f
	add r0, r1, r0, asr #7
	bl Scrollbar_Disp__023472CC
	bl Dwci_SBlEnable
	bl SceneSetList_ApplyForcus
	ldr r0, _02342018 ; =ov02_0235AAEC
	mov r1, r4
	ldr r2, [r0, #8]
	mov r0, #0
	str r0, [r2, #0x38]
	bl Dwci_TsklDelete
	ldmia sp!, {r4, pc}
	.align 2, 0
_02342018: .word ov02_0235AAEC
_0234201C: .word 0xE1FC780F
	arm_func_end SceneSetList_TaskDown

	arm_func_start SceneSetList_TaskVBlank
SceneSetList_TaskVBlank: ; 0x02342020
	stmdb sp!, {r4, lr}
	ldr r0, _02342094 ; =ov02_0235AAEC
	ldr r1, [r0, #8]
	ldrb r1, [r1, #0x44]
	cmp r1, #0
	ldmeqia sp!, {r4, pc}
	ldrh r0, [r0, #4]
	mov r1, #0x1d
	bl FX_DivS32
	ldr r1, _02342094 ; =ov02_0235AAEC
	mov r4, r0
	ldrh r0, [r1, #4]
	mov r1, #0x1d
	bl FX_ModS32
	ldr r2, _02342098 ; =ov02_02352BC4
	ldr r1, _0234209C ; =0x01FF0000
	sub ip, r0, #0x33
	ldrb r0, [r2, r4]
	ldr r2, _023420A0 ; =0x04000010
	and r3, r1, ip, lsl #16
	add r0, ip, r0
	str r3, [r2]
	and r1, r1, r0, lsl #16
	ldr r0, _02342094 ; =ov02_0235AAEC
	str r1, [r2, #8]
	ldr r0, [r0, #8]
	mov r1, #0
	strb r1, [r0, #0x44]
	ldmia sp!, {r4, pc}
	.align 2, 0
_02342094: .word ov02_0235AAEC
_02342098: .word ov02_02352BC4
_0234209C: .word 0x01FF0000
_023420A0: .word 0x04000010
	arm_func_end SceneSetList_TaskVBlank

	arm_func_start SceneSetList_DispFocus
SceneSetList_DispFocus: ; 0x023420A4
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x18
	ldr ip, _02342168 ; =ov02_02352AF4
	add r3, sp, #8
	mov r2, #7
_023420B8:
	ldrb r1, [ip]
	ldrb r0, [ip, #1]
	add ip, ip, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _023420B8
	ldr r0, _0234216C ; =ov02_0235AAEC
	add r1, sp, #8
	ldrb r2, [r0]
	ldrb r2, [r1, r2]
	cmp r2, #3
	blt _0234211C
	mov r3, r2, lsl #3
	ldr r1, _02342170 ; =ov02_02352B7E
	ldr r2, _02342174 ; =ov02_02352B82
	ldr r0, _02342178 ; =ov02_02352B80
	ldrh r1, [r1, r3]
	ldrh r2, [r2, r3]
	ldrh r3, [r0, r3]
	mov r0, #3
	bl DWCi_FOCUSlDisp
	add sp, sp, #0x18
	ldmia sp!, {r3, pc}
_0234211C:
	ldr r1, _02342170 ; =ov02_02352B7E
	mov lr, r2, lsl #3
	add ip, r1, r2, lsl #3
	ldrb r2, [r0, #2]
	ldrh r3, [ip, #2]
	mov r0, #0x1d
	ldrh r1, [r1, lr]
	mla r0, r2, r0, r3
	strh r0, [sp, #2]
	ldrh r2, [ip, #4]
	ldrh ip, [ip, #6]
	ldrh r3, [sp, #2]
	mov r0, #1
	strh r1, [sp]
	strh r2, [sp, #4]
	strh ip, [sp, #6]
	bl DWCi_FOCUSlDisp
	add sp, sp, #0x18
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342168: .word ov02_02352AF4
_0234216C: .word ov02_0235AAEC
_02342170: .word ov02_02352B7E
_02342174: .word ov02_02352B82
_02342178: .word ov02_02352B80
	arm_func_end SceneSetList_DispFocus

	arm_func_start SceneSetList_ApplyForcus
SceneSetList_ApplyForcus: ; 0x0234217C
	stmdb sp!, {r4, lr}
	ldr r0, _02342224 ; =ov02_0235AAEC
	ldrb r0, [r0]
	add r0, r0, #0xf5
	and r0, r0, #0xff
	cmp r0, #2
	bhi _023421A0
	bl SceneSetList_DispFocus
	ldmia sp!, {r4, pc}
_023421A0:
	bl Dwci_SettignlGet
	ldr r1, _02342224 ; =ov02_0235AAEC
	mov r4, r0
	ldrh r0, [r1, #4]
	mov r1, #0x1d
	bl FX_DivS32
	ldr r1, _02342224 ; =ov02_0235AAEC
	ldrb r2, [r1, #2]
	add r2, r2, r0
	cmp r2, #2
	beq _023421D8
	cmp r2, #6
	beq _023421F4
	b _02342210
_023421D8:
	ldrb r0, [r4, #0xf5]
	cmp r0, #0
	movne r0, #2
	strneb r0, [r1]
	moveq r0, #3
	streqb r0, [r1]
	b _0234221C
_023421F4:
	ldrb r0, [r4, #0xf6]
	cmp r0, #0
	movne r0, #7
	strneb r0, [r1]
	moveq r0, #8
	streqb r0, [r1]
	b _0234221C
_02342210:
	ldr r0, _02342228 ; =ov02_02352BB8
	ldrb r0, [r0, r2]
	strb r0, [r1]
_0234221C:
	bl SceneSetList_DispFocus
	ldmia sp!, {r4, pc}
	.align 2, 0
_02342224: .word ov02_0235AAEC
_02342228: .word ov02_02352BB8
	arm_func_end SceneSetList_ApplyForcus

	arm_func_start SceneSetList_ApplyForcus1
SceneSetList_ApplyForcus1: ; 0x0234222C
	stmdb sp!, {r3, lr}
	ldr r1, _02342254 ; =ov02_0235AAEC
	ldr r2, _02342258 ; =ov02_02352BD0
	strb r0, [r1]
	ldrb r0, [r2, r0]
	bl SceneSetList_CalcColumnIdx
	ldr r1, _02342254 ; =ov02_0235AAEC
	strb r0, [r1, #2]
	bl SceneSetList_DispFocus
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342254: .word ov02_0235AAEC
_02342258: .word ov02_02352BD0
	arm_func_end SceneSetList_ApplyForcus1

	arm_func_start SceneSetList_MoveFocus
SceneSetList_MoveFocus: ; 0x0234225C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl Dwci_SettignlGet
	ldr r1, _02342540 ; =ov02_0235AAEC
	mov r4, #0
	ldrb r2, [r1]
	cmp r2, #8
	ldreqb r0, [r0, #0xf5]
	cmpeq r0, #0
	bne _02342290
	cmp r5, #0
	cmpne r5, #2
	ldmeqia sp!, {r3, r4, r5, pc}
_02342290:
	cmp r2, #0
	bgt _023422A0
	beq _023422C0
	b _02342424
_023422A0:
	sub r0, r2, #0xa
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _02342424
_023422B0: ; jump table
	b _023422F8 ; case 0
	b _02342334 ; case 1
	b _0234239C ; case 2
	b _0234239C ; case 3
_023422C0:
	cmp r5, #1
	bne _023422D8
	ldr r0, _02342540 ; =ov02_0235AAEC
	mov r1, #0xb
	strb r1, [r0]
	b _02342520
_023422D8:
	cmp r5, #3
	movne r4, #2
	bne _02342520
	ldr r0, _02342540 ; =ov02_0235AAEC
	ldrb r1, [r0, #2]
	add r1, r1, #1
	strb r1, [r0, #2]
	b _02342520
_023422F8:
	cmp r5, #1
	bne _02342314
	ldr r0, _02342540 ; =ov02_0235AAEC
	ldrb r1, [r0, #2]
	sub r1, r1, #1
	strb r1, [r0, #2]
	b _02342520
_02342314:
	cmp r5, #3
	movne r4, #2
	bne _02342520
	ldr r0, _02342540 ; =ov02_0235AAEC
	ldr r1, [r0, #8]
	ldrb r1, [r1, #0x42]
	strb r1, [r0]
	b _02342520
_02342334:
	cmp r5, #1
	bne _0234236C
	ldr r0, _02342540 ; =ov02_0235AAEC
	ldr r0, [r0, #8]
	ldrb r0, [r0, #0x47]
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _02342540 ; =ov02_0235AAEC
	mov r1, #1
	ldr r0, [r0, #8]
	strb r1, [r0, #0x47]
	ldmia sp!, {r3, r4, r5, pc}
_0234236C:
	cmp r5, #3
	movne r4, #2
	bne _02342520
	ldr r0, _02342540 ; =ov02_0235AAEC
	mov r1, #0
	strb r1, [r0]
	strb r1, [r0, #2]
	strh r1, [r0, #4]
	bl SceneSetList_DrawWindow
	mov r0, #0
	bl Scrollbar_Disp__023472CC
	b _02342520
_0234239C:
	ldr r0, _02342540 ; =ov02_0235AAEC
	cmp r5, #1
	ldr r1, [r0, #8]
	strb r2, [r1, #0x42]
	bne _023423D8
	mov r1, #0xa
	strb r1, [r0]
	mov r1, #3
	strb r1, [r0, #2]
	mov r1, #0x91
	strh r1, [r0, #4]
	bl SceneSetList_DrawWindow
	mov r0, #0x37
	bl Scrollbar_Disp__023472CC
	b _02342520
_023423D8:
	cmp r5, #3
	bne _0234240C
	ldr r0, [r0, #8]
	ldrb r0, [r0, #0x47]
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _02342540 ; =ov02_0235AAEC
	mov r1, #1
	ldr r0, [r0, #8]
	strb r1, [r0, #0x47]
	ldmia sp!, {r3, r4, r5, pc}
_0234240C:
	cmp r2, #0xc
	moveq r1, #0xd
	streqb r1, [r0]
	movne r1, #0xc
	strneb r1, [r0]
	b _02342520
_02342424:
	cmp r5, #1
	bne _02342470
	ldr r0, _02342540 ; =ov02_0235AAEC
	ldrb r1, [r0, #2]
	cmp r1, #0
	subne r1, r1, #1
	strneb r1, [r0, #2]
	bne _02342520
	mov r0, #0x13
	bl Dwci_SndlPlay
	mov r0, #0
	ldr r1, _02342544 ; =SceneSetList_TaskUp
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _02342540 ; =ov02_0235AAEC
	ldr r1, [r1, #8]
	str r0, [r1, #0x38]
	ldmia sp!, {r3, r4, r5, pc}
_02342470:
	cmp r5, #3
	bne _023424BC
	ldr r0, _02342540 ; =ov02_0235AAEC
	ldrb r1, [r0, #2]
	cmp r1, #3
	addlo r1, r1, #1
	strlob r1, [r0, #2]
	blo _02342520
	mov r0, #0x13
	bl Dwci_SndlPlay
	mov r0, #0
	ldr r1, _02342548 ; =SceneSetList_TaskDown
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _02342540 ; =ov02_0235AAEC
	ldr r1, [r1, #8]
	str r0, [r1, #0x38]
	ldmia sp!, {r3, r4, r5, pc}
_023424BC:
	cmp r2, #2
	mov r4, #2
	bne _023424D8
	ldr r0, _02342540 ; =ov02_0235AAEC
	mov r1, #3
	strb r1, [r0]
	b _02342514
_023424D8:
	cmp r2, #3
	ldreq r0, _02342540 ; =ov02_0235AAEC
	streqb r4, [r0]
	beq _02342514
	cmp r2, #7
	bne _02342500
	ldr r0, _02342540 ; =ov02_0235AAEC
	mov r1, #8
	strb r1, [r0]
	b _02342514
_02342500:
	cmp r2, #8
	bne _02342520
	ldr r0, _02342540 ; =ov02_0235AAEC
	mov r1, #7
	strb r1, [r0]
_02342514:
	mov r0, #8
	bl Dwci_SndlPlay
	bl SceneSetList_DispFocus
_02342520:
	cmp r4, #2
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, #8
	bl Dwci_SndlPlay
	cmp r4, #0
	ldmneia sp!, {r3, r4, r5, pc}
	bl SceneSetList_ApplyForcus
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02342540: .word ov02_0235AAEC
_02342544: .word SceneSetList_TaskUp
_02342548: .word SceneSetList_TaskDown
	arm_func_end SceneSetList_MoveFocus

	arm_func_start SceneSetList_DispPushButton
SceneSetList_DispPushButton: ; 0x0234254C
	ldr r0, _02342574 ; =ov02_0235AAEC
	ldr r1, _02342578 ; =ov02_02352AD4
	ldrb r2, [r0]
	ldr r0, [r0, #8]
	ldr ip, _0234257C ; =Dwci_ScreenlCopyPalette
	sub r2, r2, #0xb
	ldrb r1, [r1, r2]
	ldr r0, [r0, #0x10]
	mov r2, r1
	bx ip
	.align 2, 0
_02342574: .word ov02_0235AAEC
_02342578: .word ov02_02352AD4
_0234257C: .word Dwci_ScreenlCopyPalette
	arm_func_end SceneSetList_DispPushButton

	arm_func_start SceneSetList_TaskPushCount
SceneSetList_TaskPushCount: ; 0x02342580
	stmdb sp!, {r3, r4, r5, lr}
	ldr r5, _023425D0 ; =ov02_0235AAEC
	mov r4, #0
_0234258C:
	ldr r0, [r5, #8]
	add r1, r0, r4
	ldrb r0, [r1, #4]
	cmp r0, #0
	beq _023425C0
	sub r0, r0, #1
	strb r0, [r1, #4]
	ldr r0, [r5, #8]
	add r0, r0, r4
	ldrb r0, [r0, #4]
	cmp r0, #0
	bne _023425C0
	bl SceneSetList_DrawWindow
_023425C0:
	add r4, r4, #1
	cmp r4, #4
	blt _0234258C
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_023425D0: .word ov02_0235AAEC
	arm_func_end SceneSetList_TaskPushCount

	arm_func_start SceneSetList_PushButtonYesNo
SceneSetList_PushButtonYesNo: ; 0x023425D4
	stmdb sp!, {r3}
	sub sp, sp, #4
	ldr r1, _02342690 ; =ov02_02352AD8
	ldr r0, _02342694 ; =ov02_0235AAEC
	ldrb r3, [r1]
	ldrb r2, [r1, #1]
	ldrb ip, [r0]
	strb r3, [sp]
	strb r2, [sp, #1]
	ldrb r2, [r1, #2]
	ldrb r0, [r1, #3]
	add r1, sp, #0
	mov r3, #0
	strb r2, [sp, #2]
	strb r0, [sp, #3]
_02342610:
	ldrb r0, [r1]
	cmp ip, r0
	bne _02342674
	ldr r0, _02342694 ; =ov02_0235AAEC
	mov r2, #0x14
	ldr r1, [r0, #8]
	tst r3, #1
	add r1, r1, r3
	strb r2, [r1, #4]
	ldr r1, [r0, #8]
	beq _02342658
	sub r0, r3, #1
	add r0, r1, r0
	mov r1, #0
	strb r1, [r0, #4]
	add sp, sp, #4
	ldmia sp!, {r3}
	bx lr
_02342658:
	add r0, r3, #1
	add r0, r1, r0
	mov r1, #0
	strb r1, [r0, #4]
	add sp, sp, #4
	ldmia sp!, {r3}
	bx lr
_02342674:
	add r3, r3, #1
	cmp r3, #4
	add r1, r1, #1
	blt _02342610
	add sp, sp, #4
	ldmia sp!, {r3}
	bx lr
	.align 2, 0
_02342690: .word ov02_02352AD8
_02342694: .word ov02_0235AAEC
	arm_func_end SceneSetList_PushButtonYesNo

	arm_func_start SceneSetList_IsCorrect
SceneSetList_IsCorrect: ; 0x02342698
	stmdb sp!, {r4, lr}
	bl Dwci_SettignlGet
	mov r4, r0
	ldrb r0, [r4, #0x40]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldrb r0, [r4, #0xf6]
	cmp r0, #0
	bne _023426E4
	add r0, r4, #0xc8
	bl DWC_BACKUPlCheckAddress
	cmp r0, #0
	bne _023426E4
	add r0, r4, #0xcc
	bl DWC_BACKUPlCheckAddress
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
_023426E4:
	ldrb r0, [r4, #0xf5]
	cmp r0, #0
	bne _02342730
	add r0, r4, #0xc0
	bl DWC_BACKUPlCheckAddress
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	add r0, r4, #0xc4
	bl DWC_BACKUPlCheckAddress
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	add r0, r4, #0xc0
	add r1, r4, #0xf0
	bl DWC_BACKUPlCheckIp
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
_02342730:
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end SceneSetList_IsCorrect

	arm_func_start SceneSetList_ProcError
SceneSetList_ProcError: ; 0x02342738
	stmdb sp!, {r3, lr}
	bl Dwci_WinlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl Dwci_SndlPlay
	bl Dwci_WinlEnd
	ldr r0, _02342770 ; =ov02_0235AAEC
	ldr r0, [r0, #8]
	ldr r0, [r0, #0xc]
	bl Dwci_ScreenlSetPalette
	ldr r0, _02342774 ; =SceneSetList_ProcError1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342770: .word ov02_0235AAEC
_02342774: .word SceneSetList_ProcError1
	arm_func_end SceneSetList_ProcError

	arm_func_start SceneSetList_ProcError1
SceneSetList_ProcError1: ; 0x02342778
	stmdb sp!, {r3, lr}
	bl Dwci_WinlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02342794 ; =SceneSetList_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02342794: .word SceneSetList_ProcScene
	arm_func_end SceneSetList_ProcError1

	arm_func_start Dwci_SetListReturn
Dwci_SetListReturn: ; 0x02342798
	ldr r1, _023427A4 ; =ov02_0235AAEC
	strb r0, [r1, #1]
	bx lr
	.align 2, 0
_023427A4: .word ov02_0235AAEC
	arm_func_end Dwci_SetListReturn
