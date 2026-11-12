	.include "asm/macros.inc"
	.include "overlay_02_screen.inc"

	.text

	arm_func_start Dwci_ScreenlInit
Dwci_ScreenlInit: ; 0x02346750
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, _023467A4 ; =0x00000608
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	mov ip, r0
	ldr r3, _023467A8 ; =ov02_0235AB34
	mov r0, r4
	add r1, ip, #4
	mov r2, #0x600
	str ip, [r3]
	bl MIi_CpuCopyFast
	ldr r1, _023467AC ; =Screen_TaskLoad
	mov r0, #1
	mov r2, #0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _023467A8 ; =ov02_0235AB34
	ldr r1, [r1]
	str r0, [r1]
	ldmia sp!, {r4, pc}
	.align 2, 0
_023467A4: .word 0x00000608
_023467A8: .word ov02_0235AB34
_023467AC: .word Screen_TaskLoad
	arm_func_end Dwci_ScreenlInit

	arm_func_start Dwci_ScreenlEnd
Dwci_ScreenlEnd: ; 0x023467B0
	stmdb sp!, {r3, lr}
	ldr r1, _023467D4 ; =ov02_0235AB34
	mov r0, #1
	ldr r1, [r1]
	ldr r1, [r1]
	bl Dwci_TsklDeleteEx
	ldr r0, _023467D8 ; =ov02_0235AB34
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, pc}
	.align 2, 0
_023467D4: .word ov02_0235AB34
_023467D8: .word ov02_0235AB34
	arm_func_end Dwci_ScreenlEnd

	arm_func_start Dwci_ScreenlRenew
Dwci_ScreenlRenew: ; 0x023467DC
	ldr r0, _023467F0 ; =ov02_0235AB34
	mov r1, #1
	ldr r0, [r0]
	strb r1, [r0, #0x604]
	bx lr
	.align 2, 0
_023467F0: .word ov02_0235AB34
	arm_func_end Dwci_ScreenlRenew

	arm_func_start Dwci_ScreenlCopy
Dwci_ScreenlCopy: ; 0x023467F4
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr ip, _02346848 ; =ov02_0235AB34
	mov r7, r3
	ldr r3, [ip]
	mov r8, r0
	add r0, r3, #4
	add r4, r0, r1, lsl #1
	mov r5, #0
	cmp r7, #0
	ldmleia sp!, {r4, r5, r6, r7, r8, pc}
	mov r6, r2, lsl #1
_02346820:
	mov r0, r8
	mov r1, r4
	mov r2, r6
	bl MIi_CpuCopy16
	add r5, r5, #1
	cmp r5, r7
	add r8, r8, #0x40
	add r4, r4, #0x40
	blt _02346820
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02346848: .word ov02_0235AB34
	arm_func_end Dwci_ScreenlCopy

	arm_func_start Screen_TaskLoad
Screen_TaskLoad: ; 0x0234684C
	stmdb sp!, {r3, lr}
	ldr r0, _0234689C ; =ov02_0235AB34
	ldr r1, [r0]
	ldrb r0, [r1, #0x604]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	add r0, r1, #4
	mov r1, #0x600
	bl DC_FlushRange
	ldr r0, _0234689C ; =ov02_0235AB34
	mov r1, #0
	ldr r0, [r0]
	mov r2, #0x600
	add r0, r0, #4
	bl GX_LoadBG2Scr
	ldr r0, _0234689C ; =ov02_0235AB34
	mov r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x604]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234689C: .word ov02_0235AB34
	arm_func_end Screen_TaskLoad

	arm_func_start Dwci_ScreenlCopyPalette
Dwci_ScreenlCopyPalette: ; 0x023468A0
	stmdb sp!, {r3, lr}
	ldr ip, _023468D4 ; =ov02_0235AB34
	add r3, r0, r1, lsl #5
	mov r0, r2, lsl #5
	ldr r1, _023468D8 ; =Screen_TaskCopyPltt
	str r3, [ip, #4]
	add lr, r0, #0x5000000
	mov r0, #1
	mov r2, #0
	mov r3, #0x78
	str lr, [ip, #8]
	bl Dwci_TsklForm
	ldmia sp!, {r3, pc}
	.align 2, 0
_023468D4: .word ov02_0235AB34
_023468D8: .word Screen_TaskCopyPltt
	arm_func_end Dwci_ScreenlCopyPalette

	arm_func_start Screen_TaskCopyPltt
Screen_TaskCopyPltt: ; 0x023468DC
	stmdb sp!, {r4, lr}
	ldr r1, _02346904 ; =ov02_0235AB34
	mov r4, r0
	mov r2, #0x20
	ldmib r1, {r0, r1}
	bl MIi_CpuCopy16
	mov r1, r4
	mov r0, #1
	bl Dwci_TsklDelete
	ldmia sp!, {r4, pc}
	.align 2, 0
_02346904: .word ov02_0235AB34
	arm_func_end Screen_TaskCopyPltt

	arm_func_start Dwci_ScreenlSetPalette
Dwci_ScreenlSetPalette: ; 0x02346908
	ldr r2, _02346928 ; =ov02_0235AB34
	ldr ip, _0234692C ; =Dwci_TsklForm
	str r0, [r2, #4]
	ldr r1, _02346930 ; =Screen_TaskSetPltt
	mov r0, #1
	mov r2, #0
	mov r3, #0x78
	bx ip
	.align 2, 0
_02346928: .word ov02_0235AB34
_0234692C: .word Dwci_TsklForm
_02346930: .word Screen_TaskSetPltt
	arm_func_end Dwci_ScreenlSetPalette

	arm_func_start Screen_TaskSetPltt
Screen_TaskSetPltt: ; 0x02346934
	stmdb sp!, {r4, lr}
	ldr r1, _02346960 ; =ov02_0235AB34
	mov r4, r0
	ldr r0, [r1, #4]
	mov r1, #0x5000000
	mov r2, #0x200
	bl MIi_CpuCopy16
	mov r1, r4
	mov r0, #1
	bl Dwci_TsklDelete
	ldmia sp!, {r4, pc}
	.align 2, 0
_02346960: .word ov02_0235AB34
	arm_func_end Screen_TaskSetPltt
