	.include "asm/macros.inc"
	.include "asm/include/syscall_subpsyscall.inc"

	.text

	thumb_func_start sub_038037B4
sub_038037B4: ; 0x038037B4
	swi 0
	bx lr
	thumb_func_end sub_038037B4

	thumb_func_start SVC_WaitByLoop
SVC_WaitByLoop: ; 0x038037B8
	swi 3
	bx lr
	thumb_func_end SVC_WaitByLoop

	thumb_func_start sub_038037BC
sub_038037BC: ; 0x038037BC
	ldr r2, _038037C8 ; =0x04000000
	mov ip, r2
	mov r2, #0
	swi 4
	bx lr
	.align 2, 0
_038037C8: .word 0x04000000
	thumb_func_end sub_038037BC

	thumb_func_start sub_038037CC
sub_038037CC: ; 0x038037CC
	mov r2, #0
	swi 5
	bx lr
	thumb_func_end sub_038037CC

	non_word_aligned_thumb_func_start sub_038037D2
sub_038037D2: ; 0x038037D2
	swi 6
	bx lr
	thumb_func_end sub_038037D2

	non_word_aligned_thumb_func_start sub_038037D6
sub_038037D6: ; 0x038037D6
	swi 7
	bx lr
	thumb_func_end sub_038037D6

	non_word_aligned_thumb_func_start sub_038037DA
sub_038037DA: ; 0x038037DA
	swi 8
	bx lr
	thumb_func_end sub_038037DA

	non_word_aligned_thumb_func_start sub_038037DE
sub_038037DE: ; 0x038037DE
	add r1, r0, #0
	mov r0, #1
	swi 8
	bx lr
	thumb_func_end sub_038037DE

	non_word_aligned_thumb_func_start sub_038037E6
sub_038037E6: ; 0x038037E6
	add r1, r0, #0
	mov r0, #0
	swi 8
	bx lr
	thumb_func_end sub_038037E6

	non_word_aligned_thumb_func_start sub_038037EE
sub_038037EE: ; 0x038037EE
	swi 9
	bx lr
	thumb_func_end sub_038037EE

	non_word_aligned_thumb_func_start sub_038037F2
sub_038037F2: ; 0x038037F2
	swi 9
	add r0, r1, #0
	bx lr
	thumb_func_end sub_038037F2

	thumb_func_start sub_038037F8
sub_038037F8: ; 0x038037F8
	swi 0xb
	bx lr
	thumb_func_end sub_038037F8

	thumb_func_start sub_038037FC
sub_038037FC: ; 0x038037FC
	swi 0xc
	bx lr
	thumb_func_end sub_038037FC

	thumb_func_start sub_03803800
sub_03803800: ; 0x03803800
	swi 0xd
	bx lr
	thumb_func_end sub_03803800

	thumb_func_start sub_03803804
sub_03803804: ; 0x03803804
	swi 0xe
	bx lr
	thumb_func_end sub_03803804

	thumb_func_start sub_03803808
sub_03803808: ; 0x03803808
	swi 0xf
	bx lr
	thumb_func_end sub_03803808

	thumb_func_start sub_0380380C
sub_0380380C: ; 0x0380380C
	swi 0x10
	bx lr
	thumb_func_end sub_0380380C

	thumb_func_start sub_03803810
sub_03803810: ; 0x03803810
	swi 0x11
	bx lr
	thumb_func_end sub_03803810

	thumb_func_start sub_03803814
sub_03803814: ; 0x03803814
	swi 0x12
	bx lr
	thumb_func_end sub_03803814

	thumb_func_start sub_03803818
sub_03803818: ; 0x03803818
	swi 0x13
	bx lr
	thumb_func_end sub_03803818

	thumb_func_start sub_0380381C
sub_0380381C: ; 0x0380381C
	swi 0x14
	bx lr
	thumb_func_end sub_0380381C

	thumb_func_start sub_03803820
sub_03803820: ; 0x03803820
	swi 0x15
	bx lr
	thumb_func_end sub_03803820

	thumb_func_start sub_03803824
sub_03803824: ; 0x03803824
	swi 0x1a
	bx lr
	thumb_func_end sub_03803824

	thumb_func_start sub_03803828
sub_03803828: ; 0x03803828
	swi 0x1b
	bx lr
	thumb_func_end sub_03803828

	thumb_func_start sub_0380382C
sub_0380382C: ; 0x0380382C
	swi 0x1c
	bx lr
	thumb_func_end sub_0380382C
