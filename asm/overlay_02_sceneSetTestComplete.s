	.include "asm/macros.inc"
	.include "overlay_02_sceneSetTestComplete.inc"

	.text

	arm_func_start DWCi_SceneSetTestCompletet
DWCi_SceneSetTestCompletet: ; 0x023456F4
	stmdb sp!, {r3, lr}
	ldr r0, _0234571C ; =ov02_0235AB24
	mov r1, #0
	strb r1, [r0]
	bl SceneSetTestComplete_InitGraphics
	mov r0, #0x2d
	bl DWCi_CMNlMsgDraw
	ldr r0, _02345720 ; =SceneSetTestComplete_ProcInit
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234571C: .word ov02_0235AB24
_02345720: .word SceneSetTestComplete_ProcInit
	arm_func_end DWCi_SceneSetTestCompletet

	arm_func_start SceneSetTestComplete_InitGraphics
SceneSetTestComplete_InitGraphics: ; 0x02345724
	stmdb sp!, {r3, lr}
	ldr r0, _02345780 ; =ov02_02353C80
	ldr r1, _02345784 ; =GX_LoadBG2Scr
	bl DWCi_CMNlLoadResource
	ldr r2, _02345788 ; =0x04001008
	ldr r1, _0234578C ; =0x0400000A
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
_02345780: .word ov02_02353C80
_02345784: .word GX_LoadBG2Scr
_02345788: .word 0x04001008
_0234578C: .word 0x0400000A
	arm_func_end SceneSetTestComplete_InitGraphics

	arm_func_start SceneSetTestComplete_ProcInit
SceneSetTestComplete_ProcInit: ; 0x02345790
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r1, #0
	mov r2, #0x15
	mov r3, #8
	bl DWCi_EFFlFade
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlVisible
	ldr r0, _023457C0 ; =SceneSetTestComplete_ProcInit1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023457C0: .word SceneSetTestComplete_ProcInit1
	arm_func_end SceneSetTestComplete_ProcInit

	arm_func_start SceneSetTestComplete_ProcInit1
SceneSetTestComplete_ProcInit1: ; 0x023457C4
	stmdb sp!, {r3, lr}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _023457E4 ; =SceneSetTestComplete_ProcScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023457E4: .word SceneSetTestComplete_ProcScene
	arm_func_end SceneSetTestComplete_ProcInit1

	arm_func_start SceneSetTestComplete_ProcScene
SceneSetTestComplete_ProcScene: ; 0x023457E8
	stmdb sp!, {r3, lr}
	bl SceneSetTestComplete_Wait
	bl SceneSetTestComplete_Draw
	ldmia sp!, {r3, pc}
	arm_func_end SceneSetTestComplete_ProcScene

	arm_func_start SceneSetTestComplete_Draw
SceneSetTestComplete_Draw: ; 0x023457F8
	bx lr
	arm_func_end SceneSetTestComplete_Draw

	arm_func_start SceneSetTestComplete_EndScene
SceneSetTestComplete_EndScene: ; 0x023457FC
	stmdb sp!, {r3, lr}
	add r1, sp, #0
	mov r0, #0
	bl DWCi_GetParam2_
	ldr r0, [sp]
	cmp r0, #0
	beq _0234581C
	bl DWCi_STEPlEnd
_0234581C:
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
	ldr r0, _02345850 ; =SceneSetTestComplete_EndScene1
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02345850: .word SceneSetTestComplete_EndScene1
	arm_func_end SceneSetTestComplete_EndScene

	arm_func_start SceneSetTestComplete_EndScene1
SceneSetTestComplete_EndScene1: ; 0x02345854
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_EFFlCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_STEPlIsEnd
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl DWCi_FNTlDeleteBgLcd
	bl DWCi_COMMENTlDelete
	mov r0, #1
	mov r1, r0
	bl DWCi_GXlInvisible
	mov r0, #0
	mov r1, #0x15
	bl DWCi_GXlInvisible
	mov r0, #2
	mov r1, #1
	bl DWCi_SetParam_
	add r1, sp, #0
	mov r0, #0
	bl DWCi_GetParam2_
	ldr r0, [sp]
	cmp r0, #0
	bne _023458E4
	mov r0, #0
	mov r1, r0
	bl DWCi_SetParam2_
	ldr r0, _023458F0 ; =DWCi_SceneSetList
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_023458E4:
	ldr r0, _023458F4 ; =DWCi_SceneMenu
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023458F0: .word DWCi_SceneSetList
_023458F4: .word DWCi_SceneMenu
	arm_func_end SceneSetTestComplete_EndScene1

	arm_func_start SceneSetTestComplete_Wait
SceneSetTestComplete_Wait: ; 0x023458F8
	stmdb sp!, {r3, lr}
	ldr r0, _0234595C ; =ov02_0235AB24
	ldrb r1, [r0]
	add r2, r1, #1
	and r1, r2, #0xff
	strb r2, [r0]
	cmp r1, #0xb4
	ldmloia sp!, {r3, pc}
	add r1, sp, #0
	mov r0, #0
	bl DWCi_GetParam2_
	bl DWCi_Entry
	cmp r0, #0
	beq _02345950
	cmp r0, #1
	bne _02345950
	ldr r0, [sp]
	cmp r0, #0
	beq _02345950
	ldr r0, _02345960 ; =DWCi_SceneEnd
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
_02345950:
	ldr r0, _02345964 ; =SceneSetTestComplete_EndScene
	bl DWCi_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234595C: .word ov02_0235AB24
_02345960: .word DWCi_SceneEnd
_02345964: .word SceneSetTestComplete_EndScene
	arm_func_end SceneSetTestComplete_Wait
