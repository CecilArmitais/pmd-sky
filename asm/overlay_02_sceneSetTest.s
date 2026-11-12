	.include "asm/macros.inc"
	.include "overlay_02_sceneSetTest.inc"

	.text

	arm_func_start Dwci_SceneSetTest
Dwci_SceneSetTest: ; 0x023452A8
	stmdb sp!, {r3, lr}
	ldr r0, _0234532C ; =ov02_0235AB1C
	mov r1, #0
	strb r1, [r0]
	bl SceneSetTest_InitGraphics
	add r1, sp, #0
	mov r0, #0
	bl Dwci_GetParam2
	ldr r0, [sp]
	cmp r0, #0
	bne _023452E4
	mov r0, #0x31
	sub r1, r0, #0x32
	mov r2, #0
	bl DWCi_COMMENTlDispEx
_023452E4:
	mov r0, #2
	bl Dwci_CmnlStep
	ldr r0, [sp]
	cmp r0, #0
	bne _023452FC
	bl Dwci_HLlLoadSet
_023452FC:
	mov r0, #0x2c
	bl Dwci_CmnlMsgDraw
	mov r0, #0
	bl DWCi_ANIMElInitEx
	bl SceneSetTest_InitAc
	mov r0, #0
	bl DWCi_ICONlInit
	mov r0, #0xc
	bl Dwci_SndlPlay
	ldr r0, _02345330 ; =SceneSetTest_ProcInit
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234532C: .word ov02_0235AB1C
_02345330: .word SceneSetTest_ProcInit
	arm_func_end Dwci_SceneSetTest

	arm_func_start SceneSetTest_InitGraphics
SceneSetTest_InitGraphics: ; 0x02345334
	stmdb sp!, {r3, lr}
	ldr r0, _023453BC ; =ov02_02353C3C
	ldr r1, _023453C0 ; =GX_LoadBG2Char
	bl Dwci_CmnlLoadResource
	ldr r0, _023453C4 ; =ov02_02353C54
	ldr r1, _023453C8 ; =GX_LoadBGPltt
	bl Dwci_CmnlLoadResource
	ldr r0, _023453CC ; =ov02_02353C6C
	ldr r1, _023453D0 ; =GX_LoadBG2Scr
	bl Dwci_CmnlLoadResource
	ldr r3, _023453D4 ; =0x04001008
	ldr r1, _023453D8 ; =0x0400000A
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
_023453BC: .word ov02_02353C3C
_023453C0: .word GX_LoadBG2Char
_023453C4: .word ov02_02353C54
_023453C8: .word GX_LoadBGPltt
_023453CC: .word ov02_02353C6C
_023453D0: .word GX_LoadBG2Scr
_023453D4: .word 0x04001008
_023453D8: .word 0x0400000A
	arm_func_end SceneSetTest_InitGraphics

	arm_func_start SceneSetTest_InitAc
