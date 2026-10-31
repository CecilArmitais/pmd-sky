	.include "asm/macros.inc"
	.include "asm/include/wram_frag_CARD_Init.inc"

	.text

	arm_func_start CARD_Init
CARD_Init: ; 0x03803168
	stmdb sp!, {r3, lr}
	ldr ip, _038031C8 ; =_03809060
	ldr r0, [ip, #0xfc]
	cmp r0, #0
	bne _038031C0
	ldr r0, _038031CC ; =_03809680
	mov r2, #0
	sub r1, r2, #1
	mov r3, #1
	str r3, [ip, #0xfc]
	str r2, [ip, #0x28]
	str r2, [ip, #0x24]
	str r2, [ip, #0x20]
	str r1, [ip, #0x2c]
	str r2, [ip, #0x3c]
	str r2, [ip, #0x40]
	str r2, [r0]
	bl CARDi_InitCommon
	ldr r1, _038031D0 ; =sub_03803090
	ldr r0, _038031CC ; =_03809680
	str r1, [r0, #0x20]
	bl CARD_InitPulledOutCallback
_038031C0:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_038031C8: .word _03809060
_038031CC: .word _03809680
_038031D0: .word sub_03803090
	arm_func_end CARD_Init
