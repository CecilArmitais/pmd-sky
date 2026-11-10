	.include "asm/macros.inc"
	.include "overlay_02_common.inc"

	.text

	arm_func_start Dwci_Char
Dwci_Char: ; 0x02334D48
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, _02334DA0 ; =ov02_0235AA10
	mov r1, r4
	mov r2, #0x3f
	bl strncpy
	ldrb r0, [r4, #5]
	cmp r0, #0x78
	ldreq r0, _02334DA0 ; =ov02_0235AA10
	ldmeqia sp!, {r4, pc}
	bl Dwci_Language__0233961C
	ldrb r1, [r4, #5]
	cmp r1, #0x79
	bne _02334D8C
	cmp r0, #0
	ldrne r0, _02334DA0 ; =ov02_0235AA10
	ldmneia sp!, {r4, pc}
_02334D8C:
	ldr r1, _02334DA4 ; =ov02_0235250C
	ldrb r1, [r1, r0]
	ldr r0, _02334DA0 ; =ov02_0235AA10
	strb r1, [r0, #5]
	ldmia sp!, {r4, pc}
	.align 2, 0
_02334DA0: .word ov02_0235AA10
_02334DA4: .word ov02_0235250C
	arm_func_end Dwci_Char

	arm_func_start Dwci_CmnlLoadResource
Dwci_CmnlLoadResource: ; 0x02334DA8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r1
	bl Dwci_Char
	add r1, sp, #0
	mov r2, #4
	bl Dwci_ArclReadEx
	ldr r1, [sp]
	mov r4, r0
	bl DC_FlushRange
	ldr r2, [sp]
	mov r0, r4
	mov r1, #0
	blx r5
	mov r0, r4
	bl Dwci_ArclRelease
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Dwci_CmnlLoadResource

	arm_func_start Dwci_CmnlStep
Dwci_CmnlStep: ; 0x02334DE8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	add r0, sp, #0
	mov r1, #0
	bl Dwci_GetParam
	ldr r0, [sp]
	cmp r0, #1
	bne _02334E1C
	mov r0, r4
	bl Dwci_SteplBegin
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_02334E1C:
	cmp r0, #2
	addne sp, sp, #4
	ldmneia sp!, {r3, r4, pc}
	mov r0, r4
	bl Dwci_SteplChange
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end Dwci_CmnlStep

	arm_func_start Dwci_CmnlButton
Dwci_CmnlButton: ; 0x02334E38
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	add r1, sp, #0
	mov r0, #0
	bl Dwci_GetParam
	ldr r0, [sp]
	cmp r0, #1
	addne sp, sp, #4
	ldmneia sp!, {r3, r4, pc}
	mov r0, r4
	bl Dwci_BtnlInit
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end Dwci_CmnlButton

	arm_func_start Dwci_CmnlMsgDraw
Dwci_CmnlMsgDraw: ; 0x02334E70
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x10
	mov r4, r0
	mov r0, #0
	mov r1, r0
	bl Dwci_FntlFormBgEx
	ldr r1, _02334EE0 ; =ov02_0235AA98
	mov r5, r0
	ldr r0, [r1]
	mov r1, r4
	bl Dwci_MsglGet
	mov r4, r0
	bl Dwci_CmnlFontFlag
	mov r1, #0x70
	str r1, [sp]
	mov r1, #2
	str r1, [sp, #4]
	str r0, [sp, #8]
	str r4, [sp, #0xc]
	mov r0, r5
	mov r1, #0xd
	mov r2, #0x28
	mov r3, #0xe6
	bl Dwci_FntlDrawRect
	mov r0, r5
	bl Dwci_FntlRenewBg
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02334EE0: .word ov02_0235AA98
	arm_func_end Dwci_CmnlMsgDraw

	arm_func_start Dwci_CmnlMsgNameDraw
Dwci_CmnlMsgNameDraw: ; 0x02334EE4
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x10
	mov r5, r0
	mov r0, #0
	mov r6, r1
	mov r1, r0
	bl Dwci_FntlFormBgEx
	ldr r1, _02334F90 ; =ov02_0235AA98
	mov r4, r0
	ldr r0, [r1]
	mov r1, r6
	bl Dwci_MsglGet
	mov r6, r0
	bl Dwci_CmnlFontFlag
	mov r1, #0x5e
	str r1, [sp]
	mov r1, #2
	str r1, [sp, #4]
	str r0, [sp, #8]
	mov r0, r4
	mov r1, #0xd
	mov r2, #0x3c
	mov r3, #0xe6
	str r6, [sp, #0xc]
	bl Dwci_FntlDrawRect
	bl Dwci_Language__0233961C
	mov r6, r0
	bl Dwci_Language__0233961C
	ldr r1, _02334F94 ; =0x00000209
	mov r3, r0, lsl #2
	stmia sp, {r1, r5}
	ldr r2, _02334F98 ; =ov02_023524F2
	ldr r1, _02334F9C ; =ov02_023524F0
	mov ip, r6, lsl #2
	ldrh r2, [r2, r3]
	ldrh r1, [r1, ip]
	mov r0, r4
	mov r3, #2
	bl Dwci_FntlDraw
	mov r0, r4
	bl Dwci_FntlRenewBg
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02334F90: .word ov02_0235AA98
_02334F94: .word 0x00000209
_02334F98: .word ov02_023524F2
_02334F9C: .word ov02_023524F0
	arm_func_end Dwci_CmnlMsgNameDraw

	arm_func_start Dwci_CmnlFontFlag
Dwci_CmnlFontFlag: ; 0x02334FA0
	stmdb sp!, {r3, lr}
	bl Dwci_Language__0233961C
	ldr r1, _02334FB4 ; =ov02_023524D4
	ldr r0, [r1, r0, lsl #2]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02334FB4: .word ov02_023524D4
	arm_func_end Dwci_CmnlFontFlag
