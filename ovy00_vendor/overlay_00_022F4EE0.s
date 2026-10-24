	.include "asm/macros.inc"
	.include "include/overlay_00_022F4EE0.inc"

	.text

	arm_func_start MD5Print
MD5Print: ; 0x022F4EE0
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, #0
	ldr ip, _022F4F38 ; =ov00_02318454
	mov r5, r4
_022F4EF0:
	ldrb r2, [r0, r4]
	add lr, r1, r5
	mov r2, r2, lsr #4
	ldrsb r2, [ip, r2]
	strb r2, [r1, r5]
	ldrb r2, [r0, r4]
	add r4, r4, #1
	cmp r4, #0x10
	mov r3, r2, lsr #0x1f
	rsb r2, r3, r2, lsl #28
	add r2, r3, r2, ror #28
	ldrsb r2, [ip, r2]
	add r5, r5, #2
	strb r2, [lr, #1]
	blo _022F4EF0
	mov r0, #0
	strb r0, [r1, #0x20]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F4F38: .word ov00_02318454
	arm_func_end MD5Print

