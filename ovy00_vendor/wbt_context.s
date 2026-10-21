	.include "asm/macros.inc"
	.include "include/wbt_context.inc"

	.text

	arm_func_start WBTi_InitBitmap
WBTi_InitBitmap: ; 0x022C16D4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r1
	ldr r1, [sp, #0x1c]
	mov r5, r2
	ldr ip, [sp, #0x18]
	add r2, r5, r1
	mov r7, r0
	stmia r6, {r5, ip}
	sub r0, r2, #1
	mov r4, r3
	bl _s32_div_f
	str r0, [r6, #0xc]
	mov r0, #0
	str r0, [r6, #8]
	mov r0, r7
	mov r1, r5
	str r4, [r6, #0x10]
	bl WBT_GetBitmapLength
	mov r2, r0
	mov r0, r4
	mov r1, #0
	bl MI_CpuFill8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end WBTi_InitBitmap

	arm_func_start WBTi_MergeBitmapIndex
WBTi_MergeBitmapIndex: ; 0x022C1730
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	ldr r0, [r7, #0x10]
	mov r6, r1, asr #5
	ldr r0, [r0, r6, lsl #2]
	and r4, r1, #0x1f
	mov r5, #1
	tst r0, r5, lsl r4
	mov r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mul ip, r1, r2
	ldmia r7, {r0, r1}
	sub r0, r0, ip
	cmp r2, r0
	movhi r2, r0
	mov r0, r3
	add r1, r1, ip
	bl MI_CpuCopy8
	ldr r2, [r7, #0x10]
	mov r0, #1
	ldr r1, [r2, r6, lsl #2]
	orr r1, r1, r5, lsl r4
	str r1, [r2, r6, lsl #2]
	ldr r1, [r7, #8]
	add r1, r1, #1
	str r1, [r7, #8]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end WBTi_MergeBitmapIndex

	arm_func_start WBTi_FindBitmapIndex
WBTi_FindBitmapIndex: ; 0x022C179C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, [r0, #0x14]
	ldr r6, [r0, #0xc]
	add r5, r1, #1
	cmp r5, r6
	movge r5, #0
	ldr r7, [r0, #0x10]
	mov r0, r5, asr #5
	add r4, r7, r0, lsl #2
	mov r0, #0
	mov ip, r5
	and lr, r5, #0x1f
	mov r1, r0
	mov r2, #1
_022C17D4:
	ldr r3, [r4]
	tst r3, r2, lsl lr
	beq _022C1818
	add r5, r5, #1
	cmp r5, r6
	blt _022C17FC
	mov r5, r1
	mov lr, r1
	mov r4, r7
	b _022C180C
_022C17FC:
	add lr, lr, #1
	cmp lr, #0x20
	movge lr, r0
	addge r4, r4, #4
_022C180C:
	cmp r5, ip
	bne _022C17D4
	mvn r5, #0
_022C1818:
	mov r0, r5
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end WBTi_FindBitmapIndex

	arm_func_start WBTi_GetPacketBuffer
WBTi_GetPacketBuffer: ; 0x022C1820
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r4, [r6, #0x2f4]
	mov lr, #0
	mov r5, r2
	mov r2, lr
	cmp r4, #0
	beq _022C18A0
_022C1840:
	cmp r1, #0x3e8
	bhs _022C1880
	cmp r1, r2
	bne _022C1890
	ldr ip, _022C18B8 ; =ov00_0231EE60
	ldmia r4!, {r0, r1, r2, r3}
	mov lr, ip
	stmia ip!, {r0, r1, r2, r3}
	ldmia r4!, {r0, r1, r2, r3}
	stmia ip!, {r0, r1, r2, r3}
	ldmia r4, {r0, r1}
	stmia ip, {r0, r1}
	ldr r0, _022C18BC ; =ov00_0231EE60
	ldr r1, [r0, #4]
	str r1, [r0, #4]
	b _022C18A0
_022C1880:
	ldr r0, [r4]
	cmp r1, r0
	ldreq lr, [r4, #0x2c]
	beq _022C18A0
_022C1890:
	ldr r4, [r4, #0x28]
	add r2, r2, #1
	cmp r4, #0
	bne _022C1840
_022C18A0:
	cmp lr, #0
	addne r0, r6, #0x200
	ldrnesh r0, [r0, #0xf2]
	mlane lr, r5, r0, lr
	mov r0, lr
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022C18B8: .word ov00_0231EE60
_022C18BC: .word ov00_0231EE60
	arm_func_end WBTi_GetPacketBuffer

	arm_func_start WBTi_SwitchNextCommand
WBTi_SwitchNextCommand: ; 0x022C18C0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #8
	mov r8, r0
	ldr r0, [r8]
	cmp r0, #0
	addne r7, r0, #4
	moveq r7, #0
	cmp r7, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldrb r0, [r8, #0x2f8]
	add r0, r0, #1
	strb r0, [r8, #0x2f8]
	tst r0, #0xff
	ldreqb r0, [r8, #0x2f8]
	addeq r0, r0, #1
	streqb r0, [r8, #0x2f8]
	ldrb r0, [r8, #0x2f8]
	strb r0, [r7, #0xc]
	ldr r0, [r7]
	cmp r0, #0xa
	addls pc, pc, r0, lsl #2
	b _022C19AC
_022C191C: ; jump table
	b _022C19AC ; case 0
	b _022C19AC ; case 1
	b _022C19B4 ; case 2
	b _022C19AC ; case 3
	b _022C1948 ; case 4
	b _022C19AC ; case 5
	b _022C1948 ; case 6
	b _022C19AC ; case 7
	b _022C19AC ; case 8
	b _022C19AC ; case 9
	b _022C19B4 ; case 10
_022C1948:
	mov r5, #0
	add r6, r8, #0xb8
	add sb, r8, #0x200
	mov sl, r5
	mov r4, #1
_022C195C:
	ldrh r0, [r7, #8]
	tst r0, r4, lsl r5
	beq _022C1994
	add r3, r7, r5, lsl #2
	ldr r1, [r3, #0x1c]
	mov r0, r8
	str r1, [sp]
	ldrsh r2, [sb, #0xf0]
	mov r1, r6
	str r2, [sp, #4]
	ldr r2, [r7, #0x18]
	ldr r3, [r3, #0x5c]
	bl WBTi_InitBitmap
	str sl, [r6, #0x14]
_022C1994:
	add r5, r5, #1
	cmp r5, #0x10
	add r6, r6, #0x24
	blt _022C195C
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022C19AC:
	mov r0, #0
	str r0, [r7]
_022C19B4:
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end WBTi_SwitchNextCommand

	arm_func_start WBTi_NotifySystemCallback
WBTi_NotifySystemCallback: ; 0x022C19BC
	stmdb sp!, {r3, r4, r5, lr}
	mov ip, r0
	add lr, ip, #0xac
	mov r0, #0x24
	mla r5, r2, r0, lr
	cmp r1, #0xd
	mov r4, #1
	beq _022C19F0
	ldrb lr, [r5, #1]
	ldrb r0, [r5, #2]
	cmp lr, r0
	moveq r4, #0
	beq _022C1A04
_022C19F0:
	cmp r1, #8
	bne _022C1A04
	ldr r0, [r5, #4]
	cmp r0, #0x3e8
	movlo r4, #0
_022C1A04:
	cmp r4, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldrb lr, [r5, #1]
	mov r0, #1
	mov r0, r0, lsl r2
	strb lr, [r5, #2]
	ldrb lr, [r5, #1]
	mov r2, #0xc
	strb lr, [ip, #0x1d]
	strh r3, [ip, #0x1e]
	str r1, [ip, #0x14]
	str r2, [ip, #0x10]
	strh r0, [ip, #0x1a]
	ldr r2, [ip, #0xc]
	cmp r2, #0
	beq _022C1A54
	ldr r0, [ip, #8]
	add r1, ip, #0x10
	blx r2
	ldmia sp!, {r3, r4, r5, pc}
_022C1A54:
	ldr r1, [ip, #0x20]
	cmp r1, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	add r0, ip, #0x10
	blx r1
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end WBTi_NotifySystemCallback

	arm_func_start WBTi_TryCreateResponse
WBTi_TryCreateResponse: ; 0x022C1A6C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x10
	mov sl, r0
	mov fp, r1
	add r4, sl, #0xac
	mov r3, #0x24
	mov r1, #0
	ldr r5, [sp, #0x38]
	mla r4, fp, r3, r4
	str r1, [sp, #0xc]
	mov sb, r2
	str r1, [sp, #8]
	cmp r5, #2
	bne _022C1B20
	mov r1, #1
	mov r1, r1, lsl fp
	mov r1, r1, lsl #0x10
	mov r2, r1, lsr #0x10
	ldrb r4, [r4, #1]
	mov r3, #3
	mov r1, r2, asr #8
	strb r3, [sb]
	strb r2, [sb, #1]
	strb r1, [sb, #2]
	strb r4, [sb, #3]
	bl WBT_GetRegisteredCount
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	strb r0, [sb, #4]
	mov r0, r0, asr #8
	strb r0, [sb, #5]
	add r1, sl, #0x200
	ldrh r2, [r1, #0xf2]
	mov r0, #0xa
	str r0, [sp, #0xc]
	mov r0, #1
	str r0, [sp, #8]
	strb r2, [sb, #6]
	mov r0, r2, asr #8
	strb r0, [sb, #7]
	ldrh r0, [r1, #0xf0]
	strb r0, [sb, #8]
	mov r0, r0, asr #8
	strb r0, [sb, #9]
	b _022C1EA0
_022C1B20:
	cmp r5, #8
	bne _022C1B84
	mov r0, #1
	str r0, [sp, #8]
	mov r0, r0, lsl fp
	mov r0, r0, lsl #0x10
	mov r1, r0, lsr #0x10
	ldrb r3, [r4, #1]
	ldr r5, [r4, #4]
	mov r2, #9
	strb r2, [sb]
	mov r0, r1, asr #8
	strb r1, [sb, #1]
	strb r0, [sb, #2]
	strb r3, [sb, #3]
	strb r5, [sb, #4]
	mov r0, r5, lsr #8
	strb r0, [sb, #5]
	mov r0, r5, lsr #0x10
	strb r0, [sb, #6]
	mov r0, r5, lsr #0x18
	strb r0, [sb, #7]
	mov r0, #8
	str r0, [sp, #0xc]
	b _022C1EA0
_022C1B84:
	cmp r5, #0xa
	bne _022C1BC8
	mov r0, #1
	str r0, [sp, #8]
	mov r0, r0, lsl fp
	mov r0, r0, lsl #0x10
	mov r1, r0, lsr #0x10
	ldrb r3, [r4, #1]
	mov r2, #0xb
	mov r0, r1, asr #8
	strb r2, [sb]
	strb r1, [sb, #1]
	strb r0, [sb, #2]
	mov r0, #4
	strb r3, [sb, #3]
	str r0, [sp, #0xc]
	b _022C1EA0
_022C1BC8:
	cmp r5, #4
	bne _022C1DC8
	ldr r6, [sl, #0x2f4]
	ldr r5, [r4, #4]
	cmp r6, #0
	beq _022C1BF4
_022C1BE0:
	ldr r0, [r6]
	cmp r0, r5
	ldrne r6, [r6, #0x28]
	cmpne r6, #0
	bne _022C1BE0
_022C1BF4:
	cmp r6, #0
	beq _022C1EA0
	cmp r5, #0x3e8
	ldr r7, [r4, #8]
	blo _022C1C74
	ldr r0, [sl, #0x300]
	cmp r5, r0
	bne _022C1C64
	add r0, sl, #0x200
	ldrsh r1, [r0, #0xf2]
	ldr r0, [r6, #4]
	mov r8, #0
	add r0, r0, r1
	sub r0, r0, #1
	bl _s32_div_f
	mov r2, r8
	b _022C1C48
_022C1C38:
	add r7, r7, #1
	cmp r7, r0
	movge r7, r2
	add r8, r8, #1
_022C1C48:
	cmp r8, #3
	bge _022C1C64
	ldr r1, [sl, #0x304]
	cmp r7, r1
	ldrne r1, [sl, #0x308]
	cmpne r7, r1
	beq _022C1C38
_022C1C64:
	str r5, [sl, #0x300]
	ldr r0, [sl, #0x304]
	str r0, [sl, #0x308]
	str r7, [sl, #0x304]
_022C1C74:
	ldr r2, [r6, #0x2c]
	mov r0, #0
	add r1, sl, #0x200
	str r0, [sp, #4]
	str r0, [sp]
	cmp r2, #0
	ldrsh r8, [r1, #0xf2]
	beq _022C1CB4
	mov r0, sl
	mov r1, r5
	mov r2, r7
	bl WBTi_GetPacketBuffer
	str r0, [sp, #4]
	mov r0, #1
	str r0, [sp]
	b _022C1D0C
_022C1CB4:
	ldrh r0, [r6, #0x32]
	cmp r0, #1
	bne _022C1D0C
	str r5, [sl, #0x24]
	ldr r3, [sp, #4]
	str r7, [sl, #0x28]
	strh r8, [sl, #0x30]
	mov r1, r3
	str r1, [sl, #0x2c]
	mov r0, sl
	mov r2, fp
	mov r1, #0xd
	bl WBTi_NotifySystemCallback
	ldr r0, [sl, #0x2c]
	cmp r0, #0
	beq _022C1D0C
	ldrsh r8, [sl, #0x30]
	str r0, [sp, #4]
	mov r0, #1
	ldr r5, [sl, #0x24]
	ldr r7, [sl, #0x28]
	str r0, [sp]
_022C1D0C:
	ldr r0, [sp]
	cmp r0, #0
	beq _022C1EA0
	ldr r0, [sl, #0x2ec]
	ldrb r3, [r4, #1]
	cmp r0, #0
	ldreq r0, _022C1ECC ; =0x0000FFFE
	mov r2, #5
	movne r0, #1
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r0, r0, lsl #0x10
	mov r1, r0, lsr #0x10
	strb r2, [sb]
	mov r0, r1, asr #8
	strb r1, [sb, #1]
	strb r0, [sb, #2]
	strb r3, [sb, #3]
	strb r5, [sb, #4]
	mov r0, r5, lsr #8
	strb r0, [sb, #5]
	mov r0, r5, lsr #0x10
	strb r0, [sb, #6]
	mov r0, r5, lsr #0x18
	strb r0, [sb, #7]
	strb r7, [sb, #8]
	mov r0, r7, lsr #8
	strb r0, [sb, #9]
	mov r0, r7, lsr #0x10
	strb r0, [sb, #0xa]
	mov r0, r7, lsr #0x18
	strb r0, [sb, #0xb]
	ldr r0, [sp, #4]
	mov r2, r8
	cmp r0, #0
	bne _022C1DAC
	add r0, sb, #0xc
	mov r1, #0
	bl MI_CpuFill8
	b _022C1DB4
_022C1DAC:
	add r1, sb, #0xc
	bl MI_CpuCopy8
_022C1DB4:
	add r0, r8, #0xc
	str r0, [sp, #0xc]
	mov r0, #1
	str r0, [sp, #8]
	b _022C1EA0
_022C1DC8:
	cmp r5, #6
	bne _022C1EA0
	ldmib r4, {r5, r6}
	add r3, sl, #0x200
	mov r1, r5
	mov r2, r6
	ldrsh r7, [r3, #0xf2]
	bl WBTi_GetPacketBuffer
	ldr r1, [sp, #0x3c]
	cmp r1, #0
	cmpeq r0, #0
	beq _022C1EA0
	ldr r1, [sl, #0x2ec]
	ldrb r4, [r4, #1]
	cmp r1, #0
	ldreq r1, _022C1ED0 ; =0x0000FFFF
	mov r3, #7
	movne r1, #1
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	mov r1, r1, lsl #0x10
	mov r2, r1, lsr #0x10
	strb r3, [sb]
	mov r1, r2, asr #8
	strb r2, [sb, #1]
	strb r1, [sb, #2]
	strb r4, [sb, #3]
	strb r5, [sb, #4]
	mov r1, r5, lsr #8
	strb r1, [sb, #5]
	mov r1, r5, lsr #0x10
	strb r1, [sb, #6]
	mov r1, r5, lsr #0x18
	strb r1, [sb, #7]
	strb r6, [sb, #8]
	mov r1, r6, lsr #8
	strb r1, [sb, #9]
	mov r1, r6, lsr #0x10
	strb r1, [sb, #0xa]
	mov r1, r6, lsr #0x18
	strb r1, [sb, #0xb]
	cmp r0, #0
	mov r2, r7
	bne _022C1E88
	add r0, sb, #0xc
	mov r1, #0
	bl MI_CpuFill8
	b _022C1E90
_022C1E88:
	add r1, sb, #0xc
	bl MI_CpuCopy8
_022C1E90:
	add r0, r7, #0xc
	str r0, [sp, #0xc]
	mov r0, #1
	str r0, [sp, #8]
_022C1EA0:
	ldr r0, [sp, #8]
	cmp r0, #0
	beq _022C1EC0
	mov r0, #1
	mvn r0, r0, lsl fp
	ldr r1, [sl, #0x30c]
	and r0, r1, r0
	str r0, [sl, #0x30c]
_022C1EC0:
	ldr r0, [sp, #0xc]
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022C1ECC: .word 0x0000FFFE
_022C1ED0: .word 0x0000FFFF
	arm_func_end WBTi_TryCreateResponse

	arm_func_start WBTi_CheckRequest
WBTi_CheckRequest: ; 0x022C1ED4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r2, [r0]
	mov r5, r1
	cmp r2, #0
	mov r1, #0
	addne r4, r2, #4
	moveq r4, r1
	cmp r4, #0
	beq _022C20B4
	ldr r2, [r4]
	cmp r2, #0xa
	addls pc, pc, r2, lsl #2
	b _022C20B4
_022C1F08: ; jump table
	b _022C20B4 ; case 0
	b _022C20B4 ; case 1
	b _022C1F34 ; case 2
	b _022C20B4 ; case 3
	b _022C1F80 ; case 4
	b _022C20B4 ; case 5
	b _022C1F80 ; case 6
	b _022C20B4 ; case 7
	b _022C20B4 ; case 8
	b _022C20B4 ; case 9
	b _022C2078 ; case 10
_022C1F34:
	ldrh r3, [r4, #8]
	ldrb r4, [r4, #0xc]
	mov r2, #2
	mov r1, r3, asr #8
	strb r2, [r5]
	strb r3, [r5, #1]
	strb r1, [r5, #2]
	strb r4, [r5, #3]
	add r0, r0, #0x200
	ldrh r2, [r0, #0xf2]
	mov r1, #8
	strb r2, [r5, #4]
	mov r2, r2, asr #8
	strb r2, [r5, #5]
	ldrh r0, [r0, #0xf0]
	strb r0, [r5, #6]
	mov r0, r0, asr #8
	strb r0, [r5, #7]
	b _022C20B4
_022C1F80:
	add sb, r0, #0xb8
	mov r8, #0
	mov r7, #8
	mov fp, #1
	mvn r6, #0
_022C1F94:
	ldrh r0, [r4, #8]
	mov sl, fp, lsl r8
	tst r0, fp, lsl r8
	beq _022C2064
	mov r0, sb
	bl WBTi_FindBitmapIndex
	cmp r0, r6
	bne _022C1FFC
	ldrb r1, [r4, #0xc]
	mov r0, sl, lsl #0x10
	mov r0, r0, lsr #0x10
	strb r7, [r5]
	strb r0, [r5, #1]
	mov r0, r0, asr #8
	strb r0, [r5, #2]
	strb r1, [r5, #3]
	ldr r2, [r4, #0x14]
	mov r1, r7
	strb r2, [r5, #4]
	mov r0, r2, lsr #8
	strb r0, [r5, #5]
	mov r0, r2, lsr #0x10
	strb r0, [r5, #6]
	mov r0, r2, lsr #0x18
	strb r0, [r5, #7]
	b _022C205C
_022C1FFC:
	ldrh r3, [r4, #8]
	ldrb sl, [r4, #0xc]
	ldr r2, [r4]
	mov r1, r3, asr #8
	strb r2, [r5]
	strb r3, [r5, #1]
	strb r1, [r5, #2]
	strb sl, [r5, #3]
	ldr r3, [r4, #0x14]
	mov r1, r0, lsr #8
	strb r3, [r5, #4]
	mov r2, r3, lsr #8
	strb r2, [r5, #5]
	mov r2, r3, lsr #0x10
	strb r2, [r5, #6]
	mov r2, r3, lsr #0x18
	strb r2, [r5, #7]
	strb r0, [r5, #8]
	strb r1, [r5, #9]
	mov r1, r0, lsr #0x10
	strb r1, [r5, #0xa]
	mov r0, r0, lsr #0x18
	mov r1, #0xc
	strb r0, [r5, #0xb]
_022C205C:
	cmp r1, #0
	bne _022C20B4
_022C2064:
	add r8, r8, #1
	cmp r8, #0x10
	add sb, sb, #0x24
	blt _022C1F94
	b _022C20B4
_022C2078:
	ldrh r2, [r4, #8]
	ldrb r3, [r4, #0xc]
	mov r1, #0xa
	mov r0, r2, asr #8
	strb r1, [r5]
	strb r2, [r5, #1]
	strb r0, [r5, #2]
	strb r3, [r5, #3]
	ldrb r3, [r4, #0x1d]
	add r0, r4, #0x14
	add r1, r5, #5
	mov r2, #9
	strb r3, [r5, #4]
	bl MI_CpuCopy8
	mov r1, #0xe
_022C20B4:
	mov r0, r1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end WBTi_CheckRequest

	arm_func_start WBTi_CheckBlockResponse
WBTi_CheckBlockResponse: ; 0x022C20BC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov sl, r0
	mov sb, r1
	mov r8, r2
	ldr r6, [sl, #0x30c]
	movs r0, #0
	bne _022C2188
	cmp r6, #0
	beq _022C2188
	ldr r1, [sl, #0x2fc]
	mov r2, #1
	mov r3, r6
	tst r6, r2, lsl r1
	clzeq r3, r3
	rsbeq r1, r3, #0x1f
	streq r1, [sl, #0x2fc]
	ldr r7, [sl, #0x2fc]
	mvn r2, r6
	sub r1, r6, #1
	add r4, sl, #0xac
	and r5, r2, r1
	mov fp, #1
_022C2118:
	add r7, r7, #1
	cmp r6, fp, lsl r7
	movlt r1, r5
	clzlt r1, r1
	rsblt r7, r1, #0x20
	ldr r2, [sl, #0x30c]
	mov r1, #1
	tst r2, r1, lsl r7
	beq _022C217C
	mov r1, #0x24
	mul r1, r7, r1
	ldrb r1, [r4, r1]
	cmp r1, #4
	bne _022C2174
	mov r0, #4
	str r0, [sp]
	mov r2, #0
	str r2, [sp, #4]
	mov r0, sl
	mov r1, r7
	mov r2, sb
	mov r3, r8
	bl WBTi_TryCreateResponse
_022C2174:
	cmp r0, #0
	strne r7, [sl, #0x2fc]
_022C217C:
	ldr r1, [sl, #0x2fc]
	cmp r7, r1
	bne _022C2118
_022C2188:
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r6, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r3, [sl, #0x30c]
	ldr r1, [sl, #0x2fc]
	mov r2, #1
	tst r3, r2, lsl r1
	clzeq r3, r3
	rsbeq r1, r3, #0x1f
	streq r1, [sl, #0x2fc]
	ldr r7, [sl, #0x2fc]
	mvn r2, r6
	sub r1, r6, #1
	add r4, sl, #0xac
	and r5, r2, r1
	mov fp, #1
_022C21D4:
	add r7, r7, #1
	mov r1, #1
	cmp r6, r1, lsl r7
	movlt r1, r5
	clzlt r1, r1
	rsblt r7, r1, #0x20
	ldr r1, [sl, #0x30c]
	tst r1, fp, lsl r7
	beq _022C2234
	mov r1, #0x24
	mul r1, r7, r1
	ldrb r1, [r4, r1]
	cmp r1, #6
	bne _022C222C
	mov r0, #6
	str r0, [sp]
	mov r0, sl
	mov r1, r7
	mov r2, sb
	mov r3, r8
	str fp, [sp, #4]
	bl WBTi_TryCreateResponse
_022C222C:
	cmp r0, #0
	strne r7, [sl, #0x2fc]
_022C2234:
	ldr r1, [sl, #0x2fc]
	cmp r7, r1
	bne _022C21D4
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end WBTi_CheckBlockResponse

	arm_func_start WBT_CallPacketSendHook
WBT_CallPacketSendHook: ; 0x022C2248
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	mov sl, r0
	mov r0, #0
	ldr r5, [sl, #0x2fc]
	sub r4, r0, #1
	mov sb, r1
	mov r8, r2
	str r3, [sp, #8]
	cmp r5, r4
	bne _022C2284
	movs r1, r3
	movne r1, #1
	moveq r1, r0
	str r1, [sl, #0x2fc]
_022C2284:
	cmp sb, #0
	beq _022C2294
	cmp r8, #0
	bgt _022C22A0
_022C2294:
	add sp, sp, #0x14
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C22A0:
	ldr r1, [sl, #0x30c]
	str r1, [sp, #0xc]
	cmp r1, #0
	beq _022C2384
	ldr r2, [sl, #0x2fc]
	mov r3, #1
	mov r4, r1
	tst r1, r3, lsl r2
	clzeq r4, r4
	rsbeq r1, r4, #0x1f
	streq r1, [sl, #0x2fc]
	ldr r1, [sp, #0xc]
	ldr r7, [sl, #0x2fc]
	mvn r2, r1
	sub r1, r1, #1
	and r1, r2, r1
	ldr fp, _022C243C ; =ov00_0231804C
	add r5, sl, #0xac
	str r1, [sp, #0x10]
_022C22EC:
	ldr r2, [sp, #0xc]
	add r7, r7, #1
	mov r1, #1
	cmp r2, r1, lsl r7
	ldrlt r1, [sp, #0x10]
	clzlt r1, r1
	rsblt r7, r1, #0x20
	ldr r2, [sp, #0xc]
	mov r1, #1
	tst r2, r1, lsl r7
	beq _022C2378
	mov r1, #0x24
	mul r4, r7, r1
	mov r6, #0
	b _022C235C
_022C2328:
	ldrb r2, [r5, r4]
	ldr r1, [fp, r6, lsl #2]
	cmp r2, r1
	bne _022C2358
	str r1, [sp]
	mov r0, #0
	str r0, [sp, #4]
	mov r0, sl
	mov r1, r7
	mov r2, sb
	mov r3, r8
	bl WBTi_TryCreateResponse
_022C2358:
	add r6, r6, #1
_022C235C:
	cmp r0, #0
	bne _022C2370
	ldr r1, [fp, r6, lsl #2]
	cmp r1, #0
	bne _022C2328
_022C2370:
	cmp r0, #0
	strne r7, [sl, #0x2fc]
_022C2378:
	ldr r1, [sl, #0x2fc]
	cmp r7, r1
	bne _022C22EC
_022C2384:
	cmp r0, #0
	addne sp, sp, #0x14
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #8]
	mov r1, sb
	cmp r0, #0
	mov r0, sl
	beq _022C23C8
	mov r2, r8
	bl WBTi_CheckRequest
	cmp r0, #0
	bne _022C23E8
	mov r0, sl
	mov r1, sb
	mov r2, r8
	bl WBTi_CheckBlockResponse
	b _022C23E8
_022C23C8:
	mov r2, r8
	bl WBTi_CheckBlockResponse
	cmp r0, #0
	bne _022C23E8
	mov r0, sl
	mov r1, sb
	mov r2, r8
	bl WBTi_CheckRequest
_022C23E8:
	cmp r0, #0
	addne sp, sp, #0x14
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #8]
	mov r1, #1
	cmp r0, #0
	ldrne r0, _022C2440 ; =0x0000FFFE
	strb r1, [sb]
	moveq r0, #1
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	strb r0, [sb, #1]
	mov r0, r0, asr #8
	strb r0, [sb, #2]
	mov r0, #0
	strb r0, [sb, #3]
	mov r0, #4
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022C243C: .word ov00_0231804C
_022C2440: .word 0x0000FFFE
	arm_func_end WBT_CallPacketSendHook

	arm_func_start WBTi_NotifyCompletionCallback
WBTi_NotifyCompletionCallback: ; 0x022C2444
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	mov r3, #0x24
	mla r3, r2, r3, r5
	ldr r0, [r5]
	ldrb r6, [r3, #0xad]
	cmp r0, #0
	addne r4, r0, #4
	moveq r4, #0
	ldrb r3, [r4, #0xc]
	cmp r3, r6
	ldmneia sp!, {r4, r5, r6, pc}
	mov ip, #1
	mov lr, ip, lsl r2
	strb r6, [r4, #0xd]
	strh lr, [r4, #0xa]
	ldrh r3, [r4, #8]
	tst r3, ip, lsl r2
	beq _022C24D8
	mvn r2, lr
	and r2, r3, r2
	strh r2, [r4, #8]
	str r1, [r4, #4]
	mov r1, #0
	strh r1, [r4, #0xe]
	ldr r2, [r0, #0xa0]
	cmp r2, #0
	beq _022C24C4
	ldr r0, [r5, #8]
	mov r1, r4
	blx r2
	b _022C24D8
_022C24C4:
	ldr r1, [r4, #0x10]
	cmp r1, #0
	beq _022C24D8
	mov r0, r4
	blx r1
_022C24D8:
	ldrh r0, [r4, #8]
	cmp r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r3, [r5]
	mov r0, #1
	ldr r1, [r3]
	sub r2, r0, #1
	str r1, [r5]
_022C24F8:
	ldr r0, [r5, #4]
	subs r2, r2, #1
	str r0, [r3]
	str r3, [r5, #4]
	add r3, r3, #0xa4
	bpl _022C24F8
	mov r0, r5
	bl WBTi_SwitchNextCommand
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end WBTi_NotifyCompletionCallback

	arm_func_start WBT_CallPacketRecvHook
WBT_CallPacketRecvHook: ; 0x022C251C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov r4, r1
	mov r1, #0x24
	mul r1, r4, r1
	mov r5, r0
	mov r6, #1
	movs ip, r2
	mvn r2, r6, lsl r4
	ldr r7, [r5, #0x30c]
	add r8, r5, #0xac
	and r2, r7, r2
	str r2, [r5, #0x30c]
	add r2, r8, r1
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	cmp r3, #4
	ldmloia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldrb r8, [ip]
	ldrb sl, [ip, #1]
	ldrb lr, [ip, #2]
	ldrb r7, [ip, #3]
	sub sb, r6, #2
	orr sl, sl, lr, lsl #8
	strb r7, [r2, #1]
	strb r8, [r2]
	ldr lr, [r5, #0x2ec]
	mov r7, sl, lsl #0x10
	cmp lr, sb
	beq _022C2914
	mov sb, r6, lsl lr
	tst sb, r7, lsr #16
	beq _022C2914
	cmp r8, #0x11
	bhs _022C2914
	mov r7, #0xc
	mul sb, r8, r7
	ldr r7, _022C2940 ; =ov00_02318064
	ldr r7, [r7, sb]
	cmp r3, r7
	blo _022C2914
	ldr r3, _022C2944 ; =ov00_02318060
	add r3, r3, sb
	ldr r3, [r3, #8]
	mov r7, r3, lsl #0x1f
	movs r7, r7, lsr #0x1f
	beq _022C2728
	cmp r8, #1
	beq _022C2914
	cmp r8, #2
	bne _022C2638
	ldrb r2, [ip, #4]
	ldrb r1, [ip, #5]
	mov r0, #0
	orr r1, r2, r1, lsl #8
	strh r1, [r5, #0x26]
	ldrb r2, [ip, #6]
	ldrb r1, [ip, #7]
	orr r1, r2, r1, lsl #8
	strh r1, [r5, #0x28]
	strh r0, [r5, #0x24]
	ldr r0, [r5, #0x2ec]
	cmp r0, #0
	beq _022C2628
	ldrsh r1, [r5, #0x28]
	add r0, r5, #0x200
	strh r1, [r0, #0xf2]
	ldrsh r1, [r5, #0x26]
	strh r1, [r0, #0xf0]
_022C2628:
	ldr r0, [r5, #0x30c]
	orr r0, r0, r6, lsl r4
	str r0, [r5, #0x30c]
	b _022C2914
_022C2638:
	cmp r8, #0xa
	bne _022C2674
	ldrb r0, [ip, #4]
	add r1, r5, #0x24
	strb r0, [r5, #0x2d]
	cmp r0, #9
	movhi r0, #0
	strhib r0, [r5, #0x2d]
	ldrb r2, [r5, #0x2d]
	add r0, ip, #5
	bl MI_CpuCopy8
	ldr r0, [r5, #0x30c]
	orr r0, r0, r6, lsl r4
	str r0, [r5, #0x30c]
	b _022C2914
_022C2674:
	cmp r8, #4
	cmpne r8, #6
	bne _022C26D0
	ldrb r1, [ip, #4]
	ldrb r0, [ip, #5]
	ldrb r3, [ip, #6]
	ldrb r7, [ip, #7]
	orr r0, r1, r0, lsl #8
	orr r0, r0, r3, lsl #16
	orr r0, r0, r7, lsl #24
	str r0, [r2, #4]
	ldrb r1, [ip, #8]
	ldrb r0, [ip, #9]
	ldrb r3, [ip, #0xa]
	ldrb r7, [ip, #0xb]
	orr r0, r1, r0, lsl #8
	orr r0, r0, r3, lsl #16
	orr r0, r0, r7, lsl #24
	str r0, [r2, #8]
	ldr r0, [r5, #0x30c]
	orr r0, r0, r6, lsl r4
	str r0, [r5, #0x30c]
	b _022C2914
_022C26D0:
	cmp r8, #8
	bne _022C2914
	ldrb r1, [ip, #4]
	ldrb r0, [ip, #5]
	ldrb r3, [ip, #6]
	ldrb r7, [ip, #7]
	orr r0, r1, r0, lsl #8
	orr r0, r0, r3, lsl #16
	orr r0, r0, r7, lsl #24
	str r0, [r5, #0x24]
	ldrb r1, [ip, #4]
	ldrb r0, [ip, #5]
	ldrb r3, [ip, #6]
	ldrb r7, [ip, #7]
	orr r0, r1, r0, lsl #8
	orr r0, r0, r3, lsl #16
	orr r0, r0, r7, lsl #24
	str r0, [r2, #4]
	ldr r0, [r5, #0x30c]
	orr r0, r0, r6, lsl r4
	str r0, [r5, #0x30c]
	b _022C2914
_022C2728:
	mov r2, r3, lsl #0x1e
	movs r2, r2, lsr #0x1f
	beq _022C2904
	ldr r0, [r5]
	cmp r0, #0
	addne r2, r0, #4
	moveq r2, #0
	cmp r2, #0
	beq _022C2914
	cmp r8, #3
	bne _022C27C4
	ldr r0, [r2]
	cmp r0, #2
	bne _022C2914
	ldrb r1, [ip, #4]
	ldrb r0, [ip, #5]
	orr r0, r1, r0, lsl #8
	strh r0, [r2, #0x14]
	ldrb r1, [ip, #6]
	ldrb r0, [ip, #7]
	orr r0, r1, r0, lsl #8
	strh r0, [r2, #0x16]
	ldrb r1, [ip, #8]
	ldrb r0, [ip, #9]
	orr r0, r1, r0, lsl #8
	strh r0, [r2, #0x18]
	ldr r0, [r5, #0x2ec]
	cmp r0, #0
	beq _022C27B0
	ldrsh r1, [r2, #0x18]
	add r0, r5, #0x200
	strh r1, [r0, #0xf2]
	ldrsh r1, [r2, #0x16]
	strh r1, [r0, #0xf0]
_022C27B0:
	mov r0, r5
	mov r1, r8
	mov r2, r4
	bl WBTi_NotifyCompletionCallback
	b _022C2914
_022C27C4:
	cmp r8, #0xb
	bne _022C27EC
	ldr r0, [r2]
	cmp r0, #0xa
	bne _022C2914
	mov r0, r5
	mov r1, r8
	mov r2, r4
	bl WBTi_NotifyCompletionCallback
	b _022C2914
_022C27EC:
	cmp r8, #5
	cmpne r8, #7
	bne _022C28A8
	ldr r0, [r2]
	cmp r0, #4
	cmpne r0, #6
	bne _022C2914
	ldrb r3, [ip, #4]
	ldrb r0, [ip, #5]
	ldrb sb, [ip, #8]
	ldrb lr, [ip, #9]
	ldrb r7, [ip, #6]
	orr r3, r3, r0, lsl #8
	ldrb r0, [ip, #0xa]
	orr sb, sb, lr, lsl #8
	ldrb lr, [ip, #7]
	orr r7, r3, r7, lsl #16
	ldrb r3, [ip, #0xb]
	orr sb, sb, r0, lsl #16
	ldr r0, [r2, #0x14]
	orr r7, r7, lr, lsl #24
	cmp r7, r0
	orr r7, sb, r3, lsl #24
	bne _022C2914
	ldrh r0, [r2, #8]
	tst r0, r6, lsl r4
	beq _022C2914
	add r0, r5, #0xb8
	add sb, r0, r1
	ldr r0, [sb, #0xc]
	cmp r7, r0
	blt _022C2884
	mov r0, r5
	mov r2, r4
	mov r1, #0xf
	mov r3, #6
	bl WBTi_NotifySystemCallback
	b _022C2914
_022C2884:
	add r0, r5, #0x200
	ldrsh r2, [r0, #0xf0]
	mov r0, sb
	mov r1, r7
	add r3, ip, #0xc
	bl WBTi_MergeBitmapIndex
	cmp r0, #0
	strne r7, [sb, #0x14]
	b _022C2914
_022C28A8:
	cmp r8, #9
	bne _022C2914
	ldr r0, [r2]
	cmp r0, #4
	cmpne r0, #6
	bne _022C2914
	ldrb r3, [ip, #4]
	ldrb r1, [ip, #5]
	ldrb r7, [ip, #6]
	ldrb sb, [ip, #7]
	orr r1, r3, r1, lsl #8
	orr r1, r1, r7, lsl #16
	ldr r2, [r2, #0x14]
	orr r1, r1, sb, lsl #24
	cmp r2, r1
	bne _022C2914
	cmp r0, #4
	moveq r1, #5
	movne r1, #7
	mov r0, r5
	mov r2, r4
	bl WBTi_NotifyCompletionCallback
	b _022C2914
_022C2904:
	mov r2, r4
	mov r1, #0xf
	mov r3, #3
	bl WBTi_NotifySystemCallback
_022C2914:
	ldr r0, [r5, #0x30c]
	tst r0, r6, lsl r4
	cmpne r8, #4
	cmpne r8, #6
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	mov r0, r5
	mov r1, r8
	mov r2, r4
	mov r3, #0
	bl WBTi_NotifySystemCallback
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022C2940: .word ov00_02318064
_022C2944: .word ov00_02318060
	arm_func_end WBT_CallPacketRecvHook

	arm_func_start WBT_InitContext
WBT_InitContext: ; 0x022C2948
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r2
	str r1, [r5, #8]
	str r4, [r5, #0xc]
	mvn r0, #0
	str r0, [r5, #0x300]
	str r0, [r5, #0x304]
	str r0, [r5, #0x308]
	mov r1, #0
	str r1, [r5]
	str r1, [r5, #4]
	strb r1, [r5, #0x2f8]
	str r0, [r5, #0x2fc]
	add r0, r5, #0x10
	mov r2, #0x9c
	str r1, [r5, #0x30c]
	bl MI_CpuFill8
	add r0, r5, #0xac
	mov r1, #0
	mov r2, #0x240
	bl MI_CpuFill8
	mov r0, r5
	mov r1, r4
	bl WBT_ResetContext
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end WBT_InitContext

	arm_func_start WBT_ResetContext
WBT_ResetContext: ; 0x022C29B0
	mvn r2, #0
	str r2, [r0, #0x2ec]
	add r2, r0, #0x200
	mov r3, #0
	strh r3, [r2, #0xf0]
	strh r3, [r2, #0xf2]
	str r3, [r0, #0x2f4]
	str r1, [r0, #0xc]
	ldr r3, [r0]
	cmp r3, #0
	beq _022C29F8
	mov r1, #0
_022C29E0:
	ldr r2, [r3]
	str r2, [r0]
	str r1, [r3, #4]
	ldr r3, [r0]
	cmp r3, #0
	bne _022C29E0
_022C29F8:
	mov r2, #0
	str r2, [r0, #0x10]
	strh r2, [r0, #0x18]
	strh r2, [r0, #0x1a]
	mov r1, r2
_022C2A0C:
	add r2, r2, #1
	strb r1, [r0, #0xae]
	cmp r2, #0x10
	add r0, r0, #0x24
	blt _022C2A0C
	bx lr
	arm_func_end WBT_ResetContext

	arm_func_start WBT_PostCommand
WBT_PostCommand: ; 0x022C2A24
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r1
	mov r8, r0
	mov r6, r2
	mov r5, r3
	bl OS_DisableInterrupts
	mov r4, r0
	cmp r7, #0
	beq _022C2A90
	ldr r0, [r8]
	mov r1, r8
	cmp r0, #0
	beq _022C2A68
_022C2A58:
	ldr r1, [r1]
	ldr r0, [r1]
	cmp r0, #0
	bne _022C2A58
_022C2A68:
	str r7, [r1]
	mov r0, #0
	str r0, [r7]
	strh r6, [r7, #0xc]
	str r5, [r7, #0xa0]
	ldr r0, [r8]
	cmp r0, r7
	bne _022C2A90
	mov r0, r8
	bl WBTi_SwitchNextCommand
_022C2A90:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end WBT_PostCommand

	arm_func_start WBT_CancelCommand
WBT_CancelCommand: ; 0x022C2A9C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	mov sb, r1
	bl OS_DisableInterrupts
	ldr r6, [sl]
	str r0, [sp]
	cmp r6, #0
	addne r8, r6, #4
	moveq r8, #0
	cmp r8, #0
	beq _022C2BA8
	ldrh r0, [r8, #8]
	mov fp, #0x10
	mov r7, #0
	and sb, sb, r0
	mov r4, fp
	mov r5, #1
_022C2AE0:
	cmp sb, r5, lsl r7
	mov r2, r5, lsl r7
	blt _022C2B6C
	tst r2, sb
	mvneq r0, r2
	andeq sb, sb, r0
	beq _022C2B64
	ldr r0, [r6, #0xa0]
	cmp r0, #0
	beq _022C2B34
	str r4, [r8, #4]
	ldrh r3, [r8, #8]
	mvn r0, r2
	mov r1, r8
	and r0, r3, r0
	strh r0, [r8, #8]
	strh r2, [r8, #0xa]
	ldr r0, [sl, #8]
	ldr r2, [r6, #0xa0]
	blx r2
	b _022C2B64
_022C2B34:
	ldr r0, [r8, #0x10]
	cmp r0, #0
	beq _022C2B64
	str fp, [r8, #4]
	ldrh r3, [r8, #8]
	mvn r1, r2
	mov r0, r8
	and r1, r3, r1
	strh r1, [r8, #8]
	strh r2, [r8, #0xa]
	ldr r1, [r8, #0x10]
	blx r1
_022C2B64:
	add r7, r7, #1
	b _022C2AE0
_022C2B6C:
	ldrh r0, [r8, #8]
	cmp r0, #0
	bne _022C2BA8
	ldr r2, [sl]
	sub r1, r5, #1
	ldr r0, [r2]
	str r0, [sl]
_022C2B88:
	ldr r0, [sl, #4]
	subs r1, r1, #1
	str r0, [r2]
	str r2, [sl, #4]
	add r2, r2, #0xa4
	bpl _022C2B88
	mov r0, sl
	bl WBTi_SwitchNextCommand
_022C2BA8:
	ldr r0, [sp]
	bl OS_RestoreInterrupts
	mov r0, sb
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end WBT_CancelCommand

	arm_func_start WBT_GetBitmapLength
WBT_GetBitmapLength: ; 0x022C2BB8
	stmdb sp!, {r3, lr}
	add r0, r0, #0x200
	ldrsh r2, [r0, #0xf0]
	add r0, r1, r2
	mov r1, r2
	sub r0, r0, #1
	bl _s32_div_f
	add r0, r0, #0x1f
	bic r0, r0, #0x1f
	mov r0, r0, lsl #2
	ldmia sp!, {r3, pc}
	arm_func_end WBT_GetBitmapLength

	arm_func_start WBT_RegisterBlockInfo
WBT_RegisterBlockInfo: ; 0x022C2BE4
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	mov r4, r1
	mov r7, r2
	mov r6, r3
	bl OS_DisableInterrupts
	ldr r1, [r8, #0x2f4]
	mov r5, r0
	cmp r1, #0
	add r0, r8, #0x2f4
	beq _022C2C20
_022C2C10:
	add r0, r1, #0x28
	ldr r1, [r1, #0x28]
	cmp r1, #0
	bne _022C2C10
_022C2C20:
	str r4, [r0]
	mov r1, #0
	str r1, [r4, #0x28]
	ldr r0, [sp, #0x1c]
	str r7, [r4]
	str r0, [r4, #4]
	cmp r6, #0
	mov r2, #0x20
	bne _022C2C50
	add r0, r4, #8
	bl MI_CpuFill8
	b _022C2C5C
_022C2C50:
	mov r0, r6
	add r1, r4, #8
	bl MI_CpuCopy8
_022C2C5C:
	ldr r0, [sp, #0x18]
	mov r1, #0
	str r0, [r4, #0x2c]
	cmp r0, #0
	strh r1, [r4, #0x30]
	moveq r1, #1
	mov r0, r5
	strh r1, [r4, #0x32]
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end WBT_RegisterBlockInfo

	arm_func_start WBT_UnregisterBlockInfo
WBT_UnregisterBlockInfo: ; 0x022C2C84
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, #0
	bl OS_DisableInterrupts
	ldr r3, [r6, #0x2f4]
	add r2, r6, #0x2f4
	cmp r3, #0
	beq _022C2CD4
_022C2CA8:
	ldr r1, [r3]
	cmp r1, r5
	bne _022C2CC4
	ldr r1, [r3, #0x28]
	mov r4, r3
	str r1, [r2]
	b _022C2CD4
_022C2CC4:
	add r2, r3, #0x28
	ldr r3, [r3, #0x28]
	cmp r3, #0
	bne _022C2CA8
_022C2CD4:
	bl OS_RestoreInterrupts
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end WBT_UnregisterBlockInfo

	arm_func_start WBT_GetRegisteredCount
WBT_GetRegisteredCount: ; 0x022C2CE0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, #0
	bl OS_DisableInterrupts
	ldr r1, [r5, #0x2f4]
	cmp r1, #0
	beq _022C2D0C
_022C2CFC:
	ldr r1, [r1, #0x28]
	add r4, r4, #1
	cmp r1, #0
	bne _022C2CFC
_022C2D0C:
	bl OS_RestoreInterrupts
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end WBT_GetRegisteredCount

