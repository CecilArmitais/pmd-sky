	.include "asm/macros.inc"
	.include "include/overlay_00_022F5AC8.inc"

	.text

	arm_func_start GsiMemoryCallbacksSet
GsiMemoryCallbacksSet: ; 0x022F5AC8
	ldr ip, _022F5AE0 ; =ov00_02328788
	str r0, [ip, #8]
	str r1, [ip, #0xc]
	str r2, [ip, #0x10]
	str r3, [ip, #0x14]
	bx lr
	.align 2, 0
_022F5AE0: .word ov00_02328788
	arm_func_end GsiMemoryCallbacksSet

	arm_func_start gsimalloc__cfg
gsimalloc__cfg: ; 0x022F5AE4
	stmdb sp!, {r3, lr}
	ldr r1, _022F5AF8 ; =ov00_02328788
	ldr r1, [r1, #8]
	blx r1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5AF8: .word ov00_02328788
	arm_func_end gsimalloc__cfg

	arm_func_start gsirealloc
gsirealloc: ; 0x022F5AFC
	stmdb sp!, {r3, lr}
	ldr r2, _022F5B10 ; =ov00_02328788
	ldr r2, [r2, #0x10]
	blx r2
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5B10: .word ov00_02328788
	arm_func_end gsirealloc

	arm_func_start gsifree__cfg
gsifree__cfg: ; 0x022F5B14
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r1, _022F5B30 ; =ov00_02328788
	ldr r1, [r1, #0xc]
	blx r1
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F5B30: .word ov00_02328788
	arm_func_end gsifree__cfg

