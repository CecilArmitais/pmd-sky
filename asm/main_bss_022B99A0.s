	.bss
	.global OSi_UseTick
OSi_UseTick:
	.space 0x8
	.global OSi_TickCounter
OSi_TickCounter:
	.space 0x8
	.global OSi_UseAlarm
OSi_UseAlarm:
	.space 0xC
	.global _022B99BC
_022B99BC:
	.space 0x14
	.global OSi_IsInitReset
OSi_IsInitReset:
	.space 0x4
