	.include "asm/macros.inc"
	.include "asm/include/wram_frag_sub_03805B10.inc"

	.text

	arm_func_start sub_03805B10
sub_03805B10: ; 0x03805B10
	stmdb sp!, {r4, lr}
	ldr r2, _03805C1C ; =0x040001C0
_03805B18:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _03805B18
	ldr r1, _03805C20 ; =0x00008A01
	ldr r0, _03805C24 ; =0x040001C2
	strh r1, [r2]
	mov r1, #0xec
	strh r1, [r0]
	sub r1, r0, #2
_03805B3C:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _03805B3C
	bl SPI_DummyWaitReceive
	ldr r2, _03805C28 ; =0x00008201
	ldr r1, _03805C1C ; =0x040001C0
	mov r4, r0, lsl #0x18
	strh r2, [r1]
	bl SPI_DummyWaitReceive
	ldr r2, _03805C2C ; =_0380B238
	ldr r1, _03805C30 ; =0x00007F80
	orr r0, r0, r4, lsr #16
	and r1, r0, r1
	ldr r0, [r2, #0x10]
	mov r1, r1, lsl #9
	add r3, r0, r1, lsr #16
	str r3, [r2, #0x10]
	ldr r0, [r2, #0xc]
	add r0, r0, #1
	str r0, [r2, #0xc]
	cmp r0, #0x1000
	blo _03805BEC
	ldrsb r4, [r2]
	mov r0, r3, lsr #0xc
	sub r0, r0, #0x80
	mov r0, r0, lsl #0x18
	cmp r4, r0, asr #24
	mov r0, r0, asr #0x18
	cmplt r4, #0xc
	addlt r0, r4, #1
	strltb r0, [r2]
	blt _03805BDC
	cmp r0, r4
	bge _03805BDC
	mvn r0, #0xb
	cmp r4, r0
	ldrgt r0, _03805C2C ; =_0380B238
	ldrgtsb r2, [r0]
	subgt r2, r2, #1
	strgtb r2, [r0]
_03805BDC:
	ldr r0, _03805C2C ; =_0380B238
	mov r2, #0
	str r2, [r0, #0xc]
	str r2, [r0, #0x10]
_03805BEC:
	ldr r0, _03805C2C ; =_0380B238
	ldrsb r0, [r0]
	rsb r0, r0, r1, lsr #16
	cmp r0, #0xff
	movgt r0, #0xff
	bgt _03805C0C
	cmp r0, #0
	movlt r0, #0
_03805C0C:
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_03805C1C: .word 0x040001C0
_03805C20: .word 0x00008A01
_03805C24: .word 0x040001C2
_03805C28: .word 0x00008201
_03805C2C: .word _0380B238
_03805C30: .word 0x00007F80
	arm_func_end sub_03805B10

	arm_func_start SPI_DummyWaitReceive
SPI_DummyWaitReceive: ; 0x03805C34
	ldr r0, _03805C60 ; =0x040001C2
	mov r1, #0
	strh r1, [r0]
	sub r1, r0, #2
_03805C44:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _03805C44
	ldr r0, _03805C60 ; =0x040001C2
	ldrh r0, [r0]
	and r0, r0, #0xff
	bx lr
	.align 2, 0
_03805C60: .word 0x040001C2
	arm_func_end SPI_DummyWaitReceive

	arm_func_start sub_03805C64
sub_03805C64: ; 0x03805C64
	stmdb sp!, {r4, lr}
	ldr r2, _03805D7C ; =0x040001C0
_03805C6C:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _03805C6C
	ldr r1, _03805D80 ; =0x00008A01
	ldr r0, _03805D84 ; =0x040001C2
	strh r1, [r2]
	mov r1, #0xe4
	strh r1, [r0]
	sub r1, r0, #2
_03805C90:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _03805C90
	bl SPI_DummyWaitReceive
	ldr r2, _03805D88 ; =0x00008201
	ldr r1, _03805D7C ; =0x040001C0
	mov r4, r0, lsl #0x18
	strh r2, [r1]
	bl SPI_DummyWaitReceive
	ldr r3, _03805D8C ; =_0380B238
	ldr r1, _03805D90 ; =0x00007FF8
	orr r0, r0, r4, lsr #16
	and r2, r0, r1
	ldr r0, [r3, #4]
	mov r2, r2, lsl #0x11
	add r4, r0, r2, lsr #16
	str r4, [r3, #4]
	ldr r0, [r3, #8]
	add r0, r0, #1
	str r0, [r3, #8]
	cmp r0, #0x100
	blo _03805D48
	mov r0, r1, lsl #1
	and r0, r0, r4, lsr #8
	ldrsh r4, [r3, #2]
	sub r0, r0, #0x8000
	mov r0, r0, lsl #0x10
	cmp r4, r0, asr #16
	mov r1, r0, asr #0x10
	cmplt r4, #0xc00
	addlt r0, r4, #0x10
	strlth r0, [r3, #2]
	blt _03805D38
	cmp r1, r4
	bge _03805D38
	mov r0, #0xc00
	rsb r0, r0, #0
	cmp r4, r0
	ldrgt r0, _03805D8C ; =_0380B238
	ldrgtsh r1, [r0, #2]
	subgt r1, r1, #0x10
	strgth r1, [r0, #2]
_03805D38:
	ldr r0, _03805D8C ; =_0380B238
	mov r1, #0
	str r1, [r0, #8]
	str r1, [r0, #4]
_03805D48:
	ldr r1, _03805D8C ; =_0380B238
	ldr r0, _03805D94 ; =0x0000FFF0
	ldrsh r1, [r1, #2]
	rsb r1, r1, r2, lsr #16
	cmp r1, r0
	movgt r1, r0
	bgt _03805D6C
	cmp r1, #0
	movlt r1, #0
_03805D6C:
	mov r0, r1, lsl #0x10
	mov r0, r0, lsr #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_03805D7C: .word 0x040001C0
_03805D80: .word 0x00008A01
_03805D84: .word 0x040001C2
_03805D88: .word 0x00008201
_03805D8C: .word _0380B238
_03805D90: .word 0x00007FF8
_03805D94: .word 0x0000FFF0
	arm_func_end sub_03805C64
