	.include "asm/macros.inc"
	.include "overlay_02_frag_Dwc_StartUtility.inc"

	.text

	arm_func_start Dwc_StartUtility
Dwc_StartUtility: ; 0x023388B4
	stmdb sp!, {r4, r5, r6, lr}
	ldr r3, _02338950 ; =ov02_0235AA6C
	str r0, [r3, #4]
	mov r0, r1
	mov r1, r2
	bl Main_CheckParam
	cmp r0, #0
	mvneq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	bl DWC_Auth_GetCustomNas
	mov r6, r0
	ldr r0, _02338954 ; =ov02_023534FC
	bl DWC_Auth_SetCustomNas
	ldr r0, _02338950 ; =ov02_0235AA6C
	mov r1, #0
	strb r1, [r0, #1]
	bl Main_InitGame
	bl Main_InitGraph
	bl DWCi_SNDlInit
	ldr r0, _02338958 ; =DWCi_SceneInit
	bl DWCi_ChangeScene
	ldr r4, _02338950 ; =ov02_0235AA6C
	mov r5, #0
_02338910:
	bl DWCi_IPTlRead
	ldr r0, [r4, #0xc]
	blx r0
	mov r0, r5
	bl DWCi_TSKlAct
	bl DWCi_IPTlCheckFold
	bl DWCi_SetLedWireless
	bl OS_WaitVBlankIntr
	ldrb r0, [r4, #1]
	cmp r0, #0
	beq _02338910
	bl Main_ProcEnd
	mov r0, r6
	bl DWC_Auth_SetCustomNas
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02338950: .word ov02_0235AA6C
_02338954: .word ov02_023534FC
_02338958: .word DWCi_SceneInit
	arm_func_end Dwc_StartUtility
