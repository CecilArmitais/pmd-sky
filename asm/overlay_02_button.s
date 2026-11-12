	.include "asm/macros.inc"
	.include "overlay_02_button.inc"

	.text

	arm_func_start Dwci_BtnlInit
Dwci_BtnlInit: ; 0x023345B4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r2, _0233469C ; =ov02_023524BC
	mov r5, r0
	mov r0, #0x1c
	mov r1, #4
	ldrb r8, [r2, r5]
	bl DWCi_HEAPlAllocEx
	ldr r4, _023346A0 ; =ov02_0235AA08
	mvn r7, #1
	str r0, [r4]
	strb r7, [r0, #0x16]
	ldr r0, [r4]
	cmp r8, #0
	strb r5, [r0, #0x17]
	mov sb, #0
	ble _02334640
	ldr r0, _023346A4 ; =ov02_023524A0
	mov r6, sb
	add sl, r0, r5, lsl #1
	mov r5, #1
	mov fp, r5
_02334608:
	ldrb r1, [sl], #1
	mov r0, r6
	mov r2, r5
	bl Dwci_CeinlSetExCell
	ldr r1, [r4]
	mov r2, fp
	str r0, [r1, sb, lsl #2]
	ldr r0, [r4]
	add r1, r7, #1
	ldr r0, [r0, sb, lsl #2]
	bl DWCi_CELLlSetPriority
	add sb, sb, #1
	cmp sb, r8
	blt _02334608
_02334640:
	mov r1, #1
	mov r2, r1
	mov r0, #0
	bl Dwci_CeinlSetExCell
	ldr r3, _023346A0 ; =ov02_0235AA08
	mvn r1, #0
	ldr r4, [r3]
	mov r2, #1
	str r0, [r4, #8]
	ldr r0, [r3]
	ldr r0, [r0, #8]
	bl DWCi_CELLlSetPriority
	mov r0, #0xc0
	bl Button_Disp
	mov r0, #0
	ldr r1, _023346A8 ; =Button_TaskStart
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _023346A0 ; =ov02_0235AA08
	ldr r1, [r1]
	str r0, [r1, #0xc]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0233469C: .word ov02_023524BC
_023346A0: .word ov02_0235AA08
_023346A4: .word ov02_023524A0
_023346A8: .word Button_TaskStart
	arm_func_end Dwci_BtnlInit

	arm_func_start Dwci_BtnlEnd
Dwci_BtnlEnd: ; 0x023346AC
	ldr r0, _023346D0 ; =ov02_0235AA08
	mov r3, #1
	ldr r2, [r0]
	ldr ip, _023346D4 ; =Dwci_TsklChangeFunc
	strb r3, [r2, #0x19]
	ldr r0, [r0]
	ldr r1, _023346D8 ; =Button_TaskEnd
	ldr r0, [r0, #0xc]
	bx ip
	.align 2, 0
_023346D0: .word ov02_0235AA08
_023346D4: .word Dwci_TsklChangeFunc
_023346D8: .word Button_TaskEnd
	arm_func_end Dwci_BtnlEnd

	arm_func_start Dwci_BtnlGet
Dwci_BtnlGet: ; 0x023346DC
	ldr r0, _023346EC ; =ov02_0235AA08
	ldr r0, [r0]
	ldrsb r0, [r0, #0x16]
	bx lr
	.align 2, 0
_023346EC: .word ov02_0235AA08
	arm_func_end Dwci_BtnlGet

	arm_func_start Dwci_BtnlSet
Dwci_BtnlSet: ; 0x023346F0
	ldr r2, _0233470C ; =ov02_0235AA08
	mvn r1, #0
	ldr r3, [r2]
	ldrsb r2, [r3, #0x16]
	cmp r2, r1
	streqb r0, [r3, #0x16]
	bx lr
	.align 2, 0
_0233470C: .word ov02_0235AA08
	arm_func_end Dwci_BtnlSet

	arm_func_start Dwci_BtnlSetForce
Dwci_BtnlSetForce: ; 0x02334710
	ldr r1, _02334720 ; =ov02_0235AA08
	ldr r1, [r1]
	strb r0, [r1, #0x16]
	bx lr
	.align 2, 0
_02334720: .word ov02_0235AA08
	arm_func_end Dwci_BtnlSetForce

	arm_func_start Dwci_BtnlIsEnd
Dwci_BtnlIsEnd: ; 0x02334724
	ldr r0, _0233474C ; =ov02_0235AA08
	ldr r0, [r0]
	cmp r0, #0
	moveq r0, #1
	bxeq lr
	ldrb r0, [r0, #0x19]
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	bx lr
	.align 2, 0
_0233474C: .word ov02_0235AA08
	arm_func_end Dwci_BtnlIsEnd

	arm_func_start Dwci_BtnlEnable
Dwci_BtnlEnable: ; 0x02334750
	ldr r0, _02334764 ; =ov02_0235AA08
	mov r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x18]
	bx lr
	.align 2, 0
_02334764: .word ov02_0235AA08
	arm_func_end Dwci_BtnlEnable

	arm_func_start Dwci_BtnlDisable
Dwci_BtnlDisable: ; 0x02334768
	ldr r0, _0233477C ; =ov02_0235AA08
	mov r1, #1
	ldr r0, [r0]
	strb r1, [r0, #0x18]
	bx lr
	.align 2, 0
_0233477C: .word ov02_0235AA08
	arm_func_end Dwci_BtnlDisable

	arm_func_start Button_Disp
Button_Disp: ; 0x02334780
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r1, _02334804 ; =ov02_0235AA08
	mov r8, r0
	ldr r0, [r1]
	ldr r1, _02334808 ; =ov02_023524BC
	ldrb r2, [r0, #0x17]
	ldr r0, [r0, #8]
	mov r3, r8
	ldrb r6, [r1, r2]
	mvn r1, #0
	mov r2, #0
	bl DWCi_CELLlSetPosition
	mov r7, #0
	cmp r6, #0
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r4, _0233480C ; =ov02_023524AE
	ldr sl, _02334810 ; =ov02_02352498
	ldr sb, _02334804 ; =ov02_0235AA08
	mvn r5, #0
_023347CC:
	ldr r0, [sb]
	mov r1, r5
	ldrb r2, [r0, #0x17]
	ldr r0, [r0, r7, lsl #2]
	add r3, r8, #4
	add r2, r4, r2, lsl #1
	ldrb r2, [r7, r2]
	mov r2, r2, lsl #2
	ldrh r2, [sl, r2]
	bl DWCi_CELLlSetPosition
	add r7, r7, #1
	cmp r7, r6
	blt _023347CC
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_02334804: .word ov02_0235AA08
_02334808: .word ov02_023524BC
_0233480C: .word ov02_023524AE
_02334810: .word ov02_02352498
	arm_func_end Button_Disp

	arm_func_start Button_TaskStart
Button_TaskStart: ; 0x02334814
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _02334878 ; =ov02_0235AA08
	mov r4, r0
	ldr r0, [r1]
	add r2, sp, #4
	ldr r0, [r0, #8]
	add r3, sp, #0
	mov r1, #0
	bl DWCi_CELLlGetPosition
	ldr r0, [sp]
	sub r0, r0, #4
	str r0, [sp]
	bl Button_Disp
	ldr r0, [sp]
	cmp r0, #0xa8
	addgt sp, sp, #8
	ldmgtia sp!, {r4, pc}
	mov r0, #0xa8
	bl Button_Disp
	ldr r1, _0233487C ; =Button_TaskStart1
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02334878: .word ov02_0235AA08
_0233487C: .word Button_TaskStart1
	arm_func_end Button_TaskStart

	arm_func_start Button_TaskStart1
Button_TaskStart1: ; 0x02334880
	stmdb sp!, {r3, lr}
	ldr r1, _023348C8 ; =ov02_0235AA08
	mvn r3, #0
	ldr r2, [r1]
	strb r3, [r2, #0x16]
	ldr r3, [r1]
	ldrh r2, [r3, #0x14]
	add r2, r2, #1
	strh r2, [r3, #0x14]
	ldr r3, [r1]
	ldrh r1, [r3, #0x14]
	cmp r1, #4
	ldmloia sp!, {r3, pc}
	ldr r1, _023348CC ; =Button_TaskMain
	mov r2, #0
	strh r2, [r3, #0x14]
	bl Dwci_TsklChangeFunc
	ldmia sp!, {r3, pc}
	.align 2, 0
_023348C8: .word ov02_0235AA08
_023348CC: .word Button_TaskMain
	arm_func_end Button_TaskStart1

	arm_func_start Button_TaskMain
Button_TaskMain: ; 0x023348D0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #8
	ldr r8, _02334A3C ; =ov02_0235AA08
	ldr r1, _02334A40 ; =ov02_023524BC
	ldr r3, [r8]
	ldrb r2, [r3, #0x17]
	ldrb r0, [r3, #0x18]
	ldrb r6, [r1, r2]
	cmp r0, #0
	bne _02334A24
	ldrsb r1, [r3, #0x16]
	mvn r0, #0
	cmp r1, r0
	addne sp, sp, #8
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	cmp r6, #0
	mov r7, #0
	ble _02334A24
	ldr r5, _02334A44 ; =ov02_02352498
	ldr r4, _02334A48 ; =ov02_023524AE
	ldr sl, _02334A4C ; =ov02_02352494
	add sb, sp, #0
_02334928:
	ldr r0, [r8]
	mov r1, sl
	ldrb r0, [r0, #0x17]
	mov r2, sb
	add r0, r4, r0, lsl #1
	ldrb r0, [r7, r0]
	add r0, r5, r0, lsl #2
	bl Dwci_Coord2Rect
	mov r0, sb
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	beq _02334A18
	ldr r0, _02334A3C ; =ov02_0235AA08
	ldr r3, [r0]
	ldr r0, [r3, #0x10]
	cmp r0, #0
	bne _02334A24
	ldrb r2, [r3, #0x17]
	ldr r1, _02334A50 ; =ov02_023524A0
	ldr r0, [r3, r7, lsl #2]
	add r1, r1, r2, lsl #1
	ldrb r4, [r7, r1]
	mov r1, #0
	bl DWCi_CELLlGetObj
	mov r2, r0
	add r1, r4, #1
	mov r0, #0
	bl Dwci_CeinlSet
	ldr r0, _02334A3C ; =ov02_0235AA08
	ldr r1, _02334A48 ; =ov02_023524AE
	ldr r0, [r0]
	ldr r2, _02334A44 ; =ov02_02352498
	ldrb r4, [r0, #0x17]
	ldr r3, _02334A54 ; =ov02_0235249A
	ldr r0, [r0, r7, lsl #2]
	add r1, r1, r4, lsl #1
	ldrb r4, [r7, r1]
	mvn r1, #0
	mov r4, r4, lsl #2
	ldrh r2, [r2, r4]
	ldrh r3, [r3, r4]
	bl DWCi_CELLlSetPosition
	ldr r0, _02334A3C ; =ov02_0235AA08
	mvn r1, #0
	ldr r0, [r0]
	mov r2, #1
	ldr r0, [r0, r7, lsl #2]
	bl DWCi_CELLlSetPriority
	mov r0, #0
	ldr r1, _02334A58 ; =Button_TaskRelease
	mov r2, r0
	mov r3, #0x6e
	bl Dwci_TsklForm
	ldr r1, _02334A3C ; =ov02_0235AA08
	add sp, sp, #8
	ldr r2, [r1]
	str r0, [r2, #0x10]
	ldr r0, [r1]
	strb r7, [r0, #0x16]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_02334A18:
	add r7, r7, #1
	cmp r7, r6
	blt _02334928
_02334A24:
	ldr r0, _02334A3C ; =ov02_0235AA08
	mvn r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x16]
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_02334A3C: .word ov02_0235AA08
_02334A40: .word ov02_023524BC
_02334A44: .word ov02_02352498
_02334A48: .word ov02_023524AE
_02334A4C: .word ov02_02352494
_02334A50: .word ov02_023524A0
_02334A54: .word ov02_0235249A
_02334A58: .word Button_TaskRelease
	arm_func_end Button_TaskMain

	arm_func_start Button_TaskEnd
Button_TaskEnd: ; 0x02334A5C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _02334AB8 ; =ov02_0235AA08
	mov r4, r0
	ldr r0, [r1]
	add r2, sp, #4
	ldr r0, [r0, #8]
	add r3, sp, #0
	mov r1, #0
	bl DWCi_CELLlGetPosition
	ldr r0, [sp]
	add r0, r0, #4
	str r0, [sp]
	bl Button_Disp
	ldr r0, [sp]
	cmp r0, #0xc0
	addlt sp, sp, #8
	ldmltia sp!, {r4, pc}
	ldr r1, _02334ABC ; =Button_TaskEnd1
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02334AB8: .word ov02_0235AA08
_02334ABC: .word Button_TaskEnd1
	arm_func_end Button_TaskEnd

	arm_func_start Button_TaskEnd1
Button_TaskEnd1: ; 0x02334AC0
	stmdb sp!, {r3, r4, r5, lr}
	mov r1, r0
	mov r0, #0
	bl Dwci_TsklDelete
	ldr r0, _02334B30 ; =ov02_0235AA08
	ldr r0, [r0]
	ldr r1, [r0, #0x10]
	cmp r1, #0
	beq _02334AEC
	mov r0, #0
	bl Dwci_TsklDelete
_02334AEC:
	ldr r4, _02334B30 ; =ov02_0235AA08
	mov r5, #0
_02334AF4:
	ldr r0, [r4]
	ldr r0, [r0, r5, lsl #2]
	cmp r0, #0
	beq _02334B08
	bl DWCi_CELLlDelete
_02334B08:
	add r5, r5, #1
	cmp r5, #2
	blt _02334AF4
	ldr r0, _02334B30 ; =ov02_0235AA08
	ldr r0, [r0]
	ldr r0, [r0, #8]
	bl DWCi_CELLlDelete
	ldr r0, _02334B34 ; =ov02_0235AA08
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02334B30: .word ov02_0235AA08
_02334B34: .word ov02_0235AA08
	arm_func_end Button_TaskEnd1

	arm_func_start Button_TaskRelease
Button_TaskRelease: ; 0x02334B38
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r4, _02334C1C ; =ov02_0235AA08
	str r0, [sp]
	ldr r1, [r4]
	ldrh r0, [r1, #0x14]
	add r0, r0, #1
	strh r0, [r1, #0x14]
	ldr r1, [r4]
	ldrh r0, [r1, #0x14]
	cmp r0, #0x10
	ldmloia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r1, [r1, #0x17]
	ldr r0, _02334C20 ; =ov02_023524BC
	mov sb, #0
	ldrb r8, [r0, r1]
	cmp r8, #0
	ble _02334BD8
	ldr r7, _02334C24 ; =ov02_023524A0
	mov r6, sb
	mov fp, sb
	mvn r5, #0
_02334B8C:
	ldr r0, [r4]
	mov r1, r6
	ldrb r2, [r0, #0x17]
	ldr r0, [r0, sb, lsl #2]
	add r2, r7, r2, lsl #1
	ldrb sl, [sb, r2]
	bl DWCi_CELLlGetObj
	mov r2, r0
	mov r1, sl
	mov r0, fp
	bl Dwci_CeinlSet
	ldr r0, [r4]
	mov r1, r5
	ldr r0, [r0, sb, lsl #2]
	mov r2, #1
	bl DWCi_CELLlSetPriority
	add sb, sb, #1
	cmp sb, r8
	blt _02334B8C
_02334BD8:
	mov r0, #0xa8
	bl Button_Disp
	ldr r1, _02334C1C ; =ov02_0235AA08
	mov r0, #0
	ldr r2, [r1]
	sub r3, r0, #1
	strh r0, [r2, #0x14]
	ldr r2, [r1]
	strb r3, [r2, #0x16]
	ldr r2, [r1]
	ldr r1, [r2, #0x10]
	cmp r1, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sp]
	str r0, [r2, #0x10]
	bl Dwci_TsklDelete
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02334C1C: .word ov02_0235AA08
_02334C20: .word ov02_023524BC
_02334C24: .word ov02_023524A0
	arm_func_end Button_TaskRelease
