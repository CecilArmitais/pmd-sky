	.include "asm/macros.inc"
	.include "include/dummy_md5.inc"

	.text

	arm_func_start MD5Init
MD5Init: ; 0x022D4A4C
	ldr ip, _022D4A54 ; =DGT_Hash1Reset
	bx ip
	.align 2, 0
_022D4A54: .word DGT_Hash1Reset
	arm_func_end MD5Init

	arm_func_start MD5Update
MD5Update: ; 0x022D4A58
	ldr ip, _022D4A60 ; =DGT_Hash1SetSource
	bx ip
	.align 2, 0
_022D4A60: .word DGT_Hash1SetSource
	arm_func_end MD5Update

	arm_func_start MD5Final
MD5Final: ; 0x022D4A64
	ldr ip, _022D4A6C ; =DGT_Hash1GetDigest_R
	bx ip
	.align 2, 0
_022D4A6C: .word DGT_Hash1GetDigest_R
	arm_func_end MD5Final

