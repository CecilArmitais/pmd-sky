	.include "asm/macros.inc"
	.include "asm/include/exi_gpio.inc"

	.text

	arm_func_start EXIi_SetBitRcnt0L
EXIi_SetBitRcnt0L: ; 0x037FE588
	ldr r2, _037FE5A4 ; =0x04000134
	mvn r3, r0
	ldrh r0, [r2]
	and r0, r3, r0
	orr r0, r1, r0
	strh r0, [r2]
	bx lr
	.align 2, 0
_037FE5A4: .word 0x04000134
	arm_func_end EXIi_SetBitRcnt0L

	arm_func_start EXIi_SelectRcnt
EXIi_SelectRcnt: ; 0x037FE5A8
	ldr ip, _037FE5BC ; =EXIi_SetBitRcnt0L
	mov r0, r0, lsl #0x10
	mov r1, r0, lsr #0x10
	mov r0, #0xc000
	bx ip
	.align 2, 0
_037FE5BC: .word EXIi_SetBitRcnt0L
	arm_func_end EXIi_SelectRcnt
