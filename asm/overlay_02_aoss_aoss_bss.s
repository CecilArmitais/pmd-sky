	.include "asm/macros.inc"

	.bss
	.global SecurityType
SecurityType:
	.space 0x4
	.global bssList
bssList:
	.space 0x4
	.global initflg
initflg:
	.space 0x4
	.global linkInfo
linkInfo:
	.space 0x4
	.global gError
gError:
	.space 0x4
	.global s_buf
s_buf:
	.space 0x4
	.global randContext
randContext:
	.space 0xC
	.global gData
gData:
	.space 0x1C
	.global ProductInfo
ProductInfo:
	.space 0x280
	.global crc_table
crc_table:
	.space 0x400
	.global SecurityInfo
SecurityInfo:
	.space 0x6A0
	.global gSeqID
gSeqID:
	.space 0x8
	.global TANE
TANE:
	.space 0x64
	.space 0x18
