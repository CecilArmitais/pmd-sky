	.include "asm/macros.inc"
	.include "include/qr2.inc"

	.text

	arm_func_start swap_byte_gsi
swap_byte_gsi: ; 0x022F75CC
	ldrb r3, [r0]
	ldrb r2, [r1]
	strb r2, [r0]
	strb r3, [r1]
	bx lr
	arm_func_end swap_byte_gsi

