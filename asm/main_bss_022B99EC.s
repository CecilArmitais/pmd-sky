	.bss
	.global _022B99EC
_022B99EC:
	.space 0x4
	.global sSndMutex
sSndMutex:
#ifdef JAPAN
	.space 0x18
#else
	.space 0x30
#endif
	.global sReserveList
sReserveList:
	.space 0x24
	.global _022B9A44
_022B9A44:
	.space 0x3C
	.global _022B9A80
_022B9A80:
	.space 0x280
	.global _022B9D00
_022B9D00:
	.space 0xD20
	.global _022BAA20
_022BAA20:
	.space 0xAC8
	.global _022BB4E8
_022BB4E8:
	.space 0x18
	.global sCallbackTable
sCallbackTable:
	.space 0x60
	.global SNDi_SharedWork
SNDi_SharedWork:
	.space 0x4
	.global FifoCtrlInit
FifoCtrlInit:
	.space 0x4
	.global _022BB568
_022BB568:
	.space 0x80
	.global arc_list
arc_list:
	.space 0x4
	.global current_dir_pos
current_dir_pos:
	.space 0xC
	.global is_init
is_init:
	.space 0x4
