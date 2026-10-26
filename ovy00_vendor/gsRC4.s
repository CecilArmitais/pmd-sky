	.include "asm/macros.inc"
	.include "include/gsRC4.inc"

	.text

	arm_func_start swap_byte_gsi
swap_byte_gsi: ; 0x022F75CC
	ldrb r3, [r0]
	ldrb r2, [r1]
	strb r2, [r0]
	strb r3, [r1]
	bx lr
	arm_func_end swap_byte_gsi

	arm_func_start RC4Init_Gsi
RC4Init_Gsi: ; 0x022F75E0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov r4, #0
	movs r8, r1
	mov r7, r2
	mov sb, r0
	mov r5, r4
	cmpne r7, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	strb r4, [sb]
	mov r1, r4
	strb r4, [sb, #1]
_022F760C:
	add r0, sb, r1
	strb r1, [r0, #2]
	add r1, r1, #1
	cmp r1, #0x100
	blt _022F760C
	mov r6, #0
	add sl, sb, #2
_022F7628:
	add r0, sb, r6
	ldrb r2, [r0, #2]
	ldrb r1, [r8, r5]
	add r0, sl, r6
	add r2, r4, r2
	add r1, r2, r1
	and r4, r1, #0xff
	add r1, sl, r4
	bl swap_byte_gsi
	mov r1, r7
	add r0, r5, #1
	bl _s32_div_f
	add r6, r6, #1
	cmp r6, #0x100
	and r5, r1, #0xff
	blt _022F7628
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end RC4Init_Gsi

	arm_func_start RC4Encrypt_Gsi
RC4Encrypt_Gsi: ; 0x022F766C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r6, r3
	mov sb, r0
	mov r8, r1
	mov r7, r2
	mov r5, #0
	cmp r6, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r4, sb, #2
_022F7690:
	ldrb r0, [sb]
	add r1, r0, #1
	and r0, r1, #0xff
	strb r1, [sb]
	add r0, sb, r0
	ldrb r1, [sb, #1]
	ldrb r0, [r0, #2]
	add r0, r1, r0
	strb r0, [sb, #1]
	ldrb r2, [sb]
	and r0, r0, #0xff
	add r1, r4, r0
	add r0, r4, r2
	bl swap_byte_gsi
	ldrb r2, [sb]
	ldrb r1, [sb, #1]
	ldrb r0, [r8, r5]
	add r2, sb, r2
	add r1, sb, r1
	ldrb r2, [r2, #2]
	ldrb r1, [r1, #2]
	add r1, r2, r1
	and r1, r1, #0xff
	add r1, sb, r1
	ldrb r1, [r1, #2]
	eor r0, r0, r1
	strb r0, [r7, r5]
	add r5, r5, #1
	cmp r5, r6
	blt _022F7690
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end RC4Encrypt_Gsi
