	.include "asm/macros.inc"
	.include "overlay_02_sceneSetEditAddress.inc"

	.text

	arm_func_start Dwci_SceneSetEditAddress
Dwci_SceneSetEditAddress: ; 0x0233EFC8
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x20
	ldr r4, _0233F128 ; =ov02_02352A74
	ldr ip, _0233F12C ; =ov02_02352A5C
	ldmia r4!, {r0, r1, r2, r3}
	add r5, sp, #0xc
	stmia r5!, {r0, r1, r2, r3}
	ldr r4, [r4]
	ldrb lr, [ip, #0xa]
	str r4, [r5]
	ldrb r5, [ip, #8]
	ldrb r4, [ip, #9]
	ldrb r3, [ip, #0xb]
	ldrb r2, [ip, #0xc]
	mov r0, #0x18
	mov r1, #4
	strb r5, [sp, #4]
	strb r4, [sp, #5]
	strb lr, [sp, #6]
	strb r3, [sp, #7]
	strb r2, [sp, #8]
	bl DWCi_HEAPlAllocEx
	ldr r2, _0233F130 ; =ov02_0235AAE4
	mov r1, #0
	str r0, [r2]
	add r0, sp, #0
	bl Dwci_GetParam2
	ldr r0, _0233F130 ; =ov02_0235AAE4
	ldr r2, [sp]
	add r1, sp, #0xc
	ldr r0, [r0]
	ldr r1, [r1, r2, lsl #2]
	add r0, r0, #8
	blx r1
	ldr r0, _0233F130 ; =ov02_0235AAE4
	ldr r1, _0233F134 ; =ov02_02353970
	ldr r4, [r0]
	mov r2, #3
	add r0, r4, #8
	bl memcmp
	cmp r0, #0
	movne r0, #3
	strneb r0, [r4, #0x14]
	bne _0233F098
	add r0, r4, #8
	mov r1, #0
	mov r2, #0xc
	bl MI_CpuFill8
	ldr r0, _0233F130 ; =ov02_0235AAE4
	mov r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x14]
_0233F098:
	bl SceneSetEditAddress_InitGraphics
	ldr r0, [sp]
	add r0, r0, #0xb
	bl Dwci_HLlLoad
	ldr r2, [sp]
	add r0, sp, #4
	ldrb r0, [r0, r2]
	mvn r1, #0
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	mov r0, #2
	bl Dwci_CmnlStep
	mov r0, #0
	mov r1, r0
	bl Dwci_FntlFormBgEx
	ldr r2, _0233F130 ; =ov02_0235AAE4
	mov r1, #0x3f
	ldr r2, [r2]
	str r0, [r2]
	mov r0, #0
	bl Dwci_CeinlSetExObj
	ldr r1, _0233F130 ; =ov02_0235AAE4
	ldr r2, [r1]
	str r0, [r2, #4]
	ldr r0, [r1]
	ldr r1, [r0, #4]
	ldrh r0, [r1, #4]
	bic r0, r0, #0xc00
	orr r0, r0, #0xc00
	strh r0, [r1, #4]
	bl SceneSetEditAddress_DispCaret
	bl SceneSetEditAddress_DrawAddress
	ldr r0, _0233F138 ; =SceneSetEditAddress_ProcInit
	bl Dwci_ChangeScene
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0233F128: .word ov02_02352A74
_0233F12C: .word ov02_02352A5C
_0233F130: .word ov02_0235AAE4
_0233F134: .word ov02_02353970
_0233F138: .word SceneSetEditAddress_ProcInit
	arm_func_end Dwci_SceneSetEditAddress

	arm_func_start SceneSetEditAddress_InitGraphics
SceneSetEditAddress_InitGraphics: ; 0x0233F13C
	stmdb sp!, {r3, lr}
	ldr r0, _0233F1D0 ; =ov02_02353974
	ldr r1, _0233F1D4 ; =GX_LoadOBJPltt
	bl Dwci_CmnlLoadResource
	ldr r0, _0233F1D8 ; =ov02_02353988
	ldr r1, _0233F1DC ; =GX_LoadBG2Char
	bl Dwci_CmnlLoadResource
	ldr r0, _0233F1E0 ; =ov02_023539A0
	ldr r1, _0233F1E4 ; =GX_LoadBGPltt
	bl Dwci_CmnlLoadResource
	ldr r0, _0233F1E8 ; =ov02_023539B8
	ldr r1, _0233F1EC ; =GX_LoadBG2Scr
	bl Dwci_CmnlLoadResource
	ldr r3, _0233F1F0 ; =0x04001008
	ldr r1, _0233F1F4 ; =0x0400000A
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
_0233F1D0: .word ov02_02353974
_0233F1D4: .word GX_LoadOBJPltt
_0233F1D8: .word ov02_02353988
_0233F1DC: .word GX_LoadBG2Char
_0233F1E0: .word ov02_023539A0
_0233F1E4: .word GX_LoadBGPltt
_0233F1E8: .word ov02_023539B8
_0233F1EC: .word GX_LoadBG2Scr
_0233F1F0: .word 0x04001008
_0233F1F4: .word 0x0400000A
	arm_func_end SceneSetEditAddress_InitGraphics

	arm_func_start SceneSetEditAddress_ProcInit
SceneSetEditAddress_ProcInit: ; 0x0233F1F8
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
	ldr r0, _0233F248 ; =SceneSetEditAddress_ProcInit1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233F248: .word SceneSetEditAddress_ProcInit1
	arm_func_end SceneSetEditAddress_ProcInit

	arm_func_start SceneSetEditAddress_ProcInit1
SceneSetEditAddress_ProcInit1: ; 0x0233F24C
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_KB10lInit
	mov r0, #0x14
	bl Dwci_SndlPlay
	ldr r0, _0233F2D0 ; =ov02_0235AAE4
	ldr r0, [r0]
	ldrb r0, [r0, #0x14]
	cmp r0, #0
	bne _0233F2A4
	mov r0, #0
	bl Dwci_KB10lSetErase
	mov r0, #0
	bl Dwci_KB10lSetShift
	b _0233F2C4
_0233F2A4:
	mov r0, #0x1a
	bl IsOver
	cmp r0, #0
	beq _0233F2BC
	mov r0, #0
	bl Dwci_KB10lSetInput
_0233F2BC:
	mov r0, #0
	bl Dwci_KB10lSetShift
_0233F2C4:
	ldr r0, _0233F2D4 ; =SceneSetEditAddress_ProcInit2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233F2D0: .word ov02_0235AAE4
_0233F2D4: .word SceneSetEditAddress_ProcInit2
	arm_func_end SceneSetEditAddress_ProcInit1

	arm_func_start SceneSetEditAddress_ProcInit2
SceneSetEditAddress_ProcInit2: ; 0x0233F2D8
	stmdb sp!, {r3, lr}
	bl Dwci_KB10lGet
	cmp r0, #0x1f
	ldmeqia sp!, {r3, pc}
	ldr r0, _0233F2F4 ; =SceneSetEditAddress_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233F2F4: .word SceneSetEditAddress_ProcScene
	arm_func_end SceneSetEditAddress_ProcInit2

	arm_func_start SceneSetEditAddress_ProcScene
SceneSetEditAddress_ProcScene: ; 0x0233F2F8
	stmdb sp!, {r3, lr}
	bl SceneSetEditAddress_Input
	bl SceneSetEditAddress_Draw
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetEditAddress_ProcScene

	arm_func_start SceneSetEditAddress_Input
SceneSetEditAddress_Input: ; 0x0233F308
	stmdb sp!, {r3, r4, r5, lr}
	bl Dwci_KB10lGet
	mov r4, r0
	cmp r4, #0
	bgt _0233F324
	ldmeqia sp!, {r3, r4, r5, pc}
	b _0233F4E8
_0233F324:
	sub r0, r4, #0x10
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _0233F4E8
_0233F334: ; jump table
	b _0233F348 ; case 0
	b _0233F3F0 ; case 1
	b _0233F444 ; case 2
	b _0233F468 ; case 3
	ldmia sp!, {r3, r4, r5, pc} ; case 4
_0233F348:
	ldr r0, _0233F60C ; =ov02_0235AAE4
	ldr r1, [r0]
	ldrb r0, [r1, #0x14]
	cmp r0, #0
	ldreqb r0, [r1, #0xa]
	cmpeq r0, #0
	beq _0233F600
	mov r0, #3
	bl Dwci_SndlPlay
	ldr r0, _0233F60C ; =ov02_0235AAE4
	ldr r2, [r0]
	ldrb r1, [r2, #0x14]
	add r0, r1, r1, lsl #1
	add r0, r0, #2
	add r0, r2, r0
	ldrb r0, [r0, #8]
	cmp r0, #0
	subeq r0, r1, #1
	streqb r0, [r2, #0x14]
	ldr r0, _0233F60C ; =ov02_0235AAE4
	mov r1, #0
	ldr r3, [r0]
	mov r2, #3
	ldrb r0, [r3, #0x14]
	add r3, r3, #8
	add r0, r0, r0, lsl #1
	add r0, r3, r0
	bl MI_CpuFill8
	ldr r0, _0233F60C ; =ov02_0235AAE4
	ldr r1, [r0]
	ldrb r0, [r1, #0x14]
	cmp r0, #0
	ldreqb r0, [r1, #0xa]
	cmpeq r0, #0
	bne _0233F3DC
	mov r0, #0
	bl Dwci_KB10lSetErase
_0233F3DC:
	mov r0, #1
	bl Dwci_KB10lSetInput
	mov r0, #0
	bl Dwci_KB10lSetShift
	b _0233F600
_0233F3F0:
	ldr r0, _0233F60C ; =ov02_0235AAE4
	ldr r1, [r0]
	ldrb r0, [r1, #0x14]
	cmp r0, #3
	bhs _0233F600
	add r0, r0, r0, lsl #1
	add r0, r0, #2
	add r0, r1, r0
	ldrb r0, [r0, #8]
	cmp r0, #0
	beq _0233F600
	mov r0, #1
	bl Dwci_SndlPlay
	ldr r1, _0233F60C ; =ov02_0235AAE4
	mov r0, #0
	ldr r2, [r1]
	ldrb r1, [r2, #0x14]
	add r1, r1, #1
	strb r1, [r2, #0x14]
	bl Dwci_KB10lSetShift
	b _0233F600
_0233F444:
	ldr r0, _0233F60C ; =ov02_0235AAE4
	mov r2, #0
	ldr r1, [r0]
	mov r0, #7
	strb r2, [r1, #0x15]
	bl Dwci_SndlPlay
	ldr r0, _0233F610 ; =SceneSetEditAddress_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, r4, r5, pc}
_0233F468:
	bl SceneSetEditAddress_IsCorrect
	cmp r0, #0
	beq _0233F490
	mov r0, #6
	bl Dwci_SndlPlay
	ldr r0, _0233F60C ; =ov02_0235AAE4
	mov r1, #1
	ldr r0, [r0]
	strb r1, [r0, #0x15]
	b _0233F4A8
_0233F490:
	ldr r0, _0233F60C ; =ov02_0235AAE4
	mov r2, #2
	ldr r1, [r0]
	mov r0, #9
	strb r2, [r1, #0x15]
	bl Dwci_SndlPlay
_0233F4A8:
	ldr r1, _0233F60C ; =ov02_0235AAE4
	mov r3, #3
	ldr r2, [r1]
	ldr r0, _0233F614 ; =0xC1FFFCFF
	strb r3, [r2, #0x14]
	ldr r1, [r1]
	ldr r2, [r1, #4]
	ldr r1, [r2]
	and r0, r1, r0
	orr r0, r0, #0x200
	str r0, [r2]
	bl SceneSetEditAddress_DispCaret
	bl ArrangeAddress
	ldr r0, _0233F610 ; =SceneSetEditAddress_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, r4, r5, pc}
_0233F4E8:
	ldr r0, _0233F60C ; =ov02_0235AAE4
	ldr r0, [r0]
	ldrb r0, [r0, #0x14]
	cmp r0, #3
	bne _0233F50C
	mov r0, #0x1a
	bl IsOver
	cmp r0, #0
	bne _0233F600
_0233F50C:
	mov r0, #1
	bl Dwci_SndlPlay
	ldr r0, _0233F60C ; =ov02_0235AAE4
	ldr r2, [r0]
	ldrb r1, [r2, #0x14]
	add r5, r2, #8
	add lr, r1, r1, lsl #1
	add ip, lr, #2
	ldrb r3, [r5, ip]
	cmp r3, #0
	streqb r4, [r5, ip]
	beq _0233F5A4
	add r2, lr, #1
	ldrb r1, [r5, r2]
	cmp r1, #0
	bne _0233F580
	strb r3, [r5, r2]
	mov r0, #0x1a
	strb r4, [r5, ip]
	bl IsOver
	cmp r0, #0
	beq _0233F5A4
	ldr r0, _0233F60C ; =ov02_0235AAE4
	ldr r1, [r0]
	ldrb r0, [r1, #0x14]
	cmp r0, #3
	addlo r0, r0, #1
	strlob r0, [r1, #0x14]
	b _0233F5A4
_0233F580:
	strb r1, [r5, lr]
	ldrb r1, [r5, ip]
	strb r1, [r5, r2]
	strb r4, [r5, ip]
	ldr r1, [r0]
	ldrb r0, [r1, #0x14]
	cmp r0, #3
	addlo r0, r0, #1
	strlob r0, [r1, #0x14]
_0233F5A4:
	mov r0, #1
	bl Dwci_KB10lSetErase
	ldr r0, _0233F60C ; =ov02_0235AAE4
	ldr r0, [r0]
	ldrb r0, [r0, #0x14]
	cmp r0, #3
	bhs _0233F5CC
	mov r0, #1
	bl Dwci_KB10lSetShift
	b _0233F5D4
_0233F5CC:
	mov r0, #0
	bl Dwci_KB10lSetShift
_0233F5D4:
	ldr r0, _0233F60C ; =ov02_0235AAE4
	ldr r0, [r0]
	ldrb r0, [r0, #0x14]
	cmp r0, #3
	bne _0233F600
	mov r0, #0x1a
	bl IsOver
	cmp r0, #0
	beq _0233F600
	mov r0, #0
	bl Dwci_KB10lSetInput
_0233F600:
	bl SceneSetEditAddress_DrawAddress
	bl SceneSetEditAddress_DispCaret
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0233F60C: .word ov02_0235AAE4
_0233F610: .word SceneSetEditAddress_EndScene
_0233F614: .word 0xC1FFFCFF
	arm_func_end SceneSetEditAddress_Input

	arm_func_start IsOver
IsOver: ; 0x0233F618
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r1, _0233F6A8 ; =ov02_0235AAE4
	mov r4, r0
	ldr r1, [r1]
	ldrb r0, [r1, #0x14]
	add r3, r1, #8
	add r2, r0, r0, lsl #1
	ldrb r0, [r3, r2]
	cmp r0, #0
	cmpne r0, #0x20
	addne sp, sp, #4
	movne r0, #1
	ldmneia sp!, {r3, r4, pc}
	add r0, r3, r2
	add r1, sp, #0
	mov r2, #3
	bl MI_CpuCopy8
	mov r2, #0
	add r3, sp, #0
	strb r2, [sp, #3]
	mov r0, #0x20
_0233F670:
	ldrb r1, [r3]
	cmp r1, #0
	bne _0233F68C
	add r2, r2, #1
	cmp r2, #3
	strb r0, [r3], #1
	blt _0233F670
_0233F68C:
	add r0, sp, #0
	bl atoi
	cmp r0, r4
	movge r0, #1
	movlt r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_0233F6A8: .word ov02_0235AAE4
	arm_func_end IsOver

	arm_func_start SceneSetEditAddress_Draw
SceneSetEditAddress_Draw: ; 0x0233F6AC
	bx lr
	arm_func_end SceneSetEditAddress_Draw

	arm_func_start SceneSetEditAddress_EndScene
SceneSetEditAddress_EndScene: ; 0x0233F6B0
	stmdb sp!, {r3, lr}
	mov r0, #8
	bl Dwci_EfflWait
	ldr r0, _0233F6C8 ; =SceneSetEditAddress_EndScene1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233F6C8: .word SceneSetEditAddress_EndScene1
	arm_func_end SceneSetEditAddress_EndScene

	arm_func_start SceneSetEditAddress_EndScene1
SceneSetEditAddress_EndScene1: ; 0x0233F6CC
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_KB10lEnd
	mov r0, #0x15
	bl Dwci_SndlPlay
	ldr r0, _0233F6F8 ; =SceneSetEditAddress_EndScene2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233F6F8: .word SceneSetEditAddress_EndScene2
	arm_func_end SceneSetEditAddress_EndScene1

	arm_func_start SceneSetEditAddress_EndScene2
SceneSetEditAddress_EndScene2: ; 0x0233F6FC
	stmdb sp!, {r3, lr}
	bl Dwci_KB10lIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233F778 ; =ov02_0235AAE4
	ldr r0, [r0]
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	bne _0233F72C
	ldr r0, _0233F77C ; =SceneSetEditAddress_EndScene3
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_0233F72C:
	mov r2, #1
	cmp r0, #2
	mov ip, #0
	sub r3, r2, #2
	bne _0233F75C
	mov r0, #6
	mov r1, #3
	str ip, [sp]
	bl Dwci_WinlInitEx
	ldr r0, _0233F780 ; =SceneSetEditAddress_ProcError
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_0233F75C:
	mov r0, #0x47
	mov r1, #2
	str ip, [sp]
	bl Dwci_WinlInitEx
	ldr r0, _0233F784 ; =SceneSetEditAddress_ProcWin
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233F778: .word ov02_0235AAE4
_0233F77C: .word SceneSetEditAddress_EndScene3
_0233F780: .word SceneSetEditAddress_ProcError
_0233F784: .word SceneSetEditAddress_ProcWin
	arm_func_end SceneSetEditAddress_EndScene2

	arm_func_start SceneSetEditAddress_EndScene3
SceneSetEditAddress_EndScene3: ; 0x0233F788
	stmdb sp!, {r3, lr}
	bl DWCi_COMMENTlDelete
	ldr r0, _0233F818 ; =ov02_0235AAE4
	ldr r0, [r0]
	ldr r0, [r0, #4]
	bl DWCi_OBJlDelete
	mov r0, #0
	bl Dwci_FntlDeleteBgLcd
	ldr r0, _0233F81C ; =ov02_023539D0
	ldr r1, _0233F820 ; =GX_LoadOBJPltt
	bl Dwci_CmnlLoadResource
	mov r0, #1
	mov r1, r0
	bl Dwci_GXlInvisible
	mov r0, #0
	mov r1, #0x15
	bl Dwci_GXlInvisible
	add r0, sp, #0
	mov r1, #0
	bl Dwci_GetParam2
	ldr r0, [sp]
	mov r1, #1
	cmp r0, #3
	addge r0, r0, #1
	strge r0, [sp]
	mov r0, #2
	bl Dwci_SetParam
	ldr r1, [sp]
	mov r0, #0
	add r1, r1, #3
	bl Dwci_SetParam2
	ldr r0, _0233F824 ; =Dwci_SceneSetList
	bl Dwci_ChangeScene
	ldr r0, _0233F828 ; =ov02_0235AAE4
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233F818: .word ov02_0235AAE4
_0233F81C: .word ov02_023539D0
_0233F820: .word GX_LoadOBJPltt
_0233F824: .word Dwci_SceneSetList
_0233F828: .word ov02_0235AAE4
	arm_func_end SceneSetEditAddress_EndScene3

	arm_func_start SceneSetEditAddress_DrawAddress
SceneSetEditAddress_DrawAddress: ; 0x0233F82C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x1c
	ldr r0, _0233F8E4 ; =ov02_0235AAE4
	ldr r1, _0233F8E8 ; =ov02_02352A5C
	ldr r0, [r0]
	ldrh r5, [r1, #0xe]
	ldrh r4, [r1, #0x10]
	mov r3, #0xb
	mov r2, #0x10
	ldr r0, [r0]
	mov r1, #0
	strh r5, [sp, #0x14]
	strh r4, [sp, #0x16]
	strh r3, [sp, #0x18]
	strh r2, [sp, #0x1a]
	bl Dwci_FntlClear
	mov r4, #0
	ldr r5, _0233F8EC ; =ov02_02352A9C
	ldr r6, _0233F8E4 ; =ov02_0235AAE4
	strh r4, [sp, #0x12]
	mov sb, #2
	mov r8, #0x480
	add r7, sp, #0x10
_0233F888:
	ldr ip, [r6]
	ldrb r1, [r5], #1
	add r0, ip, r4
	ldrb r3, [r0, #8]
	ldrh r0, [sp, #0x1a]
	ldrh r2, [sp, #0x16]
	strh r3, [sp, #0x10]
	stmia sp, {r0, sb}
	str r8, [sp, #8]
	str r7, [sp, #0xc]
	ldrh r3, [sp, #0x18]
	ldr r0, [ip]
	strh r1, [sp, #0x14]
	bl Dwci_FntlDrawRect
	add r4, r4, #1
	cmp r4, #0xc
	blt _0233F888
	ldr r0, _0233F8E4 ; =ov02_0235AAE4
	ldr r0, [r0]
	ldr r0, [r0]
	bl Dwci_FntlRenewBg
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_0233F8E4: .word ov02_0235AAE4
_0233F8E8: .word ov02_02352A5C
_0233F8EC: .word ov02_02352A9C
	arm_func_end SceneSetEditAddress_DrawAddress

	arm_func_start SceneSetEditAddress_DispCaret
SceneSetEditAddress_DispCaret: ; 0x0233F8F0
	ldr r0, _0233F938 ; =ov02_0235AAE4
	ldr r2, [r0]
	ldrb r0, [r2, #0x14]
	ldr r3, [r2, #4]
	cmp r0, #3
	movgt r0, #3
	add r1, r0, r0, lsl #1
	ldr r0, _0233F93C ; =ov02_02352A9C
	add r1, r1, #2
	ldrb r2, [r0, r1]
	ldr r1, [r3]
	ldr r0, _0233F940 ; =0xFE00FF00
	mov r2, r2, lsl #0x17
	and r0, r1, r0
	orr r0, r0, #0x28
	orr r0, r0, r2, lsr #7
	str r0, [r3]
	bx lr
	.align 2, 0
_0233F938: .word ov02_0235AAE4
_0233F93C: .word ov02_02352A9C
_0233F940: .word 0xFE00FF00
	arm_func_end SceneSetEditAddress_DispCaret

	arm_func_start SceneSetEditAddress_ProcWin
SceneSetEditAddress_ProcWin: ; 0x0233F944
	stmdb sp!, {r3, lr}
	bl Dwci_WinlGet
	ldr r1, _0233F998 ; =ov02_0235AAE4
	ldr r2, [r1]
	strb r0, [r2, #0x15]
	ldr r0, [r1]
	ldrb r0, [r0, #0x15]
	cmp r0, #0
	beq _0233F974
	cmp r0, #1
	beq _0233F980
	ldmia sp!, {r3, pc}
_0233F974:
	mov r0, #7
	bl Dwci_SndlPlay
	b _0233F988
_0233F980:
	mov r0, #0xe
	bl Dwci_SndlPlay
_0233F988:
	bl Dwci_WinlEnd
	ldr r0, _0233F99C ; =SceneSetEditAddress_ProcWin1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233F998: .word ov02_0235AAE4
_0233F99C: .word SceneSetEditAddress_ProcWin1
	arm_func_end SceneSetEditAddress_ProcWin

	arm_func_start SceneSetEditAddress_ProcWin1
SceneSetEditAddress_ProcWin1: ; 0x0233F9A0
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x18
	ldr lr, _0233FA40 ; =ov02_02352A88
	add ip, sp, #4
	ldmia lr!, {r0, r1, r2, r3}
	stmia ip!, {r0, r1, r2, r3}
	ldr r0, [lr]
	str r0, [ip]
	bl Dwci_WinlIsInit
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r3, pc}
	ldr r0, _0233FA44 ; =ov02_0235AAE4
	ldr r1, [r0]
	ldrb r0, [r1, #0x15]
	cmp r0, #0
	bne _0233FA08
	ldr r3, [r1, #4]
	ldr r1, _0233FA48 ; =0xC1FFFCFF
	ldr r2, [r3]
	ldr r0, _0233FA4C ; =SceneSetEditAddress_ProcInit1
	and r1, r2, r1
	str r1, [r3]
	bl Dwci_ChangeScene
	add sp, sp, #0x18
	ldmia sp!, {r3, pc}
_0233FA08:
	add r0, sp, #0
	mov r1, #0
	bl Dwci_GetParam2
	ldr r0, _0233FA44 ; =ov02_0235AAE4
	ldr r2, [sp]
	add r1, sp, #4
	ldr r0, [r0]
	ldr r1, [r1, r2, lsl #2]
	add r0, r0, #8
	blx r1
	ldr r0, _0233FA50 ; =SceneSetEditAddress_EndScene3
	bl Dwci_ChangeScene
	add sp, sp, #0x18
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233FA40: .word ov02_02352A88
_0233FA44: .word ov02_0235AAE4
_0233FA48: .word 0xC1FFFCFF
_0233FA4C: .word SceneSetEditAddress_ProcInit1
_0233FA50: .word SceneSetEditAddress_EndScene3
	arm_func_end SceneSetEditAddress_ProcWin1

	arm_func_start ArrangeAddress
ArrangeAddress: ; 0x0233FA54
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, #0
	ldr r0, _0233FAC8 ; =ov02_0235AAE4
	mov r6, r4
	mov r1, #0x20
	mov r2, #0x30
	mov ip, r4
_0233FA70:
	ldr r3, [r0]
	mov r5, ip
	add r3, r3, #8
	add lr, r3, r6
_0233FA80:
	ldrb r3, [lr, r5]
	cmp r3, #0x30
	cmpne r3, #0x20
	cmpne r3, #0
	bne _0233FAB0
	cmp r5, #2
	moveq r3, r2
	movne r3, r1
	strb r3, [lr, r5]
	add r5, r5, #1
	cmp r5, #3
	blt _0233FA80
_0233FAB0:
	add r4, r4, #1
	cmp r4, #4
	add r6, r6, #3
	blt _0233FA70
	bl SceneSetEditAddress_DrawAddress
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0233FAC8: .word ov02_0235AAE4
	arm_func_end ArrangeAddress

	arm_func_start SceneSetEditAddress_IsCorrect
SceneSetEditAddress_IsCorrect: ; 0x0233FACC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0xc
	ldr r2, _0233FC18 ; =ov02_02352A5C
	mov r0, #0
	ldrb ip, [r2]
	ldrb r3, [r2, #1]
	ldr r1, _0233FC1C ; =ov02_0235AAE4
	strb ip, [sp, #8]
	strb r3, [sp, #9]
	ldrb ip, [r2, #2]
	ldrb r3, [r2, #3]
	ldr r2, [r1]
	add r4, sp, #8
	strb ip, [sp, #0xa]
	mov r7, r0
	strb r3, [sp, #0xb]
	add lr, r2, #8
	mov ip, r0
_0233FB14:
	ldrb r1, [lr, r7]
	add r5, lr, r7
	cmp r1, #0x20
	beq _0233FB58
	mov r6, ip
	mov r8, r4
_0233FB2C:
	ldrb r3, [r5, r6]
	ldrb r1, [r8]
	cmp r3, r1
	addhi sp, sp, #0xc
	movhi r0, #0
	ldmhiia sp!, {r3, r4, r5, r6, r7, r8, pc}
	blo _0233FB58
	add r6, r6, #1
	cmp r6, #3
	add r8, r8, #1
	blt _0233FB2C
_0233FB58:
	add r0, r0, #1
	cmp r0, #4
	add r7, r7, #3
	blt _0233FB14
	add r1, sp, #0
	add r0, r2, #8
	bl Dwci_SettinglConvAddress
	add r0, sp, #4
	mov r1, #0
	bl Dwci_GetParam2
	ldr r0, [sp, #4]
	cmp r0, #1
	bne _0233FBFC
	mov r4, #0
	mov r1, #1
	add r5, sp, #0
	mov r6, r4
	mov r2, r1
	mov ip, r4
_0233FBA4:
	ldrb r3, [r5]
	mov r7, ip
_0233FBAC:
	cmp r4, #0
	rsb r0, r7, #7
	beq _0233FBCC
	tst r3, r2, lsl r0
	beq _0233FBD4
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_0233FBCC:
	tst r3, r1, lsl r0
	moveq r4, r1
_0233FBD4:
	add r7, r7, #1
	cmp r7, #8
	blt _0233FBAC
	add r6, r6, #1
	cmp r6, #4
	add r5, r5, #1
	blt _0233FBA4
	add sp, sp, #0xc
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_0233FBFC:
	add r0, sp, #0
	bl DWC_BACKUPlCheckAddress
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0233FC18: .word ov02_02352A5C
_0233FC1C: .word ov02_0235AAE4
	arm_func_end SceneSetEditAddress_IsCorrect

	arm_func_start SceneSetEditAddress_ProcError
SceneSetEditAddress_ProcError: ; 0x0233FC20
	stmdb sp!, {r3, lr}
	bl Dwci_WinlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl Dwci_SndlPlay
	bl Dwci_WinlEnd
	ldr r0, _0233FC48 ; =SceneSetEditAddress_ProcError1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233FC48: .word SceneSetEditAddress_ProcError1
	arm_func_end SceneSetEditAddress_ProcError

	arm_func_start SceneSetEditAddress_ProcError1
SceneSetEditAddress_ProcError1: ; 0x0233FC4C
	stmdb sp!, {r3, lr}
	bl Dwci_WinlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233FC84 ; =ov02_0235AAE4
	ldr r1, _0233FC88 ; =0xC1FFFCFF
	ldr r2, [r0]
	ldr r0, _0233FC8C ; =SceneSetEditAddress_ProcInit1
	ldr r3, [r2, #4]
	ldr r2, [r3]
	and r1, r2, r1
	str r1, [r3]
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233FC84: .word ov02_0235AAE4
_0233FC88: .word 0xC1FFFCFF
_0233FC8C: .word SceneSetEditAddress_ProcInit1
	arm_func_end SceneSetEditAddress_ProcError1
