	.include "asm/macros.inc"
	.include "overlay_02_window.inc"

	.text

	arm_func_start Dwci_WinlInitEx
Dwci_WinlInitEx: ; 0x02349394
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x24
	ldr r5, _02349690 ; =ov02_02352E54
	ldr r4, _02349694 ; =ov02_0235AA98
	ldrb sl, [r5, #4]
	ldrb sb, [r5, #5]
	ldrb r8, [r5, #6]
	ldrb r7, [r5, #7]
	ldrb r6, [r5, #8]
	ldrb r5, [r5, #9]
	strb sl, [sp, #0x1c]
	mov fp, r0
	str r2, [sp, #0x10]
	mov r2, r3
	mov sl, r1
	ldr r0, [r4]
	ldr r3, [sp, #0x48]
	mov r1, fp
	strb sb, [sp, #0x1d]
	strb r8, [sp, #0x1e]
	strb r7, [sp, #0x1f]
	strb r6, [sp, #0x20]
	strb r5, [sp, #0x21]
	bl Dwci_MsglGetEx
	str r0, [sp, #0x14]
	mov r0, #0x20
	mov r1, #4
	bl Dwci_HeaplAllocEx
	ldr r1, _02349698 ; =ov02_0235AB5C
	mvn r3, #1
	str r0, [r1]
	strb sl, [r0, #0x1c]
	ldr r2, [r1]
	ldr r0, _0234969C ; =0x04000050
	strb r3, [r2, #0x1b]
	ldr r3, [r1]
	ldr r2, [sp, #0x10]
	mov r1, #0x1f
	strb r2, [r3, #0x1e]
	mov r2, #0
	bl G2x_SetBlendBrightness_
	ldr r1, _023496A0 ; =ov02_02352F08
	mov r0, #0
	ldrb r1, [r1, sl]
	mov r2, r0
	bl Dwci_CeinlSetExCell
	ldr r3, _02349698 ; =ov02_0235AB5C
	mvn r1, #0
	ldr r4, [r3]
	mov r2, #0x100
	str r0, [r4]
	ldr r0, [r3]
	mov r3, #0
	ldr r0, [r0]
	bl Dwci_CelllSetPosition
	ldr r0, _02349698 ; =ov02_0235AB5C
	mvn r1, #0
	ldr r0, [r0]
	mov r2, #0
	ldr r0, [r0]
	bl Dwci_CelllSetPriority
	ldr r7, _023496A4 ; =ov02_02352F10
	mov r8, #0
	ldrb r0, [r7, sl]
	cmp r0, #0
	ble _02349514
	ldr r0, _023496A8 ; =ov02_02352E7A
	ldr r4, _02349698 ; =ov02_0235AB5C
	add sb, r0, sl, lsl #1
	mvn r6, #0
	mov r5, #0x100
	mov fp, r8
_023494B4:
	ldrb r1, [sb], #1
	mov r0, #0
	mov r2, r0
	bl Dwci_CeinlSetExCell
	ldr r2, [r4]
	mov r1, r6
	add r2, r2, r8, lsl #2
	str r0, [r2, #8]
	ldr r0, [r4]
	mov r2, r5
	add r0, r0, r8, lsl #2
	ldr r0, [r0, #8]
	mov r3, fp
	bl Dwci_CelllSetPosition
	ldr r0, [r4]
	mov r1, r6
	add r0, r0, r8, lsl #2
	ldr r0, [r0, #8]
	mov r2, #0
	bl Dwci_CelllSetPriority
	ldrb r0, [r7, sl]
	add r8, r8, #1
	cmp r8, r0
	blt _023494B4
_02349514:
	add r1, sp, #0x18
	str r1, [sp]
	mov r0, #0
	mov r1, #0x20
	mov r2, #0xc
	mov r3, #1
	str r0, [sp, #4]
	bl Dwci_FntlFormEx
	ldr r1, _02349698 ; =ov02_0235AB5C
	ldr r1, [r1]
	str r0, [r1, #0x10]
	mov r0, #0
	ldr r1, [sp, #0x18]
	mov r2, r0
	bl Dwci_CelllForm
	ldr r1, _02349698 ; =ov02_0235AB5C
	ldr r1, [r1]
	str r0, [r1, #4]
	bl Dwci_CmnlFontFlag
	ldr r1, _023496AC ; =ov02_02352E9A
	mov r5, sl, lsl #2
	ldrh r4, [r1, r5]
	mov r3, #2
	ldr r2, _02349698 ; =ov02_0235AB5C
	str r4, [sp]
	str r3, [sp, #4]
	str r0, [sp, #8]
	ldr r0, [sp, #0x14]
	ldr r3, _023496B0 ; =ov02_02352E98
	str r0, [sp, #0xc]
	ldr r0, [r2]
	mov r1, #0
	ldrh r3, [r3, r5]
	ldr r0, [r0, #0x10]
	mov r2, r1
	bl Dwci_FntlDrawRect
	ldr r0, _02349698 ; =ov02_0235AB5C
	mov r2, #0
	ldr r3, [r0]
	mov r1, #0x100
	str r2, [sp]
	ldr r0, [r3, #0x10]
	ldr r3, [r3, #4]
	bl Dwci_FntlDisp
	mov r0, #0
	mov r1, r0
	mov r2, #0x1f
	mov r3, r0
	bl Dwci_GXlSetWndPlane
	ldr r3, _02349698 ; =ov02_0235AB5C
	add r4, sp, #0x1c
	ldr r3, [r3]
	mov r0, #0
	ldrb r3, [r3, #0x1c]
	mov r1, #1
	mov r2, #0x1f
	ldrb r3, [r4, r3]
	bl Dwci_GXlSetWndPlane
	mov r0, #0
	mov r1, #3
	mov r2, #0x1f
	mov r3, #1
	bl Dwci_GXlSetWndPlane
	ldr r2, _023496B4 ; =ov02_02352E5E
	mov r0, #0
	mov r1, #1
	bl Dwci_GXlSetWndPosition
	mov r0, #0xc0
	bl Window_Disp
	mov r2, #0x4000000
	ldr r0, [sp, #0x10]
	ldr r1, [r2]
	cmp r0, #0
	bic r0, r1, #0xe000
	orr r0, r0, #0x6000
	str r0, [r2]
	mov r0, #1
	mov r2, #0
	beq _02349670
	ldr r1, _023496B8 ; =Window_TaskV
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _02349698 ; =ov02_0235AB5C
	add sp, sp, #0x24
	ldr r1, [r1]
	str r0, [r1, #0x14]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02349670:
	ldr r1, _023496BC ; =Window_TaskMove
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _02349698 ; =ov02_0235AB5C
	ldr r1, [r1]
	str r0, [r1, #0x14]
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02349690: .word ov02_02352E54
_02349694: .word ov02_0235AA98
_02349698: .word ov02_0235AB5C
_0234969C: .word 0x04000050
_023496A0: .word ov02_02352F08
_023496A4: .word ov02_02352F10
_023496A8: .word ov02_02352E7A
_023496AC: .word ov02_02352E9A
_023496B0: .word ov02_02352E98
_023496B4: .word ov02_02352E5E
_023496B8: .word Window_TaskV
_023496BC: .word Window_TaskMove
	arm_func_end Dwci_WinlInitEx

	arm_func_start Dwci_WinlEnd
Dwci_WinlEnd: ; 0x023496C0
	stmdb sp!, {r3, lr}
	ldr r1, _023496FC ; =ov02_0235AB5C
	mov r0, #0
	ldr r1, [r1]
	ldr r1, [r1, #0x14]
	bl Dwci_TsklDelete
	ldr r1, _02349700 ; =Window_TaskEnd
	mov r0, #1
	mov r2, #0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _023496FC ; =ov02_0235AB5C
	ldr r1, [r1]
	str r0, [r1, #0x14]
	ldmia sp!, {r3, pc}
	.align 2, 0
_023496FC: .word ov02_0235AB5C
_02349700: .word Window_TaskEnd
	arm_func_end Dwci_WinlEnd

	arm_func_start Dwci_WinlGet
Dwci_WinlGet: ; 0x02349704
	ldr r0, _02349714 ; =ov02_0235AB5C
	ldr r0, [r0]
	ldrsb r0, [r0, #0x1b]
	bx lr
	.align 2, 0
_02349714: .word ov02_0235AB5C
	arm_func_end Dwci_WinlGet

	arm_func_start Dwci_WinlIsInit
Dwci_WinlIsInit: ; 0x02349718
	ldr r0, _02349730 ; =ov02_0235AB5C
	ldr r0, [r0]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_02349730: .word ov02_0235AB5C
	arm_func_end Dwci_WinlIsInit

	arm_func_start Window_TaskV
Window_TaskV: ; 0x02349734
	stmdb sp!, {r4, lr}
	ldr r1, _02349788 ; =ov02_0235AB5C
	mov r4, r0
	ldr r3, [r1]
	ldr r0, _0234978C ; =0x04000050
	ldrsb r2, [r3, #0x1a]
	sub r2, r2, #1
	strb r2, [r3, #0x1a]
	ldr r1, [r1]
	ldrsb r1, [r1, #0x1a]
	bl G2x_ChangeBlendBrightness_
	ldr r1, _02349788 ; =ov02_0235AB5C
	mvn r0, #0xb
	ldr r1, [r1]
	ldrsb r1, [r1, #0x1a]
	cmp r1, r0
	ldmgtia sp!, {r4, pc}
	ldr r1, _02349790 ; =Window_TaskMove
	mov r0, r4
	bl Dwci_TsklChangeFunc
	ldmia sp!, {r4, pc}
	.align 2, 0
_02349788: .word ov02_0235AB5C
_0234978C: .word 0x04000050
_02349790: .word Window_TaskMove
	arm_func_end Window_TaskV

	arm_func_start Window_TaskMove
Window_TaskMove: ; 0x02349794
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _02349858 ; =ov02_0235AB5C
	mov r4, r0
	ldr r0, [r1]
	add r2, sp, #4
	ldr r0, [r0]
	add r3, sp, #0
	mov r1, #0
	bl Dwci_CelllGetPosition
	ldr r0, [sp]
	ldr r1, _02349858 ; =ov02_0235AB5C
	sub r0, r0, #0xc
	ldr r1, [r1]
	str r0, [sp]
	ldrb r2, [r1, #0x1c]
	ldr r1, _0234985C ; =ov02_02352EB2
	mov r2, r2, lsl #2
	ldrh r1, [r1, r2]
	cmp r0, r1
	ble _023497F4
	bl Window_Disp
	add sp, sp, #8
	ldmia sp!, {r4, pc}
_023497F4:
	mov r0, r1
	bl Window_Disp
	ldr r0, _02349858 ; =ov02_0235AB5C
	mov r3, #0x78
	ldr r0, [r0]
	ldrb r0, [r0, #0x1c]
	cmp r0, #5
	mov r0, #0
	bne _0234982C
	ldr r1, _02349860 ; =Window_TaskMain1
	mov r2, r0
	bl Dwci_TsklForm
	ldr r1, _02349858 ; =ov02_0235AB5C
	b _0234983C
_0234982C:
	ldr r1, _02349864 ; =Window_TaskMain
	mov r2, r0
	bl Dwci_TsklForm
	ldr r1, _02349858 ; =ov02_0235AB5C
_0234983C:
	ldr r1, [r1]
	str r0, [r1, #0x14]
	mov r1, r4
	mov r0, #1
	bl Dwci_TsklDelete
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02349858: .word ov02_0235AB5C
_0234985C: .word ov02_02352EB2
_02349860: .word Window_TaskMain1
_02349864: .word Window_TaskMain
	arm_func_end Window_TaskMove

	arm_func_start Window_TaskMain
Window_TaskMain: ; 0x02349868
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #8
	ldr r4, _023499A8 ; =ov02_0235AB5C
	ldr sb, _023499AC ; =ov02_02352F10
	ldr r0, [r4]
	mov sl, #0
	ldrb r1, [r0, #0x1c]
	ldrb r0, [sb, r1]
	cmp r0, #0
	ble _023498F4
	ldr r8, _023499B0 ; =ov02_02352EE0
	ldr r7, _023499B4 ; =ov02_02352E66
	ldr r6, _023499B8 ; =ov02_02352E84
	add r5, sp, #0
_023498A0:
	add r0, r7, r1, lsl #1
	ldrb r0, [sl, r0]
	add r3, r8, r1, lsl #3
	mov r2, r5
	add r0, r3, r0, lsl #2
	add r1, r6, r1, lsl #2
	bl Dwci_Coord2Rect
	mov r0, r5
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	beq _023498DC
	ldr r0, _023499A8 ; =ov02_0235AB5C
	ldr r0, [r0]
	strb sl, [r0, #0x1b]
	b _023498F4
_023498DC:
	ldr r0, [r4]
	add sl, sl, #1
	ldrb r1, [r0, #0x1c]
	ldrb r0, [sb, r1]
	cmp sl, r0
	blt _023498A0
_023498F4:
	mov r0, #1
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	beq _02349920
	ldr r0, _023499A8 ; =ov02_0235AB5C
	ldr r1, _023499BC ; =ov02_02352E70
	ldr r2, [r0]
	ldrb r0, [r2, #0x1c]
	mov r0, r0, lsl #1
	ldrsb r0, [r1, r0]
	strb r0, [r2, #0x1b]
_02349920:
	mov r0, #2
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	beq _0234994C
	ldr r0, _023499A8 ; =ov02_0235AB5C
	ldr r1, _023499C0 ; =ov02_02352E71
	ldr r2, [r0]
	ldrb r0, [r2, #0x1c]
	mov r0, r0, lsl #1
	ldrsb r0, [r1, r0]
	strb r0, [r2, #0x1b]
_0234994C:
	ldr r0, _023499A8 ; =ov02_0235AB5C
	ldr r2, _023499AC ; =ov02_02352F10
	ldr r4, [r0]
	mov r0, #0
	ldrb r1, [r4, #0x1c]
	ldrb r1, [r2, r1]
	cmp r1, #0
	ble _02349998
	ldrsb r3, [r4, #0x1b]
_02349970:
	cmp r0, r3
	bne _02349984
	bl Window_PushButton
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_02349984:
	ldrb r1, [r4, #0x1c]
	add r0, r0, #1
	ldrb r1, [r2, r1]
	cmp r0, r1
	blt _02349970
_02349998:
	mvn r0, #0
	strb r0, [r4, #0x1b]
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_023499A8: .word ov02_0235AB5C
_023499AC: .word ov02_02352F10
_023499B0: .word ov02_02352EE0
_023499B4: .word ov02_02352E66
_023499B8: .word ov02_02352E84
_023499BC: .word ov02_02352E70
_023499C0: .word ov02_02352E71
	arm_func_end Window_TaskMain

	arm_func_start Window_TaskMain1
Window_TaskMain1: ; 0x023499C4
	stmdb sp!, {r3, lr}
	ldr r2, _02349A28 ; =ov02_0235AB5C
	mvn ip, #0
	ldr r3, [r2]
	mov r1, r0
	strb ip, [r3, #0x1b]
	ldr r3, [r2]
	ldrh r0, [r3, #0x18]
	add r0, r0, #1
	strh r0, [r3, #0x18]
	ldr r0, [r2]
	ldrh r0, [r0, #0x18]
	cmp r0, #0x78
	ldmloia sp!, {r3, pc}
	mov r0, #0
	bl Dwci_TsklDelete
	ldr r1, _02349A2C ; =Window_TaskEnd
	mov r0, #1
	mov r2, #0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _02349A28 ; =ov02_0235AB5C
	ldr r1, [r1]
	str r0, [r1, #0x14]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02349A28: .word ov02_0235AB5C
_02349A2C: .word Window_TaskEnd
	arm_func_end Window_TaskMain1

	arm_func_start Window_Disp
Window_Disp: ; 0x02349A30
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	ldr r1, _02349BBC ; =ov02_0235AB5C
	mov sl, r0
	ldr r0, [r1]
	ldr r1, _02349BC0 ; =ov02_02352EB0
	ldrb r2, [r0, #0x1c]
	ldr r0, [r0]
	mov r3, sl
	mov r2, r2, lsl #2
	ldrh r2, [r1, r2]
	mvn r1, #0
	bl Dwci_CelllSetPosition
	ldr r0, _02349BBC ; =ov02_0235AB5C
	ldr r2, _02349BC0 ; =ov02_02352EB0
	ldr r0, [r0]
	add r3, sl, #8
	ldrb r4, [r0, #0x1c]
	ldr r0, [r0, #4]
	mvn r1, #0
	mov r4, r4, lsl #2
	ldrh r2, [r2, r4]
	add r2, r2, #8
	bl Dwci_CelllSetPosition
	ldr r0, _02349BBC ; =ov02_0235AB5C
	mov r1, sl
	ldr r0, [r0]
	ldr r0, [r0]
	bl Window_DispCell
	ldr r0, _02349BBC ; =ov02_0235AB5C
	mov r1, sl
	ldr r0, [r0]
	ldr r0, [r0, #4]
	bl Window_DispCell
	ldr r4, _02349BBC ; =ov02_0235AB5C
	ldr r8, _02349BC4 ; =ov02_02352F10
	ldr r0, [r4]
	mov sb, #0
	ldrb r0, [r0, #0x1c]
	ldrb r1, [r8, r0]
	cmp r1, #0
	ble _02349B54
	ldr r7, _02349BC8 ; =ov02_02352E66
	ldr r5, _02349BCC ; =ov02_02352EE0
	ldr fp, _02349BC0 ; =ov02_02352EB0
	mvn r6, #0
_02349AE8:
	add r1, r7, r0, lsl #1
	ldrb ip, [sb, r1]
	add r2, r5, r0, lsl #3
	add r3, fp, r0, lsl #2
	add r0, r2, ip, lsl #2
	ldr r1, [r4]
	mov ip, ip, lsl #2
	ldrh r2, [ip, r2]
	ldrh r0, [r0, #2]
	add r1, r1, sb, lsl #2
	ldrh r3, [r3, #2]
	add ip, sl, r0
	ldr r0, [r1, #8]
	mov r1, r6
	sub r3, ip, r3
	bl Dwci_CelllSetPosition
	ldr r0, [r4]
	mov r1, sl
	add r0, r0, sb, lsl #2
	ldr r0, [r0, #8]
	bl Window_DispCell
	ldr r0, [r4]
	add sb, sb, #1
	ldrb r0, [r0, #0x1c]
	ldrb r1, [r8, r0]
	cmp sb, r1
	blt _02349AE8
_02349B54:
	and r1, sl, #0xff
	cmp r1, #0xc0
	movge r3, #0
	movge r1, r3
	bge _02349B78
	ldr r2, _02349BD0 ; =ov02_02352ECA
	mov r3, r0, lsl #2
	ldrh r2, [r2, r3]
	add r3, r1, r2
_02349B78:
	ldr r4, _02349BC0 ; =ov02_02352EB0
	mov r5, r0, lsl #2
	ldr r2, _02349BD4 ; =ov02_02352EC8
	ldrh r0, [r4, r5]
	ldrh r2, [r2, r5]
	cmp r3, #0xc0
	add r4, sp, #4
	movgt r3, #0xc0
	add r2, r0, r2
	str r4, [sp]
	bl Dwci_InputRect
	mov r0, #0
	mov r2, r4
	mov r1, r0
	bl Dwci_GXlSetWndPosition
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02349BBC: .word ov02_0235AB5C
_02349BC0: .word ov02_02352EB0
_02349BC4: .word ov02_02352F10
_02349BC8: .word ov02_02352E66
_02349BCC: .word ov02_02352EE0
_02349BD0: .word ov02_02352ECA
_02349BD4: .word ov02_02352EC8
	arm_func_end Window_Disp

	arm_func_start Window_DispCell
Window_DispCell: ; 0x02349BD8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov sl, r0
	mov sb, r1
	bl Dwci_CelllGetObjNum
	mov r7, r0
	cmp r7, #0
	mov r8, #0
	addle sp, sp, #8
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov fp, #0x200
	mov r4, r8
	add r6, sp, #4
	add r5, sp, #0
_02349C10:
	mov r0, sl
	mov r1, r8
	mov r2, r6
	mov r3, r5
	bl Dwci_CelllGetPosition
	ldr r0, [sp]
	cmp r0, sb
	blt _02349C3C
	cmp r0, #0xc0
	movlt r2, r4
	blt _02349C40
_02349C3C:
	mov r2, fp
_02349C40:
	mov r0, sl
	mov r1, r8
	mov r3, #0
	bl Dwci_CelllSetEffect
	add r8, r8, #1
	cmp r8, r7
	blt _02349C10
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end Window_DispCell

	arm_func_start Window_PushButton
Window_PushButton: ; 0x02349C64
	stmdb sp!, {r4, lr}
	ldr r1, _02349D10 ; =ov02_0235AB5C
	mov r4, r0
	ldr r0, [r1]
	mov r1, #0
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #8]
	bl Dwci_CelllGetObj
	ldr r1, _02349D10 ; =ov02_0235AB5C
	mov r2, r0
	ldr r0, [r1]
	ldr r1, _02349D14 ; =ov02_02352E7A
	ldrb r3, [r0, #0x1c]
	mov r0, #0
	add r1, r1, r3, lsl #1
	ldrb r1, [r4, r1]
	add r1, r1, #1
	bl Dwci_CeinlSet
	ldr r0, _02349D10 ; =ov02_0235AB5C
	ldr r2, _02349D18 ; =ov02_02352E66
	ldr r0, [r0]
	ldr r1, _02349D1C ; =ov02_02352EE0
	ldrb lr, [r0, #0x1c]
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #8]
	add r2, r2, lr, lsl #1
	ldrb r3, [r4, r2]
	add r2, r1, lr, lsl #3
	mvn r1, #0
	mov ip, r3, lsl #2
	ldrh r2, [ip, r2]
	ldr r3, _02349D20 ; =ov02_02352EE2
	add r3, r3, lr, lsl #3
	ldrh r3, [ip, r3]
	bl Dwci_CelllSetPosition
	ldr r0, _02349D10 ; =ov02_0235AB5C
	mvn r1, #0
	ldr r0, [r0]
	mov r2, #0
	add r0, r0, r4, lsl #2
	ldr r0, [r0, #8]
	bl Dwci_CelllSetPriority
	ldmia sp!, {r4, pc}
	.align 2, 0
_02349D10: .word ov02_0235AB5C
_02349D14: .word ov02_02352E7A
_02349D18: .word ov02_02352E66
_02349D1C: .word ov02_02352EE0
_02349D20: .word ov02_02352EE2
	arm_func_end Window_PushButton

	arm_func_start Window_TaskEnd
Window_TaskEnd: ; 0x02349D24
	stmdb sp!, {r3, lr}
	ldr r1, _02349D58 ; =ov02_0235AB5C
	ldr r3, [r1]
	ldrb r2, [r3, #0x1d]
	add r2, r2, #1
	strb r2, [r3, #0x1d]
	ldr r1, [r1]
	ldrb r1, [r1, #0x1d]
	cmp r1, #8
	ldmloia sp!, {r3, pc}
	ldr r1, _02349D5C ; =Window_TaskEnd1
	bl Dwci_TsklChangeFunc
	ldmia sp!, {r3, pc}
	.align 2, 0
_02349D58: .word ov02_0235AB5C
_02349D5C: .word Window_TaskEnd1
	arm_func_end Window_TaskEnd

	arm_func_start Window_TaskEnd1
Window_TaskEnd1: ; 0x02349D60
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _02349DE4 ; =ov02_0235AB5C
	mov r4, r0
	ldr r0, [r1]
	add r2, sp, #4
	ldr r0, [r0]
	add r3, sp, #0
	mov r1, #0
	bl Dwci_CelllGetPosition
	ldr r0, [sp]
	add r0, r0, #0xc
	str r0, [sp]
	bl Window_Disp
	ldr r0, [sp]
	cmp r0, #0xc0
	addlt sp, sp, #8
	ldmltia sp!, {r4, pc}
	ldr r0, _02349DE4 ; =ov02_0235AB5C
	ldr r0, [r0]
	ldrb r0, [r0, #0x1e]
	cmp r0, #0
	beq _02349DD0
	ldr r1, _02349DE8 ; =WindowTaskEnd2
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
_02349DD0:
	ldr r1, _02349DEC ; =Window_TaskEnd3
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02349DE4: .word ov02_0235AB5C
_02349DE8: .word WindowTaskEnd2
_02349DEC: .word Window_TaskEnd3
	arm_func_end Window_TaskEnd1

	arm_func_start WindowTaskEnd2
WindowTaskEnd2: ; 0x02349DF0
	stmdb sp!, {r4, lr}
	ldr r1, _02349E40 ; =ov02_0235AB5C
	mov r4, r0
	ldr r3, [r1]
	ldr r0, _02349E44 ; =0x04000050
	ldrsb r2, [r3, #0x1a]
	add r2, r2, #1
	strb r2, [r3, #0x1a]
	ldr r1, [r1]
	ldrsb r1, [r1, #0x1a]
	bl G2x_ChangeBlendBrightness_
	ldr r0, _02349E40 ; =ov02_0235AB5C
	ldr r0, [r0]
	ldrsb r0, [r0, #0x1a]
	cmp r0, #0
	ldmltia sp!, {r4, pc}
	ldr r1, _02349E48 ; =Window_TaskEnd3
	mov r0, r4
	bl Dwci_TsklChangeFunc
	ldmia sp!, {r4, pc}
	.align 2, 0
_02349E40: .word ov02_0235AB5C
_02349E44: .word 0x04000050
_02349E48: .word Window_TaskEnd3
	arm_func_end WindowTaskEnd2

	arm_func_start Window_TaskEnd3
Window_TaskEnd3: ; 0x02349E4C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r3, #0x4000000
	ldr r2, [r3]
	ldr r1, _02349EF0 ; =ov02_0235AB5C
	bic r2, r2, #0xe000
	str r2, [r3]
	ldr r1, [r1]
	mov r6, r0
	ldr r0, [r1]
	bl Dwci_CelllDelete
	ldr r0, _02349EF0 ; =ov02_0235AB5C
	ldr r0, [r0]
	ldr r0, [r0, #4]
	bl Dwci_CelllDelete
	ldr r7, _02349EF0 ; =ov02_0235AB5C
	ldr r4, _02349EF4 ; =ov02_02352F10
	ldr r1, [r7]
	mov r5, #0
	ldrb r0, [r1, #0x1c]
	ldrb r0, [r4, r0]
	cmp r0, #0
	ble _02349ED0
_02349EA4:
	add r0, r1, r5, lsl #2
	ldr r0, [r0, #8]
	cmp r0, #0
	beq _02349EB8
	bl Dwci_CelllDelete
_02349EB8:
	ldr r1, [r7]
	add r5, r5, #1
	ldrb r0, [r1, #0x1c]
	ldrb r0, [r4, r0]
	cmp r5, r0
	blt _02349EA4
_02349ED0:
	ldr r0, [r1, #0x10]
	bl Dwci_FntlDelete
	mov r1, r6
	mov r0, #1
	bl Dwci_TsklDelete
	ldr r0, _02349EF8 ; =ov02_0235AB5C
	bl Dwci_HeaplFree
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02349EF0: .word ov02_0235AB5C
_02349EF4: .word ov02_02352F10
_02349EF8: .word ov02_0235AB5C
	arm_func_end Window_TaskEnd3
