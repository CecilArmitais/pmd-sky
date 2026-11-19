	.include "asm/macros.inc"
	.include "overlay_02_sceneSetRakuReady.inc"

	.text

	arm_func_start Dwci_IsFold__02343C64
Dwci_IsFold__02343C64: ; 0x02343438
	ldr r0, _02343454 ; =0x027FFFA8
	ldrh r0, [r0]
	and r0, r0, #0x8000
	movs r0, r0, asr #0xf
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_02343454: .word 0x027FFFA8
	arm_func_end Dwci_IsFold__02343C64

	arm_func_start DWCi_SceneSetRakuReady
DWCi_SceneSetRakuReady: ; 0x02343458
	stmdb sp!, {r3, lr}
	ldr r0, _023434AC ; =ov02_0235AB04
	mov r1, #0
	strb r1, [r0]
	bl SceneSetRakuReady_InitGraphics
	bl DWCi_HLlLoadSet
	mov r0, #0x37
	sub r1, r0, #0x38
	mov r2, #0
	bl DWCi_COMMENTlDispEx
	mov r0, #2
	bl DWCi_CMNlStep
	mov r0, #0x24
	bl DWCi_CMNlMsgDraw
	mov r0, #0
	bl DWCi_ANIMElInitEx
	mov r0, #0xb
	bl DWCi_SNDlPlay
	ldr r0, _023434B0 ; =SceneSetRakuReady_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023434AC: .word ov02_0235AB04
_023434B0: .word SceneSetRakuReady_ProcInit
	arm_func_end DWCi_SceneSetRakuReady

	arm_func_start SceneSetRakuReady_InitGraphics
SceneSetRakuReady_InitGraphics: ; 0x023434B4
	stmdb sp!, {r3, lr}
	ldr r0, _0234353C ; =ov02_02353B00
	ldr r1, _02343540 ; =GX_LoadBG2Char
	bl DWCi_CMNlLoadResource
	ldr r0, _02343544 ; =ov02_02353B18
	ldr r1, _02343548 ; =GX_LoadBGPltt
	bl DWCi_CMNlLoadResource
	ldr r0, _0234354C ; =ov02_02353B30
	ldr r1, _02343550 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r3, _02343554 ; =0x04001008
	ldr r1, _02343558 ; =0x0400000A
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
_0234353C: .word ov02_02353B00
_02343540: .word GX_LoadBG2Char
_02343544: .word ov02_02353B18
_02343548: .word GX_LoadBGPltt
_0234354C: .word ov02_02353B30
_02343550: .word GX_LoadBG2Scr
_02343554: .word 0x04001008
_02343558: .word 0x0400000A
	arm_func_end SceneSetRakuReady_InitGraphics

	arm_func_start SceneSetRakuReady_ProcInit
SceneSetRakuReady_ProcInit: ; 0x0234355C
	stmdb sp!, {r3, lr}
	mov r1, #1
	mov r2, r1
	mov r0, #2
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlVisible
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlVisible
	ldr r0, _023435AC ; =SceneSetRakuReady_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023435AC: .word SceneSetRakuReady_ProcInit1
	arm_func_end SceneSetRakuReady_ProcInit

	arm_func_start SceneSetRakuReady_ProcInit1
SceneSetRakuReady_ProcInit1: ; 0x023435B0
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_RAKUlInit
	mov r0, #1
	bl DWCi_CMNlButton
	ldr r0, _023435EC ; =SceneSetRakuReady_ProcInit2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023435EC: .word SceneSetRakuReady_ProcInit2
	arm_func_end SceneSetRakuReady_ProcInit1

	arm_func_start SceneSetRakuReady_ProcInit2
SceneSetRakuReady_ProcInit2: ; 0x023435F0
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	mvn r1, #1
	cmp r0, r1
	ldmeqia sp!, {r3, pc}
	bl DWCi_BTNlEnable
	ldr r0, _02343614 ; =SceneSetRakuReady_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343614: .word SceneSetRakuReady_ProcScene
	arm_func_end SceneSetRakuReady_ProcInit2

	arm_func_start SceneSetRakuReady_ProcScene
SceneSetRakuReady_ProcScene: ; 0x02343618
	stmdb sp!, {r3, lr}
	mov r0, #0xa
	bl OS_Sleep
	bl SceneSetRakuReady_CheckRaku
	bl SceneSetRakuReady_Input
	bl SceneSetRakuReady_Draw
	bl SceneSetRakuReady_Button
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetRakuReady_ProcScene

	arm_func_start SceneSetRakuReady_Input
SceneSetRakuReady_Input: ; 0x02343638
	stmdb sp!, {r3, lr}
	mov r0, #2
	bl DWCi_IPTlCheckTrigger
	cmp r0, #0
	beq _02343658
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
_02343658:
	bl Dwci_IsFold__02343C64
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_BTNlSet
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetRakuReady_Input

	arm_func_start SceneSetRakuReady_Draw
SceneSetRakuReady_Draw: ; 0x02343670
	bx lr
	arm_func_end SceneSetRakuReady_Draw

	arm_func_start SceneSetRakuReady_Button