SceneSetTest_InitAc: ; 0x023453DC
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	bl DWCi_SETTIGNlGet
	mov r4, r0
	ldr r0, _02345470 ; =ov02_02352D54
	add r1, sp, #4
	mov r2, #0xc
	bl MIi_CpuCopy32
	add r1, sp, #0
	mov r0, #0
	bl Dwci_GetParam2
	ldr r0, [sp]
	cmp r0, #2
	moveq r0, #4
	streqb r0, [sp, #0xe]
	ldrneb r0, [r4, #0xf4]
	addne r0, r0, #1
	strneb r0, [sp, #0xe]
	add r0, sp, #4
	bl DWC_AC_Create
	ldr r1, _02345474 ; =ov02_0235AB1C
	cmp r0, #0
	str r0, [r1, #4]
	beq _02345454
	ldr r0, [sp]
	cmp r0, #0
	bne _02345454
	ldrb r0, [r4, #0xf4]
	mov r1, r4
	bl DWCi_AC_InsertApInfo
_02345454:
	mov r0, #0
	ldr r1, _02345478 ; =SceneSetTest_TaskAc
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_02345470: .word ov02_02352D54
_02345474: .word ov02_0235AB1C
_02345478: .word SceneSetTest_TaskAc
	arm_func_end SceneSetTest_InitAc

	arm_func_start SceneSetTest_ProcInit
SceneSetTest_ProcInit: ; 0x0234547C
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl Dwci_EfflFade
	mov r0, #0
	mov r1, #0x15
	bl Dwci_GXlVisible
	add r1, sp, #0
	mov r0, #0
	bl Dwci_GetParam2
	ldr r0, [sp]
	cmp r0, #0
	bne _023454D8
	mov r1, #1
	mov r2, r1
	mov r0, #2
	mov r3, #8
	bl Dwci_EfflFade
	mov r0, #1
	mov r1, r0
	bl Dwci_GXlVisible
_023454D8:
	ldr r0, _023454E4 ; =SceneSetTest_ProcInit1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023454E4: .word SceneSetTest_ProcInit1
	arm_func_end SceneSetTest_ProcInit

	arm_func_start SceneSetTest_ProcInit1
SceneSetTest_ProcInit1: ; 0x023454E8
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02345518 ; =SceneSetTest_ProcScene
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345518: .word SceneSetTest_ProcScene
	arm_func_end SceneSetTest_ProcInit1

	arm_func_start SceneSetTest_ProcScene
SceneSetTest_ProcScene: ; 0x0234551C
	stmdb sp!, {r3, lr}
	bl SceneSetTest_Input
	bl SceneSetTest_Draw
	bl SceneSetTest_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetTest_ProcScene

	arm_func_start SceneSetTest_Input
SceneSetTest_Input: ; 0x02345530
	bx lr
	arm_func_end SceneSetTest_Input

	arm_func_start SceneSetTest_Draw
SceneSetTest_Draw: ; 0x02345534
	bx lr
	arm_func_end SceneSetTest_Draw

	arm_func_start SceneSetTest_Button
SceneSetTest_Button: ; 0x02345538
	bx lr
	arm_func_end SceneSetTest_Button

	arm_func_start SceneSetTest_EndScene
SceneSetTest_EndScene: ; 0x0234553C
	stmdb sp!, {r3, lr}
	mov r0, #3
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl Dwci_EfflFade
	ldr r0, _02345560 ; =SceneSetTest_EndScene1
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345560: .word SceneSetTest_EndScene1
	arm_func_end SceneSetTest_EndScene

	arm_func_start SceneSetTest_EndScene1
SceneSetTest_EndScene1: ; 0x02345564
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02345584 ; =SceneSetTest_EndScene2
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345584: .word SceneSetTest_EndScene2
	arm_func_end SceneSetTest_EndScene1

	arm_func_start SceneSetTest_EndScene2
SceneSetTest_EndScene2: ; 0x02345588
	stmdb sp!, {r4, lr}
	bl DWCi_SETTINGlGetMemMap
	ldr r1, _02345620 ; =ov02_0235AB1C
	mov r4, r0
	ldr r0, [r1, #4]
	cmp r0, #0
	beq _023455B0
	bl DWC_AC_Destroy
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
_023455B0:
	bl DWCi_BACKUPlGetWifi
	add r1, r4, #0xf0
	mov r2, #0xe
	bl MI_CpuCopy8
	bl DWCi_BACKUPlGetWifi
	add r1, r4, #0x1f0
	mov r2, #0xe
	bl MI_CpuCopy8
	bl DWCi_ANIMElEnd
	mov r0, #0
	bl Dwci_FntlDeleteBgLcd
	mov r0, #0
	mov r1, #0x15
	bl Dwci_GXlInvisible
	ldr r0, _02345620 ; =ov02_0235AB1C
	mov r1, #1
	ldrb r0, [r0]
	cmp r0, #0
	mov r0, #0
	bne _02345610
	bl Dwci_SetParam
	ldr r0, _02345624 ; =Dwci_SceneSetError
	bl Dwci_ChangeScene
	ldmia sp!, {r4, pc}
_02345610:
	bl Dwci_SetParam
	ldr r0, _02345628 ; =Dwci_SceneSetTestCompletet
	bl Dwci_ChangeScene
	ldmia sp!, {r4, pc}
	.align 2, 0
_02345620: .word ov02_0235AB1C
_02345624: .word Dwci_SceneSetError
_02345628: .word Dwci_SceneSetTestCompletet
	arm_func_end SceneSetTest_EndScene2

	arm_func_start SceneSetTest_TaskAc
SceneSetTest_TaskAc: ; 0x0234562C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _023456C4 ; =ov02_0235AB1C
	mov r4, r0
	ldr r0, [r1, #4]
	cmp r0, #0
	beq _02345650
	bl DWC_AC_Process
	movs r5, r0
	ldmeqia sp!, {r3, r4, r5, pc}
_02345650:
	bl DWCi_ICONlEnd
	bl Dwci_SndlStop
	ldr r1, _023456C4 ; =ov02_0235AB1C
	ldr r0, [r1, #4]
	cmp r0, #0
	beq _02345684
	cmp r5, #0
	ble _02345684
	mov r2, #1
	mov r0, #0x11
	strb r2, [r1]
	bl Dwci_SndlPlay
	b _023456AC
_02345684:
	cmp r0, #0
	ldreq r0, _023456C8 ; =0xFFFF3BE9
	beq _02345694
	bl DWC_AC_GetStatus
_02345694:
	mvn r1, #9
	cmp r0, r1
	ldrge r0, _023456C8 ; =0xFFFF3BE9
	bl Dwci_SetErrorCode
	mov r0, #0x12
	bl Dwci_SndlPlay
_023456AC:
	ldr r0, _023456CC ; =SceneSetTest_EndScene
	bl Dwci_ChangeScene
	mov r1, r4
	mov r0, #0
	bl Dwci_TsklDelete
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_023456C4: .word ov02_0235AB1C
_023456C8: .word 0xFFFF3BE9
_023456CC: .word SceneSetTest_EndScene
	arm_func_end SceneSetTest_TaskAc

	arm_func_start AcAlloc
AcAlloc: ; 0x023456D0
	ldr ip, _023456E0 ; =DWCi_HEAPlAllocEx
	mov r0, r1
	mov r1, #0x20
	bx ip
	.align 2, 0
_023456E0: .word DWCi_HEAPlAllocEx
	arm_func_end AcAlloc

	arm_func_start AcFree
AcFree: ; 0x023456E4
	ldr ip, _023456F0 ; =DWCi_HEAPlFree2
	mov r0, r1
	bx ip
	.align 2, 0
_023456F0: .word DWCi_HEAPlFree2
	arm_func_end AcFree
