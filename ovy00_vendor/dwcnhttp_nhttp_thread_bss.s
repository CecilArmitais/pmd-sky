	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_thread_bss.inc"

	.bss

	.global sdClosingQue_Wp
sdClosingQue_Wp:
	.space 0x4
	.global sdClosingQue_Rp
sdClosingQue_Rp:
	.space 0x4
	.global sdClosingQue
sdClosingQue:
	.space 0x40
	.global g_commBuf
g_commBuf:
	.space 0x400
