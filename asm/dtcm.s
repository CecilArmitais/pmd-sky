	.include "asm/macros.inc"
	.include "dtcm.inc"

	.bss
	.global OSi_IrqThreadQueue
OSi_IrqThreadQueue:
	.space 0x2020
