	.include "asm/macros.inc"
	.include "overlay_02_sceneOptMovDisconnect.inc"

	.text

	arm_func_start Dwci_SceneOptMovDisconnect
Dwci_SceneOptMovDisconnect: ; 0x0233BA1C
	stmdb sp!, {r3, lr}
	ldr r0, _0233BA44 ; =ov02_0235AABC
	mov r1, #0
	strb r1, [r0]
	bl SceneOptMovDisconnect_InitGraphics
	mov r0, #0x21
	bl Dwci_CmnlMsgDraw
	ldr r0, _0233BA48 ; =SceneOptMovDisconnect_ProcInit
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BA44: .word ov02_0235AABC
_0233BA48: .word SceneOptMovDisconnect_ProcInit
	arm_func_end Dwci_SceneOptMovDisconnect

	arm_func_start SceneOptMovDisconnect_InitGraphics
SceneOptMovDisconnect_InitGraphics: ; 0x0233BA4C
	stmdb sp!, {r3, lr}
	ldr r0, _0233BAA8 ; =ov02_02353840
	ldr r1, _0233BAAC ; =GX_LoadBG2Scr
	bl Dwci_CmnlLoadResource
	ldr r2, _0233BAB0 ; =0x04001008
	ldr r1, _0233BAB4 ; =0x0400000A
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
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BAA8: .word ov02_02353840
_0233BAAC: .word GX_LoadBG2Scr
_0233BAB0: .word 0x04001008
_0233BAB4: .word 0x0400000A
	arm_func_end SceneOptMovDisconnect_InitGraphics

	arm_func_start SceneOptMovDisconnect_ProcInit
SceneOptMovDisconnect_ProcInit: ; 0x0233BAB8
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl Dwci_EfflFade
	mov r0, #0
	mov r1, #0x15
	bl Dwci_GXlVisible
	ldr r0, _0233BAE8 ; =SceneOptMovDisconnect_ProcInit1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BAE8: .word SceneOptMovDisconnect_ProcInit1
	arm_func_end SceneOptMovDisconnect_ProcInit

	arm_func_start SceneOptMovDisconnect_ProcInit1
SceneOptMovDisconnect_ProcInit1: ; 0x0233BAEC
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_MovlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r0, _0233BB18 ; =SceneOptMovDisconnect_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BB18: .word SceneOptMovDisconnect_ProcScene
	arm_func_end SceneOptMovDisconnect_ProcInit1

	arm_func_start SceneOptMovDisconnect_ProcScene
SceneOptMovDisconnect_ProcScene: ; 0x0233BB1C
	stmdb sp!, {r3, lr}
	bl SceneOptMovDisconnect_Wait
	bl SceneOptMovDisconnect_Draw
	ldmia sp!, {r3, pc}
	arm_func_end SceneOptMovDisconnect_ProcScene

	arm_func_start SceneOptMovDisconnect_Draw
SceneOptMovDisconnect_Draw: ; 0x0233BB2C
	bx lr
	arm_func_end SceneOptMovDisconnect_Draw

	arm_func_start SceneOptMovDisconnect_EndScene
SceneOptMovDisconnect_EndScene: ; 0x0233BB30
	stmdb sp!, {r3, lr}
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
	ldr r0, _0233BB68 ; =SceneOptMovDisconnect_EndScene1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BB68: .word SceneOptMovDisconnect_EndScene1
	arm_func_end SceneOptMovDisconnect_EndScene

	arm_func_start SceneOptMovDisconnect_EndScene1
SceneOptMovDisconnect_EndScene1: ; 0x0233BB6C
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
	bl Dwci_FntlDeleteBgLcd
	bl Dwci_CommentlDelete
	mov r0, #1
	mov r1, r0
	bl Dwci_GXlInvisible
	mov r0, #0
	mov r1, #0x15
	bl Dwci_GXlInvisible
	mov r0, #0
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _0233BBCC ; =Dwci_SceneOptMenu
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BBCC: .word Dwci_SceneOptMenu
	arm_func_end SceneOptMovDisconnect_EndScene1

	arm_func_start SceneOptMovDisconnect_Wait
SceneOptMovDisconnect_Wait: ; 0x0233BBD0
	stmdb sp!, {r3, lr}
	ldr r0, _0233BBFC ; =ov02_0235AABC
	ldrb r1, [r0]
	add r2, r1, #1
	and r1, r2, #0xff
	strb r2, [r0]
	cmp r1, #0x78
	ldmloia sp!, {r3, pc}
	ldr r0, _0233BC00 ; =SceneOptMovDisconnect_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233BBFC: .word ov02_0235AABC
_0233BC00: .word SceneOptMovDisconnect_EndScene
	arm_func_end SceneOptMovDisconnect_Wait
