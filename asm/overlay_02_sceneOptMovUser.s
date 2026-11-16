	.include "asm/macros.inc"
	.include "overlay_02_sceneOptMovUser.inc"

	.text

	arm_func_start DWCi_SceneOptMovUser
DWCi_SceneOptMovUser: ; 0x0233BF6C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x28
	bl DWCi_MOVlGetChild
	mov r5, r0
	mov r0, #0
	mov r1, r0
	bl DWCi_FNTlFormBgEx
	ldr r1, _0233C030 ; =ov02_0235AAC4
	mov r2, #0
	strb r2, [r1, #1]
	mov r4, r0
	strb r2, [r1]
	bl SceneOptMovUser_InitGraphics
	mov r0, #0
	add r1, sp, #0x10
	mov r2, #0x16
	bl MIi_CpuClear16
	ldrb r2, [r5, #1]
	add r0, r5, #2
	add r1, sp, #0x10
	mov r2, r2, lsl #1
	bl MIi_CpuCopy16
	mov r0, #0x1c
	str r0, [sp]
	mov r0, #2
	str r0, [sp, #4]
	mov r0, #0x480
	str r0, [sp, #8]
	add r1, sp, #0x10
	str r1, [sp, #0xc]
	mov r0, r4
	mov r1, #8
	mov r2, #0x35
	mov r3, #0xf0
	bl DWCi_FNTlDrawRect
	mov r0, r4
	bl DWCi_FNTlRenewBg
	ldr r0, _0233C034 ; =SceneOptMovUser_CbMov
	bl DWCi_MOVlChangeCallback
	mov r1, #4
	mov r2, #0
	mov r0, #0x1d
	sub r3, r1, #5
	str r2, [sp]
	bl DWCi_WINlInitEx
	ldr r0, _0233C038 ; =SceneOptMovUser_ProcInit
	bl DWCi_ChangeScene
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0233C030: .word ov02_0235AAC4
_0233C034: .word SceneOptMovUser_CbMov
_0233C038: .word SceneOptMovUser_ProcInit
	arm_func_end DWCi_SceneOptMovUser

	arm_func_start SceneOptMovUser_InitGraphics
SceneOptMovUser_InitGraphics: ; 0x0233C03C
	stmdb sp!, {r3, lr}
	ldr r0, _0233C0AC ; =ov02_02353868
	ldr r1, _0233C0B0 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _0233C0B4 ; =0x04001008
	ldr r1, _0233C0B8 ; =0x0400000A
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
_0233C0AC: .word ov02_02353868
_0233C0B0: .word GX_LoadBG2Scr
_0233C0B4: .word 0x04001008
_0233C0B8: .word 0x0400000A
	arm_func_end SceneOptMovUser_InitGraphics

	arm_func_start SceneOptMovUser_ProcInit
SceneOptMovUser_ProcInit: ; 0x0233C0BC
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlVisible
	ldr r0, _0233C0EC ; =SceneOptMovUser_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C0EC: .word SceneOptMovUser_ProcInit1
	arm_func_end SceneOptMovUser_ProcInit

	arm_func_start SceneOptMovUser_ProcInit1
SceneOptMovUser_ProcInit1: ; 0x0233C0F0
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233C110 ; =SceneOptMovUser_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C110: .word SceneOptMovUser_ProcInit2
	arm_func_end SceneOptMovUser_ProcInit1

	arm_func_start SceneOptMovUser_ProcInit2
SceneOptMovUser_ProcInit2: ; 0x0233C114
	stmdb sp!, {r3, lr}
	bl DWCi_WINlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	ldr r0, _0233C134 ; =SceneOptMovUser_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C134: .word SceneOptMovUser_ProcScene
	arm_func_end SceneOptMovUser_ProcInit2

	arm_func_start SceneOptMovUser_ProcScene
SceneOptMovUser_ProcScene: ; 0x0233C138
	stmdb sp!, {r3, lr}
	bl SceneOptMovUser_Input
	bl SceneOptMovUser_Draw
	bl DWCi_WINlGet
	cmp r0, #0
	beq _0233C15C
	cmp r0, #1
	beq _0233C174
	ldmia sp!, {r3, pc}
_0233C15C:
	ldr r1, _0233C1A0 ; =ov02_0235AAC4
	mov r2, #0
	mov r0, #7
	strb r2, [r1, #1]
	bl DWCi_SNDlPlay
	b _0233C188
_0233C174:
	ldr r1, _0233C1A0 ; =ov02_0235AAC4
	mov r2, #1
	mov r0, #0xe
	strb r2, [r1, #1]
	bl DWCi_SNDlPlay
_0233C188:
	mov r0, #0
	bl DWCi_MOVlChangeCallback
	bl DWCi_WINlEnd
	ldr r0, _0233C1A4 ; =SceneOptMovUser_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C1A0: .word ov02_0235AAC4
_0233C1A4: .word SceneOptMovUser_EndScene
	arm_func_end SceneOptMovUser_ProcScene

	arm_func_start SceneOptMovUser_Input
SceneOptMovUser_Input: ; 0x0233C1A8
	bx lr
	arm_func_end SceneOptMovUser_Input

	arm_func_start SceneOptMovUser_Draw
SceneOptMovUser_Draw: ; 0x0233C1AC
	bx lr
	arm_func_end SceneOptMovUser_Draw

	arm_func_start SceneOptMovUser_EndScene
SceneOptMovUser_EndScene: ; 0x0233C1B0
	stmdb sp!, {r3, lr}
	bl DWCi_WINlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233C204 ; =ov02_0235AAC4
	ldrb r0, [r0, #1]
	cmp r0, #0
	bne _0233C1E4
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
_0233C1E4:
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _0233C208 ; =SceneOptMovUser_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C204: .word ov02_0235AAC4
_0233C208: .word SceneOptMovUser_EndScene1
	arm_func_end SceneOptMovUser_EndScene

	arm_func_start SceneOptMovUser_EndScene1
SceneOptMovUser_EndScene1: ; 0x0233C20C
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233C260 ; =ov02_0235AAC4
	ldrb r1, [r0]
	cmp r1, #0
	ldreqb r0, [r0, #1]
	cmpeq r0, #1
	bne _0233C250
	bl DWCi_MOVlAdmitChild
	b _0233C254
_0233C250:
	bl DWCi_MOVlEnd
_0233C254:
	ldr r0, _0233C264 ; =SceneOptMovUser_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C260: .word ov02_0235AAC4
_0233C264: .word SceneOptMovUser_EndScene2
	arm_func_end SceneOptMovUser_EndScene1

	arm_func_start SceneOptMovUser_EndScene2
SceneOptMovUser_EndScene2: ; 0x0233C268
	stmdb sp!, {r3, lr}
	ldr r0, _0233C320 ; =ov02_0235AAC4
	ldrb r1, [r0]
	cmp r1, #0
	bne _0233C288
	ldrb r0, [r0, #1]
	cmp r0, #0
	bne _0233C294
_0233C288:
	bl DWCi_MOVlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
_0233C294:
	mov r0, #0
	bl DWCi_FNTlDeleteBgLcd
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlInvisible
	ldr r0, _0233C320 ; =ov02_0235AAC4
	ldrb r0, [r0, #1]
	cmp r0, #0
	bne _0233C2C8
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
_0233C2C8:
	mov r0, #0
	mov r1, #1
	bl DWCi_SetParam_
	ldr r0, _0233C320 ; =ov02_0235AAC4
	ldrb r1, [r0]
	cmp r1, #0
	beq _0233C2F0
	ldr r0, _0233C324 ; =DWCi_SceneOptMovFailure
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_0233C2F0:
	ldrb r0, [r0, #1]
	cmp r0, #0
	bne _0233C314
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
	ldr r0, _0233C328 ; =DWCi_SceneOptMenu
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_0233C314:
	ldr r0, _0233C32C ; =DWCi_SceneOptMovComm
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233C320: .word ov02_0235AAC4
_0233C324: .word DWCi_SceneOptMovFailure
_0233C328: .word DWCi_SceneOptMenu
_0233C32C: .word DWCi_SceneOptMovComm
	arm_func_end SceneOptMovUser_EndScene2

	arm_func_start SceneOptMovUser_CbMov
SceneOptMovUser_CbMov: ; 0x0233C330
	ldr r0, _0233C340 ; =ov02_0235AAC4
	mov r1, #1
	strb r1, [r0]
	bx lr
	.align 2, 0
_0233C340: .word ov02_0235AAC4
	arm_func_end SceneOptMovUser_CbMov

	arm_func_start Dwci_IsFold__0233CB70
Dwci_IsFold__0233CB70: ; 0x0233C344
	ldr r0, _0233C360 ; =0x027FFFA8
	ldrh r0, [r0]
	and r0, r0, #0x8000
	movs r0, r0, asr #0xf
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_0233C360: .word 0x027FFFA8
	arm_func_end Dwci_IsFold__0233CB70
