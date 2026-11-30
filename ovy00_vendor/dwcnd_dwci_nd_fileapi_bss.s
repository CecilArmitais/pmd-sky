	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_fileapi_bss.inc"

	.bss

	.global rhgamecode
rhgamecode:
	.space 0xC
	.global userid
userid:
	.space 0x18
	.global optionaldatabuf
optionaldatabuf:
	.space 0x5C
	.global listnumRecvbuf
listnumRecvbuf:
	.space 0x80
