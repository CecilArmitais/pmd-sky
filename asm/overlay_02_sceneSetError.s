	.include "asm/macros.inc"
	.include "overlay_02_sceneSetError.inc"

	.text

	arm_func_start DWCi_SceneSetError
DWCi_SceneSetError: ; 0x0233FC90
	stmdb sp!, {r3, lr}
	bl SceneSetError_InitGraphics
	bl drawMessage
	ldr r0, _0233FCA8 ; =SceneSetError_ProcInit
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233FCA8: .word SceneSetError_ProcInit
	arm_func_end DWCi_SceneSetError

	arm_func_start SceneSetError_InitGraphics
SceneSetError_InitGraphics: ; 0x0233FCAC
	stmdb sp!, {r3, lr}
	ldr r0, _0233FD1C ; =ov02_023539E8
	ldr r1, _0233FD20 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _0233FD24 ; =0x04001008
	ldr r1, _0233FD28 ; =0x0400000A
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
_0233FD1C: .word ov02_023539E8
_0233FD20: .word GX_LoadBG2Scr
_0233FD24: .word 0x04001008
_0233FD28: .word 0x0400000A
	arm_func_end SceneSetError_InitGraphics

	arm_func_start drawMessage
drawMessage: ; 0x0233FD2C
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x2c
	add r1, sp, #0x18
	mov r0, #0
	bl Dwci_GetParam2
	ldr r0, _02340074 ; =ov02_0235AAE8
	ldr r2, _02340078 ; =0xFFFFB17D
	ldr r1, [r0]
	cmp r1, r2
	movge r6, #0
	bge _0233FF88
	sub r0, r2, #1
	cmp r1, r0
	movge r6, #2
	bge _0233FF88
	sub r0, r2, #2
	cmp r1, r0
	movge r6, #0x13
	bge _0233FF88
	sub r0, r2, #8
	cmp r1, r0
	movge r6, #2
	bge _0233FF88
	sub r0, r2, #9
	cmp r1, r0
	movge r6, #0x12
	bge _0233FF88
	sub r0, r2, #0xa
	cmp r1, r0
	movge r6, #2
	bge _0233FF88
	sub r0, r2, #0xb
	cmp r1, r0
	movge r6, #3
	bge _0233FF88
	sub r0, r2, #0x384
	cmp r1, r0
	movge r6, #2
	bge _0233FF88
	ldr r0, _0234007C ; =0xFFFFA629
	cmp r1, r0
	movge r6, #0
	bge _0233FF88
	sub r0, r0, #0x3e8
	cmp r1, r0
	movge r6, #0x13
	bge _0233FF88
	ldr r0, _02340080 ; =0xFFFF3CB1
	cmp r1, r0
	movge r6, #0
	bge _0233FF88
	sub r2, r0, #3
	cmp r1, r2
	movge r6, #7
	bge _0233FF88
	sub r2, r0, #4
	cmp r1, r2
	movge r6, #5
	bge _0233FF88
	sub r2, r0, #0x63
	cmp r1, r2
	movge r6, #0
	bge _0233FF88
	sub r2, r0, #0x64
	cmp r1, r2
	blt _0233FE48
	ldr r0, [sp, #0x18]
	cmp r0, #2
	moveq r6, #5
	movne r6, #7
	b _0233FF88
_0233FE48:
	ldr r3, _02340084 ; =0xFFFF3866
	cmp r1, r3
	movge r6, #0
	bge _0233FF88
	sub r2, r3, #1
	cmp r1, r2
	blt _0233FE78
	ldr r0, [sp, #0x18]
	cmp r0, #2
	moveq r6, #5
	movne r6, #8
	b _0233FF88
_0233FE78:
	sub r2, r3, #4
	cmp r1, r2
	movge r6, #9
	bge _0233FF88
	sub r2, r3, #5
	cmp r1, r2
	movge r6, #5
	bge _0233FF88
	sub r2, r3, #0x65
	cmp r1, r2
	movge r6, #0
	bge _0233FF88
	sub r2, r3, #0xc9
	cmp r1, r2
	movge r6, #0x14
	bge _0233FF88
	sub r2, r3, #0xcc
	cmp r1, r2
	movge r6, #0x15
	bge _0233FF88
	sub r2, r3, #0xcd
	cmp r1, r2
	movge r6, #4
	bge _0233FF88
	sub r0, r0, #0x7d0
	cmp r1, r0
	movge r6, #0
	bge _0233FF88
	sub r0, r3, #0x388
	cmp r1, r0
	movge r6, #0xa
	bge _0233FF88
	ldr r2, _02340088 ; =0xFFFF34DD
	cmp r1, r2
	movge r6, #0x16
	bge _0233FF88
	sub r0, r2, #0x60
	cmp r1, r0
	movge r6, #0
	bge _0233FF88
	sub r0, r2, #0x64
	cmp r1, r0
	movge r6, #0xb
	bge _0233FF88
	sub r0, r2, #0xc4
	cmp r1, r0
	movge r6, #0
	bge _0233FF88
	sub r0, r2, #0xc8
	cmp r1, r0
	movge r6, #0xb
	bge _0233FF88
	sub r0, r2, #0x128
	cmp r1, r0
	movge r6, #0
	bge _0233FF88
	sub r0, r2, #0x18c
	cmp r1, r0
	movge r6, #2
	bge _0233FF88
	sub r0, r2, #0x3e4
	cmp r1, r0
	movge r6, #0
	bge _0233FF88
	sub r0, r2, #0x510
	cmp r1, r0
	movge r6, #2
	movlt r6, #0
_0233FF88:
	bl Dwci_Language__0233961C
	mov r2, r0
	ldr r1, _0234008C ; =FONT_TBL
	mov r0, #0
	ldrb r1, [r1, r2]
	bl Dwci_FntlFormBgEx
	ldr r1, _02340090 ; =DWCiMsgCmn
	mov r5, r0
	ldr r0, [r1]
	mov r1, r6
	bl DWCi_MSGlGet
	ldr r3, _02340074 ; =ov02_0235AAE8
	mov r4, r0
	ldr r3, [r3]
	ldr r2, _02340094 ; =ov02_023539FC
	add r0, sp, #0x10
	mov r1, #8
	rsb r3, r3, #0
	bl OS_SNPrintf
	add r0, sp, #0x1c
	add r1, sp, #0x10
	mov r2, #8
	bl DWCi_STRlConvertStringAsciiToUnicode
	bl Dwci_Language__0233961C
	mov r1, r0, lsl #2
	ldr r0, _02340098 ; =ov02_02352ABA
	ldrh r7, [r0, r1]
	bl Dwci_Language__0233961C
	mov r3, r0, lsl #2
	ldr r1, _0234009C ; =SceneSetError_C_CODE
	mov r0, #0xa
	ldrh r1, [r1, r3]
	str r0, [sp]
	add r3, sp, #0x1c
	str r3, [sp, #4]
	mov r0, #0
	str r0, [sp, #8]
	mov r2, r7
	mov r0, r5
	mov r3, #2
	bl Dwci_FntlDrawStringEx
	cmp r6, #0
	beq _02340064
	bl DWCi_CMNlFontFlag
	mov r1, #0x5e
	str r1, [sp]
	mov r1, #2
	str r1, [sp, #4]
	str r0, [sp, #8]
	mov r0, r5
	mov r1, #0xd
	mov r2, #0x3c
	mov r3, #0xe6
	str r4, [sp, #0xc]
	bl Dwci_FntlDrawRect
_02340064:
	mov r0, r5
	bl Dwci_FntlRenewBg
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_02340074: .word ov02_0235AAE8
_02340078: .word 0xFFFFB17D
_0234007C: .word 0xFFFFA629
_02340080: .word 0xFFFF3CB1
_02340084: .word 0xFFFF3866
_02340088: .word 0xFFFF34DD
_0234008C: .word FONT_TBL
_02340090: .word DWCiMsgCmn
_02340094: .word ov02_023539FC
_02340098: .word ov02_02352ABA
_0234009C: .word SceneSetError_C_CODE
	arm_func_end drawMessage

	arm_func_start SceneSetError_ProcInit
SceneSetError_ProcInit: ; 0x023400A0
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlVisible
	ldr r0, _023400D0 ; =SceneSetError_ProcInit1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023400D0: .word SceneSetError_ProcInit1
	arm_func_end SceneSetError_ProcInit

	arm_func_start SceneSetError_ProcInit1
SceneSetError_ProcInit1: ; 0x023400D4
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #4
	bl DWCi_CMNlButton
	ldr r0, _0234010C ; =SceneSetError_ProcInit2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234010C: .word SceneSetError_ProcInit2
	arm_func_end SceneSetError_ProcInit1

	arm_func_start SceneSetError_ProcInit2
SceneSetError_ProcInit2: ; 0x02340110
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _02340134 ; =SceneSetError_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02340134: .word SceneSetError_ProcScene
	arm_func_end SceneSetError_ProcInit2

	arm_func_start SceneSetError_ProcScene
SceneSetError_ProcScene: ; 0x02340138
	stmdb sp!, {r3, lr}
	bl SceneSetError_Input
	bl SceneSetError_Draw
	bl SceneSetError_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetError_ProcScene

	arm_func_start SceneSetError_Input
SceneSetError_Input: ; 0x0234014C
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetError_Input

	arm_func_start SceneSetError_Draw
SceneSetError_Draw: ; 0x0234016C
	bx lr
	arm_func_end SceneSetError_Draw

	arm_func_start SceneSetError_Button
SceneSetError_Button: ; 0x02340170
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl DWCi_SNDlPlay
	ldr r0, _02340194 ; =SceneSetError_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02340194: .word SceneSetError_EndScene
	arm_func_end SceneSetError_Button

	arm_func_start SceneSetError_EndScene
SceneSetError_EndScene: ; 0x02340198
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _023401B4 ; =SceneSetError_EndScene1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023401B4: .word SceneSetError_EndScene1
	arm_func_end SceneSetError_EndScene

	arm_func_start SceneSetError_EndScene1
SceneSetError_EndScene1: ; 0x023401B8
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_BTNlEnd
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _02340204 ; =SceneSetError_EndScene2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02340204: .word SceneSetError_EndScene2
	arm_func_end SceneSetError_EndScene1

	arm_func_start SceneSetError_EndScene2
SceneSetError_EndScene2: ; 0x02340208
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
	mov r0, #0
	bl Dwci_FntlDeleteBgLcd
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlInvisible
	add r1, sp, #0
	mov r0, #0
	bl Dwci_GetParam2
	ldr r0, [sp]
	cmp r0, #0
	mov r0, #2
	beq _0234028C
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _023402B4 ; =DWCi_SceneSetSelectAp
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_0234028C:
	mov r1, #0
	bl Dwci_SetParam
	mov r0, #0
	mov r1, r0
	bl Dwci_SetParam2
	mov r0, #0
	bl DWCi_SetListReturn
	ldr r0, _023402B8 ; =DWCi_SceneSetList
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023402B4: .word DWCi_SceneSetSelectAp
_023402B8: .word DWCi_SceneSetList
	arm_func_end SceneSetError_EndScene2

	arm_func_start DWCi_SetErrorCode
DWCi_SetErrorCode: ; 0x023402BC
	ldr r1, _023402C8 ; =ov02_0235AAE8
	str r0, [r1]
	bx lr
	.align 2, 0
_023402C8: .word ov02_0235AAE8
	arm_func_end DWCi_SetErrorCode
