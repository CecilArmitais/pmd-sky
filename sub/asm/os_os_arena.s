	.include "asm/macros.inc"
	.include "asm/include/os_os_arena.inc"

	.text

	arm_func_start OS_InitArena
OS_InitArena: ; 0x037FCA1C
	stmdb sp!, {r3, lr}
	ldr r1, _037FCA54 ; =_038077FC
	ldr r0, [r1]
	cmp r0, #0
	bne _037FCA4C
	mov r0, #1
	str r0, [r1]
	bl OS_InitArenaHiAndLo
	mov r0, #7
	bl OS_InitArenaHiAndLo
	mov r0, #8
	bl OS_InitArenaHiAndLo
_037FCA4C:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FCA54: .word _038077FC
	arm_func_end OS_InitArena

	arm_func_start OS_InitArenaHiAndLo
OS_InitArenaHiAndLo: ; 0x037FCA58
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_GetInitArenaHi
	mov r1, r4, lsl #2
	add r1, r1, #0x2700000
	add r1, r1, #0xff000
	str r0, [r1, #0xdc4]
	mov r0, r4
	bl OS_GetInitArenaLo
	mov r1, r4, lsl #2
	add r1, r1, #0x2700000
	add r1, r1, #0xff000
	str r0, [r1, #0xda0]
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end OS_InitArenaHiAndLo

	arm_func_start sub_037FCA94
sub_037FCA94: ; 0x037FCA94
	mov r0, r0, lsl #2
	add r0, r0, #0x2700000
	add r0, r0, #0xff000
	ldr r0, [r0, #0xdc4]
	bx lr
	arm_func_end sub_037FCA94

	arm_func_start sub_037FCAA8
sub_037FCAA8: ; 0x037FCAA8
	mov r0, r0, lsl #2
	add r0, r0, #0x2700000
	add r0, r0, #0xff000
	ldr r0, [r0, #0xda0]
	bx lr
	arm_func_end sub_037FCAA8

	arm_func_start OS_GetInitArenaHi
OS_GetInitArenaHi: ; 0x037FCABC
	cmp r0, #1
	beq _037FCAD8
	cmp r0, #7
	beq _037FCAE0
	cmp r0, #8
	beq _037FCAE8
	b _037FCB1C
_037FCAD8:
	ldr r0, _037FCB24 ; =0x027FF000
	bx lr
_037FCAE0:
	mov r0, #0x3800000
	bx lr
_037FCAE8:
	ldr r2, _037FCB28 ; =0x00000400
	ldr r0, _037FCB2C ; =0x0380FF80
	ldr r1, _037FCB30 ; =SDK_WRAM_ARENA_LO
	sub r2, r0, r2
	mov r0, #0x3800000
	cmp r1, #0x3800000
	movhi r0, r1
	ldr r1, _037FCB34 ; =0x00000400
	cmp r1, #0
	bxeq lr
	sublt r0, r0, r1
	subge r0, r2, r1
	bx lr
_037FCB1C:
	mov r0, #0
	bx lr
	.align 2, 0
_037FCB24: .word 0x027FF000
_037FCB28: .word 0x00000400
_037FCB2C: .word 0x0380FF80
_037FCB30: .word SDK_WRAM_ARENA_LO
_037FCB34: .word 0x00000400
	arm_func_end OS_GetInitArenaHi

	arm_func_start OS_GetInitArenaLo
OS_GetInitArenaLo: ; 0x037FCB38
	cmp r0, #1
	beq _037FCB54
	cmp r0, #7
	beq _037FCB5C
	cmp r0, #8
	beq _037FCB6C
	b _037FCB80
_037FCB54:
	ldr r0, _037FCB88 ; =SDK_SUBPRIV_ARENA_LO
	bx lr
_037FCB5C:
	ldr r0, _037FCB8C ; =SDK_WRAM_ARENA_LO
	cmp r0, #0x3800000
	movhi r0, #0x3800000
	bx lr
_037FCB6C:
	ldr r1, _037FCB8C ; =SDK_WRAM_ARENA_LO
	mov r0, #0x3800000
	cmp r1, #0x3800000
	movhi r0, r1
	bx lr
_037FCB80:
	mov r0, #0
	bx lr
	.align 2, 0
_037FCB88: .word SDK_SUBPRIV_ARENA_LO
_037FCB8C: .word SDK_WRAM_ARENA_LO
	arm_func_end OS_GetInitArenaLo

	arm_func_start OS_SetArenaHi
OS_SetArenaHi: ; 0x037FCB90
	mov r0, r0, lsl #2
	add r0, r0, #0x2700000
	add r0, r0, #0xff000
	str r1, [r0, #0xda0]
	bx lr
	arm_func_end OS_SetArenaHi
