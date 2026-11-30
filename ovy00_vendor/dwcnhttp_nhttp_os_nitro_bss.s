	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_os_nitro_bss.inc"

	.bss

	.global g_CommThreadMessageArray
g_CommThreadMessageArray:
	.space 0x4
	.global g_MutexIdList
g_MutexIdList:
	.space 0x18
	.global g_CommThreadMessageQueue
g_CommThreadMessageQueue:
	.space 0x20
	.global g_CommThread
g_CommThread:
	.space 0xC0