SceneSetRakuReady_Button: ; 0x02343674
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_SNDlStop
	mov r0, #7
	bl DWCi_SNDlPlay
	ldr r0, _0234369C ; =SceneSetRakuReady_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234369C: .word SceneSetRakuReady_EndScene
	arm_func_end SceneSetRakuReady_Button

	arm_func_start SceneSetRakuReady_EndScene
SceneSetRakuReady_EndScene: ; 0x023436A0
	stmdb sp!, {r3, lr}
	bl DWCi_BTNlDisable
	mov r0, #8
	bl DWCi_EFFlWait
	ldr r0, _023436BC ; =SceneSetRakuReady_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023436BC: .word SceneSetRakuReady_EndScene1
	arm_func_end SceneSetRakuReady_EndScene

	arm_func_start SceneSetRakuReady_EndScene1
SceneSetRakuReady_EndScene1: ; 0x023436C0
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0234372C ; =ov02_0235AB04
	ldrb r0, [r0]
	cmp r0, #0
	bne _023436E8
	bl DWCi_BTNlEnd
_023436E8:
	ldr r0, _0234372C ; =ov02_0235AB04
	ldrb r0, [r0]
	cmp r0, #0
	bne _0234370C
	mov r1, #1
	mov r2, r1
	mov r0, #3
	mov r3, #8
	bl DWCi_EFFlFade
_0234370C:
	mov r0, #3
	mov r1, #0
	mov r2, #0x14
	mov r3, #8
	bl DWCi_EFFlFade
	ldr r0, _02343730 ; =SceneSetRakuReady_EndScene2
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234372C: .word ov02_0235AB04
_02343730: .word SceneSetRakuReady_EndScene2
	arm_func_end SceneSetRakuReady_EndScene1

	arm_func_start SceneSetRakuReady_EndScene2
SceneSetRakuReady_EndScene2: ; 0x02343734
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _023437F0 ; =ov02_0235AB04
	ldrb r0, [r0]
	cmp r0, #0
	bne _02343768
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
_02343768:
	bl DWCi_BTNlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl DWCi_ANIMElEnd
	mov r0, #0
	bl DWCi_FNTlDeleteBgLcd
	ldr r0, _023437F0 ; =ov02_0235AB04
	ldrb r0, [r0]
	cmp r0, #0
	bne _023437A0
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
_023437A0:
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlInvisible
	ldr r0, _023437F0 ; =ov02_0235AB04
	ldrb r0, [r0]
	cmp r0, #0
	bne _023437D8
	bl DWCi_RAKUlEnd
	mov r0, #2
	mov r1, #1
	bl DWCi_SetParam_
	ldr r0, _023437F4 ; =DWCi_SceneSetSelectWay
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_023437D8:
	mov r0, #0
	mov r1, r0
	bl DWCi_SetParam_
	ldr r0, _023437F8 ; =DWCi_SceneSetRakuButton
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023437F0: .word ov02_0235AB04
_023437F4: .word DWCi_SceneSetSelectWay
_023437F8: .word DWCi_SceneSetRakuButton
	arm_func_end SceneSetRakuReady_EndScene2

	arm_func_start SceneSetRakuReady_CheckRaku
SceneSetRakuReady_CheckRaku: ; 0x023437FC
	stmdb sp!, {r3, lr}
	bl DWCi_RAKUlGetState
	cmp r0, #1
	beq _02343818
	cmp r0, #4
	beq _02343830
	ldmia sp!, {r3, pc}
_02343818:
	ldr r1, _02343874 ; =ov02_0235AB04
	mov r2, #1
	ldr r0, _02343878 ; =SceneSetRakuReady_EndScene
	strb r2, [r1]
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_02343830:
	ldr r0, _02343874 ; =ov02_0235AB04
	mov r1, #0
	strb r1, [r0]
	bl DWCi_SNDlStop
	mov r0, #9
	bl DWCi_SNDlPlay
	mov r1, #1
	mov ip, #0
	mov r2, r1
	sub r3, r1, #2
	mov r0, #0xd
	str ip, [sp]
	bl DWCi_WINlInitEx
	bl DWCi_BTNlDisable
	ldr r0, _0234387C ; =SceneSetRakuReady_ProcError
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02343874: .word ov02_0235AB04
_02343878: .word SceneSetRakuReady_EndScene
_0234387C: .word SceneSetRakuReady_ProcError
	arm_func_end SceneSetRakuReady_CheckRaku

	arm_func_start SceneSetRakuReady_ProcError
SceneSetRakuReady_ProcError: ; 0x02343880
	stmdb sp!, {r3, lr}
	bl DWCi_WINlGet
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	bl DWCi_SNDlPlay
	bl DWCi_WINlEnd
	ldr r0, _023438A8 ; =SceneSetRakuReady_ProcError1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023438A8: .word SceneSetRakuReady_ProcError1
	arm_func_end SceneSetRakuReady_ProcError

	arm_func_start SceneSetRakuReady_ProcError1
SceneSetRakuReady_ProcError1: ; 0x023438AC
	stmdb sp!, {r3, lr}
	bl DWCi_WINlIsInit
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _023438C8 ; =SceneSetRakuReady_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023438C8: .word SceneSetRakuReady_EndScene
	arm_func_end SceneSetRakuReady_ProcError1
