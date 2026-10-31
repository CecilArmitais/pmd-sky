	.include "asm/macros.inc"
	.include "asm/include/main_frag_NVRAM_WriteEnable.inc"

	.text

	arm_func_start NVRAM_WriteEnable
NVRAM_WriteEnable: ; 0x027F54A4
	ldr r2, _027F54DC ; =0x040001C0
_027F54A8:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _027F54A8
	ldr r0, _027F54E0 ; =0x040001C2
	mov r1, #0x8100
	strh r1, [r2]
	mov r1, #6
	strh r1, [r0]
	sub r1, r0, #2
_027F54CC:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _027F54CC
	bx lr
	.align 2, 0
_027F54DC: .word 0x040001C0
_027F54E0: .word 0x040001C2
	arm_func_end NVRAM_WriteEnable

	arm_func_start sub_027F54E4
sub_027F54E4: ; 0x027F54E4
	ldr r1, _027F5504 ; =0x040001C2
	and r0, r0, #0xff
	strh r0, [r1]
	sub r1, r1, #2
_027F54F4:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _027F54F4
	bx lr
	.align 2, 0
_027F5504: .word 0x040001C2
	arm_func_end sub_027F54E4

	arm_func_start NVRAM_WriteDisable
NVRAM_WriteDisable: ; 0x027F5508
	ldr r2, _027F5540 ; =0x040001C0
_027F550C:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _027F550C
	ldr r0, _027F5544 ; =0x040001C2
	mov r1, #0x8100
	strh r1, [r2]
	mov r1, #4
	strh r1, [r0]
	sub r1, r0, #2
_027F5530:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _027F5530
	bx lr
	.align 2, 0
_027F5540: .word 0x040001C0
_027F5544: .word 0x040001C2
	arm_func_end NVRAM_WriteDisable

	arm_func_start NVRAM_ReadStatusRegister
NVRAM_ReadStatusRegister: ; 0x027F5548
	ldr r3, _027F55B0 ; =0x040001C0
_027F554C:
	ldrh r1, [r3]
	tst r1, #0x80
	bne _027F554C
	ldr r1, _027F55B4 ; =0x040001C2
	mov r2, #0x8900
	strh r2, [r3]
	mov r2, #5
	strh r2, [r1]
	sub r3, r1, #2
_027F5570:
	ldrh r1, [r3]
	tst r1, #0x80
	bne _027F5570
	ldr r1, _027F55B4 ; =0x040001C2
	mov r2, #0x8100
	strh r2, [r3]
	mov r2, #0
	strh r2, [r1]
	sub r2, r1, #2
_027F5594:
	ldrh r1, [r2]
	tst r1, #0x80
	bne _027F5594
	ldr r1, _027F55B4 ; =0x040001C2
	ldrh r1, [r1]
	strb r1, [r0]
	bx lr
	.align 2, 0
_027F55B0: .word 0x040001C0
_027F55B4: .word 0x040001C2
	arm_func_end NVRAM_ReadStatusRegister

	arm_func_start NVRAM_ReadDataBytes
