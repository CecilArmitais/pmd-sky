	.include "asm/macros.inc"
	.include "overlay_02_main.inc"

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

	arm_func_start Main_CheckParam
Main_CheckParam: ; 0x0233895C
	ldr r2, _023389D4 ; =ov02_0235AA6C
	cmp r0, #0
	strb r0, [r2]
	str r1, [r2, #8]
	blt _02338978
	cmp r0, #6
	ble _02338980
_02338978:
	mov r0, #0
	bx lr
_02338980:
	mov r2, r1, lsl #0x1c
	mov r2, r2, lsr #0x1c
	cmp r2, #1
	movhi r0, #0
	bxhi lr
	mov r1, r1, lsr #4
	tst r1, #2
	movne r0, #0
	bxne lr
	cmp r0, #0
	beq _023389B8
	tst r1, #1
	movne r0, #0
	bxne lr
_023389B8:
	cmp r0, #0
	bne _023389CC
	tst r1, #1
	moveq r0, #0
	bxeq lr
_023389CC:
	mov r0, #1
	bx lr
	.align 2, 0
_023389D4: .word ov02_0235AA6C
	arm_func_end Main_CheckParam

	arm_func_start Main_InitGame
Main_InitGame: ; 0x023389D8
	stmdb sp!, {r3, lr}
	ldr r2, _02338A94 ; =0x04000208
	mov r0, #0
	ldrh r1, [r2]
	strh r0, [r2]
	bl GX_DispOff
	ldr r1, _02338A98 ; =0x04001000
	ldr r0, [r1]
	bic r0, r0, #0x10000
	str r0, [r1]
	bl OS_IsTickAvailable
	cmp r0, #0
	bne _02338A10
	bl OS_Terminate
_02338A10:
	bl OS_IsAlarmAvailable
	cmp r0, #0
	bne _02338A20
	bl OS_Terminate
_02338A20:
	mov r0, #0
	bl GX_VBlankIntr
	bl FX_Init
	mvn r0, #0
	bl FS_Init
	bl TP_Init
	bl RTC_Init
	bl GX_DispOff
	ldr r1, _02338A98 ; =0x04001000
	ldr r0, [r1]
	bic r0, r0, #0x10000
	str r0, [r1]
	bl DWCi_ClearVram
	ldr r0, _02338A9C ; =ov02_0235AA6C
	ldr r0, [r0, #4]
	bl DWCi_HEAPlInit
	bl DWCi_ITRlIntr
	bl DWCi_TSKlInit
	bl DWCi_ARClInit
	bl DWCi_IPTlInit
	bl DWCi_EFFlInit
	mov r0, #0x700
	mov r1, #0x20
	bl DWCi_HEAPlAllocEx
	str r0, [sp]
	bl DWC_BM_Init
	add r0, sp, #0
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, pc}
	.align 2, 0
_02338A94: .word 0x04000208
_02338A98: .word 0x04001000
_02338A9C: .word ov02_0235AA6C
	arm_func_end Main_InitGame

	arm_func_start Main_InitGraph
Main_InitGraph: ; 0x02338AA0
	stmdb sp!, {r4, lr}
	mov r0, #0
	bl GX_VBlankIntr
	mov r0, #1
	bl GX_SetBankForBG
	mov r0, #2
	bl GX_SetBankForOBJ
	mov r1, #0
	mov r2, r1
	mov r0, #1
	bl GX_SetGraphicsMode
	mov r3, #0x4000000
	ldr r1, [r3]
	add r0, r3, #0x6c
	bic r1, r1, #0x1f00
	str r1, [r3]
	ldr r2, [r3]
	mov r1, #0
	bic r2, r2, #0xe000
	str r2, [r3]
	bl GXx_SetMasterBrightness_
	mov r3, #0x4000000
	ldr r2, [r3]
	ldr r0, _02338D04 ; =0xFFCFFFEF
	ldr r1, _02338D08 ; =0x00200010
	and r0, r2, r0
	orr r0, r0, #0x10
	add ip, r1, #0x3e00000
	orr r0, r0, #0x200000
	str r0, [r3]
	ldrh r1, [r3, #8]
	mov lr, #0
	add r0, r3, #0x50
	bic r1, r1, #0x40
	strh r1, [r3, #8]
	ldrh r4, [r3, #0xa]
	mov r1, #0x3f
	mov r2, #0x10
	bic r4, r4, #0x40
	strh r4, [r3, #0xa]
	ldrh r4, [r3, #0xc]
	bic r4, r4, #0x40
	strh r4, [r3, #0xc]
	ldrh r4, [r3, #0xe]
	bic r4, r4, #0x40
	strh r4, [r3, #0xe]
	str lr, [ip]
	str lr, [r3, #0x14]
	str lr, [r3, #0x18]
	str lr, [r3, #0x1c]
	bl G2x_SetBlendBrightness_
	mov r0, #0x80
	bl GX_SetBankForSubBG
	mov r0, #0x100
	bl GX_SetBankForSubOBJ
	mov r0, #0
	bl GXS_SetGraphicsMode
	ldr r1, _02338D0C ; =0x04001000
	ldr r0, [r1]
	bic r0, r0, #0x1f00
	str r0, [r1]
	ldr r0, [r1]
	bic r0, r0, #0xe000
	str r0, [r1]
	add r0, r1, #0x6c
	mov r1, #0
	bl GXx_SetMasterBrightness_
	ldr r3, _02338D0C ; =0x04001000
	ldr r0, _02338D04 ; =0xFFCFFFEF
	ldr r1, [r3]
	mov ip, #0
	and r0, r1, r0
	orr r0, r0, #0x10
	str r0, [r3]
	ldrh r2, [r3, #8]
	add r0, r3, #0x50
	mov r1, #0x3f
	bic r2, r2, #0x40
	strh r2, [r3, #8]
	ldrh lr, [r3, #0xa]
	mov r2, #0x10
	bic lr, lr, #0x40
	strh lr, [r3, #0xa]
	ldrh lr, [r3, #0xc]
	bic lr, lr, #0x40
	strh lr, [r3, #0xc]
	ldrh lr, [r3, #0xe]
	bic lr, lr, #0x40
	strh lr, [r3, #0xe]
	str ip, [r3, #0x10]
	str ip, [r3, #0x14]
	str ip, [r3, #0x18]
	str ip, [r3, #0x1c]
	bl G2x_SetBlendBrightness_
	ldr r2, _02338D10 ; =0x04000008
	ldr r3, _02338D14 ; =0x0400100A
	ldrh r0, [r2]
	add r1, r2, #0x1000
	and r0, r0, #0x43
	orr r0, r0, #0xc00
	strh r0, [r2]
	ldrh r0, [r2, #2]
	and r0, r0, #0x43
	orr r0, r0, #0x108
	orr r0, r0, #0xc00
	strh r0, [r2, #2]
	ldrh r0, [r2, #4]
	and r0, r0, #0x43
	orr r0, r0, #0xe10
	strh r0, [r2, #4]
	ldrh r0, [r2, #6]
	and r0, r0, #0x43
	orr r0, r0, #0xf10
	strh r0, [r2, #6]
	ldrh r0, [r1]
	and r0, r0, #0x43
	orr r0, r0, #0xc00
	strh r0, [r1]
	ldrh r0, [r3]
	and r0, r0, #0x43
	orr r0, r0, #0xd00
	strh r0, [r3]
	ldrh r0, [r3, #2]
	and r0, r0, #0x43
	orr r0, r0, #0xe00
	strh r0, [r3, #2]
	ldrh r0, [r3, #4]
	mov r2, #0x4000000
	add r1, r2, #0x304
	and r0, r0, #0x43
	orr r0, r0, #0xf00
	strh r0, [r3, #4]
	ldr r0, [r2]
	bic r0, r0, #0x38000000
	str r0, [r2]
	ldr r0, [r2]
	bic r0, r0, #0x7000000
	str r0, [r2]
	ldrh r0, [r1]
	bic r0, r0, #0x8000
	strh r0, [r1]
	bl DWCi_FNTlInit
	bl DWCi_OBJlInit
	bl DWCi_OVRlInit
	bl DWCi_CELLlInit
	bl GX_DispOn
	ldr r2, _02338D0C ; =0x04001000
	mov r0, #1
	ldr r1, [r2]
	orr r1, r1, #0x10000
	str r1, [r2]
	bl GX_VBlankIntr
	ldmia sp!, {r4, pc}
	.align 2, 0
_02338D04: .word 0xFFCFFFEF
_02338D08: .word 0x00200010
_02338D0C: .word 0x04001000
_02338D10: .word 0x04000008
_02338D14: .word 0x0400100A
	arm_func_end Main_InitGraph

	arm_func_start Main_ProcEnd
Main_ProcEnd: ; 0x02338D18
	stmdb sp!, {r3, lr}
	bl GX_DispOff
	ldr r1, _02338D64 ; =0x04001000
	ldr r0, [r1]
	bic r0, r0, #0x10000
	str r0, [r1]
	bl DWCi_SetLedNormal
	bl DWCi_IPTlEnd
	bl DWCi_ITRlEnd
	bl DWCi_SNDlEnd
	bl DWCi_CELLlEnd
	bl DWCi_OBJlEnd
	bl DWCi_FNTlEnd
	bl DWCi_EFFlEnd
	bl DWCi_ARClEnd
	bl DWCi_TSKlEnd
	bl DWCi_HEAPlEnd
	bl DWCi_RepairVram
	ldmia sp!, {r3, pc}
	.align 2, 0
_02338D64: .word 0x04001000
	arm_func_end Main_ProcEnd

	arm_func_start DWCi_ChangeScene
DWCi_ChangeScene: ; 0x02338D68
	ldr r1, _02338D74 ; =ov02_0235AA6C
	str r0, [r1, #0xc]
	bx lr
	.align 2, 0
_02338D74: .word ov02_0235AA6C
	arm_func_end DWCi_ChangeScene

	arm_func_start DWCi_SetParam_
DWCi_SetParam_: ; 0x02338D78
	ldr r2, _02338D88 ; =ov02_0235AA6C
	str r0, [r2, #0x10]
	str r1, [r2, #0x14]
	bx lr
	.align 2, 0
_02338D88: .word ov02_0235AA6C
	arm_func_end DWCi_SetParam_

	arm_func_start DWCi_GetParam_
DWCi_GetParam_: ; 0x02338D8C
	cmp r0, #0
	ldrne r2, _02338DB0 ; =ov02_0235AA6C
	ldrne r2, [r2, #0x10]
	strne r2, [r0]
	cmp r1, #0
	ldrne r0, _02338DB0 ; =ov02_0235AA6C
	ldrne r0, [r0, #0x14]
	strne r0, [r1]
	bx lr
	.align 2, 0
_02338DB0: .word ov02_0235AA6C
	arm_func_end DWCi_GetParam_

	arm_func_start Dwci_SetParam2
Dwci_SetParam2: ; 0x02338DB4
	ldr r2, _02338DC4 ; =ov02_0235AA6C
	str r0, [r2, #0x18]
	str r1, [r2, #0x1c]
	bx lr
	.align 2, 0
_02338DC4: .word ov02_0235AA6C
	arm_func_end Dwci_SetParam2

	arm_func_start Dwci_GetParam2
Dwci_GetParam2: ; 0x02338DC8
	cmp r0, #0
	ldrne r2, _02338DEC ; =ov02_0235AA6C
	ldrne r2, [r2, #0x18]
	strne r2, [r0]
	cmp r1, #0
	ldrne r0, _02338DEC ; =ov02_0235AA6C
	ldrne r0, [r0, #0x1c]
	strne r0, [r1]
	bx lr
	.align 2, 0
_02338DEC: .word ov02_0235AA6C
	arm_func_end Dwci_GetParam2

	arm_func_start DWCi_Language
DWCi_Language: ; 0x02338DF0
	ldr r0, _02338DFC ; =ov02_0235AA6C
	ldrb r0, [r0]
	bx lr
	.align 2, 0
_02338DFC: .word ov02_0235AA6C
	arm_func_end DWCi_Language

	arm_func_start DWCi_Entry
DWCi_Entry: ; 0x02338E00
	ldr r0, _02338E14 ; =ov02_0235AA6C
	ldr r0, [r0, #8]
	mov r0, r0, lsl #0x1c
	mov r0, r0, lsr #0x1c
	bx lr
	.align 2, 0
_02338E14: .word ov02_0235AA6C
	arm_func_end DWCi_Entry

	arm_func_start DWCi_Flag
DWCi_Flag: ; 0x02338E18
	ldr r1, _02338E30 ; =ov02_0235AA6C
	ldr r1, [r1, #8]
	tst r0, r1, lsr #4
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_02338E30: .word ov02_0235AA6C
	arm_func_end DWCi_Flag

	arm_func_start DWCi_EndUtility
DWCi_EndUtility: ; 0x02338E34
	ldr r0, _02338E44 ; =ov02_0235AA6C
	mov r1, #1
	strb r1, [r0, #1]
	bx lr
	.align 2, 0
_02338E44: .word ov02_0235AA6C
	arm_func_end DWCi_EndUtility

	arm_func_start Dwci_Language__02339674
Dwci_Language__02339674: ; 0x02338E48
	ldr r0, _02338E84 ; =ov02_0235AA6C
	ldrb r1, [r0]
	cmp r1, #6
	moveq r0, #0x38
	bxeq lr
	cmp r1, #1
	bne _02338E78
	ldr r0, [r0, #8]
	mov r0, r0, lsr #4
	tst r0, #2
	moveq r0, #0x37
	bxeq lr
_02338E78:
	add r0, r1, #0x31
	and r0, r0, #0xff
	bx lr
	.align 2, 0
_02338E84: .word ov02_0235AA6C
	arm_func_end Dwci_Language__02339674
