	.include "asm/macros.inc"
	.include "overlay_02_scrollBar.inc"

	.text

	arm_func_start DWCi_SBlInit
DWCi_SBlInit: ; 0x02346964
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r0
	mov r7, r1
	mov r0, #0x20
	mov r1, #4
	mov r5, r2
	mov r4, r3
	bl DWCi_HEAPlAllocEx
	ldr r2, _02346A30 ; =MemSb
	ldr ip, [sp, #0x18]
	str r0, [r2]
	strb r6, [r0, #0x1b]
	ldr r1, [r2]
	mov r0, r5
	strb r7, [r1, #0x19]
	ldr r3, [r2]
	mov r1, r4
	strb ip, [r3, #0x1a]
	ldr r2, [r2]
	add r2, r2, #0x10
	bl DWCi_InputCoord
	ldr r1, _02346A34 ; =CELL_BAR
	mov r0, #0
	ldrb r1, [r1, r6]
	mov r2, #1
	bl DWCi_CEINlSetExCell
	mov r2, r5
	ldr r5, _02346A30 ; =MemSb
	ldr r3, [sp, #0x18]
	ldr r6, [r5]
	mvn r1, #0
	str r0, [r6]
	ldr r0, [r5]
	add r3, r4, r3
	ldr r0, [r0]
	bl DWCi_CELLlSetPosition
	mov r0, r5
	ldr r0, [r0]
	mvn r1, #0
	ldr r0, [r0]
	mov r2, #1
	bl DWCi_CELLlSetPriority
	mov r0, #0
	ldr r1, _02346A38 ; =Scrollbar_TaskMain
	mov r2, r0
	mov r3, #0x80
	bl Dwci_TsklForm
	mov r1, r5
	ldr r1, [r1]
	str r0, [r1, #0xc]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02346A30: .word MemSb
_02346A34: .word CELL_BAR
_02346A38: .word Scrollbar_TaskMain
	arm_func_end DWCi_SBlInit

	arm_func_start DWCi_SBlEnd
DWCi_SBlEnd: ; 0x02346A3C
	stmdb sp!, {r3, lr}
	ldr r1, _02346A70 ; =MemSb
	mov r0, #0
	ldr r1, [r1]
	ldr r1, [r1, #0xc]
	bl Dwci_TsklDeleteEx
	ldr r0, _02346A70 ; =MemSb
	ldr r0, [r0]
	ldr r0, [r0]
	bl DWCi_CELLlDelete
	ldr r0, _02346A74 ; =MemSb
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, pc}
	.align 2, 0
_02346A70: .word MemSb
_02346A74: .word MemSb
	arm_func_end DWCi_SBlEnd

	arm_func_start DWCi_SBlGet
DWCi_SBlGet: ; 0x02346A78
	ldr r0, _02346A88 ; =MemSb
	ldr r0, [r0]
	ldrb r0, [r0, #0x1a]
	bx lr
	.align 2, 0
_02346A88: .word MemSb
	arm_func_end DWCi_SBlGet

	arm_func_start DWCi_SBlGetState
DWCi_SBlGetState: ; 0x02346A8C
	ldr r0, _02346A9C ; =MemSb
	ldr r0, [r0]
	ldrb r0, [r0, #0x1d]
	bx lr
	.align 2, 0
_02346A9C: .word MemSb
	arm_func_end DWCi_SBlGetState

	arm_func_start DWCi_SBlSet
DWCi_SBlSet: ; 0x02346AA0
	ldr ip, _02346AA8 ; =Scrollbar_Disp
	bx ip
	.align 2, 0
_02346AA8: .word Scrollbar_Disp
	arm_func_end DWCi_SBlSet

	arm_func_start DWCi_SBlEnable
DWCi_SBlEnable: ; 0x02346AAC
	ldr r0, _02346AC0 ; =MemSb
	mov r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x1e]
	bx lr
	.align 2, 0
_02346AC0: .word MemSb
	arm_func_end DWCi_SBlEnable

	arm_func_start DWCi_SBlDisable
DWCi_SBlDisable: ; 0x02346AC4
	ldr r0, _02346AD8 ; =MemSb
	mov r1, #1
	ldr r0, [r0]
	strb r1, [r0, #0x1e]
	bx lr
	.align 2, 0
_02346AD8: .word MemSb
	arm_func_end DWCi_SBlDisable

	arm_func_start Scrollbar_TaskMain
Scrollbar_TaskMain: ; 0x02346ADC
	stmdb sp!, {r3, lr}
	ldr r0, _02346C5C ; =MemSb
	mov r2, #0
	ldr r1, [r0]
	strb r2, [r1, #0x1d]
	ldr r1, [r0]
	ldrb r0, [r1, #0x1c]
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	ldmia sp!, {r3, pc}
_02346B04: ; jump table
	b _02346B14 ; case 0
	b _02346BC4 ; case 1
	b _02346BCC ; case 2
	b _02346C14 ; case 3
_02346B14:
	ldrb r0, [r1, #0x1e]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl isTrigger
	cmp r0, #4
	addls pc, pc, r0, lsl #2
	ldmia sp!, {r3, pc}
_02346B30: ; jump table
	ldmia sp!, {r3, pc} ; case 0
	b _02346B44 ; case 1
	b _02346BA4 ; case 2
	b _02346BB0 ; case 3
	b _02346BBC ; case 4
_02346B44:
	ldr r0, _02346C5C ; =MemSb
	ldr r0, [r0]
	ldrb r0, [r0, #0x1b]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0x16
	bl DWCi_SNDlPlay
	mov r0, #0
	bl DWCi_SNDlSetVolume
	ldr r0, _02346C5C ; =MemSb
	mov r2, #1
	ldr r1, [r0]
	strb r2, [r1, #0x1d]
	ldr r0, [r0]
	add r0, r0, #0x14
	bl Dwci_TPlGet
	ldr r0, _02346C5C ; =MemSb
	mov r1, #1
	ldr r3, [r0]
	ldrb r2, [r3, #0x1a]
	strb r2, [r3, #0x18]
	ldr r0, [r0]
	strb r1, [r0, #0x1c]
	ldmia sp!, {r3, pc}
_02346BA4:
	mov r0, #2
	bl stepBar
	ldmia sp!, {r3, pc}
_02346BB0:
	mov r0, #3
	bl stepBar
	ldmia sp!, {r3, pc}
_02346BBC:
	bl setBar
	ldmia sp!, {r3, pc}
_02346BC4:
	bl moveBar
	ldmia sp!, {r3, pc}
_02346BCC:
	mov r0, #2
	bl isTouch
	cmp r0, #2
	beq _02346BFC
	ldr r0, _02346C5C ; =MemSb
	mov r3, #5
	ldr r2, [r0]
	mov r1, #0
	strb r3, [r2, #0x1d]
	ldr r0, [r0]
	strb r1, [r0, #0x1c]
	ldmia sp!, {r3, pc}
_02346BFC:
	bl isTrigger
	cmp r0, #2
	ldmneia sp!, {r3, pc}
	mov r0, #2
	bl stepBar
	ldmia sp!, {r3, pc}
_02346C14:
	mov r0, #3
	bl isTouch
	cmp r0, #3
	beq _02346C44
	ldr r0, _02346C5C ; =MemSb
	mov r3, #7
	ldr r2, [r0]
	mov r1, #0
	strb r3, [r2, #0x1d]
	ldr r0, [r0]
	strb r1, [r0, #0x1c]
	ldmia sp!, {r3, pc}
_02346C44:
	bl isTrigger
	cmp r0, #3
	ldmneia sp!, {r3, pc}
	mov r0, #3
	bl stepBar
	ldmia sp!, {r3, pc}
	.align 2, 0
_02346C5C: .word MemSb
	arm_func_end Scrollbar_TaskMain

	arm_func_start moveBar
moveBar: ; 0x02346C60
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r0, _02346D24 ; =DWCi_R_SCR
	bl Dwci_TPlCheck
	cmp r0, #0
	beq _02346CFC
	add r0, sp, #0
	bl Dwci_TPlGet
	ldr r0, _02346D28 ; =MemSb
	ldrh r1, [sp]
	ldr r3, [r0]
	ldrh r0, [r3, #0x10]
	sub r0, r0, #0x1e
	cmp r1, r0
	blt _02346CFC
	ldrh r1, [sp, #2]
	ldrh r0, [r3, #0x16]
	ldrb r2, [r3, #0x18]
	sub r0, r1, r0
	adds r4, r2, r0
	movmi r4, #0
	bmi _02346CD4
	ldrb r1, [r3, #0x1b]
	ldr r0, _02346D2C ; =BAR_LENGTH
	ldrb r2, [r3, #0x19]
	ldrb r0, [r0, r1]
	sub r0, r2, r0
	cmp r4, r0
	movge r4, r0
_02346CD4:
	mov r0, r4
	bl playSound
	mov r0, r4
	bl Scrollbar_Disp
	ldr r0, _02346D28 ; =MemSb
	mov r1, #2
	ldr r0, [r0]
	add sp, sp, #4
	strb r1, [r0, #0x1d]
	ldmia sp!, {r3, r4, pc}
_02346CFC:
	bl DWCi_SNDlStop
	ldr r0, _02346D28 ; =MemSb
	mov r3, #0
	ldr r2, [r0]
	mov r1, #3
	strb r3, [r2, #0x1c]
	ldr r0, [r0]
	strb r1, [r0, #0x1d]
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_02346D24: .word DWCi_R_SCR
_02346D28: .word MemSb
_02346D2C: .word BAR_LENGTH
	arm_func_end moveBar

	arm_func_start playSound
playSound: ; 0x02346D30
	stmdb sp!, {r4, lr}
	ldr r1, _02346DA0 ; =MemSb
	ldr r1, [r1]
	ldrb r1, [r1, #0x1a]
	subs r4, r1, r0
	rsbmi r4, r4, #0
	cmp r4, #2
	movlt r0, #0
	blt _02346D68
	cmp r4, #6
	mov r0, #0x7f
	bge _02346D68
	rsb r1, r4, #6
	bl FX_DivS32
_02346D68:
	bl DWCi_SNDlSetVolume
	cmp r4, #2
	mvnlt r1, #0xff
	blt _02346D94
	cmp r4, #6
	movge r1, #0x100
	bge _02346D94
	rsb r1, r4, #6
	mov r0, #0x200
	bl FX_DivS32
	sub r1, r0, #0x100
_02346D94:
	ldr r0, _02346DA4 ; =0x0000FFFF
	bl DWCi_SNDlSetPitch
	ldmia sp!, {r4, pc}
	.align 2, 0
_02346DA0: .word MemSb
_02346DA4: .word 0x0000FFFF
	arm_func_end playSound

	arm_func_start stepBar
stepBar: ; 0x02346DA8
	ldr r1, _02346DD0 ; =MemSb
	cmp r0, #2
	ldr r1, [r1]
	strb r0, [r1, #0x1c]
	ldr r0, _02346DD0 ; =MemSb
	moveq r1, #4
	ldr r0, [r0]
	movne r1, #6
	strb r1, [r0, #0x1d]
	bx lr
	.align 2, 0
_02346DD0: .word MemSb
	arm_func_end stepBar

	arm_func_start setBar
setBar: ; 0x02346DD4
	stmdb sp!, {r3, lr}
	add r0, sp, #0
	bl Dwci_TPlGet
	ldr r0, _02346E34 ; =MemSb
	ldr r2, _02346E38 ; =BAR_LENGTH
	ldr ip, [r0]
	ldrh r1, [sp, #2]
	ldrb r3, [ip, #0x1b]
	ldrh r0, [ip, #0x12]
	ldrb r2, [r2, r3]
	sub r0, r1, r0
	subs r0, r0, r2, lsr #1
	movmi r0, #0
	bmi _02346E1C
	ldrb r1, [ip, #0x19]
	sub r1, r1, r2
	cmp r0, r1
	movge r0, r1
_02346E1C:
	bl Scrollbar_Disp
	ldr r0, _02346E34 ; =MemSb
	mov r1, #3
	ldr r0, [r0]
	strb r1, [r0, #0x1d]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02346E34: .word MemSb
_02346E38: .word BAR_LENGTH
	arm_func_end setBar

	arm_func_start isTrigger
isTrigger: ; 0x02346E3C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	add r1, sp, #0
	mov r0, #1
	bl calcRect
	add r0, sp, #0
	bl Dwci_TPlCheckRepeat
	cmp r0, #0
	addne sp, sp, #8
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
	mov r5, #2
	add r4, sp, #0
_02346E70:
	mov r0, r5
	mov r1, r4
	bl calcRect
	mov r0, r4
	bl Dwci_TPlCheckRepeat
	cmp r0, #0
	addne sp, sp, #8
	movne r0, r5
	ldmneia sp!, {r3, r4, r5, pc}
	add r5, r5, #1
	cmp r5, #3
	ble _02346E70
	add r1, sp, #0
	mov r0, #4
	bl calcRect
	add r0, sp, #0
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	movne r0, #4
	moveq r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end isTrigger

	arm_func_start isTouch
isTouch: ; 0x02346EC8
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r5, #2
	add r4, sp, #0
_02346ED8:
	mov r0, r5
	mov r1, r4
	bl calcRect
	mov r0, r4
	bl Dwci_TPlCheck
	cmp r0, #0
	addne sp, sp, #8
	movne r0, r5
	ldmneia sp!, {r3, r4, r5, pc}
	add r5, r5, #1
	cmp r5, #3
	ble _02346ED8
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end isTouch

	arm_func_start calcRect
calcRect: ; 0x02346F14
	ldr r2, _02346FE4 ; =MemSb
	cmp r0, #4
	ldr r3, [r2]
	ldrh r3, [r3, #0x10]
	strh r3, [r1]
	add r3, r3, #0xc
	strh r3, [r1, #4]
	addls pc, pc, r0, lsl #2
	bx lr
_02346F38: ; jump table
	bx lr ; case 0
	b _02346F4C ; case 1
	b _02346F80 ; case 2
	b _02346FA0 ; case 3
	b _02346FC4 ; case 4
_02346F4C:
	ldr r3, [r2]
	ldr r0, _02346FE8 ; =BAR_LENGTH
	ldrh ip, [r3, #0x12]
	ldrb r3, [r3, #0x1a]
	add r3, ip, r3
	strh r3, [r1, #2]
	ldr r2, [r2]
	ldrh r3, [r1, #2]
	ldrb r2, [r2, #0x1b]
	ldrb r0, [r0, r2]
	add r0, r3, r0
	strh r0, [r1, #6]
	bx lr
_02346F80:
	ldr r0, [r2]
	ldrh r0, [r0, #0x12]
	sub r0, r0, #0xd
	strh r0, [r1, #2]
	ldr r0, [r2]
	ldrh r0, [r0, #0x12]
	strh r0, [r1, #6]
	bx lr
_02346FA0:
	ldr r0, [r2]
	ldrh r2, [r0, #0x12]
	ldrb r0, [r0, #0x19]
	add r0, r2, r0
	strh r0, [r1, #2]
	ldrh r0, [r1, #2]
	add r0, r0, #0xd
	strh r0, [r1, #6]
	bx lr
_02346FC4:
	ldr r0, [r2]
	ldrh r3, [r0, #0x12]
	strh r3, [r1, #2]
	ldr r0, [r2]
	ldrb r0, [r0, #0x19]
	add r0, r3, r0
	strh r0, [r1, #6]
	bx lr
	.align 2, 0
_02346FE4: .word MemSb
_02346FE8: .word BAR_LENGTH
	arm_func_end calcRect

	arm_func_start Scrollbar_Disp
Scrollbar_Disp: ; 0x02346FEC
	stmdb sp!, {r4, lr}
	ldr r1, _02347024 ; =MemSb
	mov r4, r0
	ldr r0, [r1]
	mvn r1, #0
	ldrh r3, [r0, #0x12]
	ldrh r2, [r0, #0x10]
	ldr r0, [r0]
	add r3, r4, r3
	bl DWCi_CELLlSetPosition
	ldr r0, _02347024 ; =MemSb
	ldr r0, [r0]
	strb r4, [r0, #0x1a]
	ldmia sp!, {r4, pc}
	.align 2, 0
_02347024: .word MemSb
	arm_func_end Scrollbar_Disp
