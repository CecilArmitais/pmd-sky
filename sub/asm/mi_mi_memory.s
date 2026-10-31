	.include "asm/macros.inc"
	.include "asm/include/mi_mi_memory.inc"

	.text

	arm_func_start MIi_CpuClear16
MIi_CpuClear16: ; 0x037FDF74
	mov r3, #0
_037FDF78:
	cmp r3, r2
	blt _037FDF84
	b _037FDF88
_037FDF84:
	strh r0, [r1, r3]
_037FDF88:
	blt _037FDF90
	b _037FDF94
_037FDF90:
	add r3, r3, #2
_037FDF94:
	blt _037FDF78
	bx lr
	arm_func_end MIi_CpuClear16

	arm_func_start MIi_CpuCopy16
MIi_CpuCopy16: ; 0x037FDF9C
	mov ip, #0
_037FDFA0:
	cmp ip, r2
	blt _037FDFAC
	b _037FDFB0
_037FDFAC:
	ldrh r3, [r0, ip]
_037FDFB0:
	blt _037FDFB8
	b _037FDFBC
_037FDFB8:
	strh r3, [r1, ip]
_037FDFBC:
	blt _037FDFC4
	b _037FDFC8
_037FDFC4:
	add ip, ip, #2
_037FDFC8:
	blt _037FDFA0
	bx lr
	arm_func_end MIi_CpuCopy16

	arm_func_start sub_037FDFD0
sub_037FDFD0: ; 0x037FDFD0
	add ip, r1, r2
_037FDFD4:
	cmp r1, ip
	blt _037FDFE0
	b _037FDFE4
_037FDFE0:
	stmia r1!, {r0}
_037FDFE4:
	blt _037FDFD4
	bx lr
	arm_func_end sub_037FDFD0

	arm_func_start sub_037FDFEC
sub_037FDFEC: ; 0x037FDFEC
	add ip, r1, r2
_037FDFF0:
	cmp r1, ip
	blt _037FDFFC
	b _037FE000
_037FDFFC:
	ldmia r0!, {r2}
_037FE000:
	blt _037FE008
	b _037FE00C
_037FE008:
	stmia r1!, {r2}
_037FE00C:
	blt _037FDFF0
	bx lr
	arm_func_end sub_037FDFEC

	arm_func_start MIi_CpuClearFast
MIi_CpuClearFast: ; 0x037FE014
	stmdb sp!, {r4, r5, r6, r7, r8, sb}
	add sb, r1, r2
	mov ip, r2, lsr #5
	add ip, r1, ip, lsl #5
	mov r2, r0
	mov r3, r2
	mov r4, r2
	mov r5, r2
	mov r6, r2
	mov r7, r2
	mov r8, r2
_037FE040:
	cmp r1, ip
	blt _037FE04C
	b _037FE050
_037FE04C:
	stmia r1!, {r0, r2, r3, r4, r5, r6, r7, r8}
_037FE050:
	blt _037FE040
_037FE054:
	cmp r1, sb
	blt _037FE060
	b _037FE064
_037FE060:
	stmia r1!, {r0}
_037FE064:
	blt _037FE054
	ldmia sp!, {r4, r5, r6, r7, r8, sb}
	bx lr
	arm_func_end MIi_CpuClearFast

	arm_func_start MI_CpuFill8
MI_CpuFill8: ; 0x037FE070
	cmp r2, #0
	beq _037FE07C
	b _037FE080
_037FE07C:
	bx lr
