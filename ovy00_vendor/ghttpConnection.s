	.include "asm/macros.inc"
	.include "include/ghttpConnection.inc"

	.text

	arm_func_start GhiEnumConnections
GhiEnumConnections: ; 0x022F9CE4
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _022F9D44 ; =ov00_023289B0
	mov r4, r0
	ldr r0, [r1, #4]
	cmp r0, #0
	ldmleia sp!, {r4, r5, r6, pc}
	bl ghiLock
	ldr r5, _022F9D44 ; =ov00_023289B0
	mov r6, #0
	ldr r0, [r5]
	cmp r0, #0
	ble _022F9D3C
_022F9D14:
	ldr r0, [r5, #0xc]
	ldr r0, [r0, r6, lsl #2]
	ldr r1, [r0]
	cmp r1, #0
	beq _022F9D2C
	blx r4
_022F9D2C:
	ldr r0, [r5]
	add r6, r6, #1
	cmp r6, r0
	blt _022F9D14
_022F9D3C:
	bl ghiUnlock
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022F9D44: .word ov00_023289B0
	arm_func_end GhiEnumConnections

