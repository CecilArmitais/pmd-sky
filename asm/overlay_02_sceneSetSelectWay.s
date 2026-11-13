	.include "asm/macros.inc"
	.include "overlay_02_sceneSetSelectWay.inc"

	.text

	arm_func_start DWCi_SceneSetSelectWay
DWCi_SceneSetSelectWay: ; 0x02344AF0
	stmdb sp!, {r4, r5, r6, lr}
	bl DWCi_SETTIGNlGet
	ldr r1, _02344BF8 ; =ov02_0235AB14
	mov r2, #0
	strb r2, [r1, #2]
	ldrsb r2, [r1]
	mov r4, r0
	cmp r2, #0
	moveq r0, #1
	streqb r0, [r1]
	bl Dwci_Language__0233961C
	cmp r0, #0
	beq _02344B4C
	ldr r0, _02344BF8 ; =ov02_0235AB14
	ldrsb r1, [r0, #1]
	cmp r1, #2
	moveq r1, #0
	streqb r1, [r0, #1]
	ldr r0, _02344BF8 ; =ov02_0235AB14
	ldrsb r1, [r0]
	cmp r1, #2
	moveq r1, #1
	streqb r1, [r0]
_02344B4C:
	bl SceneSetSelectWay_InitGraphics
	bl DWCi_HLlLoadSet
	bl Dwci_Language__0233961C
	mov r5, r0
	ldrb r1, [r4, #0xf4]
	mov r0, #0x32
	ldr r3, _02344BFC ; =SceneSetSelectWay_MSG_IDX
	add r2, r1, #1
	ldrsb r1, [r3, r5]
	bl DWCi_COMMENTlDispEx
	mov r0, #1
	bl DWCi_CMNlStep
	mov r0, #1
	bl DWCi_Flag
	mov r6, r0
	mov r0, #1
	bl DWCi_Flag
	mov r5, r0
	mov r0, #1
	bl DWCi_Flag
	mov r4, r0
	mov r0, #1
	bl DWCi_Flag
	mov r3, r0
	ldr r1, _02344C00 ; =SceneSetSelectWay_R_FOCUS
	ldr r0, _02344BF8 ; =ov02_0235AB14
	add ip, r1, r6, lsl #5
	ldrsb lr, [r0, #1]
	ldr r1, _02344C04 ; =ov02_02352D18
	ldr r0, _02344C08 ; =ov02_02352D16
	add r1, r1, r5, lsl #5
	add r2, r0, r4, lsl #5
	mov r5, lr, lsl #3
	ldrh r0, [r5, ip]
	ldrh r1, [r5, r1]
	ldrh r2, [r5, r2]
	ldr r4, _02344C0C ; =ov02_02352D1A
	add r3, r4, r3, lsl #5
	ldrh r3, [r5, r3]
	bl DWCi_FOCUSlDisp4
	ldr r0, _02344C10 ; =SceneSetSelectWay_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02344BF8: .word ov02_0235AB14
_02344BFC: .word SceneSetSelectWay_MSG_IDX
_02344C00: .word SceneSetSelectWay_R_FOCUS
_02344C04: .word ov02_02352D18
_02344C08: .word ov02_02352D16
_02344C0C: .word ov02_02352D1A
_02344C10: .word SceneSetSelectWay_ProcInit
	arm_func_end DWCi_SceneSetSelectWay

	arm_func_start SceneSetSelectWay_InitGraphics
SceneSetSelectWay_InitGraphics: ; 0x02344C14
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x18
	ldr ip, _02344CD8 ; =ov02_02352C94
	add r3, sp, #0
	mov r2, #0xb
_02344C28:
	ldrb r1, [ip]
	ldrb r0, [ip, #1]
	add ip, ip, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _02344C28
	ldr r0, _02344CDC ; =ov02_02353BF8
	ldr r1, _02344CE0 ; =GX_LoadBG2Char
	bl DWCi_CMNlLoadResource
	ldr r0, _02344CE4 ; =ov02_02353C10
	ldr r1, _02344CE8 ; =GX_LoadBGPltt
	bl DWCi_CMNlLoadResource
	ldr r0, _02344CEC ; =ov02_02353C28
	ldr r1, _02344CF0 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	add r0, sp, #0
	bl DWCi_Char
	mov r1, #0
	mov r2, #4
	bl DWCi_ARClReadEx
	ldr r1, _02344CF4 ; =ov02_0235AB14
	ldr r2, _02344CF8 ; =0x04001008
	str r0, [r1, #4]
	ldrh r0, [r2]
	ldr r1, _02344CFC ; =0x0400000A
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
_02344CD8: .word ov02_02352C94
_02344CDC: .word ov02_02353BF8
_02344CE0: .word GX_LoadBG2Char
_02344CE4: .word ov02_02353C10
_02344CE8: .word GX_LoadBGPltt
_02344CEC: .word ov02_02353C28
_02344CF0: .word GX_LoadBG2Scr
_02344CF4: .word ov02_0235AB14
_02344CF8: .word 0x04001008
_02344CFC: .word 0x0400000A
	arm_func_end SceneSetSelectWay_InitGraphics

	arm_func_start SceneSetSelectWay_ProcInit
SceneSetSelectWay_ProcInit: ; 0x02344D00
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
	ldr r0, _02344D50 ; =SceneSetSelectWay_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02344D50: .word SceneSetSelectWay_ProcInit1
	arm_func_end SceneSetSelectWay_ProcInit

	arm_func_start SceneSetSelectWay_ProcInit1
SceneSetSelectWay_ProcInit1: ; 0x02344D54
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
	ldr r0, _02344D8C ; =SceneSetSelectWay_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02344D8C: .word SceneSetSelectWay_ProcInit2
	arm_func_end SceneSetSelectWay_ProcInit1

	arm_func_start SceneSetSelectWay_ProcInit2
SceneSetSelectWay_ProcInit2: ; 0x02344D90
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _02344DB4 ; =SceneSetSelectWay_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02344DB4: .word SceneSetSelectWay_ProcScene
	arm_func_end SceneSetSelectWay_ProcInit2

	arm_func_start SceneSetSelectWay_ProcScene
SceneSetSelectWay_ProcScene: ; 0x02344DB8
	stmdb sp!, {r3, lr}
	bl SceneSetSelectWay_Input
	bl SceneSetSelectWay_Draw
	bl SceneSetSelectWay_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetSelectWay_ProcScene

	arm_func_start SceneSetSelectWay_Input
SceneSetSelectWay_Input: ; 0x02344DCC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, #0
	ldr r4, _02344F38 ; =SceneSetSelectWay_R_TOUCH
	mov r7, r6
	mov r5, #1
_02344DE0:
	mov r0, r5
	bl DWCi_Flag
	add r0, r4, r0, lsl #5
	add r0, r0, r7
	bl DWCi_TPlCheckTrigger
	cmp r0, #0
	beq _02344E80
	mov r0, #1
	bl DWCi_BTNlSet
	ldr r1, _02344F3C ; =ov02_0235AB14
	mov r0, #1
	strb r6, [r1, #1]
	bl DWCi_Flag
	mov r6, r0
	mov r0, #1
	bl DWCi_Flag
	mov r5, r0
	mov r0, #1
	bl DWCi_Flag
	mov r4, r0
	mov r0, #1
	bl DWCi_Flag
	mov r3, r0
	ldr r0, _02344F3C ; =ov02_0235AB14
	ldr r1, _02344F40 ; =SceneSetSelectWay_R_FOCUS
	ldrsb lr, [r0, #1]
	ldr r0, _02344F44 ; =ov02_02352D16
	add ip, r1, r6, lsl #5
	ldr r1, _02344F48 ; =ov02_02352D18
	add r2, r0, r4, lsl #5
	ldr r4, _02344F4C ; =ov02_02352D1A
	add r1, r1, r5, lsl #5
	mov r5, lr, lsl #3
	add r3, r4, r3, lsl #5
	ldrh r0, [r5, ip]
	ldrh r1, [r5, r1]
	ldrh r2, [r5, r2]
	ldrh r3, [r5, r3]
	bl DWCi_FOCUSlDisp4
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02344E80:
	add r6, r6, #1
	cmp r6, #4
	add r7, r7, #8
	blo _02344DE0
	mov r0, #1
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _02344EAC
	mov r0, #1
	bl DWCi_BTNlSet
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02344EAC:
	mov r0, #2
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _02344EC8
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02344EC8:
	mov r0, #0x40
	bl DWCi_IPTlCheckRepeat
	cmp r0, #0
	beq _02344EE4
	mov r0, #1
	bl SceneSetSelectWay_MoveFocus
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02344EE4:
	mov r0, #0x80
	bl DWCi_IPTlCheckRepeat
	cmp r0, #0
	beq _02344F00
	mov r0, #3
	bl SceneSetSelectWay_MoveFocus
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02344F00:
	mov r0, #0x20
	bl DWCi_IPTlCheckRepeat
	cmp r0, #0
	beq _02344F1C
	mov r0, #0
	bl SceneSetSelectWay_MoveFocus
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02344F1C:
	mov r0, #0x10
	bl DWCi_IPTlCheckRepeat
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, #2
	bl SceneSetSelectWay_MoveFocus
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02344F38: .word SceneSetSelectWay_R_TOUCH
_02344F3C: .word ov02_0235AB14
_02344F40: .word SceneSetSelectWay_R_FOCUS
_02344F44: .word ov02_02352D16
_02344F48: .word ov02_02352D18
_02344F4C: .word ov02_02352D1A
	arm_func_end SceneSetSelectWay_Input

	arm_func_start SceneSetSelectWay_Draw
SceneSetSelectWay_Draw: ; 0x02344F50
	bx lr
	arm_func_end SceneSetSelectWay_Draw

	arm_func_start SceneSetSelectWay_Button
SceneSetSelectWay_Button: ; 0x02344F54
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	beq _02344F70
	cmp r0, #1
	beq _02344F7C
	ldmia sp!, {r3, pc}
_02344F70:
	mov r0, #7
	bl DWCi_SNDlPlay
	b _02344F94
_02344F7C:
	mov r0, #6
	bl DWCi_SNDlPlay
	bl SceneSetSelectWay_DispPush
	ldr r0, _02344FA0 ; =ov02_0235AB14
	mov r1, #1
	strb r1, [r0, #2]
_02344F94:
	ldr r0, _02344FA4 ; =SceneSetSelectWay_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02344FA0: .word ov02_0235AB14
_02344FA4: .word SceneSetSelectWay_EndScene
	arm_func_end SceneSetSelectWay_Button

	arm_func_start SceneSetSelectWay_EndScene
SceneSetSelectWay_EndScene: ; 0x02344FA8
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _02344FC4 ; =SceneSetSelectWay_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02344FC4: .word SceneSetSelectWay_EndScene1
	arm_func_end SceneSetSelectWay_EndScene

	arm_func_start SceneSetSelectWay_EndScene1
SceneSetSelectWay_EndScene1: ; 0x02344FC8
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02345024 ; =ov02_0235AB14
	ldrb r0, [r0, #2]
	cmp r0, #0
	beq _02344FF0
	bl DWCi_BTNlEnd
_02344FF0:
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
	ldr r0, _02345028 ; =SceneSetSelectWay_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345024: .word ov02_0235AB14
_02345028: .word SceneSetSelectWay_EndScene2
	arm_func_end SceneSetSelectWay_EndScene1

	arm_func_start SceneSetSelectWay_EndScene2
SceneSetSelectWay_EndScene2: ; 0x0234502C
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
	bl DWCi_FOCUSlDelete
	bl DWCi_COMMENTlDelete
	ldr r0, _02345144 ; =ov02_0235AB14
	ldr r0, [r0, #4]
	bl DWCi_ARClRelease
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
	mov r0, #0
	mov r1, #0x14
	bl DWCi_GXlInvisible
	ldr r0, _02345144 ; =ov02_0235AB14
	ldrb r1, [r0, #2]
	cmp r1, #0
	bne _023450B0
	mov r0, #2
	mov r1, #0
	bl Dwci_SetParam
	ldr r0, _02345148 ; =DWCi_SceneSetSelectAp
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_023450B0:
	ldrsb r0, [r0, #1]
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	ldmia sp!, {r3, pc}
_023450C0: ; jump table
	b _023450D0 ; case 0
	b _023450E8 ; case 1
	b _02345100 ; case 2
	b _02345118 ; case 3
_023450D0:
	mov r0, #2
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _0234514C ; =DWCi_SceneSetSearch
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_023450E8:
	mov r0, #2
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _02345150 ; =DWCi_SceneSetAossButton
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_02345100:
	mov r0, #2
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _02345154 ; =DWCi_SceneSetRakuReady
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_02345118:
	mov r0, #2
	mov r1, #0
	bl Dwci_SetParam
	mov r0, #0
	mov r1, r0
	bl Dwci_SetParam2
	mov r0, #1
	bl DWCi_SetListReturn
	ldr r0, _02345158 ; =DWCi_SceneSetList
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345144: .word ov02_0235AB14
_02345148: .word DWCi_SceneSetSelectAp
_0234514C: .word DWCi_SceneSetSearch
_02345150: .word DWCi_SceneSetAossButton
_02345154: .word DWCi_SceneSetRakuReady
_02345158: .word DWCi_SceneSetList
	arm_func_end SceneSetSelectWay_EndScene2

	arm_func_start SceneSetSelectWay_MoveFocus
SceneSetSelectWay_MoveFocus: ; 0x0234515C
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _02345238 ; =ov02_0235AB14
	mov r5, r0
	mov r0, #1
	ldrsb r4, [r1, #1]
	bl DWCi_Flag
	ldr r2, _0234523C ; =SceneSetSelectWay_MOVE_TBL
	mvn r1, #0
	add r0, r2, r0, lsl #4
	add r0, r0, r4, lsl #2
	ldrsb r2, [r5, r0]
	cmp r2, r1
	ldmeqia sp!, {r4, r5, r6, pc}
	cmp r2, #0
	ldreq r0, _02345238 ; =ov02_0235AB14
	streqb r4, [r0]
	mvn r0, #1
	cmp r2, r0
	ldrne r0, _02345238 ; =ov02_0235AB14
	strneb r2, [r0, #1]
	bne _023451BC
	ldr r0, _02345238 ; =ov02_0235AB14
	ldrsb r1, [r0]
	strb r1, [r0, #1]
_023451BC:
	mov r0, #8
	bl DWCi_SNDlPlay
	mov r0, #1
	bl DWCi_Flag
	mov r6, r0
	mov r0, #1
	bl DWCi_Flag
	mov r5, r0
	mov r0, #1
	bl DWCi_Flag
	mov r4, r0
	mov r0, #1
	bl DWCi_Flag
	mov r3, r0
	ldr r1, _02345240 ; =SceneSetSelectWay_R_FOCUS
	ldr r0, _02345238 ; =ov02_0235AB14
	add ip, r1, r6, lsl #5
	ldrsb lr, [r0, #1]
	ldr r1, _02345244 ; =ov02_02352D18
	ldr r0, _02345248 ; =ov02_02352D16
	add r1, r1, r5, lsl #5
	add r2, r0, r4, lsl #5
	mov r5, lr, lsl #3
	ldrh r0, [r5, ip]
	ldrh r1, [r5, r1]
	ldrh r2, [r5, r2]
	ldr r4, _0234524C ; =ov02_02352D1A
	add r3, r4, r3, lsl #5
	ldrh r3, [r5, r3]
	bl DWCi_FOCUSlDisp4
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02345238: .word ov02_0235AB14
_0234523C: .word SceneSetSelectWay_MOVE_TBL
_02345240: .word SceneSetSelectWay_R_FOCUS
_02345244: .word ov02_02352D18
_02345248: .word ov02_02352D16
_0234524C: .word ov02_02352D1A
	arm_func_end SceneSetSelectWay_MoveFocus

	arm_func_start SceneSetSelectWay_DispPush
SceneSetSelectWay_DispPush: ; 0x02345250
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r1, _023452A0 ; =ov02_02352C90
	ldr r0, _023452A4 ; =ov02_0235AB14
	ldrb lr, [r1]
	ldrb ip, [r1, #1]
	ldrb r3, [r1, #2]
	ldrb r2, [r1, #3]
	ldrsb r1, [r0, #1]
	add r4, sp, #0
	strb lr, [sp]
	strb ip, [sp, #1]
	strb r3, [sp, #2]
	strb r2, [sp, #3]
	ldrb r1, [r4, r1]
	ldr r0, [r0, #4]
	mov r2, r1
	bl DWCi_SCREENlCopyPalette
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_023452A0: .word ov02_02352C90
_023452A4: .word ov02_0235AB14
	arm_func_end SceneSetSelectWay_DispPush
