	.include "asm/macros.inc"
	.include "include/udp_buffer.inc"

	.text

	arm_func_start vct_cleanup_packet_buffer
vct_cleanup_packet_buffer: ; 0x022EC1E4
	ldr r0, _022EC1F8 ; =ov00_023276C0
	mov r1, #0
	str r1, [r0]
	str r1, [r0, #4]
	bx lr
	.align 2, 0
_022EC1F8: .word ov00_023276C0
	arm_func_end vct_cleanup_packet_buffer

