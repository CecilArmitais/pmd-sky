	.include "asm/macros.inc"

	.bss
	.global AOSSi_Alloc
AOSSi_Alloc:
	.space 0x4
	.global aoss_callback
aoss_callback:
	.space 0x4
	.global aoss_workbuffer
aoss_workbuffer:
	.space 0x4
	.global AOSSi_Free
AOSSi_Free:
	.space 0x4
	.global aoss_msgArray
aoss_msgArray:
	.space 0x10
	.global aoss_mq
aoss_mq:
	.space 0x20
	.global connect_bssdesc
connect_bssdesc:
	.space 0xC0
	.global wep_buf
wep_buf:
	.space 0x60
