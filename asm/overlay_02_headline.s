	.include "asm/macros.inc"
	.include "overlay_02_headline.inc"

	.text

	arm_func_start Dwci_HLlInit
Dwci_HLlInit: ; 0x023351DC
	stmdb sp!, {r3, lr}
	mov r0, #0xc0
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	ldr r2, _02335240 ; =ov02_0235AA54
	ldr r1, _02335244 ; =GX_LoadBG1Char
	str r0, [r2]
	ldr r0, _02335248 ; =ov02_02353304
	bl Dwci_CmnlLoadResource
	bl Dwci_Entry
	cmp r0, #0
	beq _02335218
	cmp r0, #1
	beq _0233522C
	ldmia sp!, {r3, pc}
_02335218:
	ldr r0, _0233524C ; =ov02_023532B4
	ldr r1, _02335250 ; =GX_LoadBG1Scr
	ldr r0, [r0]
	bl Dwci_CmnlLoadResource
	ldmia sp!, {r3, pc}
_0233522C:
	ldr r0, _0233524C ; =ov02_023532B4
	ldr r1, _02335250 ; =GX_LoadBG1Scr
	ldr r0, [r0, #4]
	bl Dwci_CmnlLoadResource
	ldmia sp!, {r3, pc}
	.align 2, 0
_02335240: .word ov02_0235AA54
_02335244: .word GX_LoadBG1Char
_02335248: .word ov02_02353304
_0233524C: .word ov02_023532B4
_02335250: .word GX_LoadBG1Scr
	arm_func_end Dwci_HLlInit

	arm_func_start Dwci_HLlEnd
Dwci_HLlEnd: ; 0x02335254
	ldr ip, _02335260 ; =DWCi_HEAPlFree_
	ldr r0, _02335264 ; =ov02_0235AA54
	bx ip
	.align 2, 0
_02335260: .word DWCi_HEAPlFree_
_02335264: .word ov02_0235AA54
	arm_func_end Dwci_HLlEnd

	arm_func_start Dwci_HLlLoad
Dwci_HLlLoad: ; 0x02335268
	stmdb sp!, {r4, lr}
	ldr r1, _023352B8 ; =ov02_023532B4
	ldr r0, [r1, r0, lsl #2]
	bl Dwci_Char
	mov r1, #0
	mov r2, #4
	bl Dwci_ArclReadEx
	ldr r1, _023352BC ; =ov02_0235AA54
	mov r4, r0
	ldr r1, [r1]
	mov r2, #0xc0
	bl MIi_CpuCopyFast
	mov r0, r4
	bl Dwci_ArclRelease
	mov r0, #1
	ldr r1, _023352C0 ; =Headline_TaskLoad
	mov r2, #0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldmia sp!, {r4, pc}
	.align 2, 0
_023352B8: .word ov02_023532B4
_023352BC: .word ov02_0235AA54
_023352C0: .word Headline_TaskLoad
	arm_func_end Dwci_HLlLoad

	arm_func_start Dwci_HLlLoadSet
Dwci_HLlLoadSet: ; 0x023352C4
	stmdb sp!, {r3, lr}
	bl DWCi_SETTIGNlGet
	ldrb r0, [r0, #0xf4]
	add r0, r0, #5
	bl Dwci_HLlLoad
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_HLlLoadSet

	arm_func_start Dwci_HLlLoadList
Dwci_HLlLoadList: ; 0x023352DC
	stmdb sp!, {r3, lr}
	bl DWCi_SETTIGNlGet
	ldrb r0, [r0, #0xf4]
	add r0, r0, #2
	bl Dwci_HLlLoad
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_HLlLoadList

	arm_func_start Headline_TaskLoad
Headline_TaskLoad: ; 0x023352F4
	stmdb sp!, {r4, lr}
	ldr r1, _02335330 ; =ov02_0235AA54
	mov r4, r0
	ldr r0, [r1]
	mov r1, #0xc0
	bl DC_FlushRange
	ldr r0, _02335330 ; =ov02_0235AA54
	mov r1, #0
	ldr r0, [r0]
	mov r2, #0xc0
	bl GX_LoadBG1Scr
	mov r1, r4
	mov r0, #1
	bl Dwci_TsklDelete
	ldmia sp!, {r4, pc}
	.align 2, 0
_02335330: .word ov02_0235AA54
	arm_func_end Headline_TaskLoad
