	.include "asm/macros.inc"
	.include "asm/include/main_frag_WMSP_SetMPParameterCore.inc"

	.text

	arm_func_start WMSP_SetMPParameterCore
WMSP_SetMPParameterCore: ; 0x027E841C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r2, _027E872C ; =_027F8878
	mov r4, r0
	ldr r8, [r2, #0x550]
	ldr r7, [r4]
	ldrh r0, [r8]
	mov sb, r1
	add r0, r0, #0xf7
	add r0, r0, #0xff00
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	cmp r0, #1
	mov r6, #0
	bhi _027E8460
	tst r7, #0x2c00
	bicne r7, r7, #0x2c00
	movne r6, #3
_027E8460:
	bl OS_DisableInterrupts
	mov r5, r0
	cmp sb, #0
	beq _027E84E8
	ldr r0, _027E8730 ; =0x00003FFF
	str r0, [sb]
	ldrh r0, [r8, #0x58]
	strh r0, [sb, #4]
	ldrh r0, [r8, #0x5a]
	strh r0, [sb, #6]
	ldrh r0, [r8, #0x5c]
	strh r0, [sb, #8]
	ldrh r0, [r8, #0x30]
	strh r0, [sb, #0xa]
	ldrh r0, [r8, #0x32]
	strh r0, [sb, #0xc]
	ldrh r0, [r8, #0x44]
	strh r0, [sb, #0xe]
	ldrh r0, [r8, #0x46]
	strh r0, [sb, #0x10]
	ldrh r0, [r8, #0x40]
	strh r0, [sb, #0x12]
	ldrh r0, [r8, #0x42]
	strh r0, [sb, #0x14]
	ldrh r0, [r8, #0x98]
	strh r0, [sb, #0x16]
	ldrh r0, [r8, #0x92]
	strb r0, [sb, #0x18]
	ldrh r0, [r8, #0x94]
	strb r0, [sb, #0x19]
	ldrh r0, [r8, #0x9a]
	strb r0, [sb, #0x1a]
	ldrh r0, [r8, #0x9c]
	strb r0, [sb, #0x1b]
_027E84E8:
	tst r7, #1
	beq _027E8508
	ldrh r1, [r4, #4]
	add r0, r8, #0x700
	cmp r1, #0
	moveq r1, #0x10
	strh r1, [r8, #0x58]
	strh r1, [r0, #0xc0]
_027E8508:
	tst r7, #2
	beq _027E8534
	ldrh r1, [r4, #6]
	add r0, r8, #0x700
	cmp r1, #0
	moveq r1, #0x10
	strh r1, [r8, #0x5a]
	strh r1, [r0, #0xc2]
	ldrsh r0, [r8, #0x62]
	cmp r0, r1
	strgth r1, [r8, #0x62]
_027E8534:
	tst r7, #4
	beq _027E8560
	ldrh r1, [r4, #8]
	add r0, r8, #0x700
	cmp r1, #0
	moveq r1, #0x10
	strh r1, [r8, #0x5c]
	strh r1, [r0, #0xc4]
	ldrsh r0, [r8, #0x62]
	cmp r0, r1
	strgth r1, [r8, #0x62]
_027E8560:
	tst r7, #8
	beq _027E858C
	ldrh r0, [r4, #0xa]
	ldrh r2, [r8, #0x34]
	add r1, r0, #1
	bic r1, r1, #1
	mov r1, r1, lsl #0x10
	cmp r2, r1, lsr #16
	movlo r6, #6
	blo _027E858C
	bl WMSP_SetParentSize
_027E858C:
	tst r7, #0x10
	beq _027E85B8
	ldrh r0, [r4, #0xc]
	add r1, r0, #1
	bic r1, r1, #1
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	cmp r1, #0x200
	movhi r6, #6
	bhi _027E85B8
	bl WMSP_SetChildSize
_027E85B8:
	tst r7, #0x20
	beq _027E860C
	ldrh r0, [r4, #0xe]
	ldr r1, _027E8734 ; =0x00002710
	cmp r0, r1
	movhi r6, #6
	bhi _027E860C
	ldr r1, _027E8738 ; =0x000082EA
	mov r2, #0
	umull sb, r3, r0, r1
	mla r3, r0, r2, r3
	mla r3, r2, r1, r3
	mov r2, sb, lsr #6
	orr r2, r2, r3, lsl #26
	mov r1, r3, lsr #6
	mov r2, r2, lsr #0xa
	strh r0, [r8, #0x44]
	orr r2, r2, r1, lsl #22
	str r2, [r8, #0x48]
	mov r0, r1, lsr #0xa
	str r0, [r8, #0x4c]
_027E860C:
	tst r7, #0x40
	beq _027E8660
	ldrh r0, [r4, #0x10]
	ldr r1, _027E8734 ; =0x00002710
	cmp r0, r1
	movhi r6, #6
	bhi _027E8660
	ldr r1, _027E8738 ; =0x000082EA
	mov r2, #0
	umull sb, r3, r0, r1
	mla r3, r0, r2, r3
	mla r3, r2, r1, r3
	mov r2, sb, lsr #6
	orr r2, r2, r3, lsl #26
	mov r1, r3, lsr #6
	mov r2, r2, lsr #0xa
	strh r0, [r8, #0x46]
	orr r2, r2, r1, lsl #22
	str r2, [r8, #0x50]
	mov r0, r1, lsr #0xa
	str r0, [r8, #0x54]
_027E8660:
	tst r7, #0x80
	beq _027E8694
	ldrh r1, [r4, #0x12]
	cmp r1, #0xbe
	bls _027E8688
	cmp r1, #0xdc
	blo _027E8690
	ldr r0, _027E873C ; =0x00000106
	cmp r1, r0
	bhi _027E8690
_027E8688:
	strh r1, [r8, #0x40]
	b _027E8694
_027E8690:
	mov r6, #6
_027E8694:
	tst r7, #0x100
	beq _027E86C8
	ldrh r1, [r4, #0x14]
	cmp r1, #0xbe
	bls _027E86BC
	cmp r1, #0xdc
	blo _027E86C4
	ldr r0, _027E873C ; =0x00000106
	cmp r1, r0
	bhi _027E86C4
_027E86BC:
	strh r1, [r8, #0x42]
	b _027E86C8
_027E86C4:
	mov r6, #6
_027E86C8:
	tst r7, #0x200
	ldrneh r1, [r4, #0x16]
	addne r0, r8, #0x700
	strneh r1, [r8, #0x98]
	strneh r1, [r0, #0xca]
	tst r7, #0x400
	ldrneb r0, [r4, #0x18]
	strneh r0, [r8, #0x92]
	tst r7, #0x800
	ldrneb r0, [r4, #0x19]
	strneh r0, [r8, #0x94]
	tst r7, #0x1000
	ldrneb r1, [r4, #0x1a]
	addne r0, r8, #0x700
	strneh r1, [r8, #0x9a]
	ldrneh r1, [r8, #0x9a]
	strneh r1, [r0, #0xcc]
	tst r7, #0x2000
	ldrneb r0, [r4, #0x1b]
	strneh r0, [r8, #0x9c]
	mov r0, r5
	bl OS_RestoreInterrupts
	mov r0, r6
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_027E872C: .word _027F8878
_027E8730: .word 0x00003FFF
_027E8734: .word 0x00002710
_027E8738: .word 0x000082EA
_027E873C: .word 0x00000106
	arm_func_end WMSP_SetMPParameterCore
