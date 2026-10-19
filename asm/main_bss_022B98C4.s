	.include "asm/macros.inc"
	.include "main_bss_022B98C4.inc"

	.bss
	.global OSi_Initialized
OSi_Initialized:
	.space 0x8
	.global _022B98CC
_022B98CC:
	.space 0x24
	.global OSi_DebuggerHandler
OSi_DebuggerHandler:
	.space 0x4
	.global _022B98F4
_022B98F4:
	.space 0x4
	.global _022B98F8
_022B98F8:
	.space 0x24
	.global OSi_ExContext
OSi_ExContext:
	.space 0x80
