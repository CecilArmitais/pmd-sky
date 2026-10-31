	.include "asm/macros.inc"
	.include "asm/include/os_os_timer.inc"

	.text

	arm_func_start sub_037FD10C
sub_037FD10C: ; 0x037FD10C
	ldr r1, _037FD124 ; =_03807824
	mov r2, #1
	ldrh r3, [r1]
	orr r0, r3, r2, lsl r0
	strh r0, [r1]
	bx lr
	.align 2, 0
_037FD124: .word _03807824
	arm_func_end sub_037FD10C
