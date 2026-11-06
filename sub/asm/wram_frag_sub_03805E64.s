	.include "asm/macros.inc"
	.include "asm/include/wram_frag_sub_03805E64.inc"

	.text

	arm_func_start sub_03805E64
sub_03805E64: ; 0x03805E64
	mov ip, #0x4000000
	add r1, ip, #0x208
	ldrh r0, [r1]
	tst r0, r0
	beq _03805E7C
	b _03805E80
_03805E7C:
	bx lr
_03805E80:
	ldr r3, [ip, #0x210]
	ldr r1, [ip, #0x214]
	ands r2, r1, r3
	beq _03805E94
	b _03805E98
_03805E94:
	bx lr
_03805E98:
	ldr r0, _03806080 ; =0x01DF3FFF
	tst r2, r0
	beq _03805EA8
	b _03805EAC
_03805EA8:
	str r2, [ip, #0x214]
_03805EAC:
	beq _03805EB4
	b _03805EB8
_03805EB4:
	bx lr
_03805EB8:
	stmdb sp!, {lr}
	mrs r0, spsr
	stmdb sp!, {r0}
	stmdb sp, {sp, lr} ^
	sub sp, sp, #8
	mov r0, #0x9f
	msr cpsr_c, r0
	ldr r1, _03806084 ; =OSi_ThreadInfo
	ldrh r0, [r1, #2]
	add r0, r0, #1
	strh r0, [r1, #2]
	ldr r1, _03806088 ; =_0380B24C
	cmp r0, #1
	beq _03805EF4
	b _03805EF8
_03805EF4:
	mov r0, sp
_03805EF8:
	beq _03805F00
	b _03805F04
_03805F00:
	ldr sp, [r1, #4]
_03805F04:
	beq _03805F0C
	b _03805F10
_03805F0C:
	str r0, [r1, #4]
_03805F10:
	stmdb sp!, {r3}
	ldr r1, _0380608C ; =_03807210
	ldr r0, [r1]
	tst r0, r2
	bne _03805F28
	b _03805F2C
_03805F28:
	str r0, [ip, #0x214]
_03805F2C:
	bne _03805F34
	b _03805F38
_03805F34:
	ldr r0, [r1, #4]
_03805F38:
	bne _03805F40
	b _03805F44
_03805F40:
	ldr r3, _03806090 ; =OS_IRQTable
_03805F44:
	bne _03805F4C
	b _03805F50
_03805F4C:
	ldr r0, [r3, r0, lsl #2]
_03805F50:
	bne _03805FC0
	mov r3, #1
_03805F58:
	ldr r0, [r1, r3, lsl #3]
	tst r0, r2
	beq _03805F68
	b _03805F6C
_03805F68:
	add r3, r3, #1
_03805F6C:
	beq _03805F58
	str r0, [ip, #0x214]
	add r0, r1, r3, lsl #3
	ldr r2, [r0, #4]
	ldr r3, _03806090 ; =OS_IRQTable
	ldr r0, [r3, r2, lsl #2]
	ldr r2, _03806084 ; =OSi_ThreadInfo
	ldrh r3, [r2, #2]
	cmp r3, #1
	beq _03805F98
	b _03805F9C
_03805F98:
	ldr r2, [r1]
_03805F9C:
	beq _03805FA4
	b _03805FA8
_03805FA4:
	str r2, [ip, #0x210]
_03805FA8:
	beq _03805FB0
	b _03805FB4
_03805FB0:
	mov r2, #0x1f
_03805FB4:
	beq _03805FBC
	b _03805FC0
_03805FBC:
	msr cpsr_c, r2
_03805FC0:
	ldr r1, [ip, #0x210]
	stmdb sp!, {r1}
	add lr, pc, #0x0 ; =sub_03805FD0
	bx r0
	arm_func_end sub_03805E64

	arm_func_start sub_03805FD0
sub_03805FD0: ; 0x03805FD0
	mov r0, #0x9f
	msr cpsr_c, r0
	mov ip, #0x4000000
	ldmia sp!, {r0}
	ldr r1, [ip, #0x210]
	eor r2, r0, r1
	and r1, r2, r1
	and r0, r2, r0
	ldmia sp!, {r3}
	orr r3, r3, r1
	bic r3, r3, r0
	str r3, [ip, #0x210]
	ldr r2, _03806084 ; =OSi_ThreadInfo
	ldr r3, _03806088 ; =_0380B24C
	ldrh r0, [r2, #2]
	subs r1, r0, #1
	strh r1, [r2, #2]
	beq _0380601C
	b _03806020
_0380601C:
	mov r0, sp
_03806020:
	beq _03806028
	b _0380602C
_03806028:
	ldr sp, [r3, #4]
_0380602C:
	beq _03806034
	b _03806038
_03806034:
	str r0, [r3, #4]
_03806038:
	mov r0, #0x92
	msr cpsr_c, r0
	ldmia sp, {sp, lr} ^
	mov r0, r0
	add sp, sp, #8
	ldmia sp!, {r0}
	msr spsr_fc, r0
	tst r1, r1
	beq _03806060
	b _03806064
_03806060:
	ldr r0, _03806094 ; =OS_IrqHandler_ThreadSwitch
_03806064:
	beq _0380606C
	b _03806070
_0380606C:
	add lr, pc, #0x0 ; =0x0200E25C
_03806070:
	beq _03806078
	b _0380607C
_03806078:
	bx r0
_0380607C:
	ldmia sp!, {pc}
	.align 2, 0
_03806080: .word 0x01DF3FFF
_03806084: .word OSi_ThreadInfo
_03806088: .word _0380B24C
_0380608C: .word _03807210
_03806090: .word OS_IRQTable
	arm_func_end sub_03805FD0
_03806094: .word OS_IrqHandler_ThreadSwitch
