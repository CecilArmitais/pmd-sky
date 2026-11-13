	.include "asm/macros.inc"
	.include "overlay_02_common.inc"

	.text

	arm_func_start DWCi_Char
DWCi_Char: ; 0x02334D48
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
	ldr r1, _02334DA4 ; =LANG_TBL
	ldrb r1, [r1, r0]
	ldr r0, _02334DA0 ; =ov02_0235AA10
	strb r1, [r0, #5]
	ldmia sp!, {r4, pc}
	.align 2, 0
_02334DA0: .word ov02_0235AA10
_02334DA4: .word LANG_TBL
	arm_func_end DWCi_Char

	arm_func_start DWCi_CMNlLoadResource
DWCi_CMNlLoadResource: ; 0x02334DA8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r1
	bl DWCi_Char
	add r1, sp, #0
	mov r2, #4
	bl DWCi_ARClReadEx
	ldr r1, [sp]
	mov r4, r0
	bl DC_FlushRange
	ldr r2, [sp]
	mov r0, r4
	mov r1, #0
	blx r5
	mov r0, r4
	bl DWCi_ARClRelease
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCi_CMNlLoadResource

	arm_func_start DWCi_CMNlStep
DWCi_CMNlStep: ; 0x02334DE8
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
	bl DWCi_STEPlBegin
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_02334E1C:
	cmp r0, #2
	addne sp, sp, #4
	ldmneia sp!, {r3, r4, pc}
	mov r0, r4
	bl DWCi_STEPlChange
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end DWCi_CMNlStep

	arm_func_start DWCi_CMNlButton
DWCi_CMNlButton: ; 0x02334E38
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
	bl DWCi_BTNlInit
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end DWCi_CMNlButton

	arm_func_start DWCi_CMNlMsgDraw
DWCi_CMNlMsgDraw: ; 0x02334E70
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x10
	mov r4, r0
	mov r0, #0
	mov r1, r0
	bl Dwci_FntlFormBgEx
	ldr r1, _02334EE0 ; =DWCiMsgCmn
	mov r5, r0
	ldr r0, [r1]
	mov r1, r4
	bl DWCi_MSGlGet
	mov r4, r0
	bl DWCi_CMNlFontFlag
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
_02334EE0: .word DWCiMsgCmn
	arm_func_end DWCi_CMNlMsgDraw

	arm_func_start DWCi_CMNlMsgNameDraw
DWCi_CMNlMsgNameDraw: ; 0x02334EE4
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x10
	mov r5, r0
	mov r0, #0
	mov r6, r1
	mov r1, r0
	bl Dwci_FntlFormBgEx
	ldr r1, _02334F90 ; =DWCiMsgCmn
	mov r4, r0
	ldr r0, [r1]
	mov r1, r6
	bl DWCi_MSGlGet
	mov r6, r0
	bl DWCi_CMNlFontFlag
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
	ldr r1, _02334F9C ; =Common_C_MESSAGE_U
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
_02334F90: .word DWCiMsgCmn
_02334F94: .word 0x00000209
_02334F98: .word ov02_023524F2
_02334F9C: .word Common_C_MESSAGE_U
	arm_func_end DWCi_CMNlMsgNameDraw

	arm_func_start DWCi_CMNlFontFlag
DWCi_CMNlFontFlag: ; 0x02334FA0
	stmdb sp!, {r3, lr}
	bl Dwci_Language__0233961C
	ldr r1, _02334FB4 ; =FONT_FLAG
	ldr r0, [r1, r0, lsl #2]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02334FB4: .word FONT_FLAG
	arm_func_end DWCi_CMNlFontFlag