NVRAM_ReadDataBytes: ; 0x027F55B8
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r5, r2
	cmp r1, #1
	blo _027F56A8
	and r2, r0, #0xff00
	mov r2, r2, lsr #8
	and r3, r0, #0xff0000
	strh r2, [sp, #2]
	mov r3, r3, lsr #0x10
	and r0, r0, #0xff
	ldr r2, _027F56B4 ; =0x040001C0
	strh r3, [sp]
	strh r0, [sp, #4]
_027F55F0:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _027F55F0
	ldr r4, _027F56B8 ; =0x040001C2
	mov r0, #0x8900
	strh r0, [r2]
	mov r0, #3
	strh r0, [r4]
	mov ip, #0
	add r2, sp, #0
	sub r3, r4, #2
_027F561C:
	ldrh r0, [r3]
	tst r0, #0x80
	bne _027F561C
	mov r0, ip, lsl #1
	ldrh r0, [r2, r0]
	add ip, ip, #1
	and r0, r0, #0xff
	strh r0, [r4]
	cmp ip, #3
	blt _027F561C
	ldr r2, _027F56B4 ; =0x040001C0
_027F5648:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _027F5648
	mov r4, #0
	ldr r2, _027F56B4 ; =0x040001C0
	sub r0, r1, #1
	mov r3, r4
	b _027F5684
_027F5668:
	strh r3, [r2, #2]
_027F566C:
	ldrh r1, [r2]
	tst r1, #0x80
	bne _027F566C
	ldrh r1, [r2, #2]
	strb r1, [r5, r4]
	add r4, r4, #1
_027F5684:
	cmp r4, r0
	blo _027F5668
	ldr r0, _027F56B4 ; =0x040001C0
	mov r1, #0x8100
	strh r1, [r0]
	bl sub_027F56BC
	ldr r0, _027F56B8 ; =0x040001C2
	ldrh r0, [r0]
	strb r0, [r5, r4]
_027F56A8:
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F56B4: .word 0x040001C0
_027F56B8: .word 0x040001C2
	arm_func_end NVRAM_ReadDataBytes

	arm_func_start sub_027F56BC
sub_027F56BC: ; 0x027F56BC
	ldr r0, _027F56DC ; =0x040001C2
	mov r1, #0
	strh r1, [r0]
	sub r1, r0, #2
_027F56CC:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _027F56CC
	bx lr
	.align 2, 0
_027F56DC: .word 0x040001C2
	arm_func_end sub_027F56BC

	arm_func_start NVRAM_ReadDataBytesAtHigherSpeed
NVRAM_ReadDataBytesAtHigherSpeed: ; 0x027F56E0
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r5, r2
	cmp r1, #1
	blo _027F57EC
	and r2, r0, #0xff00
	mov r2, r2, lsr #8
	and r3, r0, #0xff0000
	strh r2, [sp, #2]
	mov r3, r3, lsr #0x10
	and r0, r0, #0xff
	ldr r2, _027F57F8 ; =0x040001C0
	strh r3, [sp]
	strh r0, [sp, #4]
_027F5718:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _027F5718
	ldr r4, _027F57FC ; =0x040001C2
	mov r0, #0x8900
	strh r0, [r2]
	mov r0, #0xb
	strh r0, [r4]
	mov ip, #0
	add r2, sp, #0
	sub r3, r4, #2
_027F5744:
	ldrh r0, [r3]
	tst r0, #0x80
	bne _027F5744
	mov r0, ip, lsl #1
	ldrh r0, [r2, r0]
	add ip, ip, #1
	and r0, r0, #0xff
	strh r0, [r4]
	cmp ip, #3
	blt _027F5744
	ldr r2, _027F57F8 ; =0x040001C0
_027F5770:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _027F5770
	ldr r0, _027F57FC ; =0x040001C2
	mov r2, #0
	strh r2, [r0]
	sub r2, r0, #2
_027F578C:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _027F578C
	mov r4, #0
	ldr r2, _027F57F8 ; =0x040001C0
	sub r0, r1, #1
	mov r3, r4
	b _027F57C8
_027F57AC:
	strh r3, [r2, #2]
_027F57B0:
	ldrh r1, [r2]
	tst r1, #0x80
	bne _027F57B0
	ldrh r1, [r2, #2]
	strb r1, [r5, r4]
	add r4, r4, #1
_027F57C8:
	cmp r4, r0
	blo _027F57AC
	ldr r0, _027F57F8 ; =0x040001C0
	mov r1, #0x8100
	strh r1, [r0]
	bl sub_027F56BC
	ldr r0, _027F57FC ; =0x040001C2
	ldrh r0, [r0]
	strb r0, [r5, r4]
_027F57EC:
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F57F8: .word 0x040001C0
_027F57FC: .word 0x040001C2
	arm_func_end NVRAM_ReadDataBytesAtHigherSpeed

	arm_func_start NVRAM_PageWrite
NVRAM_PageWrite: ; 0x027F5800
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	cmp r1, #1
	blo _027F58F8
	add r3, r0, r1
	sub r3, r3, #1
	mov r3, r3, lsr #8
	cmp r3, r0, lsr #8
	and r3, r0, #0xff00
	mov r3, r3, lsr #8
	andhi r1, r0, #0xff
	and ip, r0, #0xff0000
	strh r3, [sp, #2]
	rsbhi r1, r1, #0x100
	mov ip, ip, lsr #0x10
	and r0, r0, #0xff
	movhi r1, r1, lsl #0x10
	ldr r3, _027F5904 ; =0x040001C0
	strh ip, [sp]
	strh r0, [sp, #4]
	movhi r1, r1, lsr #0x10
_027F5854:
	ldrh r0, [r3]
	tst r0, #0x80
	bne _027F5854
	ldr lr, _027F5908 ; =0x040001C2
	mov r0, #0x8900
	strh r0, [r3]
	mov r0, #0xa
	strh r0, [lr]
	mov r4, #0
	add r3, sp, #0
	sub ip, lr, #2
_027F5880:
	ldrh r0, [ip]
	tst r0, #0x80
	bne _027F5880
	mov r0, r4, lsl #1
	ldrh r0, [r3, r0]
	add r4, r4, #1
	and r0, r0, #0xff
	strh r0, [lr]
	cmp r4, #3
	blt _027F5880
	sub r3, r1, #1
	ldr r1, _027F5904 ; =0x040001C0
	mov r4, #0
	b _027F58D0
_027F58B8:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _027F58B8
	ldrb r0, [r2, r4]
	add r4, r4, #1
	strh r0, [r1, #2]
_027F58D0:
	cmp r4, r3
	blt _027F58B8
	ldr r1, _027F5904 ; =0x040001C0
_027F58DC:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _027F58DC
	mov r0, #0x8100
	strh r0, [r1]
	ldrb r0, [r2, r4]
	bl sub_027F54E4
_027F58F8:
	add sp, sp, #8
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027F5904: .word 0x040001C0
_027F5908: .word 0x040001C2
	arm_func_end NVRAM_PageWrite

	arm_func_start NVRAM_PageProgram
NVRAM_PageProgram: ; 0x027F590C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	cmp r1, #1
	blo _027F5A04
	add r3, r0, r1
	sub r3, r3, #1
	mov r3, r3, lsr #8
	cmp r3, r0, lsr #8
	and r3, r0, #0xff00
	mov r3, r3, lsr #8
	andhi r1, r0, #0xff
	and ip, r0, #0xff0000
	strh r3, [sp, #2]
	rsbhi r1, r1, #0x100
	mov ip, ip, lsr #0x10
	and r0, r0, #0xff
	movhi r1, r1, lsl #0x10
	ldr r3, _027F5A10 ; =0x040001C0
	strh ip, [sp]
	strh r0, [sp, #4]
	movhi r1, r1, lsr #0x10
_027F5960:
	ldrh r0, [r3]
	tst r0, #0x80
	bne _027F5960
	ldr lr, _027F5A14 ; =0x040001C2
	mov r0, #0x8900
	strh r0, [r3]
	mov r0, #2
	strh r0, [lr]
	mov r4, #0
	add r3, sp, #0
	sub ip, lr, #2
_027F598C:
	ldrh r0, [ip]
	tst r0, #0x80
	bne _027F598C
	mov r0, r4, lsl #1
	ldrh r0, [r3, r0]
	add r4, r4, #1
	and r0, r0, #0xff
	strh r0, [lr]
	cmp r4, #3
	blt _027F598C
	sub r3, r1, #1
	ldr r1, _027F5A10 ; =0x040001C0
	mov r4, #0
	b _027F59DC
_027F59C4:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _027F59C4
	ldrb r0, [r2, r4]
	add r4, r4, #1
	strh r0, [r1, #2]
_027F59DC:
	cmp r4, r3
	blt _027F59C4
	ldr r1, _027F5A10 ; =0x040001C0
_027F59E8:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _027F59E8
	mov r0, #0x8100
	strh r0, [r1]
	ldrb r0, [r2, r4]
	bl sub_027F54E4
_027F5A04:
	add sp, sp, #8
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027F5A10: .word 0x040001C0
_027F5A14: .word 0x040001C2
	arm_func_end NVRAM_PageProgram

	arm_func_start NVRAM_PageErase
NVRAM_PageErase: ; 0x027F5A18
	stmdb sp!, {r3, r4, r5, lr}
	and r1, r0, #0xff0000
	mov r1, r1, lsr #0x10
	and r2, r0, #0xff00
	mov r2, r2, lsl #8
	ldr r3, _027F5A98 ; =0x040001C0
	mov r1, r1, lsl #0x10
	and r5, r0, #0xff
	mov r0, r1, lsr #0x10
	mov r4, r2, lsr #0x10
_027F5A40:
	ldrh r1, [r3]
	tst r1, #0x80
	bne _027F5A40
	ldr r1, _027F5A9C ; =0x040001C2
	mov r2, #0x8900
	strh r2, [r3]
	mov r2, #0xdb
	strh r2, [r1]
	sub r2, r1, #2
_027F5A64:
	ldrh r1, [r2]
	tst r1, #0x80
	bne _027F5A64
	bl sub_027F54E4
	mov r0, r4
	bl sub_027F54E4
	ldr r1, _027F5A98 ; =0x040001C0
	mov r2, #0x8100
	mov r0, r5
	strh r2, [r1]
	bl sub_027F54E4
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F5A98: .word 0x040001C0
_027F5A9C: .word 0x040001C2
	arm_func_end NVRAM_PageErase

	arm_func_start NVRAM_SectorErase
NVRAM_SectorErase: ; 0x027F5AA0
	stmdb sp!, {r3, r4, r5, lr}
	and r1, r0, #0xff0000
	mov r1, r1, lsr #0x10
	and r2, r0, #0xff00
	mov r2, r2, lsl #8
	ldr r3, _027F5B20 ; =0x040001C0
	mov r1, r1, lsl #0x10
	and r5, r0, #0xff
	mov r0, r1, lsr #0x10
	mov r4, r2, lsr #0x10
_027F5AC8:
	ldrh r1, [r3]
	tst r1, #0x80
	bne _027F5AC8
	ldr r1, _027F5B24 ; =0x040001C2
	mov r2, #0x8900
	strh r2, [r3]
	mov r2, #0xd8
	strh r2, [r1]
	sub r2, r1, #2
_027F5AEC:
	ldrh r1, [r2]
	tst r1, #0x80
	bne _027F5AEC
	bl sub_027F54E4
	mov r0, r4
	bl sub_027F54E4
	ldr r1, _027F5B20 ; =0x040001C0
	mov r2, #0x8100
	mov r0, r5
	strh r2, [r1]
	bl sub_027F54E4
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027F5B20: .word 0x040001C0
_027F5B24: .word 0x040001C2
	arm_func_end NVRAM_SectorErase

	arm_func_start NVRAM_DeepPowerDown
NVRAM_DeepPowerDown: ; 0x027F5B28
	ldr r2, _027F5B60 ; =0x040001C0
_027F5B2C:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _027F5B2C
	ldr r0, _027F5B64 ; =0x040001C2
	mov r1, #0x8100
	strh r1, [r2]
	mov r1, #0xb9
	strh r1, [r0]
	sub r1, r0, #2
_027F5B50:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _027F5B50
	bx lr
	.align 2, 0
_027F5B60: .word 0x040001C0
_027F5B64: .word 0x040001C2
	arm_func_end NVRAM_DeepPowerDown

	arm_func_start NVRAM_ReleaseFromDeepPowerDown
NVRAM_ReleaseFromDeepPowerDown: ; 0x027F5B68
	ldr r2, _027F5BA0 ; =0x040001C0
_027F5B6C:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _027F5B6C
	ldr r0, _027F5BA4 ; =0x040001C2
	mov r1, #0x8100
	strh r1, [r2]
	mov r1, #0xab
	strh r1, [r0]
	sub r1, r0, #2
_027F5B90:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _027F5B90
	bx lr
	.align 2, 0
_027F5BA0: .word 0x040001C0
_027F5BA4: .word 0x040001C2
	arm_func_end NVRAM_ReleaseFromDeepPowerDown

	arm_func_start NVRAM_ChipErase
NVRAM_ChipErase: ; 0x027F5BA8
	ldr r2, _027F5BE0 ; =0x040001C0
_027F5BAC:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _027F5BAC
	ldr r0, _027F5BE4 ; =0x040001C2
	mov r1, #0x8100
	strh r1, [r2]
	mov r1, #0xc7
	strh r1, [r0]
	sub r1, r0, #2
_027F5BD0:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _027F5BD0
	bx lr
	.align 2, 0
_027F5BE0: .word 0x040001C0
_027F5BE4: .word 0x040001C2
	arm_func_end NVRAM_ChipErase

	arm_func_start NVRAM_ReadSiliconId
NVRAM_ReadSiliconId: ; 0x027F5BE8
	stmdb sp!, {r3, lr}
	ldr r3, _027F5C7C ; =0x040001C0
_027F5BF0:
	ldrh r1, [r3]
	tst r1, #0x80
	bne _027F5BF0
	ldr r1, _027F5C80 ; =0x040001C2
	mov r2, #0x8900
	strh r2, [r3]
	mov r2, #0x9f
	strh r2, [r1]
	sub r2, r1, #2
_027F5C14:
	ldrh r1, [r2]
	tst r1, #0x80
	bne _027F5C14
	ldr r1, _027F5C80 ; =0x040001C2
	mov r2, #0
	strh r2, [r1]
	sub lr, r1, #2
_027F5C30:
	ldrh r1, [lr]
	tst r1, #0x80
	bne _027F5C30
	ldr ip, _027F5C80 ; =0x040001C2
	mov r2, #0x8100
	ldrh r3, [ip]
	mov r1, #0
	strb r3, [r0]
	strh r2, [lr]
	strh r1, [ip]
	sub r2, ip, #2
_027F5C5C:
	ldrh r1, [r2]
	tst r1, #0x80
	bne _027F5C5C
	ldr r1, _027F5C80 ; =0x040001C2
	ldrh r1, [r1]
	strb r1, [r0, #1]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027F5C7C: .word 0x040001C0
_027F5C80: .word 0x040001C2
	arm_func_end NVRAM_ReadSiliconId

	arm_func_start NVRAM_SoftwareReset
NVRAM_SoftwareReset: ; 0x027F5C84
	ldr r2, _027F5CBC ; =0x040001C0
_027F5C88:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _027F5C88
	ldr r0, _027F5CC0 ; =0x040001C2
	mov r1, #0x8100
	strh r1, [r2]
	mov r1, #0xff
	strh r1, [r0]
	sub r1, r0, #2
_027F5CAC:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _027F5CAC
	bx lr
	.align 2, 0
_027F5CBC: .word 0x040001C0
_027F5CC0: .word 0x040001C2
	arm_func_end NVRAM_SoftwareReset

	arm_func_start RTC_Init
RTC_Init: ; 0x027F5CC4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0xc
	ldr r1, _027F5F00 ; =_027F8E28
	mov r8, r0
	ldrh r0, [r1]
	cmp r0, #0
	bne _027F5EF4
	mov r2, #1
	strh r2, [r1]
	add r0, sp, #8
	str r2, [r1, #0x1d8]
	bl RTC_ReadStatus1
	add r0, sp, #0xa
	bl RTC_ReadStatus2
	ldrh r0, [sp, #8]
	mov r1, r0, lsl #0x18
	movs r1, r1, lsr #0x1f
	bne _027F5D28
	mov r0, r0, lsl #0x19
	movs r0, r0, lsr #0x1f
	bne _027F5D28
	ldrh r0, [sp, #0xa]
	mov r0, r0, lsl #0x18
	movs r0, r0, lsr #0x1f
	beq _027F5D40
_027F5D28:
	ldrh r1, [sp, #8]
	add r0, sp, #8
	bic r1, r1, #1
	orr r1, r1, #1
	strh r1, [sp, #8]
	bl RTC_WriteStatus1
_027F5D40:
	ldrh r0, [sp, #8]
	mov r1, r0, lsl #0x1b
	movs r1, r1, lsr #0x1f
	bne _027F5D5C
	mov r0, r0, lsl #0x1a
	movs r0, r0, lsr #0x1f
	beq _027F5D7C
_027F5D5C:
	ldrh r1, [sp, #0xa]
	add r0, sp, #0xa
	bic r1, r1, #0xf
	strh r1, [sp, #0xa]
	ldrh r1, [sp, #0xa]
	bic r1, r1, #0x40
	strh r1, [sp, #0xa]
	bl RTC_WriteStatus2
_027F5D7C:
	ldr r0, _027F5F04 ; =0x027FFDE8
	bl RTC_ReadDateTime
	ldr r0, _027F5F04 ; =0x027FFDE8
	ldr r0, [r0]
	mov r0, r0, lsl #0xa
	mov r0, r0, lsr #0x1a
	bl RtcBCD2HEX
	ldr r1, _027F5F04 ; =0x027FFDE8
	mov r5, r0
	ldr r0, [r1]
	mov r0, r0, lsl #0x13
	mov r0, r0, lsr #0x1b
	bl RtcBCD2HEX
	ldr r1, _027F5F04 ; =0x027FFDE8
	mov r6, r0
	ldr r0, [r1]
	mov r0, r0, lsl #0x18
	mov r0, r0, lsr #0x18
	bl RtcBCD2HEX
	sub r1, r6, #1
	cmp r1, #1
	add r7, r0, #0x7d0
	subls r7, r7, #1
	mov r0, r7
	mov r1, #0x190
	addls r6, r6, #0xc
	bl _u32_div_f
	mov r4, r0
	mov r0, r7
	mov r1, #0x64
	bl _u32_div_f
	mov r1, #0xd
	mul r1, r6, r1
	mov r6, r0
	add r0, r1, #8
	mov r1, #5
	bl _u32_div_f
	add r1, r7, r7, lsr #2
	sub r1, r1, r6
	add r1, r4, r1
	add r0, r1, r0
	add r0, r5, r0
	mov r1, #7
	bl _u32_div_f
	ldr r0, _027F5F04 ; =0x027FFDE8
	ldr r2, [r0]
	mov r3, r2, lsl #5
	mov r3, r3, lsr #0x1d
	cmp r3, r1
	beq _027F5E58
	bic r2, r2, #0x7000000
	mov r1, r1, lsl #0x1d
	orr r1, r2, r1, lsr #5
	str r1, [r0]
	bl RTC_WriteDateTime
_027F5E58:
	mov r0, #1
	bl RTC_SetHourFormat
	ldr r0, _027F5F00 ; =_027F8E28
	mov r1, #0
	str r1, [r0, #0x1d8]
	bl sub_037FE2B4
	ldr r1, _027F5F08 ; =RtcPxiCallback
	mov r0, #5
	bl PXI_SetFifoRecvCallback
	ldr r0, _027F5F0C ; =_027F8E2C
	ldr r1, _027F5F10 ; =_027F8E4C
	mov r2, #4
	bl OS_InitMessageQueue
	mov r0, #0x100
	stmia sp, {r0, r8}
	ldr r0, _027F5F14 ; =_027F8E5C
	ldr r1, _027F5F18 ; =RtcThread
	ldr r3, _027F5F1C ; =_027F9000
	mov r2, #0
	bl OS_CreateThread
	ldr r0, _027F5F14 ; =_027F8E5C
	bl OS_WakeupThreadDirect
	mov r0, #0x8000
	bl sub_037FE5A8
	mov r0, #0x40
	mov r1, #0
	bl EXIi_SetBitRcnt0L
	mov r0, #0x100
	mov r1, r0
	bl EXIi_SetBitRcnt0L
	bl OS_DisableInterrupts
	mov r4, r0
	ldr r1, _027F5F20 ; =RtcAlarmIntr
	mov r0, #0x80
	bl OS_SetIrqFunction
	mov r0, #0x80
	bl OS_EnableIrqMask
	mov r0, r4
	bl OS_RestoreInterrupts
_027F5EF4:
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_027F5F00: .word _027F8E28
_027F5F04: .word 0x027FFDE8
_027F5F08: .word RtcPxiCallback
_027F5F0C: .word _027F8E2C
_027F5F10: .word _027F8E4C
_027F5F14: .word _027F8E5C
_027F5F18: .word RtcThread
_027F5F1C: .word _027F9000
_027F5F20: .word RtcAlarmIntr
	arm_func_end RTC_Init

	arm_func_start RtcPxiCallback
RtcPxiCallback: ; 0x027F5F24
	stmdb sp!, {r4, lr}
	cmp r2, #0
	bne _027F6054
	and r0, r1, #0x7f00
	mov r0, r0, lsl #8
	mov r4, r0, lsr #0x10
	cmp r4, #0x29
	addls pc, pc, r4, lsl #2
	b _027F6048
_027F5F48: ; jump table
	b _027F5FF0 ; case 0
	b _027F5FF0 ; case 1
	b _027F6048 ; case 2
	b _027F6048 ; case 3
	b _027F6048 ; case 4
	b _027F6048 ; case 5
	b _027F6048 ; case 6
	b _027F6048 ; case 7
	b _027F6048 ; case 8
	b _027F6048 ; case 9
	b _027F6048 ; case 10
	b _027F6048 ; case 11
	b _027F6048 ; case 12
	b _027F6048 ; case 13
	b _027F6048 ; case 14
	b _027F6048 ; case 15
	b _027F5FF0 ; case 16
	b _027F5FF0 ; case 17
	b _027F5FF0 ; case 18
	b _027F5FF0 ; case 19
	b _027F5FF0 ; case 20
	b _027F5FF0 ; case 21
	b _027F5FF0 ; case 22
	b _027F5FF0 ; case 23
	b _027F5FF0 ; case 24
	b _027F5FF0 ; case 25
	b _027F6048 ; case 26
	b _027F6048 ; case 27
	b _027F6048 ; case 28
	b _027F6048 ; case 29
	b _027F6048 ; case 30
	b _027F6048 ; case 31
	b _027F6048 ; case 32
	b _027F6048 ; case 33
	b _027F6048 ; case 34
	b _027F5FF0 ; case 35
	b _027F5FF0 ; case 36
	b _027F5FF0 ; case 37
	b _027F5FF0 ; case 38
	b _027F5FF0 ; case 39
	b _027F5FF0 ; case 40
	b _027F5FF0 ; case 41
_027F5FF0:
	ldr r0, _027F605C ; =_027F8E28
	ldr r1, [r0, #0x1d8]
	cmp r1, #0
	beq _027F6010
	mov r0, r4
	mov r1, #3
	bl RtcReturnResult
	b _027F6054
_027F6010:
	ldr r3, _027F6060 ; =_027F8F28
	mov r1, #1
	str r1, [r0, #0x1d8]
	mov r1, #0
	ldr r0, _027F6064 ; =_027F8E2C
	mov r2, r1
	strh r4, [r3, #0xdc]
	bl OS_SendMessage
	cmp r0, #0
	bne _027F6054
	mov r0, r4
	mov r1, #4
	bl RtcReturnResult
	b _027F6054
_027F6048:
	mov r0, r4
	mov r1, #1
	bl RtcReturnResult
_027F6054:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027F605C: .word _027F8E28
_027F6060: .word _027F8F28
_027F6064: .word _027F8E2C
	arm_func_end RtcPxiCallback
