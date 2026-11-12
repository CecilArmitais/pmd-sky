	.include "asm/macros.inc"
	.include "overlay_02_libAoss.inc"

	.text

	arm_func_start Dwci_AosslInit
Dwci_AosslInit: ; 0x023386D8
	stmdb sp!, {lr}
	sub sp, sp, #0x104
	mov r0, #0x26c
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	ldr r3, _023387D8 ; =ov02_0235AA64
	add r1, sp, #0
	str r0, [r3, #4]
	mov r0, #0
	mov r2, #0x104
	strb r0, [r3]
	bl MIi_CpuClear16
	mov r3, #0x50
	mov r2, #0xc
	ldr r0, _023387DC ; =ov02_023528FC
	add r1, sp, #4
	strb r3, [sp]
	strh r2, [sp, #2]
	bl MI_CpuCopy8
	ldr r0, _023387D8 ; =ov02_0235AA64
	mov r2, #3
	ldr r1, [r0, #4]
	add ip, sp, #0
	strh r2, [r1]
	ldr lr, [r0, #4]
	mov r2, #0x41
	add r3, lr, #2
_02338744:
	ldrh r1, [ip]
	ldrh r0, [ip, #2]
	add ip, ip, #4
	subs r2, r2, #1
	strh r1, [r3]
	strh r0, [r3, #2]
	add r3, r3, #4
	bne _02338744
	ldr r1, _023387D8 ; =ov02_0235AA64
	mov r3, #1
	add r0, lr, #0x100
	strh r3, [r0, #6]
	ldr r0, [r1, #4]
	sub r2, r3, #2
	add r0, r0, #0x100
	strh r2, [r0, #8]
	ldr r0, [r1, #4]
	add r0, r0, #0x100
	strh r3, [r0, #0xa]
	ldr r0, [r1, #4]
	add r0, r0, #0x100
	strh r2, [r0, #0xc]
	ldr r0, [r1, #4]
	add r0, r0, #0x100
	strh r2, [r0, #0xe]
	ldr r0, [r1, #4]
	add r0, r0, #0x110
	bl OS_GetMacAddress
	ldr r0, _023387E0 ; =AossAlloc
	ldr r1, _023387E4 ; =AossFree
	blx Aossi_InitLocal
	cmp r0, #0
	addeq sp, sp, #0x104
	ldmeqia sp!, {pc}
	bl OS_Terminate
	add sp, sp, #0x104
	ldmia sp!, {pc}
	.align 2, 0
_023387D8: .word ov02_0235AA64
_023387DC: .word ov02_023528FC
_023387E0: .word AossAlloc
_023387E4: .word AossFree
	arm_func_end Dwci_AosslInit

	arm_func_start Dwci_AosslEnd
Dwci_AosslEnd: ; 0x023387E8
	stmdb sp!, {r4, lr}
	mov r4, r0
	blx Aossi_EndLocal
	cmp r4, #0
	beq _02338824
	ldr r0, _02338830 ; =ov02_0235AA64
	ldr r2, [r0, #4]
	ldrb r1, [r2, #0x116]
	cmp r1, #0
	ldreqb r0, [r0]
	cmpeq r0, #1
	bne _02338824
	add r0, r2, #0x17
	add r0, r0, #0x100
	bl Dwci_SettinglSetAoss
_02338824:
	ldr r0, _02338834 ; =ov02_0235AA68
	bl DWCi_HEAPlFree_
	ldmia sp!, {r4, pc}
	.align 2, 0
_02338830: .word ov02_0235AA64
_02338834: .word ov02_0235AA68
	arm_func_end Dwci_AosslEnd

	arm_func_start Dwci_AosslStart
Dwci_AosslStart: ; 0x02338838
	stmdb sp!, {r3, lr}
	ldr r0, _02338894 ; =ov02_0235AA64
	ldr r0, [r0, #4]
	blx Aossi_Init
	cmp r0, #0
	bne _02338860
	ldr r1, _02338894 ; =ov02_0235AA64
	mov r0, #1
	strb r0, [r1]
	ldmia sp!, {r3, pc}
_02338860:
	ldr r0, _02338894 ; =ov02_0235AA64
	ldr r0, [r0, #4]
	ldrb r0, [r0, #0x116]
	cmp r0, #1
	beq _02338884
	add r0, r0, #0xfd
	and r0, r0, #0xff
	cmp r0, #2
	bhi _0233888C
_02338884:
	mov r0, #0
	ldmia sp!, {r3, pc}
_0233888C:
	mov r0, #2
	ldmia sp!, {r3, pc}
	.align 2, 0
_02338894: .word ov02_0235AA64
	arm_func_end Dwci_AosslStart

	arm_func_start AossAlloc
AossAlloc: ; 0x02338898
	ldr ip, _023388A4 ; =DWCi_HEAPlAllocEx
	mov r1, #0x20
	bx ip
	.align 2, 0
_023388A4: .word DWCi_HEAPlAllocEx
	arm_func_end AossAlloc

	arm_func_start AossFree
AossFree: ; 0x023388A8
	ldr ip, _023388B0 ; =DWCi_HEAPlFree2
	bx ip
	.align 2, 0
_023388B0: .word DWCi_HEAPlFree2
	arm_func_end AossFree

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
	bl Dwci_SndlInit
	ldr r0, _02338958 ; =DWCi_SceneInit
	bl Dwci_ChangeScene
	ldr r4, _02338950 ; =ov02_0235AA6C
	mov r5, #0
_02338910:
	bl Dwci_IptlRead
	ldr r0, [r4, #0xc]
	blx r0
	mov r0, r5
	bl Dwci_TsklAct
	bl Dwci_IptlCheckFold
	bl Dwci_SetLedWireless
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
