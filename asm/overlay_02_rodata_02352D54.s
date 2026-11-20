	.include "asm/macros.inc"
	.include "overlay_02_task.inc"

	.rodata
	.global AC_CONFIG
AC_CONFIG:
	.word acAlloc
	.word acFree
	.byte 0x03, 0x01, 0x00, 0x00
