	.include "asm/macros.inc"
	.include "asm/include/wram_frag_CTRDGi_CallbackForSetPhi.inc"

	.section .wram, 4, 1, 6

	arm_func_start OSi_DoBoot
OSi_DoBoot: ; 0x038072C0
	mov ip, #0x4000000
	str ip, [ip, #0x208]
	ldr r1, _03807328 ; =0x0380FFFC
	mov r0, #0
	str r0, [r1]
	ldr r1, _0380732C ; =0x04000180
	mov r0, #0x100
	strh r0, [r1]
_038072E0:
	ldrh r0, [r1]
	and r0, r0, #0xf
	cmp r0, #1
	bne _038072E0
	ldr r1, _0380732C ; =0x04000180
	mov r0, #0
	strh r0, [r1]
_038072FC:
	ldrh r0, [r1]
	cmp r0, #1
	beq _038072FC
	ldr r3, _03807330 ; =0x027FFE00
	ldr ip, [r3, #0x34]
	mov lr, ip
	mov r0, #0
	mov r1, #0
	mov r2, #0
	mov r3, #0
	bx ip
	.align 2, 0
_03807328: .word 0x0380FFFC
_0380732C: .word 0x04000180
_03807330: .word 0x027FFE00
	arm_func_end OSi_DoBoot
