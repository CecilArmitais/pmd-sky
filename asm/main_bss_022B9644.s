	.include "asm/macros.inc"
	.include "main_bss_022B9644.inc"

	.bss
	.global _022B9644
_022B9644:
	.space 0x4
	.global THREAD_INFO_STRUCT
THREAD_INFO_STRUCT:
	.space 0xC
	.global OSi_IsThreadInitialized
OSi_IsThreadInitialized:
	.space 0x18
	.global OSi_ThreadInfo
OSi_ThreadInfo:
	.space 0x4
	.global _022B9670
_022B9670:
	.space 0xC
	.global _022B967C
_022B967C:
	.space 0xC0
	.global _022B973C
_022B973C:
	.space 0x188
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
