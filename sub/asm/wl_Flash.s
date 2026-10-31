	.include "asm/macros.inc"
	.include "asm/include/wl_Flash.inc"

	.text

	arm_func_start FLASH_VerifyCheckSum
FLASH_VerifyCheckSum: ; 0x027F4D2C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _027F4DC8 ; =0x0380FFF4
	mov r4, r0
	ldr r0, [r1]
	ldr r1, [r0, #0x318]
	ldrh r6, [r1, #2]
	cmp r6, #0xa4
	blo _027F4D58
	ldr r0, _027F4DCC ; =0x000001D6
	cmp r6, r0
	bls _027F4D60
_027F4D58:
	mov r0, #2
	b _027F4DC0
_027F4D60:
	add r7, r1, #2
	mov r5, #0
	b _027F4D90
_027F4D6C:
	mov r0, r7
	bl WL_ReadByte
	mov r1, r5, lsl #0x10
	and r0, r0, #0xff
	mov r1, r1, lsr #0x10
	add r7, r7, #1
	bl calc_NextCRC
	mov r5, r0
	sub r6, r6, #1
_027F4D90:
	cmp r6, #0
	bne _027F4D6C
	ldr r0, _027F4DC8 ; =0x0380FFF4
	cmp r4, #0
	ldr r0, [r0]
	ldr r0, [r0, #0x318]
	ldrh r1, [r0]
	orrne r0, r1, r5, lsl #16
	strne r0, [r4]
	cmp r5, r1
	movne r0, #1
	moveq r0, #0
_027F4DC0:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027F4DC8: .word 0x0380FFF4
_027F4DCC: .word 0x000001D6
	arm_func_end FLASH_VerifyCheckSum

	arm_func_start FLASH_Wait
FLASH_Wait: ; 0x027F4DD0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	add r4, sp, #0
_027F4DDC:
	mov r0, r4
	bl NVRAM_ReadStatusRegister
	ldr r0, [sp]
	tst r0, #0x20
	beq _027F4DF8
	bl NVRAM_SoftwareReset
	b _027F4DDC
_027F4DF8:
	ldr r0, [sp]
	tst r0, #1
	bne _027F4DDC
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	arm_func_end FLASH_Wait

	arm_func_start FLASH_Read
FLASH_Read: ; 0x027F4E10
	stmdb sp!, {r4, r5, r6, lr}
	ldr r3, _027F4E6C ; =0x0380FFF4
	mov r6, r1
	ldr r1, [r3]
	mov r5, r2
	ldr r1, [r1, #0x318]
	cmp r1, #0
	beq _027F4E64
	add r0, r1, r0
	sub r4, r0, #0x2a
	b _027F4E5C
_027F4E3C:
	mov r0, r4
	bl WL_ReadByte
	mov r1, r0
	mov r0, r5
	add r4, r4, #1
	bl WL_WriteByte
	add r5, r5, #1
	sub r6, r6, #1
_027F4E5C:
	cmp r6, #0
	bne _027F4E3C
_027F4E64:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027F4E6C: .word 0x0380FFF4
	arm_func_end FLASH_Read

	arm_func_start FLASH_DirectRead
FLASH_DirectRead: ; 0x027F4E70
	stmdb sp!, {r4, r5, r6, lr}
	ldr r3, _027F4EBC ; =0x0380FFF4
	mov r6, r0
	ldr r0, [r3]
	mov r5, r1
	ldr r0, [r0, #0x314]
	mov r4, r2
	bl SPI_Lock
	bl FLASH_Wait
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl NVRAM_ReadDataBytes
	ldr r0, _027F4EBC ; =0x0380FFF4
	ldr r0, [r0]
	ldr r0, [r0, #0x314]
	bl SPI_Unlock
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027F4EBC: .word 0x0380FFF4
	arm_func_end FLASH_DirectRead

	arm_func_start FLASH_MakeImage
FLASH_MakeImage: ; 0x027F4EC0
	stmdb sp!, {r3, lr}
	ldr r0, _027F4FA4 ; =0x0380FFF4
	ldr r0, [r0]
	ldr r0, [r0, #0x314]
	bl SPI_Lock
	bl FLASH_Wait
	mov r3, #0
	add r2, sp, #0
	mov r0, #0x2c
	mov r1, #2
	str r3, [sp]
	bl NVRAM_ReadDataBytes
	ldr r0, _027F4FA4 ; =0x0380FFF4
	ldr r0, [r0]
	ldr r0, [r0, #0x314]
	bl SPI_Unlock
	ldr r1, [sp]
	cmp r1, #0xa4
	blo _027F4F18
	ldr r0, _027F4FA8 ; =0x000001D6
	cmp r1, r0
	bls _027F4F20
_027F4F18:
	mov r0, #0
	b _027F4F9C
_027F4F20:
	ldr r0, _027F4FA4 ; =0x0380FFF4
	add r1, r1, #2
	str r1, [sp]
	ldr r0, [r0]
	add r0, r0, #0x188
	bl AllocateHeapBuf
	ldr r2, _027F4FA4 ; =0x0380FFF4
	ldr r1, [r2]
	str r0, [r1, #0x318]
	ldr r1, [r2]
	ldr r0, [r1, #0x318]
	cmp r0, #0
	moveq r0, #0
	beq _027F4F9C
	add r0, r0, #0xc
	str r0, [r1, #0x318]
	ldr r0, [r2]
	ldr r0, [r0, #0x314]
	bl SPI_Lock
	bl FLASH_Wait
	ldr r0, _027F4FA4 ; =0x0380FFF4
	ldr r1, [sp]
	ldr r2, [r0]
	mov r0, #0x2a
	ldr r2, [r2, #0x318]
	bl NVRAM_ReadDataBytes
	ldr r0, _027F4FA4 ; =0x0380FFF4
	ldr r0, [r0]
	ldr r0, [r0, #0x314]
	bl SPI_Unlock
	mov r0, #1
_027F4F9C:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027F4FA4: .word 0x0380FFF4
_027F4FA8: .word 0x000001D6
	arm_func_end FLASH_MakeImage
