	.include "asm/macros.inc"
	.include "include/dwcenc_dwc_encsession_bss.inc"

	.bss

	.global s_local_seed
s_local_seed:
	.space 0x4
