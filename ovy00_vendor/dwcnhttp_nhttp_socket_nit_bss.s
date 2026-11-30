	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_socket_nit_bss.inc"

	.bss

	.global ssl_seed
ssl_seed:
	.space 0x20
