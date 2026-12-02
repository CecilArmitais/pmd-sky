	.include "asm/macros.inc"
	.include "include/MSL_Common_rand_data.inc"

	.data
	.global random_next
random_next:
	.byte 0x01, 0x00, 0x00, 0x00
