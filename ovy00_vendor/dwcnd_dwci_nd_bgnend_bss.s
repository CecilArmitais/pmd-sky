	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_bgnend_bss.inc"

	.bss

	.global cleanupCallback
cleanupCallback:
	.space 0x4
	.global DWCi_Ndi_isExistApinfo
DWCi_Ndi_isExistApinfo:
	.space 0x4
	.global DWCi_Ndi_authtoken
DWCi_Ndi_authtoken:
	.space 0x4
	.global DWCi_Ndi_alloc
DWCi_Ndi_alloc:
	.space 0x4
	.global DWCi_Ndi_serverURL
DWCi_Ndi_serverURL:
	.space 0x4
	.global DWCi_Ndi_isOpened
DWCi_Ndi_isOpened:
	.space 0x4
	.global DWCi_Ndi_dlcallback
DWCi_Ndi_dlcallback:
	.space 0x4
	.global DWCi_Ndi_error
DWCi_Ndi_error:
	.space 0x4
	.global DWCi_Ndi_free
DWCi_Ndi_free:
	.space 0x4
	.global DWCi_Ndi_nhttpid
DWCi_Ndi_nhttpid:
	.space 0x4
	.global DWCi_Ndi_dlattr
DWCi_Ndi_dlattr:
	.space 0xC
	.global DWCi_Ndi_dwcgamecd
DWCi_Ndi_dwcgamecd:
	.space 0xC
	.global DWCi_Ndi_macaddr
DWCi_Ndi_macaddr:
	.space 0x14
	.global DWCi_Ndi_strApinfo
DWCi_Ndi_strApinfo:
	.space 0x18
	.global DWCi_Ndi_password
DWCi_Ndi_password:
	.space 0x1C
	.global DWCi_Ndi_userAgent
DWCi_Ndi_userAgent:
	.space 0x24
