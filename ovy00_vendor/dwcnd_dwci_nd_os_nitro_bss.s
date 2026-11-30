	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_os_nitro_bss.inc"

	.bss

	.global g_rightHTTPComm
g_rightHTTPComm:
	.space 0x4
	.global g_MutexHttp
g_MutexHttp:
	.space 0x18
	.global g_MutexAttr
g_MutexAttr:
	.space 0x18
