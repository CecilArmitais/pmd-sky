	.include "asm/macros.inc"
	.include "overlay_02_cell.inc"

	.text

	arm_func_start Dwci_CelllInit
Dwci_CelllInit: ; 0x0234D004
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov r0, #0x450
	mov r1, #4
	bl Dwci_HeaplAllocEx
	ldr sl, _0234D0D4 ; =ov02_0235AB74
	mov r8, #0
	mov sb, r8
	str r0, [sl]
	mov r7, #0x20
	mov r6, #0x10
	mov r5, #0x40
	mov r4, #0x7f
_0234D034:
	ldr r1, [sl]
	mov r0, r7
	mov r2, r6
	add r1, r1, sb
	bl Dwci_QuelFormEx
	ldr r1, [sl]
	add r1, r1, sb
	str r0, [r1, #0x224]
	bl Dwci_LstlForm
	ldr r2, [sl]
	mov r1, r5
	add r2, r2, sb
	str r0, [r2, #0x220]
	mov r0, r8
	bl Dwci_ObjlGetOam
	ldr r2, [sl]
	mov r1, r4
	add r2, r2, sb
	str r0, [r2, #0x208]
	mov r0, r8
	bl Dwci_ObjlGetOam
	add r1, r0, #8
	ldr r0, [sl]
	add r0, r0, sb
	str r1, [r0, #0x218]
	ldr r0, [sl]
	add r1, r0, sb
	ldr r0, [r1, #0x220]
	add r1, r1, #0x200
	bl Dwci_LstlPushFront
	ldr r0, [sl]
	add r1, r0, sb
	ldr r0, [r1, #0x220]
	add r1, r1, #0x210
	bl Dwci_LstlPushBack
	add sb, sb, #0x228
	add r8, r8, #1
	cmp r8, #2
	blt _0234D034
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_0234D0D4: .word ov02_0235AB74
	arm_func_end Dwci_CelllInit

	arm_func_start Dwci_CelllEnd
Dwci_CelllEnd: ; 0x0234D0D8
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, #0
	ldr r4, _0234D124 ; =ov02_0235AB74
	mov r6, r5
_0234D0E8:
	ldr r0, [r4]
	add r0, r0, r6
	ldr r0, [r0, #0x220]
	bl Dwci_LstlDelete
	ldr r0, [r4]
	add r0, r0, r6
	ldr r0, [r0, #0x224]
	bl Dwci_QuelDelete
	add r5, r5, #1
	cmp r5, #2
	add r6, r6, #0x228
	blt _0234D0E8
	ldr r0, _0234D128 ; =ov02_0235AB74
	bl Dwci_HeaplFree
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0234D124: .word ov02_0235AB74
_0234D128: .word ov02_0235AB74
	arm_func_end Dwci_CelllEnd

	arm_func_start Dwci_CelllForm
Dwci_CelllForm: ; 0x0234D12C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov sb, r0
	mov r0, #0x228
	mul r7, sb, r0
	ldr r0, _0234D284 ; =ov02_0235AB74
	mov r8, r1
	ldr r0, [r0]
	mov r5, r2
	add r0, r0, r7
	ldr r0, [r0, #0x224]
	bl Dwci_QuelPopBack
	mov r4, r0
	mov r0, #1
	bl OS_DisableIrqMask
	mov r6, r0
	cmp r5, #0
	mov r0, #0x228
	beq _0234D1F0
	ldr r1, _0234D284 ; =ov02_0235AB74
	ldr r1, [r1]
	mla r0, sb, r0, r1
	add r5, r0, #0x200
	add r0, r0, #0x210
	cmp r5, r0
	beq _0234D1D0
	add r0, r1, r7
	add r1, r0, #0x210
_0234D198:
	ldrb r3, [r5, #0xc]
	ldmib r5, {r0, sb}
	add sb, sb, r3, lsl #3
	ldr r2, [r0, #8]
	add r3, sb, r8, lsl #3
	cmp r3, r2
	bhi _0234D1C4
	mov r1, r4
	str sb, [r4, #8]
	bl Dwci_LstlInsert
	b _0234D1D0
_0234D1C4:
	mov r5, r0
	cmp r0, r1
	bne _0234D198
_0234D1D0:
	ldr r0, _0234D284 ; =ov02_0235AB74
	ldr r0, [r0]
	add r0, r0, r7
	add r0, r0, #0x210
	cmp r5, r0
	bne _0234D270
	bl OS_Terminate
	b _0234D270
_0234D1F0:
	ldr r1, _0234D284 ; =ov02_0235AB74
	ldr r1, [r1]
	mla r0, sb, r0, r1
	add r5, r0, #0x210
	add r0, r0, #0x200
	cmp r5, r0
	beq _0234D254
	add r0, r1, r7
	add r0, r0, #0x200
_0234D214:
	ldr sb, [r5]
	ldr r3, [r5, #8]
	ldrb r1, [sb, #0xc]
	ldr r2, [sb, #8]
	sub r3, r3, r8, lsl #3
	add r1, r2, r1, lsl #3
	cmp r3, r1
	blo _0234D248
	mov r0, r5
	mov r1, r4
	str r3, [r4, #8]
	bl Dwci_LstlInsert
	b _0234D254
_0234D248:
	mov r5, sb
	cmp sb, r0
	bne _0234D214
_0234D254:
	ldr r0, _0234D284 ; =ov02_0235AB74
	ldr r0, [r0]
	add r0, r0, r7
	add r0, r0, #0x200
	cmp r5, r0
	bne _0234D270
	bl OS_Terminate
_0234D270:
	mov r0, r6
	bl OS_EnableIrqMask
	mov r0, r4
	strb r8, [r4, #0xc]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_0234D284: .word ov02_0235AB74
	arm_func_end Dwci_CelllForm

	arm_func_start Dwci_CelllDelete
Dwci_CelllDelete: ; 0x0234D288
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldrb r0, [r5, #0xc]
	mov r4, #0
	mov r3, r4
	cmp r0, #0
	ldr r2, [r5, #8]
	ble _0234D2CC
	ldr r0, _0234D300 ; =0xC1FFFCFF
_0234D2AC:
	ldr r1, [r2]
	add r3, r3, #1
	and r1, r1, r0
	orr r1, r1, #0x200
	str r1, [r2], #8
	ldrb r1, [r5, #0xc]
	cmp r3, r1
	blt _0234D2AC
_0234D2CC:
	mov r0, r5
	bl Dwci_LstlErase
	ldr r0, _0234D304 ; =ov02_0235AB74
	ldr r1, [r0]
	add r0, r1, #0x228
	cmp r5, r0
	movhs r4, #1
	mov r0, #0x228
	mla r0, r4, r0, r1
	ldr r0, [r0, #0x224]
	mov r1, r5
	bl Dwci_QuelPushBack
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0234D300: .word 0xC1FFFCFF
_0234D304: .word ov02_0235AB74
	arm_func_end Dwci_CelllDelete

	arm_func_start Dwci_CelllGetObj
Dwci_CelllGetObj: ; 0x0234D308
	ldr r0, [r0, #8]
	add r0, r0, r1, lsl #3
	bx lr
	arm_func_end Dwci_CelllGetObj

	arm_func_start Dwci_CelllGetObjNum
Dwci_CelllGetObjNum: ; 0x0234D314
	ldrb r0, [r0, #0xc]
	bx lr
	arm_func_end Dwci_CelllGetObjNum

	arm_func_start Dwci_CelllSetEffect
Dwci_CelllSetEffect: ; 0x0234D31C
	stmdb sp!, {r4, lr}
	cmp r1, #0
	ldr ip, [r0, #8]
	blt _0234D368
	cmp r2, #0x100
	cmpne r2, #0x300
	ldr r0, _0234D3BC ; =0xC1FFFCFF
	beq _0234D350
	ldr r3, [ip, r1, lsl #3]
	and r0, r3, r0
	orr r0, r0, r2
	str r0, [ip, r1, lsl #3]
	ldmia sp!, {r4, pc}
_0234D350:
	ldr r4, [ip, r1, lsl #3]
	and r0, r4, r0
	orr r0, r0, r2
	orr r0, r0, r3, lsl #25
	str r0, [ip, r1, lsl #3]
	ldmia sp!, {r4, pc}
_0234D368:
	ldrb r4, [r0, #0xc]
	mov r1, #0
	cmp r4, #0
	ldmleia sp!, {r4, pc}
	ldr lr, _0234D3BC ; =0xC1FFFCFF
_0234D37C:
	cmp r2, #0x100
	cmpne r2, #0x300
	ldr r4, [ip, r1, lsl #3]
	beq _0234D398
	and r4, r4, lr
	orr r4, r4, r2
	b _0234D3A4
_0234D398:
	and r4, r4, lr
	orr r4, r4, r2
	orr r4, r4, r3, lsl #25
_0234D3A4:
	str r4, [ip, r1, lsl #3]
	ldrb r4, [r0, #0xc]
	add r1, r1, #1
	cmp r1, r4
	blt _0234D37C
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234D3BC: .word 0xC1FFFCFF
	arm_func_end Dwci_CelllSetEffect

	arm_func_start Dwci_CelllSetPalette
Dwci_CelllSetPalette: ; 0x0234D3C0
	stmdb sp!, {r4, lr}
	cmp r1, #0
	ldr ip, [r0, #8]
	blt _0234D3F8
	ldr r0, [ip, r1, lsl #3]
	add lr, ip, r1, lsl #3
	bic r0, r0, #0xc00
	orr r0, r0, r2, lsl #10
	str r0, [ip, r1, lsl #3]
	ldrh r0, [lr, #4]
	bic r0, r0, #0xf000
	orr r0, r0, r3, lsl #12
	strh r0, [lr, #4]
	ldmia sp!, {r4, pc}
_0234D3F8:
	ldrb r1, [r0, #0xc]
	mov r4, #0
	cmp r1, #0
	ldmleia sp!, {r4, pc}
_0234D408:
	ldr r1, [ip, r4, lsl #3]
	add lr, ip, r4, lsl #3
	bic r1, r1, #0xc00
	orr r1, r1, r2, lsl #10
	str r1, [ip, r4, lsl #3]
	ldrh r1, [lr, #4]
	add r4, r4, #1
	bic r1, r1, #0xf000
	orr r1, r1, r3, lsl #12
	strh r1, [lr, #4]
	ldrb r1, [r0, #0xc]
	cmp r4, r1
	blt _0234D408
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_CelllSetPalette

	arm_func_start Dwci_CelllSetPosition
Dwci_CelllSetPosition: ; 0x0234D440
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x10
	cmp r1, #0
	ldr r5, [r0, #8]
	blt _0234D47C
	ldr r4, [r5, r1, lsl #3]
	ldr r0, _0234D528 ; =0xFE00FF00
	and r3, r3, #0xff
	and r0, r4, r0
	mov r2, r2, lsl #0x17
	orr r0, r0, r3
	orr r0, r0, r2, lsr #7
	add sp, sp, #0x10
	str r0, [r5, r1, lsl #3]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0234D47C:
	ldr r1, [r5]
	ldr ip, _0234D528 ; =0xFE00FF00
	and r6, r3, #0xff
	and r7, r1, ip
	mov sb, r1
	ldr r1, _0234D52C ; =0x01FF0000
	mov r8, r2, lsl #0x17
	orr r6, r7, r6
	orr r6, r6, r8, lsr #7
	str r6, [r5]
	ldrb r6, [r0, #0xc]
	and r4, sb, r1
	and lr, sb, #0xff
	mov r7, r4, lsr #0x10
	str r7, [sp, #0xc]
	cmp r6, #1
	str lr, [sp, #8]
	sub r6, r2, r4, lsr #16
	sub r7, r3, lr
	mov r4, #1
	addle sp, sp, #0x10
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0234D4D4:
	ldr r2, [r5, r4, lsl #3]
	and r3, r2, #0xff
	mov sb, r2
	and lr, r2, r1
	add r8, r3, r7
	add r2, r6, lr, lsr #16
	and sb, sb, ip
	and r8, r8, #0xff
	mov sl, r2, lsl #0x17
	orr r2, sb, r8
	orr r2, r2, sl, lsr #7
	str r2, [r5, r4, lsl #3]
	ldrb r2, [r0, #0xc]
	add r4, r4, #1
	mov r8, lr, lsr #0x10
	cmp r4, r2
	blt _0234D4D4
	str r3, [sp]
	str r8, [sp, #4]
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_0234D528: .word 0xFE00FF00
_0234D52C: .word 0x01FF0000
	arm_func_end Dwci_CelllSetPosition

	arm_func_start Dwci_CelllSetPriority
Dwci_CelllSetPriority: ; 0x0234D530
	stmdb sp!, {r3, lr}
	cmp r1, #0
	ldr ip, [r0, #8]
	blt _0234D558
	add r1, ip, r1, lsl #3
	ldrh r0, [r1, #4]
	bic r0, r0, #0xc00
	orr r0, r0, r2, lsl #10
	strh r0, [r1, #4]
	ldmia sp!, {r3, pc}
_0234D558:
	ldrb r1, [r0, #0xc]
	mov lr, #0
	cmp r1, #0
	ldmleia sp!, {r3, pc}
_0234D568:
	add r3, ip, lr, lsl #3
	ldrh r1, [r3, #4]
	add lr, lr, #1
	bic r1, r1, #0xc00
	orr r1, r1, r2, lsl #10
	strh r1, [r3, #4]
	ldrb r1, [r0, #0xc]
	cmp lr, r1
	blt _0234D568
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_CelllSetPriority

	arm_func_start Dwci_CelllGetPosition
Dwci_CelllGetPosition: ; 0x0234D590
	stmdb sp!, {r3, lr}
	ldr lr, [r0, #8]
	ldr r0, _0234D5BC ; =0x01FF0000
	ldr ip, [lr, r1, lsl #3]
	and r0, ip, r0
	mov r0, r0, lsr #0x10
	str r0, [r2]
	ldr r0, [lr, r1, lsl #3]
	and r0, r0, #0xff
	str r0, [r3]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234D5BC: .word 0x01FF0000
	arm_func_end Dwci_CelllGetPosition
