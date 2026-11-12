	.include "asm/macros.inc"
	.include "overlay_02_keyboard10.inc"

	.text

	arm_func_start Dwci_KB10lInit
Dwci_KB10lInit: ; 0x02337184
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x24
	ldr r0, _023374A4 ; =ov02_02352804
	mov r3, #0x1c
	ldrh r5, [r0, #0x20]
	ldrh r4, [r0, #0x22]
	mov r2, #0x14
	mov r0, #0x6c
	mov r1, #4
	strh r5, [sp, #0x1c]
	strh r4, [sp, #0x1e]
	strh r3, [sp, #0x20]
	strh r2, [sp, #0x22]
	bl DWCi_HEAPlAllocEx
	ldr r8, _023374A8 ; =ov02_0235AA60
	mov r6, #0
	mov r1, #0x1f
	str r0, [r8]
	strb r1, [r0, #0x60]
	ldr r0, [r8]
	mov r1, #1
	strb r6, [r0, #0x63]
	ldr r0, [r8]
	ldr r7, _023374AC ; =0xC1FFFCFF
	strb r1, [r0, #0x66]
	ldr r0, [r8]
	mov r5, r6
	strb r1, [r0, #0x67]
	ldr r0, [r8]
	mov r4, #0x36
	strb r1, [r0, #0x68]
_02337200:
	mov r0, r5
	mov r1, r4
	bl Dwci_CeinlSetExObj
	ldr r1, [r8]
	add r1, r1, r6, lsl #2
	str r0, [r1, #0x10]
	ldr r0, [r8]
	add r0, r0, r6, lsl #2
	ldr r1, [r0, #0x10]
	ldr r0, [r1]
	and r0, r0, r7
	orr r0, r0, #0x200
	str r0, [r1]
	ldr r0, [r8]
	add r0, r0, r6, lsl #2
	ldr r1, [r0, #0x10]
	add r6, r6, #1
	ldrh r0, [r1, #4]
	cmp r6, #0xa
	bic r0, r0, #0xc00
	orr r0, r0, #0xc00
	strh r0, [r1, #4]
	blt _02337200
	mov r6, #0
	ldr r5, _023374B0 ; =ov02_023527F0
	ldr r8, _023374A8 ; =ov02_0235AA60
	ldr r7, _023374AC ; =0xC1FFFCFF
	mov r4, r6
_02337270:
	ldrb r1, [r5], #1
	mov r0, r4
	bl Dwci_CeinlSetExObj
	ldr r1, [r8]
	add r1, r1, r6, lsl #2
	str r0, [r1, #0x38]
	ldr r0, [r8]
	add r0, r0, r6, lsl #2
	ldr r1, [r0, #0x38]
	ldr r0, [r1]
	and r0, r0, r7
	orr r0, r0, #0x200
	str r0, [r1]
	ldr r0, [r8]
	add r0, r0, r6, lsl #2
	ldr r1, [r0, #0x38]
	add r6, r6, #1
	ldrh r0, [r1, #4]
	cmp r6, #2
	bic r0, r0, #0xc00
	orr r0, r0, #0xc00
	strh r0, [r1, #4]
	blt _02337270
	mov sl, #0
	ldr sb, _023374B4 ; =ov02_023527F4
	ldr r4, _023374A8 ; =ov02_0235AA60
	mov r8, sl
	mov r7, #1
	mvn r6, #0
	mov r5, #0x200
	mov fp, sl
_023372EC:
	ldrb r1, [sb], #1
	mov r0, r8
	mov r2, r7
	bl Dwci_CeinlSetExCell
	ldr r2, [r4]
	mov r1, r6
	add r2, r2, sl, lsl #2
	str r0, [r2, #0x40]
	ldr r0, [r4]
	mov r2, r5
	add r0, r0, sl, lsl #2
	ldr r0, [r0, #0x40]
	mov r3, fp
	bl DWCi_CELLlSetEffect
	ldr r0, [r4]
	mov r1, r6
	add r0, r0, sl, lsl #2
	ldr r0, [r0, #0x40]
	mov r2, #3
	bl DWCi_CELLlSetPriority
	add sl, sl, #1
	cmp sl, #2
	blt _023372EC
	mov sl, #0
	str sl, [sp, #0x10]
	strh sl, [sp, #0x16]
_02337354:
	add r1, sp, #0x18
	mov r0, #0
	str r1, [sp]
	mov r3, r0
	mov r1, #0xc
	mov r2, #4
	str r0, [sp, #4]
	bl Dwci_FntlFormEx
	ldr fp, _023374A8 ; =ov02_0235AA60
	mov sb, #0
	ldr r1, [fp]
	ldr r8, [sp, #0x10]
	ldr r7, _023374B8 ; =ov02_0235283C
	str r0, [r1, sl, lsl #2]
	strh sb, [sp, #0x1c]
	mov r6, #2
	mov r5, #0x480
	add r4, sp, #0x14
_0233739C:
	mov r0, r8, lsl #1
	ldrh r2, [r7, r0]
	ldrh r0, [sp, #0x22]
	ldrh r1, [sp, #0x1c]
	strh r2, [sp, #0x14]
	stmia sp, {r0, r6}
	str r5, [sp, #8]
	str r4, [sp, #0xc]
	ldr r0, [fp]
	ldrh r2, [sp, #0x1e]
	ldrh r3, [sp, #0x20]
	ldr r0, [r0, sl, lsl #2]
	bl Dwci_FntlDrawRect
	ldrh r0, [sp, #0x1c]
	add sb, sb, #1
	cmp sb, #3
	add r0, r0, #0x20
	strh r0, [sp, #0x1c]
	add r8, r8, #1
	blt _0233739C
	mov r0, #0
	ldr r1, [sp, #0x18]
	mov r2, r0
	bl DWCi_CELLlForm
	ldr r1, [sp, #0x10]
	ldr r2, _023374A8 ; =ov02_0235AA60
	add r1, r1, #3
	str r1, [sp, #0x10]
	ldr r1, [r2]
	add r1, r1, sl, lsl #2
	add sl, sl, #1
	str r0, [r1, #0x48]
	cmp sl, #4
	blt _02337354
	mov r0, #0
	mov r1, #0x44
	mov r2, #1
	bl Dwci_CeinlSetExCell
	ldr r3, _023374A8 ; =ov02_0235AA60
	mvn r1, #0
	ldr r4, [r3]
	mov r2, #0x200
	str r0, [r4, #0x58]
	ldr r0, [r3]
	mov r3, #0
	ldr r0, [r0, #0x58]
	bl DWCi_CELLlSetEffect
	ldr r0, _023374A8 ; =ov02_0235AA60
	mvn r1, #0
	ldr r0, [r0]
	mov r2, #2
	ldr r0, [r0, #0x58]
	bl DWCi_CELLlSetPriority
	mov r0, #0
	ldr r1, _023374BC ; =Keyboard10_TaskStart0
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r2, _023374A8 ; =ov02_0235AA60
	mov r1, #0xc0
	ldr r2, [r2]
	str r0, [r2, #0x5c]
	mov r0, #0
	bl Keyboard10_Disp
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023374A4: .word ov02_02352804
_023374A8: .word ov02_0235AA60
_023374AC: .word 0xC1FFFCFF
_023374B0: .word ov02_023527F0
_023374B4: .word ov02_023527F4
_023374B8: .word ov02_0235283C
_023374BC: .word Keyboard10_TaskStart0
	arm_func_end Dwci_KB10lInit

	arm_func_start Dwci_KB10lEnd
Dwci_KB10lEnd: ; 0x023374C0
	stmdb sp!, {r3, lr}
	ldr r0, _023374EC ; =ov02_0235AA60
	ldr r0, [r0]
	ldr r0, [r0, #0x58]
	bl DWCi_CELLlDelete
	ldr r0, _023374EC ; =ov02_0235AA60
	ldr r1, _023374F0 ; =Keyboard10_TaskEnd0
	ldr r0, [r0]
	ldr r0, [r0, #0x5c]
	bl Dwci_TsklChangeFunc
	ldmia sp!, {r3, pc}
	.align 2, 0
_023374EC: .word ov02_0235AA60
_023374F0: .word Keyboard10_TaskEnd0
	arm_func_end Dwci_KB10lEnd

	arm_func_start Dwci_KB10lGet
Dwci_KB10lGet: ; 0x023374F4
	ldr r0, _02337504 ; =ov02_0235AA60
	ldr r0, [r0]
	ldrb r0, [r0, #0x60]
	bx lr
	.align 2, 0
_02337504: .word ov02_0235AA60
	arm_func_end Dwci_KB10lGet

	arm_func_start Dwci_KB10lSetErase
Dwci_KB10lSetErase: ; 0x02337508
	ldr r1, _02337518 ; =ov02_0235AA60
	ldr r1, [r1]
	strb r0, [r1, #0x66]
	bx lr
	.align 2, 0
_02337518: .word ov02_0235AA60
	arm_func_end Dwci_KB10lSetErase

	arm_func_start Dwci_KB10lSetInput
Dwci_KB10lSetInput: ; 0x0233751C
	ldr r1, _0233752C ; =ov02_0235AA60
	ldr r1, [r1]
	strb r0, [r1, #0x67]
	bx lr
	.align 2, 0
_0233752C: .word ov02_0235AA60
	arm_func_end Dwci_KB10lSetInput

	arm_func_start Dwci_KB10lSetShift
Dwci_KB10lSetShift: ; 0x02337530
	ldr r1, _02337540 ; =ov02_0235AA60
	ldr r1, [r1]
	strb r0, [r1, #0x68]
	bx lr
	.align 2, 0
_02337540: .word ov02_0235AA60
	arm_func_end Dwci_KB10lSetShift

	arm_func_start Dwci_KB10lIsInit
Dwci_KB10lIsInit: ; 0x02337544
	ldr r0, _0233755C ; =ov02_0235AA60
	ldr r0, [r0]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_0233755C: .word ov02_0235AA60
	arm_func_end Dwci_KB10lIsInit

	arm_func_start Keyboard10_TaskStart0
Keyboard10_TaskStart0: ; 0x02337560
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r2, _023375D8 ; =ov02_0235AA60
	mov r4, r0
	ldr r2, [r2]
	ldr r1, _023375DC ; =0x01FF0000
	ldr r0, [r2, #0x10]
	ldr r0, [r0]
	and r2, r0, r1
	and r0, r0, #0xff
	sub r1, r0, #0xc
	mov r0, r2, lsr #0x10
	str r0, [sp, #4]
	str r1, [sp]
	cmp r1, #0x4c
	mov r0, #0
	ble _023375B0
	bl Keyboard10_Disp
	add sp, sp, #8
	ldmia sp!, {r4, pc}
_023375B0:
	mov r1, #0x4c
	bl Keyboard10_Disp
	mov r0, #1
	mov r1, #0xc0
	bl Keyboard10_Disp
	ldr r1, _023375E0 ; =Keyboard10_TaskStart1
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_023375D8: .word ov02_0235AA60
_023375DC: .word 0x01FF0000
_023375E0: .word Keyboard10_TaskStart1
	arm_func_end Keyboard10_TaskStart0

	arm_func_start Keyboard10_TaskStart1
Keyboard10_TaskStart1: ; 0x023375E4
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r2, _0233765C ; =ov02_0235AA60
	mov r4, r0
	ldr r2, [r2]
	ldr r1, _02337660 ; =0x01FF0000
	ldr r0, [r2, #0x1c]
	ldr r0, [r0]
	and r2, r0, r1
	and r0, r0, #0xff
	sub r1, r0, #0xc
	mov r0, r2, lsr #0x10
	str r0, [sp, #4]
	str r1, [sp]
	cmp r1, #0x63
	mov r0, #1
	ble _02337634
	bl Keyboard10_Disp
	add sp, sp, #8
	ldmia sp!, {r4, pc}
_02337634:
	mov r1, #0x63
	bl Keyboard10_Disp
	mov r0, #2
	mov r1, #0xc0
	bl Keyboard10_Disp
	ldr r1, _02337664 ; =Keyboard10_TaskStart2
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_0233765C: .word ov02_0235AA60
_02337660: .word 0x01FF0000
_02337664: .word Keyboard10_TaskStart2
	arm_func_end Keyboard10_TaskStart1

	arm_func_start Keyboard10_TaskStart2
Keyboard10_TaskStart2: ; 0x02337668
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r2, _023376E0 ; =ov02_0235AA60
	mov r4, r0
	ldr r2, [r2]
	ldr r1, _023376E4 ; =0x01FF0000
	ldr r0, [r2, #0x28]
	ldr r0, [r0]
	and r2, r0, r1
	and r0, r0, #0xff
	sub r1, r0, #0xc
	mov r0, r2, lsr #0x10
	str r0, [sp, #4]
	str r1, [sp]
	cmp r1, #0x7a
	mov r0, #2
	ble _023376B8
	bl Keyboard10_Disp
	add sp, sp, #8
	ldmia sp!, {r4, pc}
_023376B8:
	mov r1, #0x7a
	bl Keyboard10_Disp
	mov r0, #3
	mov r1, #0xc0
	bl Keyboard10_Disp
	ldr r1, _023376E8 ; =Keyboard10_TaskStart3
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_023376E0: .word ov02_0235AA60
_023376E4: .word 0x01FF0000
_023376E8: .word Keyboard10_TaskStart3
	arm_func_end Keyboard10_TaskStart2

	arm_func_start Keyboard10_TaskStart3
Keyboard10_TaskStart3: ; 0x023376EC
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r2, _02337764 ; =ov02_0235AA60
	mov r4, r0
	ldr r2, [r2]
	ldr r1, _02337768 ; =0x01FF0000
	ldr r0, [r2, #0x34]
	ldr r0, [r0]
	and r2, r0, r1
	and r0, r0, #0xff
	sub r1, r0, #0xc
	mov r0, r2, lsr #0x10
	str r0, [sp, #4]
	str r1, [sp]
	cmp r1, #0x91
	mov r0, #3
	ble _0233773C
	bl Keyboard10_Disp
	add sp, sp, #8
	ldmia sp!, {r4, pc}
_0233773C:
	mov r1, #0x91
	bl Keyboard10_Disp
	mov r0, #4
	mov r1, #0xc0
	bl Keyboard10_Disp
	ldr r1, _0233776C ; =Keyboard10_TaskStart4
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_02337764: .word ov02_0235AA60
_02337768: .word 0x01FF0000
_0233776C: .word Keyboard10_TaskStart4
	arm_func_end Keyboard10_TaskStart3

	arm_func_start Keyboard10_TaskStart4
Keyboard10_TaskStart4: ; 0x02337770
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _023377DC ; =ov02_0235AA60
	mov r4, r0
	ldr r0, [r1]
	add r2, sp, #4
	ldr r0, [r0, #0x40]
	add r3, sp, #0
	mov r1, #0
	bl DWCi_CELLlGetPosition
	ldr r0, [sp]
	sub r1, r0, #0xc
	str r1, [sp]
	cmp r1, #0xaa
	mov r0, #4
	ble _023377BC
	bl Keyboard10_Disp
	add sp, sp, #8
	ldmia sp!, {r4, pc}
_023377BC:
	mov r1, #0xaa
	bl Keyboard10_Disp
	bl Keyboard10_DispFocus
	ldr r1, _023377E0 ; =Keyboard10_TaskMain
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_023377DC: .word ov02_0235AA60
_023377E0: .word Keyboard10_TaskMain
	arm_func_end Keyboard10_TaskStart4

	arm_func_start Keyboard10_TaskMain
Keyboard10_TaskMain: ; 0x023377E4
	stmdb sp!, {r3, lr}
	bl Keyboard10_TouchTriger
	bl Keyboard10_TouchRelease
	bl Keyboard10_Touch
	bl Keyboard10_Key
	ldmia sp!, {r3, pc}
	arm_func_end Keyboard10_TaskMain

	arm_func_start Keyboard10_TouchTriger
Keyboard10_TouchTriger: ; 0x023377FC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r0, _023379B8 ; =ov02_02352F34
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, _023379BC ; =ov02_0235AA60
	mvn r1, #0
	ldr r0, [r0]
	ldr r7, _023379C0 ; =ov02_02352856
	ldr r6, _023379C4 ; =ov02_02352804
	strb r1, [r0, #0x61]
	mov r4, #0
	add r5, sp, #0
_02337838:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl Dwci_Coord2Rect
	mov r0, r5
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	beq _02337898
	ldr r0, _023379BC ; =ov02_0235AA60
	ldr r0, [r0]
	ldrb r0, [r0, #0x67]
	cmp r0, #0
	bne _0233787C
	mov r0, #9
	bl Dwci_SndlPlay
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_0233787C:
	mov r0, #0
	bl Dwci_SndlPlay
	ldr r0, _023379BC ; =ov02_0235AA60
	add sp, sp, #8
	ldr r0, [r0]
	strb r4, [r0, #0x61]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02337898:
	add r4, r4, #1
	cmp r4, #0xa
	add r7, r7, #4
	blt _02337838
	ldr r7, _023379C8 ; =ov02_0235282C
	ldr r6, _023379CC ; =ov02_0235280C
	mov r4, #0
	add r5, sp, #0
_023378B8:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl Dwci_Coord2Rect
	mov r0, r5
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	beq _02337940
	cmp r4, #0
	bne _023378F4
	ldr r0, _023379BC ; =ov02_0235AA60
	ldr r0, [r0]
	ldrb r0, [r0, #0x66]
	cmp r0, #0
	beq _02337910
_023378F4:
	cmp r4, #1
	bne _02337920
	ldr r0, _023379BC ; =ov02_0235AA60
	ldr r0, [r0]
	ldrb r0, [r0, #0x68]
	cmp r0, #0
	bne _02337920
_02337910:
	mov r0, #9
	bl Dwci_SndlPlay
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02337920:
	mov r0, #0
	bl Dwci_SndlPlay
	ldr r0, _023379BC ; =ov02_0235AA60
	add r1, r4, #0xa
	ldr r0, [r0]
	add sp, sp, #8
	strb r1, [r0, #0x61]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02337940:
	add r4, r4, #1
	cmp r4, #2
	add r7, r7, #4
	blt _023378B8
	ldr r6, _023379D0 ; =ov02_02352834
	ldr r5, _023379D4 ; =ov02_02352810
	mov r7, #0
	add r4, sp, #0
_02337960:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl Dwci_Coord2Rect
	mov r0, r4
	bl Dwci_TPlCheckTrigger
	cmp r0, #0
	beq _023379A0
	mov r0, #0
	bl Dwci_SndlPlay
	ldr r0, _023379BC ; =ov02_0235AA60
	add r1, r7, #0xc
	ldr r0, [r0]
	add sp, sp, #8
	strb r1, [r0, #0x61]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_023379A0:
	add r7, r7, #1
	cmp r7, #2
	add r6, r6, #4
	blt _02337960
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_023379B8: .word ov02_02352F34
_023379BC: .word ov02_0235AA60
_023379C0: .word ov02_02352856
_023379C4: .word ov02_02352804
_023379C8: .word ov02_0235282C
_023379CC: .word ov02_0235280C
_023379D0: .word ov02_02352834
_023379D4: .word ov02_02352810
	arm_func_end Keyboard10_TouchTriger

	arm_func_start Keyboard10_TouchRelease
Keyboard10_TouchRelease: ; 0x023379D8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r1, _02337B7C ; =ov02_0235AA60
	ldr r0, _02337B80 ; =ov02_02352F34
	ldr r1, [r1]
	mov r2, #0
	strb r2, [r1, #0x60]
	bl Dwci_TPlCheckRelease
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r7, _02337B84 ; =ov02_02352856
	ldr r6, _02337B88 ; =ov02_02352804
	mov r4, #0
	add r5, sp, #0
_02337A14:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl Dwci_Coord2Rect
	mov r0, r5
	bl Dwci_TPlCheckRelease
	cmp r0, #0
	beq _02337A6C
	ldr r0, _02337B7C ; =ov02_0235AA60
	ldr r2, [r0]
	ldrsb r1, [r2, #0x61]
	cmp r1, r4
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, _02337B8C ; =ov02_023528F0
	ldrb r1, [r1, r4]
	strb r1, [r2, #0x60]
	ldr r0, [r0]
	strb r4, [r0, #0x63]
	bl Keyboard10_DispFocus
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02337A6C:
	add r4, r4, #1
	cmp r4, #0xa
	add r7, r7, #4
	blt _02337A14
	ldr r7, _02337B90 ; =ov02_0235282C
	ldr r6, _02337B94 ; =ov02_0235280C
	mov r4, #0
	add r5, sp, #0
_02337A8C:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl Dwci_Coord2Rect
	mov r0, r5
	bl Dwci_TPlCheckRelease
	cmp r0, #0
	beq _02337AE8
	ldr r0, _02337B7C ; =ov02_0235AA60
	add r2, r4, #0xa
	ldr r3, [r0]
	ldrsb r1, [r3, #0x61]
	cmp r1, r2
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, _02337B98 ; =ov02_02352800
	ldrb r1, [r1, r4]
	strb r1, [r3, #0x60]
	ldr r0, [r0]
	strb r2, [r0, #0x63]
	bl Keyboard10_DispFocus
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02337AE8:
	add r4, r4, #1
	cmp r4, #2
	add r7, r7, #4
	blt _02337A8C
	ldr r7, _02337B9C ; =ov02_02352834
	ldr r6, _02337BA0 ; =ov02_02352810
	mov r4, #0
	add r5, sp, #0
_02337B08:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl Dwci_Coord2Rect
	mov r0, r5
	bl Dwci_TPlCheckRelease
	cmp r0, #0
	beq _02337B64
	ldr r0, _02337B7C ; =ov02_0235AA60
	add r2, r4, #0xc
	ldr r3, [r0]
	ldrsb r1, [r3, #0x61]
	cmp r1, r2
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, _02337BA4 ; =ov02_023527FC
	ldrb r1, [r1, r4]
	strb r1, [r3, #0x60]
	ldr r0, [r0]
	strb r2, [r0, #0x63]
	bl Keyboard10_DispFocus
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02337B64:
	add r4, r4, #1
	cmp r4, #2
	add r7, r7, #4
	blt _02337B08
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02337B7C: .word ov02_0235AA60
_02337B80: .word ov02_02352F34
_02337B84: .word ov02_02352856
_02337B88: .word ov02_02352804
_02337B8C: .word ov02_023528F0
_02337B90: .word ov02_0235282C
_02337B94: .word ov02_0235280C
_02337B98: .word ov02_02352800
_02337B9C: .word ov02_02352834
_02337BA0: .word ov02_02352810
_02337BA4: .word ov02_023527FC
	arm_func_end Keyboard10_TouchRelease

	arm_func_start Keyboard10_Touch
Keyboard10_Touch: ; 0x02337BA8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r0, _02337D78 ; =ov02_02352F34
	bl Dwci_TPlCheck
	cmp r0, #0
	beq _02337D58
	ldr r7, _02337D7C ; =ov02_02352856
	ldr r5, _02337D80 ; =ov02_02352804
	mov r6, #0
	add r4, sp, #0
_02337BD0:
	mov r0, r7
	mov r1, r5
	mov r2, r4
	bl Dwci_Coord2Rect
	mov r0, r4
	bl Dwci_TPlCheck
	cmp r0, #0
	beq _02337C10
	ldr r0, _02337D84 ; =ov02_0235AA60
	ldr r0, [r0]
	ldrsb r0, [r0, #0x61]
	cmp r0, r6
	bne _02337D58
	mov r0, r6
	bl Keyboard10_ExchangeBack
	b _02337D60
_02337C10:
	add r6, r6, #1
	cmp r6, #0xa
	add r7, r7, #4
	blt _02337BD0
	ldr r6, _02337D88 ; =ov02_0235282C
	ldr r5, _02337D8C ; =ov02_0235280C
	mov r7, #0
	add r4, sp, #0
_02337C30:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl Dwci_Coord2Rect
	mov r0, r4
	bl Dwci_TPlCheck
	cmp r0, #0
	beq _02337CE8
	ldr r1, _02337D84 ; =ov02_0235AA60
	add r0, r7, #0xa
	ldr r1, [r1]
	ldrsb r1, [r1, #0x61]
	cmp r1, r0
	bne _02337D58
	bl Keyboard10_ExchangeBack
	cmp r7, #0
	bne _02337D60
	ldr r0, _02337D84 ; =ov02_0235AA60
	ldr r2, [r0]
	ldrb r1, [r2, #0x65]
	add r1, r1, #1
	strb r1, [r2, #0x65]
	ldr r2, [r0]
	ldrb r1, [r2, #0x65]
	cmp r1, #0x28
	addlo sp, sp, #8
	ldmloia sp!, {r3, r4, r5, r6, r7, pc}
	ldrb r1, [r2, #0x66]
	cmp r1, #0
	bne _02337CC8
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _02337D84 ; =ov02_0235AA60
	mvn r1, #0
	ldr r0, [r0]
	add sp, sp, #8
	strb r1, [r0, #0x61]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02337CC8:
	mov r1, #0x10
	strb r1, [r2, #0x60]
	ldr r1, [r0]
	add sp, sp, #8
	ldrb r0, [r1, #0x65]
	sub r0, r0, #7
	strb r0, [r1, #0x65]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02337CE8:
	add r7, r7, #1
	cmp r7, #2
	add r6, r6, #4
	blt _02337C30
	ldr r6, _02337D90 ; =ov02_02352834
	ldr r5, _02337D94 ; =ov02_02352810
	mov r7, #0
	add r4, sp, #0
_02337D08:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl Dwci_Coord2Rect
	mov r0, r4
	bl Dwci_TPlCheck
	cmp r0, #0
	beq _02337D48
	ldr r1, _02337D84 ; =ov02_0235AA60
	add r0, r7, #0xc
	ldr r1, [r1]
	ldrsb r1, [r1, #0x61]
	cmp r1, r0
	bne _02337D58
	bl Keyboard10_ExchangeBack
	b _02337D60
_02337D48:
	add r7, r7, #1
	cmp r7, #2
	add r6, r6, #4
	blt _02337D08
_02337D58:
	mvn r0, #0
	bl Keyboard10_ExchangeBack
_02337D60:
	ldr r0, _02337D84 ; =ov02_0235AA60
	mov r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x65]
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02337D78: .word ov02_02352F34
_02337D7C: .word ov02_02352856
_02337D80: .word ov02_02352804
_02337D84: .word ov02_0235AA60
_02337D88: .word ov02_0235282C
_02337D8C: .word ov02_0235280C
_02337D90: .word ov02_02352834
_02337D94: .word ov02_02352810
	arm_func_end Keyboard10_Touch

	arm_func_start Keyboard10_ExchangeBack
Keyboard10_ExchangeBack: ; 0x02337D98
	stmdb sp!, {r4, lr}
	ldr r1, _02337DE0 ; =ov02_0235AA60
	mov r4, r0
	ldr r1, [r1]
	ldrsb r1, [r1, #0x62]
	cmp r4, r1
	ldmeqia sp!, {r4, pc}
	mov r1, #1
	bl Keyboard10_ChangeColor
	ldr r0, _02337DE0 ; =ov02_0235AA60
	mov r1, #0
	ldr r0, [r0]
	ldrsb r0, [r0, #0x62]
	bl Keyboard10_ChangeColor
	ldr r0, _02337DE0 ; =ov02_0235AA60
	ldr r0, [r0]
	strb r4, [r0, #0x62]
	ldmia sp!, {r4, pc}
	.align 2, 0
_02337DE0: .word ov02_0235AA60
	arm_func_end Keyboard10_ExchangeBack

	arm_func_start Keyboard10_Key
Keyboard10_Key: ; 0x02337DE4
	stmdb sp!, {r3, lr}
	mov r0, #0x20
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _02337E00
	mov r0, #0
	bl Keyboard10_MoveFocus
_02337E00:
	mov r0, #0x40
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _02337E18
	mov r0, #1
	bl Keyboard10_MoveFocus
_02337E18:
	mov r0, #0x10
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _02337E30
	mov r0, #2
	bl Keyboard10_MoveFocus
_02337E30:
	mov r0, #0x80
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _02337E48
	mov r0, #3
	bl Keyboard10_MoveFocus
_02337E48:
	mov r0, #1
	bl Dwci_IptlCheckTrigger
	cmp r0, #0
	beq _02337EF4
	ldr r0, _02337F70 ; =ov02_0235AA60
	ldr r0, [r0]
	ldrsb r2, [r0, #0x63]
	cmp r2, #0xa
	bge _02337E94
	ldrb r1, [r0, #0x67]
	cmp r1, #0
	beq _02337E88
	ldr r1, _02337F74 ; =ov02_023528F0
	ldrb r1, [r1, r2]
	strb r1, [r0, #0x60]
	ldmia sp!, {r3, pc}
_02337E88:
	mov r0, #9
	bl Dwci_SndlPlay
	ldmia sp!, {r3, pc}
_02337E94:
	sub r1, r2, #0xa
	cmp r1, #2
	bge _02337EE4
	cmp r1, #0
	ldreqb r1, [r0, #0x66]
	cmpeq r1, #0
	beq _02337EC4
	sub r1, r2, #0xa
	cmp r1, #1
	ldreqb r1, [r0, #0x68]
	cmpeq r1, #0
	bne _02337ED0
_02337EC4:
	mov r0, #9
	bl Dwci_SndlPlay
	ldmia sp!, {r3, pc}
_02337ED0:
	ldr r1, _02337F78 ; =ov02_02352800
	sub r2, r2, #0xa
	ldrb r1, [r1, r2]
	strb r1, [r0, #0x60]
	ldmia sp!, {r3, pc}
_02337EE4:
	ldr r1, _02337F7C ; =ov02_023527FC
	sub r2, r2, #0xc
	ldrb r1, [r1, r2]
	strb r1, [r0, #0x60]
_02337EF4:
	mov r0, #2
	bl Dwci_IptlCheckRepeat
	cmp r0, #0
	beq _02337F4C
	ldr r0, _02337F70 ; =ov02_0235AA60
	ldr r1, [r0]
	ldrb r0, [r1, #0x66]
	cmp r0, #0
	bne _02337F40
	ldrb r0, [r1, #0x69]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_SndlPlay
	ldr r0, _02337F70 ; =ov02_0235AA60
	mov r1, #1
	ldr r0, [r0]
	strb r1, [r0, #0x69]
	ldmia sp!, {r3, pc}
_02337F40:
	mov r0, #0x10
	strb r0, [r1, #0x60]
	ldmia sp!, {r3, pc}
_02337F4C:
	mov r0, #2
	bl Dwci_IptlCheckRelease
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r0, _02337F70 ; =ov02_0235AA60
	mov r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x69]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02337F70: .word ov02_0235AA60
_02337F74: .word ov02_023528F0
_02337F78: .word ov02_02352800
_02337F7C: .word ov02_023527FC
	arm_func_end Keyboard10_Key

	arm_func_start Keyboard10_Disp
Keyboard10_Disp: ; 0x02337F80
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	ldr r2, _023381C4 ; =ov02_02352804
	mov sl, r0
	ldrb r3, [r2, #0x15]
	ldrb r0, [r2, #0x16]
	ldrb r4, [r2, #0x17]
	strb r3, [sp, #0xe]
	strb r0, [sp, #0xf]
	ldrb r0, [r2, #0x18]
	mov sb, r1
	add r3, sp, #0xe
	strb r4, [sp, #0x10]
	strb r0, [sp, #0x11]
	ldrb r0, [r2, #0x19]
	add lr, sl, sl, lsl #1
	mov r4, lr
	strb r0, [sp, #0x12]
	ldrb r6, [r2, #0x1a]
	ldrb r1, [r2, #0x1b]
	ldrb r0, [r3, sl]
	mov r5, #0
	strb r6, [sp, #9]
	strb r1, [sp, #0xa]
	ldrb r6, [r2, #0x1c]
	ldrb r1, [r2, #0x1d]
	cmp r0, #0
	strb r6, [sp, #0xb]
	strb r1, [sp, #0xc]
	ldrb r0, [r2, #0x1e]
	strb r0, [sp, #0xd]
	ldrb r1, [r2, #0x10]
	ldrb r0, [r2, #0x11]
	strb r1, [sp, #4]
	strb r0, [sp, #5]
	ldrb r1, [r2, #0x12]
	ldrb r0, [r2, #0x13]
	strb r1, [sp, #6]
	strb r0, [sp, #7]
	ldrb r0, [r2, #0x14]
	strb r0, [sp, #8]
	ble _02338094
	ldr r0, _023381C8 ; =ov02_02352856
	ldr fp, _023381CC ; =ov02_0235AA60
	ldr r7, _023381D0 ; =0xC1FFFCFF
	ldr r8, _023381D4 ; =0xFE00FF00
	and r6, sb, #0xff
_0233803C:
	ldr r1, [fp]
	mov r2, r4, lsl #2
	add r1, r1, r4, lsl #2
	ldr r1, [r1, #0x10]
	ldrh r2, [r0, r2]
	ldr ip, [r1]
	add r5, r5, #1
	and ip, ip, r7
	str ip, [r1]
	ldr ip, [fp]
	mov r1, r2, lsl #0x17
	add r2, ip, r4, lsl #2
	ldr r2, [r2, #0x10]
	add r4, r4, #1
	ldr ip, [r2]
	and ip, ip, r8
	orr ip, ip, r6
	orr r1, ip, r1, lsr #7
	str r1, [r2]
	ldrb r1, [r3, sl]
	cmp r5, r1
	blt _0233803C
_02338094:
	cmp sl, #4
	bge _023380CC
	ldr r0, _023381CC ; =ov02_0235AA60
	ldr r1, _023381C8 ; =ov02_02352856
	ldr r3, [r0]
	mov r0, lr, lsl #2
	mov r2, #2
	str r2, [sp]
	add r2, r3, sl, lsl #2
	ldrh r1, [r1, r0]
	ldr r0, [r3, sl, lsl #2]
	ldr r3, [r2, #0x48]
	mov r2, sb
	bl Dwci_FntlDisp
_023380CC:
	add r3, sp, #9
	ldrb r0, [r3, sl]
	mov r5, #0
	cmp r0, #0
	ble _02338148
	ldr r0, _023381D8 ; =ov02_0235282C
	ldr r8, _023381CC ; =ov02_0235AA60
	ldr r6, _023381D0 ; =0xC1FFFCFF
	ldr r7, _023381D4 ; =0xFE00FF00
	and r4, sb, #0xff
_023380F4:
	ldr r1, [r8]
	mov r2, r5, lsl #2
	add r1, r1, r5, lsl #2
	ldr fp, [r1, #0x38]
	ldrh r1, [r0, r2]
	ldr r2, [fp]
	and r2, r2, r6
	str r2, [fp]
	ldr r2, [r8]
	mov r1, r1, lsl #0x17
	add r2, r2, r5, lsl #2
	ldr r2, [r2, #0x38]
	add r5, r5, #1
	ldr fp, [r2]
	and fp, fp, r7
	orr fp, fp, r4
	orr r1, fp, r1, lsr #7
	str r1, [r2]
	ldrb r1, [r3, sl]
	cmp r5, r1
	blt _023380F4
_02338148:
	add r7, sp, #4
	ldrb r0, [r7, sl]
	mov r8, #0
	cmp r0, #0
	addle sp, sp, #0x14
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r5, _023381DC ; =ov02_02352834
	ldr r4, _023381CC ; =ov02_0235AA60
	mvn r6, #0
	mov fp, r8
_02338170:
	ldr r0, [r4]
	mov r1, r6
	add r0, r0, r8, lsl #2
	ldr r0, [r0, #0x40]
	mov r2, fp
	mov r3, fp
	bl DWCi_CELLlSetEffect
	ldr r0, [r4]
	mov r1, r8, lsl #2
	add r0, r0, r8, lsl #2
	ldr r0, [r0, #0x40]
	ldrh r2, [r5, r1]
	mov r1, r6
	mov r3, sb
	bl DWCi_CELLlSetPosition
	ldrb r0, [r7, sl]
	add r8, r8, #1
	cmp r8, r0
	blt _02338170
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023381C4: .word ov02_02352804
_023381C8: .word ov02_02352856
_023381CC: .word ov02_0235AA60
_023381D0: .word 0xC1FFFCFF
_023381D4: .word 0xFE00FF00
_023381D8: .word ov02_0235282C
_023381DC: .word ov02_02352834
	arm_func_end Keyboard10_Disp

	arm_func_start Keyboard10_ChangeColor
Keyboard10_ChangeColor: ; 0x023381E0
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldmltia sp!, {r3, pc}
	cmp r0, #0xa
	bge _0233822C
	ldr r2, _0233829C ; =ov02_0235AA60
	ldr r3, _023382A0 ; =ov02_023527F8
	ldr r2, [r2]
	ldrb r1, [r3, r1]
	add r0, r2, r0, lsl #2
	ldr r2, [r0, #0x10]
	ldr r0, [r2]
	bic r0, r0, #0xc00
	str r0, [r2]
	ldrh r0, [r2, #4]
	bic r0, r0, #0xf000
	orr r0, r0, r1, lsl #12
	strh r0, [r2, #4]
	ldmia sp!, {r3, pc}
_0233822C:
	sub ip, r0, #0xa
	cmp ip, #2
	bge _02338270
	ldr r0, _0233829C ; =ov02_0235AA60
	ldr r2, _023382A0 ; =ov02_023527F8
	ldr r3, [r0]
	ldrb r0, [r2, r1]
	add r1, r3, ip, lsl #2
	ldr r2, [r1, #0x38]
	ldr r1, [r2]
	bic r1, r1, #0xc00
	str r1, [r2]
	ldrh r1, [r2, #4]
	bic r1, r1, #0xf000
	orr r0, r1, r0, lsl #12
	strh r0, [r2, #4]
	ldmia sp!, {r3, pc}
_02338270:
	ldr r2, _0233829C ; =ov02_0235AA60
	ldr r3, _023382A4 ; =ov02_023527EC
	ldr r2, [r2]
	sub r0, r0, #0xc
	add r0, r2, r0, lsl #2
	ldrb r3, [r3, r1]
	ldr r0, [r0, #0x40]
	mvn r1, #0
	mov r2, #0
	bl DWCi_CELLlSetPalette
	ldmia sp!, {r3, pc}
	.align 2, 0
_0233829C: .word ov02_0235AA60
_023382A0: .word ov02_023527F8
_023382A4: .word ov02_023527EC
	arm_func_end Keyboard10_ChangeColor

	arm_func_start Keyboard10_DispFocus
Keyboard10_DispFocus: ; 0x023382A8
	stmdb sp!, {r4, lr}
	ldr r0, _02338328 ; =ov02_0235AA60
	ldr r1, [r0]
	ldrsb r0, [r1, #0x63]
	cmp r0, #0xb
	movle r4, #0x44
	ldr r0, [r1, #0x58]
	movgt r4, #0x45
	mov r1, #0
	bl DWCi_CELLlGetObj
	mov r2, r0
	mov r1, r4
	mov r0, #0
	bl Dwci_CeinlSet
	ldr r0, _02338328 ; =ov02_0235AA60
	mvn r1, #0
	ldr r0, [r0]
	mov r2, #2
	ldr r0, [r0, #0x58]
	bl DWCi_CELLlSetPriority
	ldr r0, _02338328 ; =ov02_0235AA60
	ldr r2, _0233832C ; =ov02_0235287E
	ldr r0, [r0]
	ldr r3, _02338330 ; =ov02_02352880
	ldrsb ip, [r0, #0x63]
	ldr r0, [r0, #0x58]
	mvn r1, #0
	mov ip, ip, lsl #2
	ldrh r2, [r2, ip]
	ldrh r3, [r3, ip]
	bl DWCi_CELLlSetPosition
	ldmia sp!, {r4, pc}
	.align 2, 0
_02338328: .word ov02_0235AA60
_0233832C: .word ov02_0235287E
_02338330: .word ov02_02352880
	arm_func_end Keyboard10_DispFocus

	arm_func_start Keyboard10_MoveFocus
Keyboard10_MoveFocus: ; 0x02338334
	stmdb sp!, {r3, lr}
	ldr r1, _023383D8 ; =ov02_0235AA60
	ldr r2, _023383DC ; =ov02_023528B6
	ldr r3, [r1]
	ldrsb ip, [r3, #0x63]
	add r2, r2, ip, lsl #2
	ldrsb r2, [r0, r2]
	strb r2, [r3, #0x63]
	ldr r2, [r1]
	ldrsb r1, [r2, #0x63]
	cmp r1, #0xd
	bne _02338374
	cmp r0, #1
	cmpne r0, #3
	streqb ip, [r2, #0x64]
	beq _023383C8
_02338374:
	mvn r0, #0
	cmp r1, r0
	bne _023383A0
	ldrsb r0, [r2, #0x64]
	cmp r0, #1
	cmpne r0, #0xa
	moveq r0, #0xa
	streqb r0, [r2, #0x63]
	movne r0, #0xb
	strneb r0, [r2, #0x63]
	b _023383C8
_023383A0:
	sub r0, r0, #1
	cmp r1, r0
	bne _023383C8
	ldrsb r0, [r2, #0x64]
	cmp r0, #1
	cmpne r0, #0xa
	moveq r0, #1
	streqb r0, [r2, #0x63]
	movne r0, #2
	strneb r0, [r2, #0x63]
_023383C8:
	bl Keyboard10_DispFocus
	mov r0, #8
	bl Dwci_SndlPlay
	ldmia sp!, {r3, pc}
	.align 2, 0
_023383D8: .word ov02_0235AA60
_023383DC: .word ov02_023528B6
	arm_func_end Keyboard10_MoveFocus

	arm_func_start Keyboard10_TaskEnd0
Keyboard10_TaskEnd0: ; 0x023383E0
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _0233844C ; =ov02_0235AA60
	mov r4, r0
	ldr r0, [r1]
	mov r1, #0
	ldr r0, [r0, #0x40]
	bl DWCi_CELLlGetObj
	ldr r2, [r0]
	ldr r0, _02338450 ; =0x01FF0000
	and r1, r2, #0xff
	and r0, r2, r0
	mov r2, r0, lsr #0x10
	add r1, r1, #0xc
	str r1, [sp]
	mov r0, #4
	str r2, [sp, #4]
	bl Keyboard10_Disp
	ldr r0, [sp]
	cmp r0, #0xc0
	addlt sp, sp, #8
	ldmltia sp!, {r4, pc}
	ldr r1, _02338454 ; =Keyboard10_TaskEnd1
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_0233844C: .word ov02_0235AA60
_02338450: .word 0x01FF0000
_02338454: .word Keyboard10_TaskEnd1
	arm_func_end Keyboard10_TaskEnd0

	arm_func_start Keyboard10_TaskEnd1
Keyboard10_TaskEnd1: ; 0x02338458
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _023384BC ; =ov02_0235AA60
	mov r4, r0
	ldr r0, [r1]
	ldr r1, _023384C0 ; =0x01FF0000
	ldr r2, [r0, #0x34]
	mov r0, #3
	ldr r3, [r2]
	and r2, r3, #0xff
	and r3, r3, r1
	add r1, r2, #0xc
	mov r2, r3, lsr #0x10
	str r1, [sp]
	str r2, [sp, #4]
	bl Keyboard10_Disp
	ldr r0, [sp]
	cmp r0, #0xc0
	addlt sp, sp, #8
	ldmltia sp!, {r4, pc}
	ldr r1, _023384C4 ; =Keyboard10_TaskEnd2
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_023384BC: .word ov02_0235AA60
_023384C0: .word 0x01FF0000
_023384C4: .word Keyboard10_TaskEnd2
	arm_func_end Keyboard10_TaskEnd1

	arm_func_start Keyboard10_TaskEnd2
Keyboard10_TaskEnd2: ; 0x023384C8
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _0233852C ; =ov02_0235AA60
	mov r4, r0
	ldr r0, [r1]
	ldr r1, _02338530 ; =0x01FF0000
	ldr r2, [r0, #0x28]
	mov r0, #2
	ldr r3, [r2]
	and r2, r3, #0xff
	and r3, r3, r1
	add r1, r2, #0xc
	mov r2, r3, lsr #0x10
	str r1, [sp]
	str r2, [sp, #4]
	bl Keyboard10_Disp
	ldr r0, [sp]
	cmp r0, #0xc0
	addlt sp, sp, #8
	ldmltia sp!, {r4, pc}
	ldr r1, _02338534 ; =Keyboard10_TaskEnd3
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_0233852C: .word ov02_0235AA60
_02338530: .word 0x01FF0000
_02338534: .word Keyboard10_TaskEnd3
	arm_func_end Keyboard10_TaskEnd2

	arm_func_start Keyboard10_TaskEnd3
Keyboard10_TaskEnd3: ; 0x02338538
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _0233859C ; =ov02_0235AA60
	mov r4, r0
	ldr r0, [r1]
	ldr r1, _023385A0 ; =0x01FF0000
	ldr r2, [r0, #0x1c]
	mov r0, #1
	ldr r3, [r2]
	and r2, r3, #0xff
	and r3, r3, r1
	add r1, r2, #0xc
	mov r2, r3, lsr #0x10
	str r1, [sp]
	str r2, [sp, #4]
	bl Keyboard10_Disp
	ldr r0, [sp]
	cmp r0, #0xc0
	addlt sp, sp, #8
	ldmltia sp!, {r4, pc}
	ldr r1, _023385A4 ; =Keyboard10_TaskEnd4
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_0233859C: .word ov02_0235AA60
_023385A0: .word 0x01FF0000
_023385A4: .word Keyboard10_TaskEnd4
	arm_func_end Keyboard10_TaskEnd3

	arm_func_start Keyboard10_TaskEnd4
Keyboard10_TaskEnd4: ; 0x023385A8
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _0233860C ; =ov02_0235AA60
	mov r4, r0
	ldr r0, [r1]
	ldr r1, _02338610 ; =0x01FF0000
	ldr r2, [r0, #0x10]
	mov r0, #0
	ldr r3, [r2]
	and r2, r3, #0xff
	and r3, r3, r1
	add r1, r2, #0xc
	mov r2, r3, lsr #0x10
	str r1, [sp]
	str r2, [sp, #4]
	bl Keyboard10_Disp
	ldr r0, [sp]
	cmp r0, #0xc0
	addlt sp, sp, #8
	ldmltia sp!, {r4, pc}
	ldr r1, _02338614 ; =Keyboard10_TaskEnd5
	mov r0, r4
	bl Dwci_TsklChangeFunc
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_0233860C: .word ov02_0235AA60
_02338610: .word 0x01FF0000
_02338614: .word Keyboard10_TaskEnd5
	arm_func_end Keyboard10_TaskEnd4

	arm_func_start Keyboard10_TaskEnd5
Keyboard10_TaskEnd5: ; 0x02338618
	stmdb sp!, {r3, r4, r5, lr}
	mov r1, r0
	mov r0, #0
	bl Dwci_TsklDelete
	ldr r4, _023386D0 ; =ov02_0235AA60
	mov r5, #0
_02338630:
	ldr r0, [r4]
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0x48]
	bl DWCi_CELLlDelete
	ldr r0, [r4]
	ldr r0, [r0, r5, lsl #2]
	bl Dwci_FntlDelete
	add r5, r5, #1
	cmp r5, #4
	blt _02338630
	ldr r4, _023386D0 ; =ov02_0235AA60
	mov r5, #0
_02338660:
	ldr r0, [r4]
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0x40]
	bl DWCi_CELLlDelete
	add r5, r5, #1
	cmp r5, #2
	blt _02338660
	ldr r4, _023386D0 ; =ov02_0235AA60
	mov r5, #0
_02338684:
	ldr r0, [r4]
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0x38]
	bl DWCi_OBJlDelete
	add r5, r5, #1
	cmp r5, #2
	blt _02338684
	ldr r4, _023386D0 ; =ov02_0235AA60
	mov r5, #0
_023386A8:
	ldr r0, [r4]
	add r0, r0, r5, lsl #2
	ldr r0, [r0, #0x10]
	bl DWCi_OBJlDelete
	add r5, r5, #1
	cmp r5, #0xa
	blt _023386A8
	ldr r0, _023386D4 ; =ov02_0235AA60
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_023386D0: .word ov02_0235AA60
_023386D4: .word ov02_0235AA60
	arm_func_end Keyboard10_TaskEnd5
