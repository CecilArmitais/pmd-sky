	.include "asm/macros.inc"
	.include "overlay_02_keyboard.inc"

	.text

	arm_func_start Dwci_KBlInit
Dwci_KBlInit: ; 0x023354D8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x24
	add r5, sp, #0x1c
	mov r4, #0
	strh r4, [r5, #4]
	mov r3, #0x11
	strh r4, [r5, #6]
	mov r2, #0x12
	mov r0, #0x128
	mov r1, #4
	strh r4, [r5]
	strh r4, [r5, #2]
	strh r3, [sp, #0x20]
	strh r2, [sp, #0x22]
	bl DWCi_HEAPlAllocEx
	ldr r8, _02335824 ; =ov02_0235AA5C
	mov r1, #0xff
	str r0, [r8]
	strb r1, [r0, #0x11c]
	ldr r0, [r8]
	mov r6, r4
	strb r6, [r0, #0x121]
	mov r5, r4
	ldr r0, [r8]
	mov r1, #1
	strb r1, [r0, #0x123]
	ldr r0, [r8]
	ldr r7, _02335828 ; =0xC1FFFCFF
	strb r1, [r0, #0x124]
	mov r4, #0x34
_02335550:
	mov r0, r5
	mov r1, r4
	bl Dwci_CeinlSetExObj
	ldr r1, [r8]
	add r1, r1, r6, lsl #2
	str r0, [r1, #0x30]
	ldr r0, [r8]
	add r0, r0, r6, lsl #2
	ldr r1, [r0, #0x30]
	ldr r0, [r1]
	and r0, r0, r7
	orr r0, r0, #0x200
	str r0, [r1]
	ldr r0, [r8]
	add r0, r0, r6, lsl #2
	ldr r1, [r0, #0x30]
	add r6, r6, #1
	ldrh r0, [r1, #4]
	cmp r6, #0x2f
	bic r0, r0, #0xc00
	orr r0, r0, #0xc00
	strh r0, [r1, #4]
	blt _02335550
	mov r6, #0
	ldr r5, _0233582C ; =ov02_02352538
	ldr r8, _02335824 ; =ov02_0235AA5C
	ldr r7, _02335828 ; =0xC1FFFCFF
	mov r4, r6
_023355C0:
	ldrb r1, [r5], #1
	mov r0, r4
	bl Dwci_CeinlSetExObj
	ldr r1, [r8]
	add r1, r1, r6, lsl #2
	str r0, [r1, #0xec]
	ldr r0, [r8]
	add r0, r0, r6, lsl #2
	ldr r1, [r0, #0xec]
	ldr r0, [r1]
	and r0, r0, r7
	orr r0, r0, #0x200
	str r0, [r1]
	ldr r0, [r8]
	add r0, r0, r6, lsl #2
	ldr r1, [r0, #0xec]
	add r6, r6, #1
	ldrh r0, [r1, #4]
	cmp r6, #4
	bic r0, r0, #0xc00
	orr r0, r0, #0xc00
	strh r0, [r1, #4]
	blt _023355C0
	mov sl, #0
	ldr sb, _02335830 ; =ov02_02352530
	ldr r4, _02335824 ; =ov02_0235AA5C
	mov r8, sl
	mov r7, #1
	mvn r6, #0
	mov r5, #0x200
	mov fp, sl
_0233563C:
	ldrb r1, [sb], #1
	mov r0, r8
	mov r2, r7
	bl Dwci_CeinlSetExCell
	ldr r2, [r4]
	mov r1, r6
	add r2, r2, sl, lsl #2
	str r0, [r2, #0xfc]
	ldr r0, [r4]
	mov r2, r5
	add r0, r0, sl, lsl #2
	ldr r0, [r0, #0xfc]
	mov r3, fp
	bl DWCi_CELLlSetEffect
	ldr r0, [r4]
	mov r1, r6
	add r0, r0, sl, lsl #2
	ldr r0, [r0, #0xfc]
	mov r2, #3
	bl DWCi_CELLlSetPriority
	add sl, sl, #1
	cmp sl, #2
	blt _0233563C
	mov sl, #0
	strh sl, [sp, #0x16]
_023356A0:
	mov sb, #0
	ldr r6, _02335834 ; =ov02_02353324
	ldr r4, _02335824 ; =ov02_0235AA5C
	str sb, [sp, #0x10]
	mov fp, #2
_023356B4:
	add r0, sp, #0x18
	str r0, [sp]
	mov r0, #0
	str r0, [sp, #4]
	mov r1, #0x1c
	mov r2, #2
	mov r3, r0
	bl Dwci_FntlFormEx
	ldr r1, [r4]
	mov r2, sb, lsl #2
	add r1, r1, sl, lsl #4
	str r0, [r1, sb, lsl #2]
	mov r0, #0
	ldr r7, [sp, #0x10]
	strh r0, [sp, #0x1c]
	mov r8, r0
	add r5, r2, sl, lsl #4
_023356F8:
	ldr r1, [r6, sl, lsl #2]
	mov r0, r7, lsl #1
	ldrh r1, [r1, r0]
	ldrh r0, [sp, #0x22]
	strh r1, [sp, #0x14]
	stmia sp, {r0, fp}
	mov r0, #0x480
	str r0, [sp, #8]
	add r0, sp, #0x14
	str r0, [sp, #0xc]
	ldr r0, [r4]
	ldrh r1, [sp, #0x1c]
	ldrh r2, [sp, #0x1e]
	ldrh r3, [sp, #0x20]
	ldr r0, [r0, r5]
	bl Dwci_FntlDrawRect
	ldrh r0, [sp, #0x1c]
	add r8, r8, #1
	cmp r8, #0xc
	add r0, r0, #0x12
	add r7, r7, #1
	strh r0, [sp, #0x1c]
	blt _023356F8
	cmp sl, #0
	bne _02335778
	ldr r1, [sp, #0x18]
	mov r0, #0
	mov r2, #1
	bl DWCi_CELLlForm
	ldr r1, [r4]
	add r1, r1, sb, lsl #2
	str r0, [r1, #0x104]
_02335778:
	ldr r0, [sp, #0x10]
	add sb, sb, #1
	add r0, r0, #0xc
	str r0, [sp, #0x10]
	cmp sb, #4
	blt _023356B4
	add sl, sl, #1
	cmp sl, #3
	blt _023356A0
	mov r0, #0
	mov r1, #0x40
	mov r2, #1
	bl Dwci_CeinlSetExCell
	ldr r3, _02335824 ; =ov02_0235AA5C
	mvn r1, #0
	ldr r4, [r3]
	mov r2, #0x200
	str r0, [r4, #0x114]
	ldr r0, [r3]
	mov r3, #0
	ldr r0, [r0, #0x114]
	bl DWCi_CELLlSetEffect
	ldr r0, _02335824 ; =ov02_0235AA5C
	mvn r1, #0
	ldr r0, [r0]
	mov r2, #2
	ldr r0, [r0, #0x114]
	bl DWCi_CELLlSetPriority
	mov r0, #0
	ldr r1, _02335838 ; =Keyboard_TaskStart0
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r3, _02335824 ; =ov02_0235AA5C
	mov r1, #0
	ldr r4, [r3]
	mov r2, #0xc0
	str r0, [r4, #0x118]
	ldr r0, [r3]
	ldrb r0, [r0, #0x11d]
	bl Keyboard_Disp
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02335824: .word ov02_0235AA5C
_02335828: .word 0xC1FFFCFF
_0233582C: .word ov02_02352538
_02335830: .word ov02_02352530
_02335834: .word ov02_02353324
_02335838: .word Keyboard_TaskStart0
	arm_func_end Dwci_KBlInit

	arm_func_start Dwci_KBlEnd
Dwci_KBlEnd: ; 0x0233583C
	stmdb sp!, {r3, lr}
	ldr r0, _02335868 ; =ov02_0235AA5C
	ldr r0, [r0]
	ldr r0, [r0, #0x114]
	bl DWCi_CELLlDelete
	ldr r0, _02335868 ; =ov02_0235AA5C
	ldr r1, _0233586C ; =Keyboard_TaskEnd0
	ldr r0, [r0]
	ldr r0, [r0, #0x118]
	bl Dwci_TsklChangeFunc
	ldmia sp!, {r3, pc}
	.align 2, 0
_02335868: .word ov02_0235AA5C
_0233586C: .word Keyboard_TaskEnd0
	arm_func_end Dwci_KBlEnd

	arm_func_start Dwci_KBlGet
Dwci_KBlGet: ; 0x02335870
	ldr r0, _02335880 ; =ov02_0235AA5C
	ldr r0, [r0]
	ldrb r0, [r0, #0x11c]
	bx lr
	.align 2, 0
_02335880: .word ov02_0235AA5C
	arm_func_end Dwci_KBlGet

	arm_func_start Dwci_KBlSetErase
Dwci_KBlSetErase: ; 0x02335884
	ldr r1, _02335894 ; =ov02_0235AA5C
	ldr r1, [r1]
	strb r0, [r1, #0x123]
	bx lr
	.align 2, 0
_02335894: .word ov02_0235AA5C
	arm_func_end Dwci_KBlSetErase

	arm_func_start Dwci_KBlSetInput
Dwci_KBlSetInput: ; 0x02335898
	ldr r1, _023358A8 ; =ov02_0235AA5C
	ldr r1, [r1]
	strb r0, [r1, #0x124]
	bx lr
	.align 2, 0
_023358A8: .word ov02_0235AA5C
	arm_func_end Dwci_KBlSetInput

	arm_func_start Dwci_KBlIsInit
Dwci_KBlIsInit: ; 0x023358AC
	ldr r0, _023358C4 ; =ov02_0235AA5C
	ldr r0, [r0]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_023358C4: .word ov02_0235AA5C
	arm_func_end Dwci_KBlIsInit

	arm_func_start Keyboard_TaskStart0
Keyboard_TaskStart0: ; 0x023358C8
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r2, _02335950 ; =ov02_0235AA5C
	mov r4, r0
	ldr r3, [r2]
	ldr r1, _02335954 ; =0x01FF0000
	ldr r0, [r3, #0x30]
	ldr r0, [r0]
	and r1, r0, r1
	and r0, r0, #0xff
	sub r2, r0, #0xc
	mov r0, r1, lsr #0x10
	str r0, [sp, #4]
	str r2, [sp]
	cmp r2, #0x51
	ldrb r0, [r3, #0x11d]
	mov r1, #0
	ble _0233591C
	bl Keyboard_Disp
	add sp, sp, #8
	ldmia sp!, {r4, pc}
_0233591C:
	mov r2, #0x51
	bl Keyboard_Disp
	ldr r0, _02335950 ; =ov02_0235AA5C
	mov r1, #1
	ldr r0, [r0]
	mov r2, #0xc0
	ldrb r0, [r0, #0x11d]
	bl Keyboard_Disp
	ldr r1, _02335958 ; =Keyboard_TaskStart1
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02335950: .word ov02_0235AA5C
_02335954: .word 0x01FF0000
_02335958: .word Keyboard_TaskStart1
	arm_func_end Keyboard_TaskStart0

	arm_func_start Keyboard_TaskStart1
Keyboard_TaskStart1: ; 0x0233595C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r2, _023359E4 ; =ov02_0235AA5C
	mov r4, r0
	ldr r3, [r2]
	ldr r1, _023359E8 ; =0x01FF0000
	ldr r0, [r3, #0x60]
	ldr r0, [r0]
	and r1, r0, r1
	and r0, r0, #0xff
	sub r2, r0, #0xc
	mov r0, r1, lsr #0x10
	str r0, [sp, #4]
	str r2, [sp]
	cmp r2, #0x67
	ldrb r0, [r3, #0x11d]
	mov r1, #1
	ble _023359B0
	bl Keyboard_Disp
	add sp, sp, #8
	ldmia sp!, {r4, pc}
_023359B0:
	mov r2, #0x67
	bl Keyboard_Disp
	ldr r0, _023359E4 ; =ov02_0235AA5C
	mov r1, #2
	ldr r0, [r0]
	mov r2, #0xc0
	ldrb r0, [r0, #0x11d]
	bl Keyboard_Disp
	ldr r1, _023359EC ; =Keyboard_TaskStart2
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_023359E4: .word ov02_0235AA5C
_023359E8: .word 0x01FF0000
_023359EC: .word Keyboard_TaskStart2
	arm_func_end Keyboard_TaskStart1

	arm_func_start Keyboard_TaskStart2
Keyboard_TaskStart2: ; 0x023359F0
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r2, _02335A78 ; =ov02_0235AA5C
	mov r4, r0
	ldr r3, [r2]
	ldr r1, _02335A7C ; =0x01FF0000
	ldr r0, [r3, #0x90]
	ldr r0, [r0]
	and r1, r0, r1
	and r0, r0, #0xff
	sub r2, r0, #0xc
	mov r0, r1, lsr #0x10
	str r0, [sp, #4]
	str r2, [sp]
	cmp r2, #0x7d
	ldrb r0, [r3, #0x11d]
	mov r1, #2
	ble _02335A44
	bl Keyboard_Disp
	add sp, sp, #8
	ldmia sp!, {r4, pc}
_02335A44:
	mov r2, #0x7d
	bl Keyboard_Disp
	ldr r0, _02335A78 ; =ov02_0235AA5C
	mov r1, #3
	ldr r0, [r0]
	mov r2, #0xc0
	ldrb r0, [r0, #0x11d]
	bl Keyboard_Disp
	ldr r1, _02335A80 ; =Keyboard_TaskStart3
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02335A78: .word ov02_0235AA5C
_02335A7C: .word 0x01FF0000
_02335A80: .word Keyboard_TaskStart3
	arm_func_end Keyboard_TaskStart2

	arm_func_start Keyboard_TaskStart3
Keyboard_TaskStart3: ; 0x02335A84
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r2, _02335B0C ; =ov02_0235AA5C
	mov r4, r0
	ldr r3, [r2]
	ldr r1, _02335B10 ; =0x01FF0000
	ldr r0, [r3, #0xc0]
	ldr r0, [r0]
	and r1, r0, r1
	and r0, r0, #0xff
	sub r2, r0, #0xc
	mov r0, r1, lsr #0x10
	str r0, [sp, #4]
	str r2, [sp]
	cmp r2, #0x93
	ldrb r0, [r3, #0x11d]
	mov r1, #3
	ble _02335AD8
	bl Keyboard_Disp
	add sp, sp, #8
	ldmia sp!, {r4, pc}
_02335AD8:
	mov r2, #0x93
	bl Keyboard_Disp
	ldr r0, _02335B0C ; =ov02_0235AA5C
	mov r1, #4
	ldr r0, [r0]
	mov r2, #0xc0
	ldrb r0, [r0, #0x11d]
	bl Keyboard_Disp
	ldr r1, _02335B14 ; =ov02_02335B18
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02335B0C: .word ov02_0235AA5C
_02335B10: .word 0x01FF0000
_02335B14: .word ov02_02335B18
	arm_func_end Keyboard_TaskStart3

	arm_func_start ov02_02335B18
ov02_02335B18: ; 0x02335B18
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _02335B9C ; =ov02_0235AA5C
	mov r4, r0
	ldr r0, [r1]
	add r2, sp, #4
	ldr r0, [r0, #0xfc]
	add r3, sp, #0
	mov r1, #0
	bl DWCi_CELLlGetPosition
	ldr r0, [sp]
	mov r1, #4
	sub r2, r0, #0xc
	str r2, [sp]
	cmp r2, #0xaa
	ble _02335B70
	ldr r0, _02335B9C ; =ov02_0235AA5C
	ldr r0, [r0]
	ldrb r0, [r0, #0x11d]
	bl Keyboard_Disp
	add sp, sp, #8
	ldmia sp!, {r4, pc}
_02335B70:
	ldr r0, _02335B9C ; =ov02_0235AA5C
	mov r2, #0xaa
	ldr r0, [r0]
	ldrb r0, [r0, #0x11d]
	bl Keyboard_Disp
	bl Keyboard_DispFocus
	ldr r1, _02335BA0 ; =Keyboard_TaskMain
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02335B9C: .word ov02_0235AA5C
_02335BA0: .word Keyboard_TaskMain
	arm_func_end ov02_02335B18

	arm_func_start Keyboard_TaskMain
Keyboard_TaskMain: ; 0x02335BA4
	stmdb sp!, {r3, lr}
	bl Keyboard_TouchTriger
	bl Keyboard_TouchRelease
	bl Keyboard_Touch
	bl Keyboard_Key
	ldmia sp!, {r3, pc}
	arm_func_end Keyboard_TaskMain

	arm_func_start Keyboard_TouchTriger
Keyboard_TouchTriger: ; 0x02335BBC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r0, _02335D80 ; =ov02_02352F34
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, _02335D84 ; =ov02_0235AA5C
	mvn r1, #0
	ldr r0, [r0]
	ldr r7, _02335D88 ; =ov02_02352588
	ldr r6, _02335D8C ; =ov02_02352544
	strb r1, [r0, #0x11e]
	mov r4, #0
	add r5, sp, #0
_02335BF8:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl Dwci_Coord2Rect
	mov r0, r5
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	beq _02335C58
	ldr r0, _02335D84 ; =ov02_0235AA5C
	ldr r0, [r0]
	ldrb r0, [r0, #0x124]
	cmp r0, #0
	bne _02335C3C
	mov r0, #9
	bl Dwci_SndlPlay
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02335C3C:
	mov r0, #0
	bl Dwci_SndlPlay
	ldr r0, _02335D84 ; =ov02_0235AA5C
	add sp, sp, #8
	ldr r0, [r0]
	strb r4, [r0, #0x11e]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02335C58:
	add r4, r4, #1
	cmp r4, #0x2f
	add r7, r7, #4
	blt _02335BF8
	ldr r6, _02335D90 ; =ov02_02352570
	ldr r7, _02335D94 ; =ov02_02352560
	mov r4, #0
	add r5, sp, #0
_02335C78:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl Dwci_Coord2Rect
	mov r0, r5
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	beq _02335D04
	cmp r4, #3
	bne _02335CB4
	ldr r0, _02335D84 ; =ov02_0235AA5C
	ldr r0, [r0]
	ldrb r0, [r0, #0x123]
	cmp r0, #0
	beq _02335CD0
_02335CB4:
	cmp r4, #2
	bne _02335CE0
	ldr r0, _02335D84 ; =ov02_0235AA5C
	ldr r0, [r0]
	ldrb r0, [r0, #0x124]
	cmp r0, #0
	bne _02335CE0
_02335CD0:
	mov r0, #9
	bl Dwci_SndlPlay
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02335CE0:
	ldr r0, _02335D98 ; =ov02_02353330
	ldr r0, [r0, r4, lsl #2]
	bl Dwci_SndlPlay
	ldr r0, _02335D84 ; =ov02_0235AA5C
	add r1, r4, #0x2f
	ldr r0, [r0]
	add sp, sp, #8
	strb r1, [r0, #0x11e]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02335D04:
	add r4, r4, #1
	cmp r4, #4
	add r6, r6, #4
	add r7, r7, #4
	blt _02335C78
	ldr r6, _02335D9C ; =ov02_02352558
	ldr r5, _02335DA0 ; =ov02_02352540
	mov r7, #0
	add r4, sp, #0
_02335D28:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl Dwci_Coord2Rect
	mov r0, r4
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	beq _02335D68
	mov r0, #0
	bl Dwci_SndlPlay
	ldr r0, _02335D84 ; =ov02_0235AA5C
	add r1, r7, #0x33
	ldr r0, [r0]
	add sp, sp, #8
	strb r1, [r0, #0x11e]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02335D68:
	add r7, r7, #1
	cmp r7, #2
	add r6, r6, #4
	blt _02335D28
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02335D80: .word ov02_02352F34
_02335D84: .word ov02_0235AA5C
_02335D88: .word ov02_02352588
_02335D8C: .word ov02_02352544
_02335D90: .word ov02_02352570
_02335D94: .word ov02_02352560
_02335D98: .word ov02_02353330
_02335D9C: .word ov02_02352558
_02335DA0: .word ov02_02352540
	arm_func_end Keyboard_TouchTriger

	arm_func_start Keyboard_TouchRelease
Keyboard_TouchRelease: ; 0x02335DA4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r1, _02336050 ; =ov02_0235AA5C
	ldr r0, _02336054 ; =ov02_02352F34
	ldr r1, [r1]
	mov r2, #0
	strb r2, [r1, #0x11c]
	bl Dwci_TPlCheckRelease
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r7, _02336058 ; =ov02_02352588
	ldr r6, _0233605C ; =ov02_02352544
	mov r4, #0
	add r5, sp, #0
_02335DE0:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl Dwci_Coord2Rect
	mov r0, r5
	bl Dwci_TPlCheckRelease
	cmp r0, #0
	beq _02335E60
	ldr r1, _02336050 ; =ov02_0235AA5C
	ldr r3, [r1]
	add r0, r3, #0x100
	ldrsb r0, [r0, #0x1e]
	cmp r0, r4
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldrb r2, [r3, #0x11d]
	ldr r0, _02336060 ; =ov02_02353318
	ldr r0, [r0, r2, lsl #2]
	ldrb r0, [r0, r4]
	strb r0, [r3, #0x11c]
	ldr r0, [r1]
	ldrb r0, [r0, #0x11d]
	cmp r0, #1
	bne _02335E48
	mov r0, #0
	bl Keyboard_ChangePage
_02335E48:
	ldr r0, _02336050 ; =ov02_0235AA5C
	ldr r0, [r0]
	strb r4, [r0, #0x121]
	bl Keyboard_DispFocus
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02335E60:
	add r4, r4, #1
	cmp r4, #0x2f
	add r7, r7, #4
	blt _02335DE0
	ldr r6, _02336064 ; =ov02_02352578
	ldr r7, _02336068 ; =ov02_02352568
	mov r4, #2
	add r5, sp, #0
_02335E80:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl Dwci_Coord2Rect
	mov r0, r5
	bl Dwci_TPlCheckRelease
	cmp r0, #0
	beq _02335F00
	ldr r1, _02336050 ; =ov02_0235AA5C
	add r2, r4, #0x2f
	ldr r3, [r1]
	add r0, r3, #0x100
	ldrsb r0, [r0, #0x1e]
	cmp r0, r2
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, _0233606C ; =ov02_02352580
	ldrb r0, [r0, r4]
	strb r0, [r3, #0x11c]
	ldr r0, [r1]
	ldrb r0, [r0, #0x11d]
	cmp r0, #1
	bne _02335EE4
	mov r0, #0
	bl Keyboard_ChangePage
_02335EE4:
	ldr r0, _02336050 ; =ov02_0235AA5C
	add r1, r4, #0x2f
	ldr r0, [r0]
	strb r1, [r0, #0x121]
	bl Keyboard_DispFocus
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02335F00:
	add r4, r4, #1
	cmp r4, #4
	add r6, r6, #4
	add r7, r7, #4
	blt _02335E80
	ldr r7, _02336070 ; =ov02_02352558
	ldr r6, _02336074 ; =ov02_02352540
	mov r4, #0
	add r5, sp, #0
_02335F24:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl Dwci_Coord2Rect
	mov r0, r5
	bl Dwci_TPlCheckRelease
	cmp r0, #0
	beq _02335F84
	ldr r1, _02336050 ; =ov02_0235AA5C
	add r2, r4, #0x33
	ldr r3, [r1]
	add r0, r3, #0x100
	ldrsb r0, [r0, #0x1e]
	cmp r0, r2
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, _02336078 ; =ov02_02352534
	ldrb r0, [r0, r4]
	strb r0, [r3, #0x11c]
	ldr r0, [r1]
	strb r2, [r0, #0x121]
	bl Keyboard_DispFocus
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02335F84:
	add r4, r4, #1
	cmp r4, #2
	add r7, r7, #4
	blt _02335F24
	ldr r0, _0233607C ; =ov02_02352560
	ldr r1, _02336080 ; =ov02_02352570
	add r2, sp, #0
	bl Dwci_Coord2Rect
	add r0, sp, #0
	bl Dwci_TPlCheckRelease
	cmp r0, #0
	beq _02335FF0
	ldr r0, _02336050 ; =ov02_0235AA5C
	ldr r0, [r0]
	add r0, r0, #0x100
	ldrsb r0, [r0, #0x1e]
	cmp r0, #0x2f
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	bl Keyboard_PushCaps
	ldr r0, _02336050 ; =ov02_0235AA5C
	mov r1, #0x2f
	ldr r0, [r0]
	strb r1, [r0, #0x121]
	bl Keyboard_DispFocus
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02335FF0:
	ldr r0, _02336084 ; =ov02_02352564
	ldr r1, _02336088 ; =ov02_02352574
	add r2, sp, #0
	bl Dwci_Coord2Rect
	add r0, sp, #0
	bl Dwci_TPlCheckRelease
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, _02336050 ; =ov02_0235AA5C
	ldr r0, [r0]
	add r0, r0, #0x100
	ldrsb r0, [r0, #0x1e]
	cmp r0, #0x30
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	bl Keyboard_PushShift
	ldr r0, _02336050 ; =ov02_0235AA5C
	mov r1, #0x30
	ldr r0, [r0]
	strb r1, [r0, #0x121]
	bl Keyboard_DispFocus
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02336050: .word ov02_0235AA5C
_02336054: .word ov02_02352F34
_02336058: .word ov02_02352588
_0233605C: .word ov02_02352544
_02336060: .word ov02_02353318
_02336064: .word ov02_02352578
_02336068: .word ov02_02352568
_0233606C: .word ov02_02352580
_02336070: .word ov02_02352558
_02336074: .word ov02_02352540
_02336078: .word ov02_02352534
_0233607C: .word ov02_02352560
_02336080: .word ov02_02352570
_02336084: .word ov02_02352564
_02336088: .word ov02_02352574
	arm_func_end Keyboard_TouchRelease

	arm_func_start Keyboard_PushCaps
Keyboard_PushCaps: ; 0x0233608C
	stmdb sp!, {r3, lr}
	ldr r0, _023360B8 ; =ov02_0235AA5C
	ldr r0, [r0]
	ldrb r0, [r0, #0x11d]
	cmp r0, #2
	moveq r0, #0
	movne r0, #2
	bl Keyboard_ChangePage
	mov r0, #1
	bl Dwci_SndlPlay
	ldmia sp!, {r3, pc}
	.align 2, 0
_023360B8: .word ov02_0235AA5C
	arm_func_end Keyboard_PushCaps

	arm_func_start Keyboard_PushShift
Keyboard_PushShift: ; 0x023360BC
	stmdb sp!, {r3, lr}
	ldr r0, _023360E8 ; =ov02_0235AA5C
	ldr r0, [r0]
	ldrb r0, [r0, #0x11d]
	cmp r0, #1
	movne r0, #1
	moveq r0, #0
	bl Keyboard_ChangePage
	mov r0, #1
	bl Dwci_SndlPlay
	ldmia sp!, {r3, pc}
	.align 2, 0
_023360E8: .word ov02_0235AA5C
	arm_func_end Keyboard_PushShift

	arm_func_start Keyboard_Touch
Keyboard_Touch: ; 0x023360EC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r0, _023362D0 ; =ov02_02352F34
	bl Dwci_TPlCheck
	cmp r0, #0
	beq _023362B0
	ldr r7, _023362D4 ; =ov02_02352588
	ldr r5, _023362D8 ; =ov02_02352544
	mov r6, #0
	add r4, sp, #0
_02336114:
	mov r0, r7
	mov r1, r5
	mov r2, r4
	bl Dwci_Coord2Rect
	mov r0, r4
	bl Dwci_TPlCheck
	cmp r0, #0
	beq _02336158
	ldr r0, _023362DC ; =ov02_0235AA5C
	ldr r0, [r0]
	add r0, r0, #0x100
	ldrsb r0, [r0, #0x1e]
	cmp r0, r6
	bne _023362B0
	mov r0, r6
	bl Keyboard_ExchangeBack
	b _023362B8
_02336158:
	add r6, r6, #1
	cmp r6, #0x2f
	add r7, r7, #4
	blt _02336114
	ldr r6, _023362E0 ; =ov02_02352578
	ldr r7, _023362E4 ; =ov02_02352568
	mov r4, #2
	add r5, sp, #0
_02336178:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl Dwci_Coord2Rect
	mov r0, r5
	bl Dwci_TPlCheck
	cmp r0, #0
	beq _02336238
	ldr r1, _023362DC ; =ov02_0235AA5C
	add r0, r4, #0x2f
	ldr r1, [r1]
	add r1, r1, #0x100
	ldrsb r1, [r1, #0x1e]
	cmp r1, r0
	bne _023362B0
	bl Keyboard_ExchangeBack
	cmp r4, #3
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, _023362DC ; =ov02_0235AA5C
	ldr r2, [r0]
	ldrb r1, [r2, #0x122]
	add r1, r1, #1
	strb r1, [r2, #0x122]
	ldr r2, [r0]
	ldrb r1, [r2, #0x122]
	cmp r1, #0x28
	addlo sp, sp, #8
	ldmloia sp!, {r3, r4, r5, r6, r7, pc}
	ldrb r1, [r2, #0x123]
	cmp r1, #0
	bne _02336218
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _023362DC ; =ov02_0235AA5C
	mvn r1, #0
	ldr r0, [r0]
	add sp, sp, #8
	strb r1, [r0, #0x11e]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02336218:
	mov r1, #0x80
	strb r1, [r2, #0x11c]
	ldr r1, [r0]
	add sp, sp, #8
	ldrb r0, [r1, #0x122]
	sub r0, r0, #7
	strb r0, [r1, #0x122]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02336238:
	add r4, r4, #1
	cmp r4, #4
	add r6, r6, #4
	add r7, r7, #4
	blt _02336178
	ldr r6, _023362E8 ; =ov02_02352558
	ldr r5, _023362EC ; =ov02_02352540
	mov r7, #0
	add r4, sp, #0
_0233625C:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl Dwci_Coord2Rect
	mov r0, r4
	bl Dwci_TPlCheck
	cmp r0, #0
	beq _023362A0
	ldr r1, _023362DC ; =ov02_0235AA5C
	add r0, r7, #0x33
	ldr r1, [r1]
	add r1, r1, #0x100
	ldrsb r1, [r1, #0x1e]
	cmp r1, r0
	bne _023362B0
	bl Keyboard_ExchangeBack
	b _023362B8
_023362A0:
	add r7, r7, #1
	cmp r7, #2
	add r6, r6, #4
	blt _0233625C
_023362B0:
	mvn r0, #0
	bl Keyboard_ExchangeBack
_023362B8:
	ldr r0, _023362DC ; =ov02_0235AA5C
	mov r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x122]
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_023362D0: .word ov02_02352F34
_023362D4: .word ov02_02352588
_023362D8: .word ov02_02352544
_023362DC: .word ov02_0235AA5C
_023362E0: .word ov02_02352578
_023362E4: .word ov02_02352568
_023362E8: .word ov02_02352558
_023362EC: .word ov02_02352540
	arm_func_end Keyboard_Touch

	arm_func_start Keyboard_ExchangeBack
Keyboard_ExchangeBack: ; 0x023362F0
	stmdb sp!, {r4, lr}
	ldr r1, _02336340 ; =ov02_0235AA5C
	mov r4, r0
	ldr r1, [r1]
	add r1, r1, #0x100
	ldrsb r1, [r1, #0x1f]
	cmp r4, r1
	ldmeqia sp!, {r4, pc}
	mov r1, #1
	bl Keyboard_ChangeColor
	ldr r0, _02336340 ; =ov02_0235AA5C
	mov r1, #0
	ldr r0, [r0]
	add r0, r0, #0x100
	ldrsb r0, [r0, #0x1f]
	bl Keyboard_ChangeColor
	ldr r0, _02336340 ; =ov02_0235AA5C
	ldr r0, [r0]
	strb r4, [r0, #0x11f]
	ldmia sp!, {r4, pc}
	.align 2, 0
_02336340: .word ov02_0235AA5C
	arm_func_end Keyboard_ExchangeBack

	arm_func_start Keyboard_Key
Keyboard_Key: ; 0x02336344
	stmdb sp!, {r4, lr}
	mov r0, #0x20
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _02336360
	mov r0, #0
	bl Keyboard_MoveFocus
_02336360:
	mov r0, #0x40
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _02336378
	mov r0, #1
	bl Keyboard_MoveFocus
_02336378:
	mov r0, #0x10
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _02336390
	mov r0, #2
	bl Keyboard_MoveFocus
_02336390:
	mov r0, #0x80
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _023363A8
	mov r0, #3
	bl Keyboard_MoveFocus
_023363A8:
	mov r0, #1
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	beq _023364C0
	ldr r2, _02336564 ; =ov02_0235AA5C
	ldr r0, [r2]
	add r1, r0, #0x100
	ldrsb r4, [r1, #0x21]
	cmp r4, #0x2f
	bge _02336418
	ldrb r1, [r0, #0x124]
	cmp r1, #0
	bne _023363E8
	mov r0, #9
	bl Dwci_SndlPlay
	ldmia sp!, {r4, pc}
_023363E8:
	ldrb r3, [r0, #0x11d]
	ldr r1, _02336568 ; =ov02_02353318
	ldr r1, [r1, r3, lsl #2]
	ldrb r1, [r1, r4]
	strb r1, [r0, #0x11c]
	ldr r0, [r2]
	ldrb r0, [r0, #0x11d]
	cmp r0, #1
	ldmneia sp!, {r4, pc}
	mov r0, #0
	bl Keyboard_ChangePage
	ldmia sp!, {r4, pc}
_02336418:
	sub r1, r4, #0x2f
	cmp r1, #4
	bge _023364B0
	cmp r1, #3
	addls pc, pc, r1, lsl #2
	b _02336480
_02336430: ; jump table
	b _02336440 ; case 0
	b _02336448 ; case 1
	b _02336450 ; case 2
	b _02336468 ; case 3
_02336440:
	bl Keyboard_PushCaps
	ldmia sp!, {r4, pc}
_02336448:
	bl Keyboard_PushShift
	ldmia sp!, {r4, pc}
_02336450:
	ldrb r1, [r0, #0x124]
	cmp r1, #0
	bne _02336480
	mov r0, #9
	bl Dwci_SndlPlay
	ldmia sp!, {r4, pc}
_02336468:
	ldrb r1, [r0, #0x123]
	cmp r1, #0
	bne _02336480
	mov r0, #9
	bl Dwci_SndlPlay
	ldmia sp!, {r4, pc}
_02336480:
	ldrb r0, [r0, #0x11d]
	cmp r0, #1
	bne _02336494
	mov r0, #0
	bl Keyboard_ChangePage
_02336494:
	ldr r1, _0233656C ; =ov02_02352580
	sub r2, r4, #0x2f
	ldr r0, _02336564 ; =ov02_0235AA5C
	ldrb r1, [r1, r2]
	ldr r0, [r0]
	strb r1, [r0, #0x11c]
	ldmia sp!, {r4, pc}
_023364B0:
	ldr r1, _02336570 ; =ov02_02352534
	sub r2, r4, #0x33
	ldrb r1, [r1, r2]
	strb r1, [r0, #0x11c]
_023364C0:
	mov r0, #2
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _02336518
	ldr r0, _02336564 ; =ov02_0235AA5C
	ldr r1, [r0]
	ldrb r0, [r1, #0x123]
	cmp r0, #0
	bne _0233650C
	ldrb r0, [r1, #0x125]
	cmp r0, #0
	ldmneia sp!, {r4, pc}
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _02336564 ; =ov02_0235AA5C
	mov r1, #1
	ldr r0, [r0]
	strb r1, [r0, #0x125]
	ldmia sp!, {r4, pc}
_0233650C:
	mov r0, #0x80
	strb r0, [r1, #0x11c]
	b _02336538
_02336518:
	mov r0, #2
	bl Dwci_IptlCheckRelease
	cmp r0, #0
	beq _02336538
	ldr r0, _02336564 ; =ov02_0235AA5C
	mov r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x125]
_02336538:
	mov r0, #0x400
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	beq _0233654C
	bl Keyboard_PushCaps
_0233654C:
	mov r0, #0x800
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	bl Keyboard_PushShift
	ldmia sp!, {r4, pc}
	.align 2, 0
_02336564: .word ov02_0235AA5C
_02336568: .word ov02_02353318
_0233656C: .word ov02_02352580
_02336570: .word ov02_02352534
	arm_func_end Keyboard_Key

	arm_func_start Keyboard_Disp
Keyboard_Disp: ; 0x02336574
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	ldr r3, _023367D4 ; =ov02_0235253C
	mov sl, r1
	ldrb r5, [r3, #0x11]
	ldrb r4, [r3, #0x12]
	mov r1, #0xc
	mul r1, sl, r1
	strb r5, [sp, #0x12]
	strb r4, [sp, #0x13]
	ldrb r4, [r3, #0x14]
	ldrb r5, [r3, #0x13]
	str r1, [sp, #4]
	strb r4, [sp, #0x15]
	strb r5, [sp, #0x14]
	ldrb r1, [r3, #0x15]
	mov sb, r2
	add r4, sp, #0x12
	strb r1, [sp, #0x16]
	ldrb r1, [r4, sl]
	ldrb r6, [r3, #0x16]
	ldrb r2, [r3, #0x17]
	cmp r1, #0
	ldr r5, [sp, #4]
	strb r6, [sp, #0xd]
	strb r2, [sp, #0xe]
	ldrb r7, [r3, #0x18]
	ldrb r2, [r3, #0x19]
	mov r6, #0
	strb r7, [sp, #0xf]
	strb r2, [sp, #0x10]
	ldrb r1, [r3, #0x1a]
	strb r1, [sp, #0x11]
	ldrb r2, [r3, #0xc]
	ldrb r1, [r3, #0xd]
	strb r2, [sp, #8]
	strb r1, [sp, #9]
	ldrb r2, [r3, #0xe]
	ldrb r1, [r3, #0xf]
	strb r2, [sp, #0xa]
	strb r1, [sp, #0xb]
	ldrb r1, [r3, #0x10]
	strb r1, [sp, #0xc]
	ble _02336690
	ldr r1, _023367D8 ; =ov02_02352588
	ldr fp, _023367DC ; =ov02_0235AA5C
	ldr lr, _023367E0 ; =0xC1FFFCFF
	ldr r8, _023367E4 ; =0xFE00FF00
	and r7, sb, #0xff
_02336638:
	ldr r2, [fp]
	mov r3, r5, lsl #2
	add r2, r2, r5, lsl #2
	ldr r2, [r2, #0x30]
	ldrh r3, [r1, r3]
	ldr ip, [r2]
	add r6, r6, #1
	and ip, ip, lr
	str ip, [r2]
	mov r2, r3, lsl #0x17
	ldr r3, [fp]
	add r3, r3, r5, lsl #2
	ldr r3, [r3, #0x30]
	add r5, r5, #1
	ldr ip, [r3]
	and ip, ip, r8
	orr ip, ip, r7
	orr r2, ip, r2, lsr #7
	str r2, [r3]
	ldrb r2, [r4, sl]
	cmp r6, r2
	blt _02336638
_02336690:
	cmp sl, #4
	bge _023366D0
	ldr r1, _023367DC ; =ov02_0235AA5C
	ldr r3, _023367D8 ; =ov02_02352588
	ldr r4, [r1]
	ldr r1, [sp, #4]
	mov r2, #2
	mov r1, r1, lsl #2
	str r2, [sp]
	add r0, r4, r0, lsl #4
	add r2, r4, sl, lsl #2
	ldrh r1, [r3, r1]
	ldr r3, [r2, #0x104]
	ldr r0, [r0, sl, lsl #2]
	mov r2, sb
	bl Dwci_FntlDisp
_023366D0:
	add r0, sl, #3
	mov r1, #4
	bl FX_ModS32
	add r3, sp, #0xd
	ldrb r1, [r3, sl]
	mov r5, #0
	cmp r1, #0
	ble _02336758
	ldr r2, _023367E8 ; =ov02_02352560
	mov r1, r0, lsl #2
	ldrh r0, [r2, r1]
	ldr r8, _023367DC ; =ov02_0235AA5C
	ldr r6, _023367E0 ; =0xC1FFFCFF
	ldr r7, _023367E4 ; =0xFE00FF00
	and r4, sb, #0xff
	mov r2, r0, lsl #0x17
_02336710:
	ldr r0, [r8]
	add r5, r5, #1
	add r0, r1, r0
	ldr fp, [r0, #0xec]
	ldr r0, [fp]
	and r0, r0, r6
	str r0, [fp]
	ldr r0, [r8]
	add r0, r1, r0
	ldr r0, [r0, #0xec]
	ldr fp, [r0]
	and fp, fp, r7
	orr fp, fp, r4
	orr fp, fp, r2, lsr #7
	str fp, [r0]
	ldrb r0, [r3, sl]
	cmp r5, r0
	blt _02336710
_02336758:
	add r7, sp, #8
	ldrb r0, [r7, sl]
	mov r8, #0
	cmp r0, #0
	addle sp, sp, #0x18
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r5, _023367EC ; =ov02_02352558
	ldr r4, _023367DC ; =ov02_0235AA5C
	mvn r6, #0
	mov fp, r8
_02336780:
	ldr r0, [r4]
	mov r1, r6
	add r0, r0, r8, lsl #2
	ldr r0, [r0, #0xfc]
	mov r2, fp
	mov r3, fp
	bl DWCi_CELLlSetEffect
	ldr r0, [r4]
	mov r1, r8, lsl #2
	add r0, r0, r8, lsl #2
	ldr r0, [r0, #0xfc]
	ldrh r2, [r5, r1]
	mov r1, r6
	mov r3, sb
	bl DWCi_CELLlSetPosition
	ldrb r0, [r7, sl]
	add r8, r8, #1
	cmp r8, r0
	blt _02336780
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023367D4: .word ov02_0235253C
_023367D8: .word ov02_02352588
_023367DC: .word ov02_0235AA5C
_023367E0: .word 0xC1FFFCFF
_023367E4: .word 0xFE00FF00
_023367E8: .word ov02_02352560
_023367EC: .word ov02_02352558
	arm_func_end Keyboard_Disp

	arm_func_start Keyboard_ChangePage
Keyboard_ChangePage: ; 0x023367F0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r1, _0233686C ; =ov02_0235AA5C
	mov r5, #0
	ldr r1, [r1]
	mov r8, r0
	ldr sb, _02336870 ; =ov02_02352588
	mov r6, r5
	mov r4, r5
	mov r7, r5
	strb r8, [r1, #0x11d]
_02336818:
	add r0, sb, r7, lsl #2
	ldrh r2, [r0, #2]
	mov r0, r8
	mov r1, r4
	bl Keyboard_Disp
	add r4, r4, #1
	cmp r4, #4
	add r7, r7, #0xc
	blt _02336818
	cmp r8, #2
	moveq r5, #1
	beq _02336850
	cmp r8, #1
	moveq r6, #1
_02336850:
	mov r1, r5
	mov r0, #0x2f
	bl Keyboard_ChangeColor
	mov r1, r6
	mov r0, #0x30
	bl Keyboard_ChangeColor
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_0233686C: .word ov02_0235AA5C
_02336870: .word ov02_02352588
	arm_func_end Keyboard_ChangePage

	arm_func_start Keyboard_ChangeColor
Keyboard_ChangeColor: ; 0x02336874
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldmltia sp!, {r3, pc}
	cmp r0, #0x2f
	bge _023368C0
	ldr r2, _02336930 ; =ov02_0235AA5C
	ldr r3, _02336934 ; =ov02_02352528
	ldr r2, [r2]
	ldrb r1, [r3, r1]
	add r0, r2, r0, lsl #2
	ldr r2, [r0, #0x30]
	ldr r0, [r2]
	bic r0, r0, #0xc00
	str r0, [r2]
	ldrh r0, [r2, #4]
	bic r0, r0, #0xf000
	orr r0, r0, r1, lsl #12
	strh r0, [r2, #4]
	ldmia sp!, {r3, pc}
_023368C0:
	sub ip, r0, #0x2f
	cmp ip, #4
	bge _02336904
	ldr r0, _02336930 ; =ov02_0235AA5C
	ldr r2, _02336934 ; =ov02_02352528
	ldr r3, [r0]
	ldrb r0, [r2, r1]
	add r1, r3, ip, lsl #2
	ldr r2, [r1, #0xec]
	ldr r1, [r2]
	bic r1, r1, #0xc00
	str r1, [r2]
	ldrh r1, [r2, #4]
	bic r1, r1, #0xf000
	orr r0, r1, r0, lsl #12
	strh r0, [r2, #4]
	ldmia sp!, {r3, pc}
_02336904:
	ldr r2, _02336930 ; =ov02_0235AA5C
	ldr r3, _02336938 ; =ov02_0235252C
	ldr r2, [r2]
	sub r0, r0, #0x33
	add r0, r2, r0, lsl #2
	ldrb r3, [r3, r1]
	ldr r0, [r0, #0xfc]
	mvn r1, #0
	mov r2, #0
	bl DWCi_CELLlSetPalette
	ldmia sp!, {r3, pc}
	.align 2, 0
_02336930: .word ov02_0235AA5C
_02336934: .word ov02_02352528
_02336938: .word ov02_0235252C
	arm_func_end Keyboard_ChangeColor

	arm_func_start Keyboard_DispFocus
Keyboard_DispFocus: ; 0x0233693C
	stmdb sp!, {r4, lr}
	ldr r0, _02336A0C ; =ov02_0235AA5C
	ldr r1, [r0]
	add r0, r1, #0x100
	ldrsb r0, [r0, #0x21]
	sub r0, r0, #0x2f
	cmp r0, #5
	addls pc, pc, r0, lsl #2
	b _023369A0
_02336960: ; jump table
	b _02336978 ; case 0
	b _02336980 ; case 1
	b _02336988 ; case 2
	b _02336990 ; case 3
	b _02336998 ; case 4
	b _02336998 ; case 5
_02336978:
	mov r4, #0x42
	b _023369A4
_02336980:
	mov r4, #0x41
	b _023369A4
_02336988:
	mov r4, #0x43
	b _023369A4
_02336990:
	mov r4, #0x41
	b _023369A4
_02336998:
	mov r4, #0x45
	b _023369A4
_023369A0:
	mov r4, #0x40
_023369A4:
	ldr r0, [r1, #0x114]
	mov r1, #0
	bl DWCi_CELLlGetObj
	mov r2, r0
	mov r1, r4
	mov r0, #0
	bl Dwci_CeinlSet
	ldr r0, _02336A0C ; =ov02_0235AA5C
	mvn r1, #0
	ldr r0, [r0]
	mov r2, #2
	ldr r0, [r0, #0x114]
	bl DWCi_CELLlSetPriority
	ldr r0, _02336A0C ; =ov02_0235AA5C
	ldr r2, _02336A10 ; =ov02_02352644
	ldr r3, [r0]
	mvn r1, #0
	add r0, r3, #0x100
	ldrsb ip, [r0, #0x21]
	ldr r0, [r3, #0x114]
	ldr r3, _02336A14 ; =ov02_02352646
	mov ip, ip, lsl #2
	ldrh r2, [r2, ip]
	ldrh r3, [r3, ip]
	bl DWCi_CELLlSetPosition
	ldmia sp!, {r4, pc}
	.align 2, 0
_02336A0C: .word ov02_0235AA5C
_02336A10: .word ov02_02352644
_02336A14: .word ov02_02352646
	arm_func_end Keyboard_DispFocus

	arm_func_start Keyboard_MoveFocus
Keyboard_MoveFocus: ; 0x02336A18
	stmdb sp!, {r3, lr}
	ldr r2, _02336E48 ; =ov02_0235AA5C
	ldr r3, _02336E4C ; =ov02_02352718
	ldr ip, [r2]
	add r1, ip, #0x100
	ldrsb lr, [r1, #0x21]
	add r1, r3, lr, lsl #2
	ldrsb r1, [r0, r1]
	strb r1, [ip, #0x121]
	ldr r1, [r2]
	add r2, r1, #0x100
	ldrsb r3, [r2, #0x21]
	cmp r3, #0x2e
	cmpeq r0, #3
	streqb lr, [r1, #0x120]
	beq _02336E38
	cmp r3, #0x33
	bne _02336A70
	cmp r0, #1
	cmpne r0, #3
	streqb lr, [r1, #0x120]
	beq _02336E38
_02336A70:
	cmp r3, #0x34
	bne _02336A90
	cmp r0, #1
	cmpne r0, #3
	bne _02336A90
	cmp lr, #0x2e
	strneb lr, [r1, #0x120]
	b _02336E38
_02336A90:
	mvn r2, #0
	cmp r3, r2
	bne _02336AC0
	add r0, r1, #0x100
	ldrsb r0, [r0, #0x20]
	cmp r0, #0x23
	cmpne r0, #0x32
	moveq r0, #0x23
	streqb r0, [r1, #0x121]
	movne r0, #0x22
	strneb r0, [r1, #0x121]
	b _02336E38
_02336AC0:
	sub r0, r2, #1
	cmp r3, r0
	bne _02336B80
	add r0, r1, #0x100
	ldrsb r0, [r0, #0x20]
	cmp r0, #0x26
	bgt _02336B18
	bge _02336B50
	cmp r0, #5
	bgt _02336B0C
	cmp r0, #0
	addge pc, pc, r0, lsl #2
	b _02336B74
_02336AF4: ; jump table
	b _02336B38 ; case 0
	b _02336B44 ; case 1
	b _02336B74 ; case 2
	b _02336B50 ; case 3
	b _02336B5C ; case 4
	b _02336B68 ; case 5
_02336B0C:
	cmp r0, #0x24
	beq _02336B44
	b _02336B74
_02336B18:
	cmp r0, #0x28
	bgt _02336B30
	bge _02336B68
	cmp r0, #0x27
	beq _02336B5C
	b _02336B74
_02336B30:
	cmp r0, #0x31
	bne _02336B74
_02336B38:
	mov r0, #0x31
	strb r0, [r1, #0x121]
	b _02336E38
_02336B44:
	mov r0, #0x24
	strb r0, [r1, #0x121]
	b _02336E38
_02336B50:
	mov r0, #0x26
	strb r0, [r1, #0x121]
	b _02336E38
_02336B5C:
	mov r0, #0x27
	strb r0, [r1, #0x121]
	b _02336E38
_02336B68:
	mov r0, #0x28
	strb r0, [r1, #0x121]
	b _02336E38
_02336B74:
	mov r0, #0x25
	strb r0, [r1, #0x121]
	b _02336E38
_02336B80:
	sub r0, r2, #2
	cmp r3, r0
	bne _02336C78
	add r0, r1, #0x100
	ldrsb r0, [r0, #0x20]
	cmp r0, #0x23
	bgt _02336BF0
	bge _02336C60
	cmp r0, #0xb
	bgt _02336BE4
	cmp r0, #0
	addge pc, pc, r0, lsl #2
	b _02336C6C
_02336BB4: ; jump table
	b _02336C6C ; case 0
	b _02336C6C ; case 1
	b _02336C6C ; case 2
	b _02336C6C ; case 3
	b _02336C6C ; case 4
	b _02336C6C ; case 5
	b _02336C30 ; case 6
	b _02336C3C ; case 7
	b _02336C6C ; case 8
	b _02336C48 ; case 9
	b _02336C54 ; case 10
	b _02336C60 ; case 11
_02336BE4:
	cmp r0, #0x22
	beq _02336C60
	b _02336C6C
_02336BF0:
	cmp r0, #0x2a
	bgt _02336C08
	bge _02336C3C
	cmp r0, #0x29
	beq _02336C30
	b _02336C6C
_02336C08:
	cmp r0, #0x32
	bgt _02336C6C
	cmp r0, #0x2c
	blt _02336C6C
	beq _02336C48
	cmp r0, #0x2d
	beq _02336C54
	cmp r0, #0x32
	beq _02336C60
	b _02336C6C
_02336C30:
	mov r0, #0x29
	strb r0, [r1, #0x121]
	b _02336E38
_02336C3C:
	mov r0, #0x2a
	strb r0, [r1, #0x121]
	b _02336E38
_02336C48:
	mov r0, #0x2c
	strb r0, [r1, #0x121]
	b _02336E38
_02336C54:
	mov r0, #0x2d
	strb r0, [r1, #0x121]
	b _02336E38
_02336C60:
	mov r0, #0x2e
	strb r0, [r1, #0x121]
	b _02336E38
_02336C6C:
	mov r0, #0x2b
	strb r0, [r1, #0x121]
	b _02336E38
_02336C78:
	sub r0, r2, #3
	cmp r3, r0
	bne _02336D38
	add r0, r1, #0x100
	ldrsb r0, [r0, #0x20]
	cmp r0, #0x26
	bgt _02336CD0
	bge _02336D08
	cmp r0, #5
	bgt _02336CC4
	cmp r0, #0
	addge pc, pc, r0, lsl #2
	b _02336D2C
_02336CAC: ; jump table
	b _02336CF0 ; case 0
	b _02336CFC ; case 1
	b _02336D2C ; case 2
	b _02336D08 ; case 3
	b _02336D14 ; case 4
	b _02336D20 ; case 5
_02336CC4:
	cmp r0, #0x24
	beq _02336CFC
	b _02336D2C
_02336CD0:
	cmp r0, #0x28
	bgt _02336CE8
	bge _02336D20
	cmp r0, #0x27
	beq _02336D14
	b _02336D2C
_02336CE8:
	cmp r0, #0x31
	bne _02336D2C
_02336CF0:
	mov r0, #0
	strb r0, [r1, #0x121]
	b _02336E38
_02336CFC:
	mov r0, #1
	strb r0, [r1, #0x121]
	b _02336E38
_02336D08:
	mov r0, #3
	strb r0, [r1, #0x121]
	b _02336E38
_02336D14:
	mov r0, #4
	strb r0, [r1, #0x121]
	b _02336E38
_02336D20:
	mov r0, #5
	strb r0, [r1, #0x121]
	b _02336E38
_02336D2C:
	mov r0, #2
	strb r0, [r1, #0x121]
	b _02336E38
_02336D38:
	sub r0, r2, #4
	cmp r3, r0
	bne _02336E38
	add r0, r1, #0x100
	ldrsb r0, [r0, #0x20]
	cmp r0, #0x23
	bgt _02336DA8
	bge _02336E24
	cmp r0, #0xb
	bgt _02336D9C
	cmp r0, #0
	addge pc, pc, r0, lsl #2
	b _02336E30
_02336D6C: ; jump table
	b _02336E30 ; case 0
	b _02336E30 ; case 1
	b _02336E30 ; case 2
	b _02336E30 ; case 3
	b _02336E30 ; case 4
	b _02336E30 ; case 5
	b _02336DE8 ; case 6
	b _02336DF4 ; case 7
	b _02336E30 ; case 8
	b _02336E00 ; case 9
	b _02336E0C ; case 10
	b _02336E18 ; case 11
_02336D9C:
	cmp r0, #0x22
	beq _02336E18
	b _02336E30
_02336DA8:
	cmp r0, #0x2a
	bgt _02336DC0
	bge _02336DF4
	cmp r0, #0x29
	beq _02336DE8
	b _02336E30
_02336DC0:
	cmp r0, #0x32
	bgt _02336E30
	cmp r0, #0x2c
	blt _02336E30
	beq _02336E00
	cmp r0, #0x2d
	beq _02336E0C
	cmp r0, #0x32
	beq _02336E24
	b _02336E30
_02336DE8:
	mov r0, #6
	strb r0, [r1, #0x121]
	b _02336E38
_02336DF4:
	mov r0, #7
	strb r0, [r1, #0x121]
	b _02336E38
_02336E00:
	mov r0, #9
	strb r0, [r1, #0x121]
	b _02336E38
_02336E0C:
	mov r0, #0xa
	strb r0, [r1, #0x121]
	b _02336E38
_02336E18:
	mov r0, #0xb
	strb r0, [r1, #0x121]
	b _02336E38
_02336E24:
	mov r0, #0x32
	strb r0, [r1, #0x121]
	b _02336E38
_02336E30:
	mov r0, #8
	strb r0, [r1, #0x121]
_02336E38:
	bl Keyboard_DispFocus
	mov r0, #8
	bl Dwci_SndlPlay
	ldmia sp!, {r3, pc}
	.align 2, 0
_02336E48: .word ov02_0235AA5C
_02336E4C: .word ov02_02352718
	arm_func_end Keyboard_MoveFocus

	arm_func_start Keyboard_TaskEnd0
Keyboard_TaskEnd0: ; 0x02336E50
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _02336EC8 ; =ov02_0235AA5C
	mov r4, r0
	ldr r0, [r1]
	mov r1, #0
	ldr r0, [r0, #0xfc]
	bl DWCi_CELLlGetObj
	ldr r3, [r0]
	ldr r1, _02336EC8 ; =ov02_0235AA5C
	ldr r0, _02336ECC ; =0x01FF0000
	and r2, r3, #0xff
	and r0, r3, r0
	mov r3, r0, lsr #0x10
	ldr r1, [r1]
	add r2, r2, #0xc
	ldrb r0, [r1, #0x11d]
	str r2, [sp]
	mov r1, #4
	str r3, [sp, #4]
	bl Keyboard_Disp
	ldr r0, [sp]
	cmp r0, #0xc0
	addlt sp, sp, #8
	ldmltia sp!, {r4, pc}
	ldr r1, _02336ED0 ; =Keyboard_TaskEnd1
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02336EC8: .word ov02_0235AA5C
_02336ECC: .word 0x01FF0000
_02336ED0: .word Keyboard_TaskEnd1
	arm_func_end Keyboard_TaskEnd0

	arm_func_start Keyboard_TaskEnd1
Keyboard_TaskEnd1: ; 0x02336ED4
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _02336F3C ; =ov02_0235AA5C
	ldr r2, _02336F40 ; =0x01FF0000
	ldr r3, [r1]
	mov r4, r0
	ldr r1, [r3, #0xc0]
	ldrb r0, [r3, #0x11d]
	ldr ip, [r1]
	mov r1, #3
	and r3, ip, #0xff
	and ip, ip, r2
	add r2, r3, #0xc
	mov r3, ip, lsr #0x10
	str r2, [sp]
	str r3, [sp, #4]
	bl Keyboard_Disp
	ldr r0, [sp]
	cmp r0, #0xc0
	addlt sp, sp, #8
	ldmltia sp!, {r4, pc}
	ldr r1, _02336F44 ; =Keyboard_TaskEnd2
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02336F3C: .word ov02_0235AA5C
_02336F40: .word 0x01FF0000
_02336F44: .word Keyboard_TaskEnd2
	arm_func_end Keyboard_TaskEnd1

	arm_func_start Keyboard_TaskEnd2
Keyboard_TaskEnd2: ; 0x02336F48
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _02336FB0 ; =ov02_0235AA5C
	ldr r2, _02336FB4 ; =0x01FF0000
	ldr r3, [r1]
	mov r4, r0
	ldr r1, [r3, #0x90]
	ldrb r0, [r3, #0x11d]
	ldr ip, [r1]
	mov r1, #2
	and r3, ip, #0xff
	and ip, ip, r2
	add r2, r3, #0xc
	mov r3, ip, lsr #0x10
	str r2, [sp]
	str r3, [sp, #4]
	bl Keyboard_Disp
	ldr r0, [sp]
	cmp r0, #0xc0
	addlt sp, sp, #8
	ldmltia sp!, {r4, pc}
	ldr r1, _02336FB8 ; =Keyboard_TaskEnd3
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02336FB0: .word ov02_0235AA5C
_02336FB4: .word 0x01FF0000
_02336FB8: .word Keyboard_TaskEnd3
	arm_func_end Keyboard_TaskEnd2

	arm_func_start Keyboard_TaskEnd3
Keyboard_TaskEnd3: ; 0x02336FBC
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _02337024 ; =ov02_0235AA5C
	ldr r2, _02337028 ; =0x01FF0000
	ldr r3, [r1]
	mov r4, r0
	ldr r1, [r3, #0x60]
	ldrb r0, [r3, #0x11d]
	ldr ip, [r1]
	mov r1, #1
	and r3, ip, #0xff
	and ip, ip, r2
	add r2, r3, #0xc
	mov r3, ip, lsr #0x10
	str r2, [sp]
	str r3, [sp, #4]
	bl Keyboard_Disp
	ldr r0, [sp]
	cmp r0, #0xc0
	addlt sp, sp, #8
	ldmltia sp!, {r4, pc}
	ldr r1, _0233702C ; =Keyboard_TaskEnd4
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02337024: .word ov02_0235AA5C
_02337028: .word 0x01FF0000
_0233702C: .word Keyboard_TaskEnd4
	arm_func_end Keyboard_TaskEnd3

	arm_func_start Keyboard_TaskEnd4
Keyboard_TaskEnd4: ; 0x02337030
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _02337098 ; =ov02_0235AA5C
	ldr r2, _0233709C ; =0x01FF0000
	ldr r3, [r1]
	mov r4, r0
	ldr r1, [r3, #0x30]
	ldrb r0, [r3, #0x11d]
	ldr ip, [r1]
	mov r1, #0
	and r3, ip, #0xff
	and ip, ip, r2
	add r2, r3, #0xc
	mov r3, ip, lsr #0x10
	str r2, [sp]
	str r3, [sp, #4]
	bl Keyboard_Disp
	ldr r0, [sp]
	cmp r0, #0xc0
	addlt sp, sp, #8
	ldmltia sp!, {r4, pc}
	ldr r1, _023370A0 ; =Keyboard_TaskEnd5
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02337098: .word ov02_0235AA5C
_0233709C: .word 0x01FF0000
_023370A0: .word Keyboard_TaskEnd5
	arm_func_end Keyboard_TaskEnd4

	arm_func_start Keyboard_TaskEnd5
Keyboard_TaskEnd5: ; 0x023370A4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r1, r0
	mov r0, #0
	bl Dwci_TsklDelete
	mov r5, #0
	ldr r7, _0233717C ; =ov02_0235AA5C
	mov r4, r5
_023370C0:
	mov r6, r4
_023370C4:
	ldr r0, [r7]
	add r0, r0, r5, lsl #4
	ldr r0, [r0, r6, lsl #2]
	bl Dwci_FntlDelete
	cmp r5, #0
	bne _023370EC
	ldr r0, [r7]
	add r0, r0, r6, lsl #2
	ldr r0, [r0, #0x104]
	bl DWCi_CELLlDelete
_023370EC:
	add r6, r6, #1
	cmp r6, #4
	blt _023370C4
	add r5, r5, #1
	cmp r5, #3
	blt _023370C0
	ldr r4, _0233717C ; =ov02_0235AA5C
	mov r5, #0
_0233710C:
	ldr r0, [r4]
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0xfc]
	bl DWCi_CELLlDelete
	add r5, r5, #1
	cmp r5, #2
	blt _0233710C
	ldr r4, _0233717C ; =ov02_0235AA5C
	mov r5, #0
_02337130:
	ldr r0, [r4]
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0xec]
	bl DWCi_OBJlDelete
	add r5, r5, #1
	cmp r5, #4
	blt _02337130
	ldr r4, _0233717C ; =ov02_0235AA5C
	mov r5, #0
_02337154:
	ldr r0, [r4]
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0x30]
	bl DWCi_OBJlDelete
	add r5, r5, #1
	cmp r5, #0x2f
	blt _02337154
	ldr r0, _02337180 ; =ov02_0235AA5C
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0233717C: .word ov02_0235AA5C
_02337180: .word ov02_0235AA5C
	arm_func_end Keyboard_TaskEnd5
