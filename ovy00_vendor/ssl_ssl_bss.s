	.include "asm/macros.inc"
	.include "include/ssl_ssl_bss.inc"

	.bss

	.global pool_initialized
pool_initialized:
	.space 0x4
	.global cnt
cnt:
	.space 0x4
	.global session
session:
	.space 0x170
	.global pool
pool:
	.space 0x14
