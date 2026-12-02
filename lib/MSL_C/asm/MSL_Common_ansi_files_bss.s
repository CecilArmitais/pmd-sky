	.include "asm/macros.inc"
	.include "include/MSL_Common_ansi_files_bss.inc"

	.bss
	.global stderr_buff
stderr_buff:
	.space 0x100
	.global stdout_buff
stdout_buff:
	.space 0x100
	.global stdin_buff
stdin_buff:
	.space 0x100
