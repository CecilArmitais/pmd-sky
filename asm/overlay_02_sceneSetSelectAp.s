	.include "asm/macros.inc"
	.include "overlay_02_sceneSetSelectAp.inc"

	.text

	arm_func_start Dwci_SceneSetSelectAp
Dwci_SceneSetSelectAp: ; 0x02343DB0
	stmdb sp!, {r3, lr}
	mov r0, #0x20
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	ldr r1, _02343E08 ; =ov02_0235AB0C
	mov r2, #0
	str r0, [r1, #4]
	strb r2, [r0, #0x1d]
	bl SceneSetSelectAp_InitGraphics
	mov r0, #1
	bl Dwci_HLlLoad
	mov r0, #0x2f
	sub r1, r0, #0x30
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	mov r0, #0
	bl Dwci_CmnlStep
	bl SceneSetSelectAp_InitObj
	bl SceneSetSelectAp_DispFocus
	ldr r0, _02343E0C ; =SceneSetSelectAp_ProcInit
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343E08: .word ov02_0235AB0C
_02343E0C: .word SceneSetSelectAp_ProcInit
	arm_func_end Dwci_SceneSetSelectAp

	arm_func_start SceneSetSelectAp_InitGraphics
SceneSetSelectAp_InitGraphics: ; 0x02343E10
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x18
	ldr ip, _02343EF0 ; =ov02_02352BE8
	add r3, sp, #0
	mov r2, #0xb
_02343E24:
	ldrb r1, [ip]
	ldrb r0, [ip, #1]
	add ip, ip, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _02343E24
	ldr r0, _02343EF4 ; =ov02_02353B88
	ldr r1, _02343EF8 ; =GX_LoadOBJPltt
	bl Dwci_CmnlLoadResource
	ldr r0, _02343EFC ; =ov02_02353B9C
	ldr r1, _02343F00 ; =GX_LoadBG2Char
	bl Dwci_CmnlLoadResource
	ldr r0, _02343F04 ; =ov02_02353BB4
	ldr r1, _02343F08 ; =GX_LoadBGPltt
	bl Dwci_CmnlLoadResource
	ldr r0, _02343F0C ; =ov02_02353BCC
	ldr r1, _02343F10 ; =GX_LoadBG2Scr
	bl Dwci_CmnlLoadResource
	add r0, sp, #0
	bl Dwci_Char
	mov r1, #0
	mov r2, #4
	bl Dwci_ArclReadEx
	ldr r2, _02343F14 ; =ov02_0235AB0C
	mov r1, #0x10
	ldr r2, [r2, #4]
	str r0, [r2]
	mov r0, #1
	bl Dwci_GXlVisible
	ldr r2, _02343F18 ; =0x04001008
	ldr r1, _02343F1C ; =0x0400000A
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
	add sp, sp, #0x18
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343EF0: .word ov02_02352BE8
_02343EF4: .word ov02_02353B88
_02343EF8: .word GX_LoadOBJPltt
_02343EFC: .word ov02_02353B9C
_02343F00: .word GX_LoadBG2Char
_02343F04: .word ov02_02353BB4
_02343F08: .word GX_LoadBGPltt
_02343F0C: .word ov02_02353BCC
_02343F10: .word GX_LoadBG2Scr
_02343F14: .word ov02_0235AB0C
_02343F18: .word 0x04001008
_02343F1C: .word 0x0400000A
	arm_func_end SceneSetSelectAp_InitGraphics

	arm_func_start SceneSetSelectAp_InitObj
SceneSetSelectAp_InitObj: ; 0x02343F20
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, #0
	ldr r6, _0234401C ; =ov02_02352BFE
	ldr r5, _02344020 ; =ov02_02352BDC
	ldr r4, _02344024 ; =ov02_0235AB0C
	mov fp, sl
	mvn r7, #0
	mov r8, #3
_02343F40:
	mov r0, sl
	bl DWCi_SETTINGlGetSetType
	mov sb, r0
	cmp sb, #0xff
	moveq sb, r8
	beq _02343FB4
	mov r0, fp
	mov r1, #0x11
	mov r2, #1
	bl Dwci_CeinlSetExCell
	ldr r1, [r4, #4]
	add r3, sl, #3
	add r1, r1, sl, lsl #2
	str r0, [r1, #0x10]
	mov r2, r3, lsl #2
	ldr r0, [r4, #4]
	add r3, r6, r3, lsl #2
	add r0, r0, sl, lsl #2
	ldrh r2, [r6, r2]
	ldrh r3, [r3, #2]
	ldr r0, [r0, #0x10]
	mov r1, r7
	bl DWCi_CELLlSetPosition
	ldr r0, [r4, #4]
	mov r1, r7
	add r0, r0, sl, lsl #2
	ldr r0, [r0, #0x10]
	mov r2, #3
	bl DWCi_CELLlSetPriority
_02343FB4:
	ldrb r1, [r5, sb]
	mov r0, #0
	mov r2, #1
	bl Dwci_CeinlSetExCell
	ldr r1, [r4, #4]
	mov r2, sl, lsl #2
	add r1, r1, sl, lsl #2
	str r0, [r1, #4]
	ldr r0, [r4, #4]
	add r3, r6, sl, lsl #2
	add r0, r0, sl, lsl #2
	ldrh r2, [r6, r2]
	ldrh r3, [r3, #2]
	ldr r0, [r0, #4]
	mov r1, r7
	bl DWCi_CELLlSetPosition
	ldr r0, [r4, #4]
	mov r1, r7
	add r0, r0, sl, lsl #2
	ldr r0, [r0, #4]
	mov r2, #3
	bl DWCi_CELLlSetPriority
	add sl, sl, #1
	cmp sl, #3
	blt _02343F40
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0234401C: .word ov02_02352BFE
_02344020: .word ov02_02352BDC
_02344024: .word ov02_0235AB0C
	arm_func_end SceneSetSelectAp_InitObj

	arm_func_start SceneSetSelectAp_ProcInit
SceneSetSelectAp_ProcInit: ; 0x02344028
	stmdb sp!, {r3, lr}
	mov r1, #1
	mov r2, r1
	mov r0, #2
	mov r3, #8
	bl Dwci_EfflFade
	mov r0, #2
	mov r1, #0
	mov r2, #0x14
	mov r3, #8
	bl Dwci_EfflFade
	mov r0, #1
	mov r1, r0
	bl Dwci_GXlVisible
	mov r0, #0
	mov r1, #0x14
	bl Dwci_GXlVisible
	ldr r0, _02344078 ; =SceneSetSelectAp_ProcInit1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02344078: .word SceneSetSelectAp_ProcInit1
	arm_func_end SceneSetSelectAp_ProcInit

	arm_func_start SceneSetSelectAp_ProcInit1
SceneSetSelectAp_ProcInit1: ; 0x0234407C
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
	ldr r0, _023440B4 ; =SceneSetSelectAp_ProcInit2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023440B4: .word SceneSetSelectAp_ProcInit2
	arm_func_end SceneSetSelectAp_ProcInit1

	arm_func_start SceneSetSelectAp_ProcInit2
SceneSetSelectAp_ProcInit2: ; 0x023440B8
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_STEPlGet
	cmp r0, #1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _023440E8 ; =SceneSetSelectAp_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023440E8: .word SceneSetSelectAp_ProcScene
	arm_func_end SceneSetSelectAp_ProcInit2

	arm_func_start SceneSetSelectAp_ProcScene
SceneSetSelectAp_ProcScene: ; 0x023440EC
	stmdb sp!, {r3, lr}
	bl SceneSetSelectAp_Input
	bl SceneSetSelectAp_Draw
	bl SceneSetSelectAp_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetSelectAp_ProcScene

	arm_func_start SceneSetSelectAp_Input
SceneSetSelectAp_Input: ; 0x02344100
	stmdb sp!, {r3, r4, r5, lr}
	ldr r5, _023441EC ; =ov02_02352C16
	mov r4, #0
_0234410C:
	mov r0, r5
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	beq _02344134
	mov r0, #1
	bl DWCi_BTNlSet
	ldr r0, _023441F0 ; =ov02_0235AB0C
	strb r4, [r0]
	bl SceneSetSelectAp_DispFocus
	ldmia sp!, {r3, r4, r5, pc}
_02344134:
	add r4, r4, #1
	cmp r4, #7
	add r5, r5, #8
	blo _0234410C
	mov r0, #1
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	beq _02344160
	mov r0, #1
	bl DWCi_BTNlSet
	ldmia sp!, {r3, r4, r5, pc}
_02344160:
	mov r0, #2
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	beq _0234417C
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, r4, r5, pc}
_0234417C:
	mov r0, #0x40
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _02344198
	mov r0, #1
	bl SceneSetSelectAp_MoveFocus
	ldmia sp!, {r3, r4, r5, pc}
_02344198:
	mov r0, #0x80
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _023441B4
	mov r0, #3
	bl SceneSetSelectAp_MoveFocus
	ldmia sp!, {r3, r4, r5, pc}
_023441B4:
	mov r0, #0x20
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _023441D0
	mov r0, #0
	bl SceneSetSelectAp_MoveFocus
	ldmia sp!, {r3, r4, r5, pc}
_023441D0:
	mov r0, #0x10
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, #2
	bl SceneSetSelectAp_MoveFocus
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_023441EC: .word ov02_02352C16
_023441F0: .word ov02_0235AB0C
	arm_func_end SceneSetSelectAp_Input

	arm_func_start SceneSetSelectAp_Draw
SceneSetSelectAp_Draw: ; 0x023441F4
	bx lr
	arm_func_end SceneSetSelectAp_Draw

	arm_func_start SceneSetSelectAp_Button
SceneSetSelectAp_Button: ; 0x023441F8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	bl DWCi_BTNlGet
	cmp r0, #0
	beq _0234421C
	cmp r0, #1
	beq _02344264
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_0234421C:
	bl Dwci_Entry
	cmp r0, #0
	beq _02344234
	cmp r0, #1
	beq _02344250
	b _02344308
_02344234:
	mov r0, #7
	bl Dwci_SndlPlay
	ldr r0, _02344318 ; =ov02_0235AB0C
	mov r1, #2
	ldr r0, [r0, #4]
	strb r1, [r0, #0x1d]
	b _02344308
_02344250:
	bl DWCi_BTNlDisable
	ldr r0, _0234431C ; =Dwci_SceneEnd
	bl Dwci_ChangeScene
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_02344264:
	ldr r0, _02344318 ; =ov02_0235AB0C
	mov r2, #1
	ldr r1, [r0, #4]
	strb r2, [r1, #0x1d]
	ldrb r0, [r0]
	cmp r0, #4
	blo _023442F0
	sub r4, r0, #4
	mov r0, r4
	bl DWCi_SETTINGlGetSetType
	cmp r0, #0xff
	bne _023442AC
	mov r0, #9
	bl Dwci_SndlPlay
	mvn r0, #0
	bl DWCi_BTNlSetForce
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_023442AC:
	mov r0, #6
	bl Dwci_SndlPlay
	bl Dwci_Language__0233961C
	ldr r1, _02344320 ; =ov02_02352C88
	add ip, r4, #1
	ldrsb r3, [r1, r0]
	mov r0, #0x46
	mov r1, #0
	mov r2, #1
	str ip, [sp]
	bl DWCi_WINlInitEx
	bl SceneSetSelectAp_DispPushClear
	bl DWCi_BTNlDisable
	ldr r0, _02344324 ; =SceneSetSelectAp_ProcErase
	bl Dwci_ChangeScene
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_023442F0:
	cmp r0, #2
	bhi _023442FC
	bl DWCi_SETTINGlSetSetting
_023442FC:
	mov r0, #6
	bl Dwci_SndlPlay
	bl SceneSetSelectAp_DispPush
_02344308:
	ldr r0, _02344328 ; =SceneSetSelectAp_EndScene
	bl Dwci_ChangeScene
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_02344318: .word ov02_0235AB0C
_0234431C: .word Dwci_SceneEnd
_02344320: .word ov02_02352C88
_02344324: .word SceneSetSelectAp_ProcErase
_02344328: .word SceneSetSelectAp_EndScene
	arm_func_end SceneSetSelectAp_Button

	arm_func_start SceneSetSelectAp_EndScene
SceneSetSelectAp_EndScene: ; 0x0234432C
	stmdb sp!, {r3, lr}
	ldr r0, _02344360 ; =ov02_0235AB0C
	ldr r0, [r0, #4]
	ldrb r0, [r0, #0x1d]
	cmp r0, #2
	bne _02344348
	bl DWCi_STEPlEnd
_02344348:
	bl DWCi_BTNlDisable
	mov r0, #8
	bl Dwci_EfflWait
	ldr r0, _02344364 ; =SceneSetSelectAp_EndScene1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02344360: .word ov02_0235AB0C
_02344364: .word SceneSetSelectAp_EndScene1
	arm_func_end SceneSetSelectAp_EndScene

	arm_func_start SceneSetSelectAp_EndScene1
SceneSetSelectAp_EndScene1: ; 0x02344368
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _023443E4 ; =ov02_0235AB0C
	ldr r1, [r0, #4]
	ldrb r1, [r1, #0x1d]
	cmp r1, #1
	bne _023443B0
	ldrb r0, [r0]
	cmp r0, #3
	beq _023443AC
	bl DWCi_SETTIGNlGet
	ldrb r0, [r0, #0xe7]
	cmp r0, #0xff
	beq _023443B0
_023443AC:
	bl DWCi_BTNlEnd
_023443B0:
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl Dwci_EfflFade
	mov r0, #3
	mov r1, #0
	mov r2, #0x14
	mov r3, #8
	bl Dwci_EfflFade
	ldr r0, _023443E8 ; =SceneSetSelectAp_EndScene2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023443E4: .word ov02_0235AB0C
_023443E8: .word SceneSetSelectAp_EndScene2
	arm_func_end SceneSetSelectAp_EndScene1

	arm_func_start SceneSetSelectAp_EndScene2
SceneSetSelectAp_EndScene2: ; 0x023443EC
	stmdb sp!, {r3, r4, r5, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	bl DWCi_STEPlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	bl DWCi_BTNlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r4, _02344570 ; =ov02_0235AB0C
	mov r5, #0
_02344430:
	ldr r0, [r4, #4]
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _02344448
	bl DWCi_CELLlDelete
_02344448:
	add r5, r5, #1
	cmp r5, #3
	blo _02344430
	ldr r4, _02344570 ; =ov02_0235AB0C
	mov r5, #0
_0234445C:
	ldr r0, [r4, #4]
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0x10]
	cmp r0, #0
	beq _02344474
	bl DWCi_CELLlDelete
_02344474:
	add r5, r5, #1
	cmp r5, #3
	blo _0234445C
	bl DWCi_FOCUSlDelete
	bl DWCi_COMMENTlDelete
	ldr r0, _02344570 ; =ov02_0235AB0C
	ldr r0, [r0, #4]
	ldr r0, [r0]
	bl Dwci_ArclRelease
	ldr r0, _02344574 ; =ov02_02353BE0
	ldr r1, _02344578 ; =GX_LoadOBJPltt
	bl Dwci_CmnlLoadResource
	mov r0, #1
	mov r1, r0
	bl Dwci_GXlInvisible
	mov r0, #0
	mov r1, #0x14
	bl Dwci_GXlInvisible
	ldr r0, _02344570 ; =ov02_0235AB0C
	ldr r1, [r0, #4]
	ldrb r1, [r1, #0x1d]
	cmp r1, #2
	bne _023444E8
	mov r0, #0
	mov r1, r0
	bl Dwci_SetParam
	ldr r0, _0234457C ; =DWCi_SceneMenu
	bl Dwci_ChangeScene
	b _02344564
_023444E8:
	ldrb r0, [r0]
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _02344564
_023444F8: ; jump table
	b _02344508 ; case 0
	b _02344508 ; case 1
	b _02344508 ; case 2
	b _02344550 ; case 3
_02344508:
	mov r0, #2
	mov r1, #0
	bl Dwci_SetParam
	bl DWCi_SETTIGNlGet
	ldrb r0, [r0, #0xe7]
	cmp r0, #0xff
	bne _02344530
	ldr r0, _02344580 ; =DWCi_SceneSetSelectWay
	bl Dwci_ChangeScene
	b _02344564
_02344530:
	mov r0, #0
	mov r1, r0
	bl Dwci_SetParam2
	mov r0, #0
	bl DWCi_SetListReturn
	ldr r0, _02344584 ; =DWCi_SceneSetList
	bl Dwci_ChangeScene
	b _02344564
_02344550:
	mov r0, #2
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _02344588 ; =Dwci_SceneSetUsbReady
	bl Dwci_ChangeScene
_02344564:
	ldr r0, _0234458C ; =ov02_0235AB10
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02344570: .word ov02_0235AB0C
_02344574: .word ov02_02353BE0
_02344578: .word GX_LoadOBJPltt
_0234457C: .word DWCi_SceneMenu
_02344580: .word DWCi_SceneSetSelectWay
_02344584: .word DWCi_SceneSetList
_02344588: .word Dwci_SceneSetUsbReady
_0234458C: .word ov02_0235AB10
	arm_func_end SceneSetSelectAp_EndScene2

	arm_func_start SceneSetSelectAp_DispFocus
SceneSetSelectAp_DispFocus: ; 0x02344590
	stmdb sp!, {r3, lr}
	ldr r0, _023445F8 ; =ov02_0235AB0C
	ldrb r2, [r0]
	cmp r2, #4
	bhs _023445D0
	mov ip, r2, lsl #3
	ldr r0, _023445FC ; =ov02_02352C4E
	ldr r1, _02344600 ; =ov02_02352C52
	ldr r2, _02344604 ; =ov02_02352C50
	ldr r3, _02344608 ; =ov02_02352C54
	ldrh r0, [r0, ip]
	ldrh r1, [r1, ip]
	ldrh r2, [r2, ip]
	ldrh r3, [r3, ip]
	bl DWCi_FOCUSlDisp4
	ldmia sp!, {r3, pc}
_023445D0:
	ldr r1, _023445FC ; =ov02_02352C4E
	mov r3, r2, lsl #3
	ldr r2, _02344600 ; =ov02_02352C52
	ldr r0, _02344604 ; =ov02_02352C50
	ldrh r1, [r1, r3]
	ldrh r2, [r2, r3]
	ldrh r3, [r0, r3]
	mov r0, #0
	bl DWCi_FOCUSlDisp
	ldmia sp!, {r3, pc}
	.align 2, 0
_023445F8: .word ov02_0235AB0C
_023445FC: .word ov02_02352C4E
_02344600: .word ov02_02352C52
_02344604: .word ov02_02352C50
_02344608: .word ov02_02352C54
	arm_func_end SceneSetSelectAp_DispFocus

	arm_func_start SceneSetSelectAp_MoveFocus
SceneSetSelectAp_MoveFocus: ; 0x0234460C
	stmdb sp!, {r3, lr}
	ldr r2, _023447FC ; =ov02_0235AB0C
	mov r1, #1
	ldrb r3, [r2]
	cmp r3, #6
	addls pc, pc, r3, lsl #2
	b _023447E4
_02344628: ; jump table
	b _02344644 ; case 0
	b _02344684 ; case 1
	b _023446C4 ; case 2
	b _02344704 ; case 3
	b _0234472C ; case 4
	b _0234476C ; case 5
	b _023447A8 ; case 6
_02344644:
	ldr r3, [r2, #4]
	mov ip, #0
	cmp r0, #0
	strb ip, [r3, #0x1c]
	moveq r0, #2
	streqb r0, [r2]
	beq _023447E4
	cmp r0, #2
	streqb r1, [r2]
	beq _023447E4
	cmp r0, #1
	moveq r0, #3
	streqb r0, [r2]
	movne r0, #4
	strneb r0, [r2]
	b _023447E4
_02344684:
	ldr r3, [r2, #4]
	cmp r0, #0
	strb r1, [r3, #0x1c]
	moveq r0, #0
	streqb r0, [r2]
	beq _023447E4
	cmp r0, #2
	moveq r0, #2
	streqb r0, [r2]
	beq _023447E4
	cmp r0, #1
	moveq r0, #3
	streqb r0, [r2]
	movne r0, #5
	strneb r0, [r2]
	b _023447E4
_023446C4:
	ldr r3, [r2, #4]
	mov ip, #2
	strb ip, [r3, #0x1c]
	cmp r0, #0
	streqb r1, [r2]
	beq _023447E4
	cmp r0, #2
	moveq r0, #0
	streqb r0, [r2]
	beq _023447E4
	cmp r0, #1
	moveq r0, #3
	streqb r0, [r2]
	movne r0, #6
	strneb r0, [r2]
	b _023447E4
_02344704:
	ldr r3, [r2, #4]
	cmp r0, #1
	ldrb ip, [r3, #0x1c]
	add r3, ip, #4
	streqb r3, [r2]
	beq _023447E4
	cmp r0, #3
	streqb ip, [r2]
	movne r1, #0
	b _023447E4
_0234472C:
	ldr r3, [r2, #4]
	mov ip, #0
	cmp r0, #0
	strb ip, [r3, #0x1c]
	moveq r0, #6
	streqb r0, [r2]
	beq _023447E4
	cmp r0, #2
	moveq r0, #5
	streqb r0, [r2]
	beq _023447E4
	cmp r0, #1
	streqb ip, [r2]
	movne r0, #3
	strneb r0, [r2]
	b _023447E4
_0234476C:
	ldr r3, [r2, #4]
	cmp r0, #0
	strb r1, [r3, #0x1c]
	moveq r0, #4
	streqb r0, [r2]
	beq _023447E4
	cmp r0, #2
	moveq r0, #6
	streqb r0, [r2]
	beq _023447E4
	cmp r0, #1
	streqb r1, [r2]
	movne r0, #3
	strneb r0, [r2]
	b _023447E4
_023447A8:
	ldr r3, [r2, #4]
	mov ip, #2
	cmp r0, #0
	strb ip, [r3, #0x1c]
	moveq r0, #5
	streqb r0, [r2]
	beq _023447E4
	cmp r0, #2
	moveq r0, #4
	streqb r0, [r2]
	beq _023447E4
	cmp r0, #1
	streqb ip, [r2]
	movne r0, #3
	strneb r0, [r2]
_023447E4:
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #8
	bl Dwci_SndlPlay
	bl SceneSetSelectAp_DispFocus
	ldmia sp!, {r3, pc}
	.align 2, 0
_023447FC: .word ov02_0235AB0C
	arm_func_end SceneSetSelectAp_MoveFocus

	arm_func_start SceneSetSelectAp_DispPushClear
SceneSetSelectAp_DispPushClear: ; 0x02344800
	stmdb sp!, {r4, lr}
	ldr r0, _02344884 ; =ov02_0235AB0C
	mov r1, #0
	ldrb r2, [r0]
	ldr r0, [r0, #4]
	sub r4, r2, #4
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #0x10]
	bl DWCi_CELLlGetObj
	mov r2, r0
	mov r0, #0
	mov r1, #0x32
	bl Dwci_CeinlSet
	ldr r0, _02344884 ; =ov02_0235AB0C
	add r3, r4, #3
	ldr r2, [r0, #4]
	ldr r1, _02344888 ; =ov02_02352BFE
	mov r3, r3, lsl #2
	ldr r0, _0234488C ; =ov02_02352C00
	add ip, r2, r4, lsl #2
	ldrh r2, [r1, r3]
	ldrh r3, [r0, r3]
	ldr r0, [ip, #0x10]
	mvn r1, #0
	bl DWCi_CELLlSetPosition
	ldr r0, _02344884 ; =ov02_0235AB0C
	mvn r1, #0
	ldr r0, [r0, #4]
	mov r2, #3
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #0x10]
	bl DWCi_CELLlSetPriority
	ldmia sp!, {r4, pc}
	.align 2, 0
_02344884: .word ov02_0235AB0C
_02344888: .word ov02_02352BFE
_0234488C: .word ov02_02352C00
	arm_func_end SceneSetSelectAp_DispPushClear

	arm_func_start SceneSetSelectAp_ProcErase
SceneSetSelectAp_ProcErase: ; 0x02344890
	stmdb sp!, {r4, lr}
	ldr r0, _023449EC ; =ov02_0235AB0C
	ldrb r0, [r0]
	sub r4, r0, #4
	bl DWCi_WINlGet
	cmp r0, #0
	beq _02344960
	cmp r0, #1
	ldmneia sp!, {r4, pc}
	mov r0, #0xe
	bl Dwci_SndlPlay
	mov r0, r4
	bl DWCi_SETTINGlErasePage
	ldr r0, _023449EC ; =ov02_0235AB0C
	mov r1, #0
	ldr r0, [r0, #4]
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #4]
	bl DWCi_CELLlGetObj
	mov r2, r0
	mov r0, #0
	mov r1, #0x56
	bl Dwci_CeinlSet
	ldr r0, _023449EC ; =ov02_0235AB0C
	mov ip, r4, lsl #2
	ldr r0, [r0, #4]
	mvn r1, #0
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #4]
	ldr r2, _023449F0 ; =ov02_02352BFE
	ldr r3, _023449F4 ; =ov02_02352C00
	ldrh r2, [r2, ip]
	ldrh r3, [r3, ip]
	bl DWCi_CELLlSetPosition
	ldr r0, _023449EC ; =ov02_0235AB0C
	mvn r1, #0
	ldr r0, [r0, #4]
	mov r2, #3
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #4]
	bl DWCi_CELLlSetPriority
	ldr r0, _023449EC ; =ov02_0235AB0C
	ldr r0, [r0, #4]
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #0x10]
	bl DWCi_CELLlDelete
	mov r1, #0
	ldr r0, _023449EC ; =ov02_0235AB0C
	ldr r0, [r0, #4]
	add r0, r0, r4, lsl #2
	str r1, [r0, #0x10]
	b _023449DC
_02344960:
	mov r0, #7
	bl Dwci_SndlPlay
	ldr r0, _023449EC ; =ov02_0235AB0C
	mov r1, #0
	ldr r0, [r0, #4]
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #0x10]
	bl DWCi_CELLlGetObj
	mov r2, r0
	mov r0, #0
	mov r1, #0x11
	bl Dwci_CeinlSet
	ldr r0, _023449EC ; =ov02_0235AB0C
	add r1, r4, #3
	ldr r0, [r0, #4]
	mov ip, r1, lsl #2
	ldr r2, _023449F0 ; =ov02_02352BFE
	ldr r3, _023449F4 ; =ov02_02352C00
	add r0, r0, r4, lsl #2
	ldrh r2, [r2, ip]
	ldrh r3, [r3, ip]
	ldr r0, [r0, #0x10]
	mvn r1, #0
	bl DWCi_CELLlSetPosition
	ldr r0, _023449EC ; =ov02_0235AB0C
	mvn r1, #0
	ldr r0, [r0, #4]
	mov r2, #3
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #0x10]
	bl DWCi_CELLlSetPriority
_023449DC:
	bl DWCi_WINlEnd
	ldr r0, _023449F8 ; =SceneSetSelectAp_ProcErase1
	bl Dwci_ChangeScene
	ldmia sp!, {r4, pc}
	.align 2, 0
_023449EC: .word ov02_0235AB0C
_023449F0: .word ov02_02352BFE
_023449F4: .word ov02_02352C00
_023449F8: .word SceneSetSelectAp_ProcErase1
	arm_func_end SceneSetSelectAp_ProcErase

	arm_func_start SceneSetSelectAp_ProcErase1
SceneSetSelectAp_ProcErase1: ; 0x023449FC
	stmdb sp!, {r3, lr}
	bl DWCi_WINlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _02344A1C ; =SceneSetSelectAp_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02344A1C: .word SceneSetSelectAp_ProcScene
	arm_func_end SceneSetSelectAp_ProcErase1

	arm_func_start SceneSetSelectAp_DispPush
SceneSetSelectAp_DispPush: ; 0x02344A20
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r1, _02344AE8 ; =ov02_02352BE0
	ldr r0, _02344AEC ; =ov02_0235AB0C
	ldrb r7, [r1]
	ldrb r6, [r1, #1]
	ldrb r5, [r1, #2]
	ldrb r4, [r1, #3]
	ldrb lr, [r1, #4]
	ldrb ip, [r1, #5]
	ldrb r3, [r1, #6]
	ldrb r2, [r1, #7]
	ldrb r1, [r0]
	strb r7, [sp, #4]
	strb r2, [sp, #3]
	strb r6, [sp, #5]
	strb r5, [sp, #6]
	strb r4, [sp, #7]
	strb lr, [sp]
	strb ip, [sp, #1]
	strb r3, [sp, #2]
	cmp r1, #3
	add r2, sp, #4
	addhi sp, sp, #8
	ldmhiia sp!, {r3, r4, r5, r6, r7, pc}
	ldrb r1, [r2, r1]
	ldr r0, [r0, #4]
	ldr r0, [r0]
	mov r2, r1
	bl Dwci_ScreenlCopyPalette
	ldr r0, _02344AEC ; =ov02_0235AB0C
	ldrb r0, [r0]
	cmp r0, #3
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl DWCi_SETTINGlGetSetType
	ldr r1, _02344AEC ; =ov02_0235AB0C
	cmp r0, #2
	ldrb ip, [r1]
	ldr r1, [r1, #4]
	movgt r0, #3
	add r2, sp, #0
	ldrb r3, [r2, r0]
	add r0, r1, ip, lsl #2
	ldr r0, [r0, #4]
	mvn r1, #0
	mov r2, #0
	bl DWCi_CELLlSetPalette
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02344AE8: .word ov02_02352BE0
_02344AEC: .word ov02_0235AB0C
	arm_func_end SceneSetSelectAp_DispPush
