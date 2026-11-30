	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_bgnend_bss.inc"

	.bss

	.global NHTTPi_isOpened
NHTTPi_isOpened:
	.space 0x4
	.global NHTTPi_error
NHTTPi_error:
	.space 0x4
	.global NHTTPi_alloc
NHTTPi_alloc:
	.space 0x4
	.global NHTTPi_free
NHTTPi_free:
	.space 0x4
	.global NHTTPi_reqCurrent
NHTTPi_reqCurrent:
	.space 0x4
	.global NHTTPi_isThreadEnd
NHTTPi_isThreadEnd:
	.space 0x4
	.global g_CommThreadStack
g_CommThreadStack:
	.space 0x4
	.global NHTTPi_idRequest
NHTTPi_idRequest:
	.space 0x4
	.global NHTTPi_reqQueue
NHTTPi_reqQueue:
	.space 0x4
	.global g_CleanupThread
g_CleanupThread:
	.space 0xC0
	.global g_CleanupThreadStack
g_CleanupThreadStack:
	.space 0x800