_037FE080:
	tst r0, #1
	beq _037FE0AC
	ldrh ip, [r0, #-1]
	and ip, ip, #0xff
	orr r3, ip, r1, lsl #8
	strh r3, [r0, #-1]
	add r0, r0, #1
	subs r2, r2, #1
	beq _037FE0A8
	b _037FE0AC
_037FE0A8:
	bx lr
_037FE0AC:
	cmp r2, #2
	blo _037FE104
	orr r1, r1, r1, lsl #8
	tst r0, #2
	beq _037FE0D4
	strh r1, [r0], #2
	subs r2, r2, #2
	beq _037FE0D0
	b _037FE0D4
_037FE0D0:
	bx lr
_037FE0D4:
	orr r1, r1, r1, lsl #16
	bics r3, r2, #3
	beq _037FE0F4
	sub r2, r2, r3
	add ip, r3, r0
_037FE0E8:
	str r1, [r0], #4
	cmp r0, ip
	blo _037FE0E8
_037FE0F4:
	tst r2, #2
	bne _037FE100
	b _037FE104
_037FE100:
	strh r1, [r0], #2
_037FE104:
	tst r2, #1
	beq _037FE110
	b _037FE114
_037FE110:
	bx lr
_037FE114:
	ldrh r3, [r0]
	and r3, r3, #0xff00
	and r1, r1, #0xff
	orr r1, r1, r3
	strh r1, [r0]
	bx lr
	arm_func_end MI_CpuFill8

	arm_func_start MI_CpuCopy8
MI_CpuCopy8: ; 0x037FE12C
	cmp r2, #0
	beq _037FE138
	b _037FE13C
_037FE138:
	bx lr
_037FE13C:
	tst r1, #1
	beq _037FE194
	ldrh ip, [r1, #-1]
	and ip, ip, #0xff
	tst r0, #1
	bne _037FE158
	b _037FE15C
_037FE158:
	ldrh r3, [r0, #-1]
_037FE15C:
	bne _037FE164
	b _037FE168
_037FE164:
	mov r3, r3, lsr #8
_037FE168:
	beq _037FE170
	b _037FE174
_037FE170:
	ldrh r3, [r0]
_037FE174:
	orr r3, ip, r3, lsl #8
	strh r3, [r1, #-1]
	add r0, r0, #1
	add r1, r1, #1
	subs r2, r2, #1
	beq _037FE190
	b _037FE194
_037FE190:
	bx lr
_037FE194:
	eor ip, r1, r0
	tst ip, #1
	beq _037FE1F0
	bic r0, r0, #1
	ldrh ip, [r0], #2
	mov r3, ip, lsr #8
	subs r2, r2, #2
	blo _037FE1CC
_037FE1B4:
	ldrh ip, [r0], #2
	orr ip, r3, ip, lsl #8
	strh ip, [r1], #2
	mov r3, ip, lsr #0x10
	subs r2, r2, #2
	bhs _037FE1B4
_037FE1CC:
	tst r2, #1
	beq _037FE1D8
	b _037FE1DC
_037FE1D8:
	bx lr
_037FE1DC:
	ldrh ip, [r1]
	and ip, ip, #0xff00
	orr ip, ip, r3
	strh ip, [r1]
	bx lr
_037FE1F0:
	tst ip, #2
	beq _037FE21C
	bics r3, r2, #1
	beq _037FE280
	sub r2, r2, r3
	add ip, r3, r1
_037FE208:
	ldrh r3, [r0], #2
	strh r3, [r1], #2
	cmp r1, ip
	blo _037FE208
	b _037FE280
_037FE21C:
	cmp r2, #2
	blo _037FE280
	tst r1, #2
	beq _037FE244
	ldrh r3, [r0], #2
	strh r3, [r1], #2
	subs r2, r2, #2
	beq _037FE240
	b _037FE244
_037FE240:
	bx lr
_037FE244:
	bics r3, r2, #3
	beq _037FE264
	sub r2, r2, r3
	add ip, r3, r1
_037FE254:
	ldr r3, [r0], #4
	str r3, [r1], #4
	cmp r1, ip
	blo _037FE254
_037FE264:
	tst r2, #2
	bne _037FE270
	b _037FE274
_037FE270:
	ldrh r3, [r0], #2
_037FE274:
	bne _037FE27C
	b _037FE280
_037FE27C:
	strh r3, [r1], #2
_037FE280:
	tst r2, #1
	beq _037FE28C
	b _037FE290
_037FE28C:
	bx lr
_037FE290:
	ldrh r2, [r1]
	ldrh r0, [r0]
	and r2, r2, #0xff00
	and r0, r0, #0xff
	orr r0, r2, r0
	strh r0, [r1]
	bx lr
	arm_func_end MI_CpuCopy8
