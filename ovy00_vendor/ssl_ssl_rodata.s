	.include "asm/macros.inc"
	.include "include/ssl_ssl_rodata.inc"

	.rodata

	.global alert_nocert
alert_nocert:
	.byte 0x15, 0x03, 0x00, 0x00
	.byte 0x02, 0x01, 0x29, 0x00
