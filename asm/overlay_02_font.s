	.include "asm/macros.inc"
	.include "overlay_02_font.inc"

	.text

	arm_func_start Dwci_FntlInit
Dwci_FntlInit: ; 0x0234DB70
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r0, #0x680
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	mov r4, r0
	ldr r3, _0234DC68 ; =ov02_0235AB84
	add r1, r4, #0x10
	mov r0, #0x20
	mov r2, #0x30
	str r4, [r3]
	bl Dwci_QuelFormEx
	ldr r1, _0234DC68 ; =ov02_0235AB84
	ldr r1, [r1]
	str r0, [r1, #0x670]
	bl Dwci_Language__0233961C
	cmp r0, #6
	mov r4, #4
	bne _0234DC10
	mov r7, #0
	ldr r6, _0234DC6C ; =ov02_02354464
	ldr sb, _0234DC68 ; =ov02_0235AB84
	mov r8, r7
	mov r5, r7
_0234DBCC:
	ldr r0, [r6, r7, lsl #2]
	mov r1, r5
	mov r2, r4
	bl DWCi_ARClReadEx
	ldr r1, [sb]
	add r1, r1, r7, lsl #2
	str r0, [r1, #0x674]
	ldr r2, [sb]
	add r0, r2, r7, lsl #2
	ldr r1, [r0, #0x674]
	add r0, r2, r8
	bl NNS_G2dFontInitUTF16
	add r7, r7, #1
	cmp r7, #2
	add r8, r8, #8
	blt _0234DBCC
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_0234DC10:
	mov r8, #0
	ldr r6, _0234DC70 ; =ov02_0235446C
	ldr sb, _0234DC68 ; =ov02_0235AB84
	mov r7, r8
	mov r5, r8
_0234DC24:
	ldr r0, [r6, r8, lsl #2]
	mov r1, r5
	mov r2, r4
	bl DWCi_ARClReadEx
	ldr r1, [sb]
	add r1, r1, r8, lsl #2
	str r0, [r1, #0x674]
	ldr r2, [sb]
	add r0, r2, r8, lsl #2
	ldr r1, [r0, #0x674]
	add r0, r2, r7
	bl NNS_G2dFontInitUTF16
	add r8, r8, #1
	cmp r8, #2
	add r7, r7, #8
	blt _0234DC24
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_0234DC68: .word ov02_0235AB84
_0234DC6C: .word ov02_02354464
_0234DC70: .word ov02_0235446C
	arm_func_end Dwci_FntlInit

	arm_func_start Dwci_FntlEnd
Dwci_FntlEnd: ; 0x0234DC74
	stmdb sp!, {r3, r4, r5, lr}
	ldr r4, _0234DCB8 ; =ov02_0235AB84
	mov r5, #0
_0234DC80:
	ldr r0, [r4]
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0x674]
	bl DWCi_ARClRelease
	add r5, r5, #1
	cmp r5, #2
	blt _0234DC80
	ldr r0, _0234DCB8 ; =ov02_0235AB84
	ldr r0, [r0]
	ldr r0, [r0, #0x670]
	bl Dwci_QuelDelete
	ldr r0, _0234DCBC ; =ov02_0235AB84
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0234DCB8: .word ov02_0235AB84
_0234DCBC: .word ov02_0235AB84
	arm_func_end Dwci_FntlEnd

	arm_func_start Dwci_FntlFormEx
Dwci_FntlFormEx: ; 0x0234DCC0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	ldr r4, _0234DD98 ; =ov02_0235AB84
	mov r7, r0
	ldr r0, [r4]
	mov r6, r1
	ldr r0, [r0, #0x670]
	mov r5, r2
	mov r8, r3
	bl Dwci_QuelPopBack
	mov r4, r0
	strb r6, [r4, #0x2e]
	mul r1, r6, r5
	mov r2, r8
	strb r5, [r4, #0x2f]
	mov r0, r7
	add r3, sp, #4
	bl Dwci_OvrlAlloc
	str r0, [r4, #0x28]
	ldr r1, [sp, #4]
	mov r0, r6
	strh r1, [r4, #0x2c]
	mov r1, r5
	bl NNSi_G2dCalcRequiredOBJ
	ldr r1, [sp, #0x20]
	cmp r7, #1
	str r0, [r1]
	moveq ip, #0x6600000
	ldr r7, [sp, #4]
	mov r1, #4
	movne ip, #0x6400000
	str r1, [sp]
	mov r0, r4
	mov r2, r6
	mov r3, r5
	add r1, ip, r7, lsl #7
	bl NNS_G2dCharCanvasInitForOBJ1D
	ldr r1, [r4, #0x14]
	mov r0, r4
	ldr r2, [r1, #4]
	mov r1, #0
	blx r2
	ldr r0, _0234DD98 ; =ov02_0235AB84
	ldr r2, [sp, #0x24]
	ldr r0, [r0]
	mov r1, #1
	str r4, [r4, #0x18]
	add r0, r0, r2, lsl #3
	str r0, [r4, #0x1c]
	str r1, [r4, #0x20]
	mov r0, r4
	str r1, [r4, #0x24]
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0234DD98: .word ov02_0235AB84
	arm_func_end Dwci_FntlFormEx

	arm_func_start Dwci_FntlDelete
Dwci_FntlDelete: ; 0x0234DD9C
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x28]
	bl Dwci_OvrlFree
	ldr r0, _0234DDC4 ; =ov02_0235AB84
	mov r1, r4
	ldr r0, [r0]
	ldr r0, [r0, #0x670]
	bl Dwci_QuelPushBack
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234DDC4: .word ov02_0235AB84
	arm_func_end Dwci_FntlDelete

	arm_func_start Dwci_FntlFormBgEx
Dwci_FntlFormBgEx: ; 0x0234DDC8
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x10
	mov r8, r0
	ldr r0, _0234DF24 ; =ov02_0235AB84
	ldr r3, _0234DF28 ; =ov02_02352F2E
	mov r4, r8, lsl #2
	ldr r2, _0234DF2C ; =ov02_02352F2C
	ldr r0, [r0]
	ldrh r5, [r3, r4]
	ldrh r6, [r2, r4]
	add r3, r0, #0x610
	mov r0, #0x30
	mul r2, r6, r5
	mov r7, r1
	mla r4, r8, r0, r3
	mov r0, r2, lsl #5
	mov r1, #0x20
	bl DWCi_HEAPlAllocEx
	str r0, [r4, #0x28]
	cmp r8, #1
	bne _0234DE40
	ldr r1, _0234DF30 ; =0x04001008
	ldrh r0, [r1]
	bic r0, r0, #0x40
	strh r0, [r1]
	ldrh r0, [r1]
	and r0, r0, #0x43
	orr r0, r0, #0xc00
	strh r0, [r1]
	b _0234DE60
_0234DE40:
	ldr r1, _0234DF34 ; =0x04000008
	ldrh r0, [r1]
	bic r0, r0, #0x40
	strh r0, [r1]
	ldrh r0, [r1]
	and r0, r0, #0x43
	orr r0, r0, #0xc00
	strh r0, [r1]
_0234DE60:
	mov r0, #4
	str r0, [sp]
	ldr r1, [r4, #0x28]
	mov r0, r4
	mov r2, r6
	mov r3, r5
	bl NNS_G2dCharCanvasInitForBG
	ldr r0, _0234DF24 ; =ov02_0235AB84
	mov r1, #1
	ldr r0, [r0]
	cmp r8, #1
	str r4, [r4, #0x18]
	add r0, r0, r7, lsl #3
	str r0, [r4, #0x1c]
	str r1, [r4, #0x20]
	str r1, [r4, #0x24]
	bne _0234DEAC
	bl G2S_GetBG0ScrPtr
	b _0234DEB0
_0234DEAC:
	bl G2_GetBG0ScrPtr
_0234DEB0:
	ldr r1, _0234DF38 ; =ov02_02352F28
	mov r2, r8, lsl #1
	mov r3, #0
	ldrh r7, [r1, r2]
	str r3, [sp]
	mov r1, #0x20
	str r1, [sp, #4]
	mov r1, r6
	mov r2, r5
	str r7, [sp, #8]
	mov r5, #0xf
	str r5, [sp, #0xc]
	bl NNS_G2dMapScrToCharText
	mov r0, r4
	mov r1, #0
	bl Dwci_FntlClear
	ldr r0, _0234DF24 ; =ov02_0235AB84
	ldr r1, _0234DF3C ; =Font_TaskLoad
	ldr r2, [r0]
	mov r0, #1
	add r2, r2, #0x27c
	add r2, r2, #0x400
	add r2, r2, r8
	mov r3, #0xc8
	bl Dwci_TsklForm
	str r0, [r4, #0x2c]
	mov r0, r4
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0234DF24: .word ov02_0235AB84
_0234DF28: .word ov02_02352F2E
_0234DF2C: .word ov02_02352F2C
_0234DF30: .word 0x04001008
_0234DF34: .word 0x04000008
_0234DF38: .word ov02_02352F28
_0234DF3C: .word Font_TaskLoad
	arm_func_end Dwci_FntlFormBgEx

	arm_func_start Font_TaskLoad
Font_TaskLoad: ; 0x0234DF40
	stmdb sp!, {r4, lr}
	mov r4, r1
	ldrb r0, [r4]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, _0234DFC4 ; =ov02_0235AB84
	ldr r1, [r0]
	add r0, r1, #0x27c
	add r0, r0, #0x400
	cmp r4, r0
	bne _0234DF94
	ldr r0, [r1, #0x638]
	mov r1, #0x6000
	bl DC_FlushRange
	ldr r0, _0234DFC4 ; =ov02_0235AB84
	mov r1, #0
	ldr r0, [r0]
	mov r2, #0x6000
	ldr r0, [r0, #0x638]
	bl GX_LoadBG0Char
	b _0234DFB8
_0234DF94:
	ldr r0, [r1, #0x668]
	mov r1, #0x3000
	bl DC_FlushRange
	ldr r0, _0234DFC4 ; =ov02_0235AB84
	mov r1, #0x3000
	ldr r0, [r0]
	mov r2, r1
	ldr r0, [r0, #0x668]
	bl GXS_LoadBG0Char
_0234DFB8:
	mov r0, #0
	strb r0, [r4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234DFC4: .word ov02_0235AB84
	arm_func_end Font_TaskLoad

	arm_func_start Dwci_FntlDeleteBg
Dwci_FntlDeleteBg: ; 0x0234DFC8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r1, [r4, #0x2c]
	mov r0, #1
	bl Dwci_TsklDeleteEx
	ldr r0, _0234E028 ; =ov02_0235AB84
	ldr r0, [r0]
	add r0, r0, #0x610
	cmp r4, r0
	bne _0234E008
	bl G2_GetBG0CharPtr
	mov r1, r0
	mov r0, #0
	mov r2, #0x6000
	bl MIi_CpuClear16
	b _0234E01C
_0234E008:
	bl G2_GetBG0CharPtr
	mov r1, r0
	mov r0, #0
	mov r2, #0x3000
	bl MIi_CpuClear16
_0234E01C:
	add r0, r4, #0x28
	bl DWCi_HEAPlFree_
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234E028: .word ov02_0235AB84
	arm_func_end Dwci_FntlDeleteBg

	arm_func_start Dwci_FntlDeleteBgLcd
Dwci_FntlDeleteBgLcd: ; 0x0234E02C
	ldr r2, _0234E048 ; =ov02_0235AB84
	mov r1, #0x30
	ldr r2, [r2]
	ldr ip, _0234E04C ; =Dwci_FntlDeleteBg
	add r2, r2, #0x610
	mla r0, r1, r0, r2
	bx ip
	.align 2, 0
_0234E048: .word ov02_0235AB84
_0234E04C: .word Dwci_FntlDeleteBg
	arm_func_end Dwci_FntlDeleteBgLcd

	arm_func_start Dwci_FntlDraw
Dwci_FntlDraw: ; 0x0234E050
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	ldr r4, [r0, #0x1c]
	add ip, sp, #0xc
	mov lr, #0
	strb lr, [ip]
	strb lr, [ip, #1]
	ldr ip, [r4]
	ldr ip, [ip, #8]
	ldrb ip, [ip, #7]
	cmp ip, #7
	addls pc, pc, ip, lsl #2
	b _0234E0D0
_0234E084: ; jump table
	b _0234E0A4 ; case 0
	b _0234E0B0 ; case 1
	b _0234E0B0 ; case 2
	b _0234E0BC ; case 3
	b _0234E0BC ; case 4
	b _0234E0C8 ; case 5
	b _0234E0C8 ; case 6
	b _0234E0A4 ; case 7
_0234E0A4:
	mov ip, #1
	strb ip, [sp, #0xc]
	b _0234E0D0
_0234E0B0:
	mov ip, #1
	strb ip, [sp, #0xd]
	b _0234E0D0
_0234E0BC:
	sub ip, lr, #1
	strb ip, [sp, #0xc]
	b _0234E0D0
_0234E0C8:
	sub ip, lr, #1
	strb ip, [sp, #0xd]
_0234E0D0:
	ldr lr, [sp, #0x18]
	ldr ip, [sp, #0x1c]
	str lr, [sp]
	str ip, [sp, #4]
	ldrb lr, [sp, #0xc]
	ldrb ip, [sp, #0xd]
	add r0, r0, #0x18
	strb lr, [sp, #8]
	strb ip, [sp, #9]
	bl NNSi_G2dTextCanvasDrawText
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_FntlDraw

	arm_func_start Dwci_FntlDrawCharEx
Dwci_FntlDrawCharEx: ; 0x0234E100
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldrh ip, [sp, #0x10]
	str r3, [sp]
	ldr r3, _0234E138 ; =ov02_0235AB84
	str ip, [sp, #4]
	ldr lr, [r3]
	ldr ip, [sp, #0x14]
	mov r3, r2
	mov r2, r1
	add r1, lr, ip, lsl #3
	bl NNS_G2dCharCanvasDrawChar
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234E138: .word ov02_0235AB84
	arm_func_end Dwci_FntlDrawCharEx

	arm_func_start Dwci_FntlDrawStringEx
Dwci_FntlDrawStringEx: ; 0x0234E13C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	ldr r6, [sp, #0x34]
	mov sb, r1
	ldrh r1, [r6]
	ldr r7, [sp, #0x30]
	ldr r5, [sp, #0x38]
	cmp r1, #0
	mov sl, r0
	mov r8, r2
	mov fp, r3
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0234E170:
	ldr r0, _0234E1E0 ; =ov02_0235AB84
	ldr r0, [r0]
	add r4, r0, r5, lsl #3
	mov r0, r4
	bl NNS_G2dFontFindGlyphIndex
	mov r1, r0
	ldr r0, _0234E1E4 ; =0x0000FFFF
	cmp r1, r0
	ldreq r0, [r4]
	ldreqh r1, [r0, #2]
	mov r0, r4
	bl NNS_G2dFontGetCharWidthsFromIndex
	ldrh r1, [r6]
	mov r2, r0
	mov r0, sl
	stmia sp, {r1, r5}
	ldrsb r1, [r2, #2]
	mov r2, r8
	mov r3, fp
	sub r1, r7, r1
	add r1, sb, r1, asr #1
	bl Dwci_FntlDrawCharEx
	ldrh r1, [r6, #2]!
	add sb, sb, r7
	cmp r1, #0
	bne _0234E170
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0234E1E0: .word ov02_0235AB84
_0234E1E4: .word 0x0000FFFF
	arm_func_end Dwci_FntlDrawStringEx

	arm_func_start Dwci_FntlDrawRect
Dwci_FntlDrawRect: ; 0x0234E1E8
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x18
	ldr r4, [r0, #0x1c]
	add ip, sp, #0x14
	mov lr, #0
	strb lr, [ip]
	strb lr, [ip, #1]
	ldr ip, [r4]
	ldr ip, [ip, #8]
	ldrb ip, [ip, #7]
	cmp ip, #7
	addls pc, pc, ip, lsl #2
	b _0234E268
_0234E21C: ; jump table
	b _0234E23C ; case 0
	b _0234E248 ; case 1
	b _0234E248 ; case 2
	b _0234E254 ; case 3
	b _0234E254 ; case 4
	b _0234E260 ; case 5
	b _0234E260 ; case 6
	b _0234E23C ; case 7
_0234E23C:
	mov ip, #1
	strb ip, [sp, #0x14]
	b _0234E268
_0234E248:
	mov ip, #1
	strb ip, [sp, #0x15]
	b _0234E268
_0234E254:
	sub ip, lr, #1
	strb ip, [sp, #0x14]
	b _0234E268
_0234E260:
	sub ip, lr, #1
	strb ip, [sp, #0x15]
_0234E268:
	ldr lr, [sp, #0x20]
	ldr ip, [sp, #0x24]
	str lr, [sp]
	ldr lr, [sp, #0x28]
	str ip, [sp, #4]
	ldr ip, [sp, #0x2c]
	str lr, [sp, #8]
	str ip, [sp, #0xc]
	ldrb lr, [sp, #0x14]
	ldrb ip, [sp, #0x15]
	add r0, r0, #0x18
	strb lr, [sp, #0x10]
	strb ip, [sp, #0x11]
	bl NNSi_G2dTextCanvasDrawTextRect
	add sp, sp, #0x18
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_FntlDrawRect

	arm_func_start Dwci_FntlClear
Dwci_FntlClear: ; 0x0234E2A8
	stmdb sp!, {r3, lr}
	ldr r2, [r0, #0x14]
	ldr r2, [r2, #4]
	blx r2
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_FntlClear

	arm_func_start Dwci_FntlDisp
Dwci_FntlDisp: ; 0x0234E2BC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x10
	mov r6, r3
	mov r4, r0
	mov r8, r1
	mov r0, r6
	mov r1, #0
	mov r7, r2
	bl DWCi_CELLlGetObj
	mov r2, #0
	mov r5, r0
	mov r0, r6
	mvn r1, #0
	mov r3, r2
	bl DWCi_CELLlSetEffect
	mov r0, r6
	mvn r1, #0
	mov r2, #0
	mov r3, #0xf
	bl DWCi_CELLlSetPalette
	mov r0, r6
	mvn r1, #0
	ldr r2, [sp, #0x28]
	bl DWCi_CELLlSetPriority
	str r7, [sp]
	mov r0, r5
	mov r3, r8
	mov r1, #0
	str r1, [sp, #4]
	ldrh r2, [r4, #0x2c]
	mov r1, #2
	str r2, [sp, #8]
	str r1, [sp, #0xc]
	ldrb r1, [r4, #0x2e]
	ldrb r2, [r4, #0x2f]
	bl NNS_G2dArrangeOBJ1D
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end Dwci_FntlDisp

	arm_func_start Dwci_FntlRenewBg
Dwci_FntlRenewBg: ; 0x0234E354
	ldr r1, _0234E374 ; =ov02_0235AB84
	ldr r2, [r1]
	add r1, r2, #0x610
	cmp r0, r1
	mov r0, #1
	streqb r0, [r2, #0x67c]
	strneb r0, [r2, #0x67d]
	bx lr
	.align 2, 0
_0234E374: .word ov02_0235AB84
	arm_func_end Dwci_FntlRenewBg
