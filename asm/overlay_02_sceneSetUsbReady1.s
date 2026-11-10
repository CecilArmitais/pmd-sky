	.include "asm/macros.inc"
	.include "overlay_02_sceneSetUsbReady1.inc"

	.text

	arm_func_start Dwci_SceneSetUsbReady1
Dwci_SceneSetUsbReady1: ; 0x02346174
	stmdb sp!, {lr}
	sub sp, sp, #0x6c
	ldr r0, _023461FC ; =ov02_0235AB30
	mov r1, #0
	strb r1, [r0]
	bl SceneSetUsbReady1_InitGraphics
	mov r0, #8
	bl Dwci_HLlLoad
	mov r0, #2
	bl Dwci_CmnlStep
	add r0, sp, #0x16
	bl OS_GetOwnerInfo
	add r1, sp, #0
	mov r0, #0
	mov r2, #0x16
	bl MIi_CpuClear16
	ldrh r2, [sp, #0x30]
	add r0, sp, #0x1a
	add r1, sp, #0
	mov r2, r2, lsl #1
	bl MIi_CpuCopy16
	add r0, sp, #0
	mov r1, #0x28
	bl Dwci_CmnlMsgNameDraw
	mov r0, #0
	bl Dwci_AnimelInitEx
	ldr r0, _02346200 ; =SceneSetUsbReady1_CbUsb
	bl Dwci_UsbaplBegin
	mov r0, #0xb
	bl Dwci_SndlPlay
	ldr r0, _02346204 ; =SceneSetUsbReady1_ProcInit
	bl Dwci_ChangeScene
	add sp, sp, #0x6c
	ldmia sp!, {pc}
	.align 2, 0
_023461FC: .word ov02_0235AB30
_02346200: .word SceneSetUsbReady1_CbUsb
_02346204: .word SceneSetUsbReady1_ProcInit
	arm_func_end Dwci_SceneSetUsbReady1

	arm_func_start SceneSetUsbReady1_InitGraphics
SceneSetUsbReady1_InitGraphics: ; 0x02346208
	stmdb sp!, {r3, lr}
	ldr r0, _02346290 ; =ov02_02353D00
	ldr r1, _02346294 ; =GX_LoadBG2Char
	bl Dwci_CmnlLoadResource
	ldr r0, _02346298 ; =ov02_02353D18
	ldr r1, _0234629C ; =GX_LoadBGPltt
	bl Dwci_CmnlLoadResource
	ldr r0, _023462A0 ; =ov02_02353D30
	ldr r1, _023462A4 ; =GX_LoadBG2Scr
	bl Dwci_CmnlLoadResource
	ldr r3, _023462A8 ; =0x04001008
	ldr r1, _023462AC ; =0x0400000A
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
_02346290: .word ov02_02353D00
_02346294: .word GX_LoadBG2Char
_02346298: .word ov02_02353D18
_0234629C: .word GX_LoadBGPltt
_023462A0: .word ov02_02353D30
_023462A4: .word GX_LoadBG2Scr
_023462A8: .word 0x04001008
_023462AC: .word 0x0400000A
	arm_func_end SceneSetUsbReady1_InitGraphics

	arm_func_start SceneSetUsbReady1_ProcInit
SceneSetUsbReady1_ProcInit: ; 0x023462B0
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl Dwci_EfflFade
	mov r0, #0
	mov r1, #0x15
	bl Dwci_GXlVisible
	ldr r0, _023462E0 ; =SceneSetUsbReady1_ProcInit1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023462E0: .word SceneSetUsbReady1_ProcInit1
	arm_func_end SceneSetUsbReady1_ProcInit

	arm_func_start SceneSetUsbReady1_ProcInit1
SceneSetUsbReady1_ProcInit1: ; 0x023462E4
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #2
	bl Dwci_CmnlButton
	ldr r0, _0234630C ; =SceneSetUsbReady1_ProcInit2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234630C: .word SceneSetUsbReady1_ProcInit2
	arm_func_end SceneSetUsbReady1_ProcInit1

	arm_func_start SceneSetUsbReady1_ProcInit2
SceneSetUsbReady1_ProcInit2: ; 0x02346310
	stmdb sp!, {r3, lr}
	bl Dwci_BtnlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl Dwci_BtnlEnable
	ldr r0, _02346334 ; =SceneSetUsbReady1_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02346334: .word SceneSetUsbReady1_ProcScene
	arm_func_end SceneSetUsbReady1_ProcInit2

	arm_func_start SceneSetUsbReady1_ProcScene
SceneSetUsbReady1_ProcScene: ; 0x02346338
	stmdb sp!, {r3, lr}
	bl SceneSetUsbReady1_Input
	bl SceneSetUsbReady1_Draw
	bl SceneSetUsbReady1_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetUsbReady1_ProcScene

	arm_func_start SceneSetUsbReady1_Input
SceneSetUsbReady1_Input: ; 0x0234634C
	stmdb sp!, {r3, lr}
	mov r0, #2
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	beq _0234636C
	mov r0, #0
	bl Dwci_BtnlSet
	ldmia sp!, {r3, pc}
_0234636C:
	bl Dwci_IsFold__02346980
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_BtnlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetUsbReady1_Input

	arm_func_start SceneSetUsbReady1_Draw
SceneSetUsbReady1_Draw: ; 0x02346384
	bx lr
	arm_func_end SceneSetUsbReady1_Draw

	arm_func_start SceneSetUsbReady1_Button
SceneSetUsbReady1_Button: ; 0x02346388
	stmdb sp!, {r3, lr}
	ldr r0, _023463CC ; =ov02_0235AB30
	ldrb r0, [r0]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_BtnlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _023463CC ; =ov02_0235AB30
	mov r1, #2
	strb r1, [r0]
	bl Dwci_SndlStop
	mov r0, #7
	bl Dwci_SndlPlay
	ldr r0, _023463D0 ; =SceneSetUsbReady1_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023463CC: .word ov02_0235AB30
_023463D0: .word SceneSetUsbReady1_EndScene
	arm_func_end SceneSetUsbReady1_Button

	arm_func_start SceneSetUsbReady1_EndScene
SceneSetUsbReady1_EndScene: ; 0x023463D4
	stmdb sp!, {r3, lr}
	bl Dwci_BtnlDisable
	mov r0, #8
	bl Dwci_EfflWait
	ldr r0, _023463F0 ; =SceneSetUsbReady1_EndScene1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023463F0: .word SceneSetUsbReady1_EndScene1
	arm_func_end SceneSetUsbReady1_EndScene

	arm_func_start SceneSetUsbReady1_EndScene1
SceneSetUsbReady1_EndScene1: ; 0x023463F4
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_BtnlEnd
	ldr r0, _02346458 ; =ov02_0235AB30
	ldrb r0, [r0]
	add r0, r0, #0xfe
	and r0, r0, #0xff
	cmp r0, #1
	bhi _02346438
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl Dwci_EfflFade
_02346438:
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl Dwci_EfflFade
	ldr r0, _0234645C ; =SceneSetUsbReady1_EndScene2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02346458: .word ov02_0235AB30
_0234645C: .word SceneSetUsbReady1_EndScene2
	arm_func_end SceneSetUsbReady1_EndScene1

	arm_func_start SceneSetUsbReady1_EndScene2
SceneSetUsbReady1_EndScene2: ; 0x02346460
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02346544 ; =ov02_0235AB30
	ldrb r0, [r0]
	cmp r0, #2
	bne _02346494
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
_02346494:
	bl Dwci_BtnlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl Dwci_UsbaplEnd
	bl Dwci_AnimelEnd
	mov r0, #0
	bl Dwci_FntlDeleteBgLcd
	ldr r0, _02346544 ; =ov02_0235AB30
	ldrb r0, [r0]
	add r0, r0, #0xfe
	and r0, r0, #0xff
	cmp r0, #1
	bhi _023464D8
	bl Dwci_CommentlDelete
	mov r0, #1
	mov r1, r0
	bl Dwci_GXlInvisible
_023464D8:
	mov r0, #0
	mov r1, #0x15
	bl Dwci_GXlInvisible
	ldr r0, _02346544 ; =ov02_0235AB30
	ldrb r0, [r0]
	cmp r0, #2
	bne _0234650C
	mov r0, #2
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _02346548 ; =Dwci_SceneSetSelectAp
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_0234650C:
	cmp r0, #3
	bne _0234652C
	mov r0, #2
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _0234654C ; =Dwci_SceneSetUsbReady
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_0234652C:
	mov r0, #0
	mov r1, r0
	bl Dwci_SetParam
	ldr r0, _02346550 ; =Dwci_SceneSetUsbComplete
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02346544: .word ov02_0235AB30
_02346548: .word Dwci_SceneSetSelectAp
_0234654C: .word Dwci_SceneSetUsbReady
_02346550: .word Dwci_SceneSetUsbComplete
	arm_func_end SceneSetUsbReady1_EndScene2

	arm_func_start SceneSetUsbReady1_CbUsb
SceneSetUsbReady1_CbUsb: ; 0x02346554
	stmdb sp!, {r3, lr}
	ldr r1, _02346630 ; =ov02_0235AB30
	ldrb r2, [r1]
	cmp r2, #0
	ldmneia sp!, {r3, pc}
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	ldmia sp!, {r3, pc}
_02346574: ; jump table
	b _02346584 ; case 0
	b _023465C4 ; case 1
	b _023465DC ; case 2
	b _02346610 ; case 3
_02346584:
	mov r0, #3
	strb r0, [r1]
	bl Dwci_SndlStop
	mov r0, #0x12
	bl Dwci_SndlPlay
	mov r1, #1
	mov ip, #0
	mov r2, r1
	sub r3, r1, #2
	mov r0, #0x10
	str ip, [sp]
	bl Dwci_WinlInitEx
	bl Dwci_BtnlDisable
	ldr r0, _02346634 ; =SceneSetUsbReady1_ProcNotFound
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_023465C4:
	mov r0, #1
	strb r0, [r1]
	bl Dwci_SndlStop
	ldr r0, _02346638 ; =SceneSetUsbReady1_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_023465DC:
	bl Dwci_SndlStop
	mov r0, #0
	bl Dwci_UsbaplSetCallback
	mov r2, #1
	mov r1, #0
	sub r3, r2, #2
	mov r0, #0x11
	str r1, [sp]
	bl Dwci_WinlInitEx
	bl Dwci_BtnlDisable
	ldr r0, _0234663C ; =SceneSetUsbReady1_ProcBoth__02346EB8
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_02346610:
	mov r0, #2
	strb r0, [r1]
	bl Dwci_SndlStop
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _02346638 ; =SceneSetUsbReady1_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02346630: .word ov02_0235AB30
_02346634: .word SceneSetUsbReady1_ProcNotFound
_02346638: .word SceneSetUsbReady1_EndScene
_0234663C: .word SceneSetUsbReady1_ProcBoth__02346EB8
	arm_func_end SceneSetUsbReady1_CbUsb

	arm_func_start SceneSetUsbReady1_ProcNotFound
SceneSetUsbReady1_ProcNotFound: ; 0x02346640
	stmdb sp!, {r3, lr}
	bl Dwci_WinlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl Dwci_SndlPlay
	bl Dwci_WinlEnd
	ldr r0, _02346668 ; =SceneSetUsbReady1_ProcNotFound1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02346668: .word SceneSetUsbReady1_ProcNotFound1
	arm_func_end SceneSetUsbReady1_ProcNotFound

	arm_func_start SceneSetUsbReady1_ProcNotFound1
SceneSetUsbReady1_ProcNotFound1: ; 0x0234666C
	stmdb sp!, {r3, lr}
	bl Dwci_WinlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02346688 ; =SceneSetUsbReady1_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02346688: .word SceneSetUsbReady1_EndScene
	arm_func_end SceneSetUsbReady1_ProcNotFound1

	arm_func_start SceneSetUsbReady1_ProcBoth__02346EB8
SceneSetUsbReady1_ProcBoth__02346EB8: ; 0x0234668C
	stmdb sp!, {r3, lr}
	bl Dwci_WinlGet
	cmp r0, #0
	beq _023466BC
	cmp r0, #1
	ldmneia sp!, {r3, pc}
	ldr r1, _023466E0 ; =ov02_0235AB30
	mov r2, #3
	mov r0, #6
	strb r2, [r1]
	bl Dwci_SndlPlay
	b _023466D0
_023466BC:
	ldr r1, _023466E0 ; =ov02_0235AB30
	mov r2, #1
	mov r0, #7
	strb r2, [r1]
	bl Dwci_SndlPlay
_023466D0:
	bl Dwci_WinlEnd
	ldr r0, _023466E4 ; =SceneSetUsbReady1_ProcBoth__02346F14
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023466E0: .word ov02_0235AB30
_023466E4: .word SceneSetUsbReady1_ProcBoth__02346F14
	arm_func_end SceneSetUsbReady1_ProcBoth__02346EB8

	arm_func_start SceneSetUsbReady1_ProcBoth__02346F14
SceneSetUsbReady1_ProcBoth__02346F14: ; 0x023466E8
	stmdb sp!, {r3, lr}
	bl Dwci_WinlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02346740 ; =ov02_0235AB30
	ldrb r0, [r0]
	cmp r0, #1
	bne _02346714
	ldr r0, _02346744 ; =SceneSetUsbReady1_EndScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_02346714:
	mov r0, #0xb
	bl Dwci_SndlPlay
	bl Dwci_BtnlEnable
	ldr r1, _02346740 ; =ov02_0235AB30
	mov r2, #0
	ldr r0, _02346748 ; =SceneSetUsbReady1_CbUsb
	strb r2, [r1]
	bl Dwci_UsbaplSetCallback
	ldr r0, _0234674C ; =SceneSetUsbReady1_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02346740: .word ov02_0235AB30
_02346744: .word SceneSetUsbReady1_EndScene
_02346748: .word SceneSetUsbReady1_CbUsb
_0234674C: .word SceneSetUsbReady1_ProcScene
	arm_func_end SceneSetUsbReady1_ProcBoth__02346F14
