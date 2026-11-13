	.include "asm/macros.inc"
	.include "overlay_02_button.inc"

	.text

	arm_func_start DWCi_BTNlInit
DWCi_BTNlInit: ; 0x023345B4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r2, _0233469C ; =Button_BUTTON_NUM
	mov r5, r0
	mov r0, #0x1c
	mov r1, #4
	ldrb r8, [r2, r5]
	bl DWCi_HEAPlAllocEx
	ldr r4, _023346A0 ; =MemBtn
	mvn r7, #1
	str r0, [r4]
	strb r7, [r0, #0x16]
	ldr r0, [r4]
	cmp r8, #0
	strb r5, [r0, #0x17]
	mov sb, #0
	ble _02334640
	ldr r0, _023346A4 ; =Button_CELL_BUTTON
	mov r6, sb
	add sl, r0, r5, lsl #1
	mov r5, #1
	mov fp, r5
_02334608:
	ldrb r1, [sl], #1
	mov r0, r6
	mov r2, r5
	bl DWCi_CEINlSetExCell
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
	bl DWCi_CEINlSetExCell
	ldr r3, _023346A0 ; =MemBtn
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
	ldr r1, _023346A8 ; =taskStart
	mov r2, r0
	mov r3, #0x78
	bl DWCi_TSKlForm
	ldr r1, _023346A0 ; =MemBtn
	ldr r1, [r1]
	str r0, [r1, #0xc]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0233469C: .word Button_BUTTON_NUM
_023346A0: .word MemBtn
_023346A4: .word Button_CELL_BUTTON
_023346A8: .word taskStart
	arm_func_end DWCi_BTNlInit

	arm_func_start DWCi_BTNlEnd
DWCi_BTNlEnd: ; 0x023346AC
	ldr r0, _023346D0 ; =MemBtn
	mov r3, #1
	ldr r2, [r0]
	ldr ip, _023346D4 ; =DWCi_TSKlChangeFunc
	strb r3, [r2, #0x19]
	ldr r0, [r0]
	ldr r1, _023346D8 ; =Button_TaskEnd
	ldr r0, [r0, #0xc]
	bx ip
	.align 2, 0
_023346D0: .word MemBtn
_023346D4: .word DWCi_TSKlChangeFunc
_023346D8: .word Button_TaskEnd
	arm_func_end DWCi_BTNlEnd

	arm_func_start DWCi_BTNlGet
DWCi_BTNlGet: ; 0x023346DC
	ldr r0, _023346EC ; =MemBtn
	ldr r0, [r0]
	ldrsb r0, [r0, #0x16]
	bx lr
	.align 2, 0
_023346EC: .word MemBtn
	arm_func_end DWCi_BTNlGet

	arm_func_start DWCi_BTNlSet
DWCi_BTNlSet: ; 0x023346F0
	ldr r2, _0233470C ; =MemBtn
	mvn r1, #0
	ldr r3, [r2]
	ldrsb r2, [r3, #0x16]
	cmp r2, r1
	streqb r0, [r3, #0x16]
	bx lr
	.align 2, 0
_0233470C: .word MemBtn
	arm_func_end DWCi_BTNlSet

	arm_func_start DWCi_BTNlSetForce
DWCi_BTNlSetForce: ; 0x02334710
	ldr r1, _02334720 ; =MemBtn
	ldr r1, [r1]
	strb r0, [r1, #0x16]
	bx lr
	.align 2, 0
_02334720: .word MemBtn
	arm_func_end DWCi_BTNlSetForce

	arm_func_start DWCi_BTNlIsEnd
DWCi_BTNlIsEnd: ; 0x02334724
	ldr r0, _0233474C ; =MemBtn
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
_0233474C: .word MemBtn
	arm_func_end DWCi_BTNlIsEnd

	arm_func_start DWCi_BTNlEnable
DWCi_BTNlEnable: ; 0x02334750
	ldr r0, _02334764 ; =MemBtn
	mov r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x18]
	bx lr
	.align 2, 0
_02334764: .word MemBtn
	arm_func_end DWCi_BTNlEnable

	arm_func_start DWCi_BTNlDisable
DWCi_BTNlDisable: ; 0x02334768
	ldr r0, _0233477C ; =MemBtn
	mov r1, #1
	ldr r0, [r0]
	strb r1, [r0, #0x18]
	bx lr
	.align 2, 0
_0233477C: .word MemBtn
	arm_func_end DWCi_BTNlDisable

	arm_func_start Button_Disp
Button_Disp: ; 0x02334780
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r1, _02334804 ; =MemBtn
	mov r8, r0
	ldr r0, [r1]
	ldr r1, _02334808 ; =Button_BUTTON_NUM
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
	ldr r4, _0233480C ; =Button_POS_TBL
	ldr sl, _02334810 ; =Button_C_BUTTON
	ldr sb, _02334804 ; =MemBtn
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
_02334804: .word MemBtn
_02334808: .word Button_BUTTON_NUM
_0233480C: .word Button_POS_TBL
_02334810: .word Button_C_BUTTON
	arm_func_end Button_Disp

	arm_func_start taskStart
taskStart: ; 0x02334814
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _02334878 ; =MemBtn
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
	bl DWCi_TSKlChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02334878: .word MemBtn
_0233487C: .word Button_TaskStart1
	arm_func_end taskStart

	arm_func_start Button_TaskStart1
Button_TaskStart1: ; 0x02334880
	stmdb sp!, {r3, lr}
	ldr r1, _023348C8 ; =MemBtn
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
	bl DWCi_TSKlChangeFunc
	ldmia sp!, {r3, pc}
	.align 2, 0
_023348C8: .word MemBtn
_023348CC: .word Button_TaskMain
	arm_func_end Button_TaskStart1

	arm_func_start Button_TaskMain
Button_TaskMain: ; 0x023348D0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #8
	ldr r8, _02334A3C ; =MemBtn
	ldr r1, _02334A40 ; =Button_BUTTON_NUM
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
	ldr r5, _02334A44 ; =Button_C_BUTTON
	ldr r4, _02334A48 ; =Button_POS_TBL
	ldr sl, _02334A4C ; =Button_S_BUTTON
	add sb, sp, #0
_02334928:
	ldr r0, [r8]
	mov r1, sl
	ldrb r0, [r0, #0x17]
	mov r2, sb
	add r0, r4, r0, lsl #1
	ldrb r0, [r7, r0]
	add r0, r5, r0, lsl #2
	bl DWCi_Coord2Rect
	mov r0, sb
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	beq _02334A18
	ldr r0, _02334A3C ; =MemBtn
	ldr r3, [r0]
	ldr r0, [r3, #0x10]
	cmp r0, #0
	bne _02334A24
	ldrb r2, [r3, #0x17]
	ldr r1, _02334A50 ; =Button_CELL_BUTTON
	ldr r0, [r3, r7, lsl #2]
	add r1, r1, r2, lsl #1
	ldrb r4, [r7, r1]
	mov r1, #0
	bl DWCi_CELLlGetObj
	mov r2, r0
	add r1, r4, #1
	mov r0, #0
	bl DWCi_CEINlSet
	ldr r0, _02334A3C ; =MemBtn
	ldr r1, _02334A48 ; =Button_POS_TBL
	ldr r0, [r0]
	ldr r2, _02334A44 ; =Button_C_BUTTON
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
	ldr r0, _02334A3C ; =MemBtn
	mvn r1, #0
	ldr r0, [r0]
	mov r2, #1
	ldr r0, [r0, r7, lsl #2]
	bl DWCi_CELLlSetPriority
	mov r0, #0
	ldr r1, _02334A58 ; =taskRelease
	mov r2, r0
	mov r3, #0x6e
	bl DWCi_TSKlForm
	ldr r1, _02334A3C ; =MemBtn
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
	ldr r0, _02334A3C ; =MemBtn
	mvn r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x16]
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_02334A3C: .word MemBtn
_02334A40: .word Button_BUTTON_NUM
_02334A44: .word Button_C_BUTTON
_02334A48: .word Button_POS_TBL
_02334A4C: .word Button_S_BUTTON
_02334A50: .word Button_CELL_BUTTON
_02334A54: .word ov02_0235249A
_02334A58: .word taskRelease
	arm_func_end Button_TaskMain

	arm_func_start Button_TaskEnd
Button_TaskEnd: ; 0x02334A5C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _02334AB8 ; =MemBtn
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
	bl DWCi_TSKlChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02334AB8: .word MemBtn
_02334ABC: .word Button_TaskEnd1
	arm_func_end Button_TaskEnd

	arm_func_start Button_TaskEnd1
Button_TaskEnd1: ; 0x02334AC0
	stmdb sp!, {r3, r4, r5, lr}
	mov r1, r0
	mov r0, #0
	bl DWCi_TSKlDelete
	ldr r0, _02334B30 ; =MemBtn
	ldr r0, [r0]
	ldr r1, [r0, #0x10]
	cmp r1, #0
	beq _02334AEC
	mov r0, #0
	bl DWCi_TSKlDelete
_02334AEC:
	ldr r4, _02334B30 ; =MemBtn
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
	ldr r0, _02334B30 ; =MemBtn
	ldr r0, [r0]
	ldr r0, [r0, #8]
	bl DWCi_CELLlDelete
	ldr r0, _02334B34 ; =MemBtn
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02334B30: .word MemBtn
_02334B34: .word MemBtn
	arm_func_end Button_TaskEnd1

	arm_func_start taskRelease
taskRelease: ; 0x02334B38
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r4, _02334C1C ; =MemBtn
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
	ldr r0, _02334C20 ; =Button_BUTTON_NUM
	mov sb, #0
	ldrb r8, [r0, r1]
	cmp r8, #0
	ble _02334BD8
	ldr r7, _02334C24 ; =Button_CELL_BUTTON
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
	bl DWCi_CEINlSet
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
	ldr r1, _02334C1C ; =MemBtn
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
	bl DWCi_TSKlDelete
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02334C1C: .word MemBtn
_02334C20: .word Button_BUTTON_NUM
_02334C24: .word Button_CELL_BUTTON
	arm_func_end taskRelease
