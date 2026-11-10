	.include "asm/macros.inc"
	.include "overlay_02_sceneInit.inc"

	.text

	arm_func_start Dwci_SceneInit
Dwci_SceneInit: ; 0x0233963C
	stmdb sp!, {r3, lr}
	bl Dwci_SettignlInit
	bl Dwci_MsglInit
	bl Dwci_FocuslInit
	bl Dwci_HLlInit
	bl Dwci_CommentlInit
	bl Dwci_Language__0233961C
	cmp r0, #1
	bne _02339684
	mov r0, #2
	bl Dwci_Flag
	cmp r0, #0
	beq _02339684
	ldr r0, _023397B4 ; =ov02_02353608
	bl Dwci_MsglRead
	ldr r1, _023397B8 ; =ov02_0235AA98
	str r0, [r1]
	b _0233969C
_02339684:
	bl Dwci_Language__0233961C
	ldr r1, _023397BC ; =ov02_023535EC
	ldr r0, [r1, r0, lsl #2]
	bl Dwci_MsglRead
	ldr r1, _023397B8 ; =ov02_0235AA98
	str r0, [r1]
_0233969C:
	ldr r0, _023397C0 ; =ov02_02353618
	bl Dwci_Char
	mov r1, r0
	mov r0, #1
	bl Dwci_CeinlRead
	ldr r0, _023397C4 ; =ov02_0235362C
	bl Dwci_Char
	mov r1, r0
	mov r0, #0
	bl Dwci_CeinlRead
	ldr r0, _023397C8 ; =ov02_02353640
	ldr r1, _023397CC ; =GXS_LoadBG1Char
	bl Dwci_CmnlLoadResource
	ldr r0, _023397D0 ; =ov02_02353654
	ldr r1, _023397D4 ; =GXS_LoadBGPltt
	bl Dwci_CmnlLoadResource
	ldr r0, _023397D8 ; =ov02_02353668
	ldr r1, _023397DC ; =GXS_LoadOBJ
	bl Dwci_CmnlLoadResource
	ldr r0, _023397E0 ; =ov02_02353680
	ldr r1, _023397E4 ; =GXS_LoadOBJPltt
	bl Dwci_CmnlLoadResource
	ldr r0, _023397E8 ; =ov02_02353698
	ldr r1, _023397EC ; =GX_LoadBG2Char
	bl Dwci_CmnlLoadResource
	ldr r0, _023397F0 ; =ov02_023536B0
	ldr r1, _023397F4 ; =GX_LoadBGPltt
	bl Dwci_CmnlLoadResource
	ldr r0, _023397F8 ; =ov02_023536C8
	ldr r1, _023397FC ; =GX_LoadOBJ
	bl Dwci_CmnlLoadResource
	ldr r0, _02339800 ; =ov02_023536E0
	ldr r1, _02339804 ; =GX_LoadOBJPltt
	bl Dwci_CmnlLoadResource
	bl Dwci_Entry
	cmp r0, #0
	beq _0233973C
	cmp r0, #1
	beq _0233974C
	b _02339758
_0233973C:
	ldr r0, _02339808 ; =ov02_023536F8
	ldr r1, _0233980C ; =GXS_LoadBG1Scr
	bl Dwci_CmnlLoadResource
	b _02339758
_0233974C:
	ldr r0, _02339810 ; =ov02_0235370C
	ldr r1, _0233980C ; =GXS_LoadBG1Scr
	bl Dwci_CmnlLoadResource
_02339758:
	ldr ip, _02339814 ; =0x0400100A
	mov r0, #1
	ldrh r2, [ip]
	sub r3, ip, #0x1000
	mov r1, #2
	bic r2, r2, #3
	orr r2, r2, #3
	strh r2, [ip]
	ldrh r2, [r3]
	bic r2, r2, #3
	orr r2, r2, #3
	strh r2, [r3]
	ldrh r2, [r3]
	bic r2, r2, #3
	orr r2, r2, #3
	strh r2, [r3]
	bl Dwci_GXlVisible
	mov r0, #0
	mov r1, #2
	bl Dwci_GXlVisible
	ldr r0, _02339818 ; =SceneInit_ProcFade
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023397B4: .word ov02_02353608
_023397B8: .word ov02_0235AA98
_023397BC: .word ov02_023535EC
_023397C0: .word ov02_02353618
_023397C4: .word ov02_0235362C
_023397C8: .word ov02_02353640
_023397CC: .word GXS_LoadBG1Char
_023397D0: .word ov02_02353654
_023397D4: .word GXS_LoadBGPltt
_023397D8: .word ov02_02353668
_023397DC: .word GXS_LoadOBJ
_023397E0: .word ov02_02353680
_023397E4: .word GXS_LoadOBJPltt
_023397E8: .word ov02_02353698
_023397EC: .word GX_LoadBG2Char
_023397F0: .word ov02_023536B0
_023397F4: .word GX_LoadBGPltt
_023397F8: .word ov02_023536C8
_023397FC: .word GX_LoadOBJ
_02339800: .word ov02_023536E0
_02339804: .word GX_LoadOBJPltt
_02339808: .word ov02_023536F8
_0233980C: .word GXS_LoadBG1Scr
_02339810: .word ov02_0235370C
_02339814: .word 0x0400100A
_02339818: .word SceneInit_ProcFade
	arm_func_end Dwci_SceneInit

	arm_func_start SceneInit_ProcFade
SceneInit_ProcFade: ; 0x0233981C
	stmdb sp!, {r3, lr}
	mov r0, #2
	mov r2, r0
	mov r1, #1
	mov r3, #0x14
	bl Dwci_EfflFade
	mov r0, #2
	mov r2, r0
	mov r1, #0
	mov r3, #0x14
	bl Dwci_EfflFade
	ldr r0, _02339854 ; =SceneInit_ProcWait
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_02339854: .word SceneInit_ProcWait
	arm_func_end SceneInit_ProcFade

	arm_func_start SceneInit_ProcWait
SceneInit_ProcWait: ; 0x02339858
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_EfflCheck
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_Entry
	cmp r0, #0
	beq _02339894
	cmp r0, #1
	beq _023398AC
	ldmia sp!, {r3, pc}
_02339894:
	mov r0, #0
	mov r1, #1
	bl Dwci_SetParam
	ldr r0, _023398C4 ; =Dwci_SceneMenu
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
_023398AC:
	mov r0, #1
	mov r1, r0
	bl Dwci_SetParam
	ldr r0, _023398C8 ; =Dwci_SceneSetSelectAp
	bl Dwci_ChangeScene
	ldmia sp!, {r3, pc}
	.align 2, 0
_023398C4: .word Dwci_SceneMenu
_023398C8: .word Dwci_SceneSetSelectAp
	arm_func_end SceneInit_ProcWait
