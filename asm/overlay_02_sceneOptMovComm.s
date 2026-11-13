	.include "asm/macros.inc"
	.include "overlay_02_sceneOptMovComm.inc"

	.text

	arm_func_start Dwci_SceneOptMovComm
Dwci_SceneOptMovComm: ; 0x0233B01C
	stmdb sp!, {r3, lr}
	bl SceneOptMovComm_InitGraphics
	mov r0, #0x1e
	bl DWCi_CMNlMsgDraw
	mov r0, #0
	bl DWCi_ANIMElInitEx
	mov r0, #1
	bl DWCi_ICONlInit
	mov r0, #0xb
	bl DWCi_SNDlPlay
	ldr r0, _0233B050 ; =SceneOptMovComm_ProcInit
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B050: .word SceneOptMovComm_ProcInit
	arm_func_end Dwci_SceneOptMovComm

	arm_func_start SceneOptMovComm_InitGraphics
SceneOptMovComm_InitGraphics: ; 0x0233B054
	stmdb sp!, {r3, lr}
	ldr r0, _0233B0C4 ; =ov02_02353818
	ldr r1, _0233B0C8 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _0233B0CC ; =0x04001008
	ldr r1, _0233B0D0 ; =0x0400000A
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
_0233B0C4: .word ov02_02353818
_0233B0C8: .word GX_LoadBG2Scr
_0233B0CC: .word 0x04001008
_0233B0D0: .word 0x0400000A
	arm_func_end SceneOptMovComm_InitGraphics

	arm_func_start SceneOptMovComm_ProcInit
SceneOptMovComm_ProcInit: ; 0x0233B0D4
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #0
	mov r1, #0x15
	bl Dwci_GXlVisible
	ldr r0, _0233B104 ; =SceneOptMovComm_ProcInit1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B104: .word SceneOptMovComm_ProcInit1
	arm_func_end SceneOptMovComm_ProcInit

	arm_func_start SceneOptMovComm_ProcInit1
SceneOptMovComm_ProcInit1: ; 0x0233B108
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0233B130 ; =SceneOptMoveComm_CbMov
	bl DWCi_MOVlChangeCallback
	ldr r0, _0233B134 ; =SceneOptMovComm_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B130: .word SceneOptMoveComm_CbMov
_0233B134: .word SceneOptMovComm_ProcScene
	arm_func_end SceneOptMovComm_ProcInit1

	arm_func_start SceneOptMovComm_ProcScene
SceneOptMovComm_ProcScene: ; 0x0233B138
	stmdb sp!, {r3, lr}
	bl SceneOptMovComm_Input
	bl SceneOptMovComm_Draw
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptMovComm_ProcScene

	arm_func_start SceneOptMovComm_Input
SceneOptMovComm_Input: ; 0x0233B148
	bx lr
	arm_func_end SceneOptMovComm_Input

	arm_func_start SceneOptMovComm_Draw
SceneOptMovComm_Draw: ; 0x0233B14C
	bx lr
	arm_func_end SceneOptMovComm_Draw

	arm_func_start SceneOptMovComm_EndScene
SceneOptMovComm_EndScene: ; 0x0233B150
	stmdb sp!, {r3, lr}
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _0233B174 ; =SceneOptMovComm_EndScene1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B174: .word SceneOptMovComm_EndScene1
	arm_func_end SceneOptMovComm_EndScene

	arm_func_start SceneOptMovComm_EndScene1
SceneOptMovComm_EndScene1: ; 0x0233B178
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_MOVlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl DWCi_ICONlEnd
	bl DWCi_ANIMElEnd
	mov r0, #0
	bl Dwci_FntlDeleteBgLcd
	mov r0, #0
	mov r1, #0x15
	bl Dwci_GXlInvisible
	mov r0, #0
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _0233B1FC ; =ov02_0235AAB4
	ldrb r0, [r0]
	cmp r0, #0
	bne _0233B1DC
	ldr r0, _0233B200 ; =DWCi_SceneOptMovFailure
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_0233B1DC:
	cmp r0, #2
	bne _0233B1F0
	ldr r0, _0233B204 ; =Dwci_SceneOptMovDisconnect
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_0233B1F0:
	ldr r0, _0233B208 ; =DWCi_SceneOptMovComplete
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B1FC: .word ov02_0235AAB4
_0233B200: .word DWCi_SceneOptMovFailure
_0233B204: .word Dwci_SceneOptMovDisconnect
_0233B208: .word DWCi_SceneOptMovComplete
	arm_func_end SceneOptMovComm_EndScene1

	arm_func_start SceneOptMoveComm_CbMov
SceneOptMoveComm_CbMov: ; 0x0233B20C
	stmdb sp!, {r3, lr}
	cmp r0, #2
	bne _0233B238
	bl DWCi_SETTINGlEraseAll
	ldr r0, _0233B28C ; =ov02_0235AAB4
	mov r1, #1
	strb r1, [r0]
	bl DWCi_SNDlStop
	mov r0, #0x10
	bl DWCi_SNDlPlay
	b _0233B274
_0233B238:
	cmp r0, #3
	bne _0233B25C
	ldr r0, _0233B28C ; =ov02_0235AAB4
	mov r1, #2
	strb r1, [r0]
	bl DWCi_SNDlStop
	mov r0, #0x12
	bl DWCi_SNDlPlay
	b _0233B274
_0233B25C:
	ldr r0, _0233B28C ; =ov02_0235AAB4
	mov r1, #0
	strb r1, [r0]
	bl DWCi_SNDlStop
	mov r0, #0x12
	bl DWCi_SNDlPlay
_0233B274:
	mov r0, #0
	bl DWCi_MOVlChangeCallback
	bl DWCi_MOVlEnd
	ldr r0, _0233B290 ; =SceneOptMovComm_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233B28C: .word ov02_0235AAB4
_0233B290: .word SceneOptMovComm_EndScene
	arm_func_end SceneOptMoveComm_CbMov
