	.include "asm/macros.inc"
	.include "g2d_g2d_NFT_load.inc"

	.text

	arm_func_start NNSi_G2dGetUnpackedFont
NNSi_G2dGetUnpackedFont: ; 0x0232BA74
	stmdb sp!, {r4, r5, r6, lr}
	movs r6, r0
	mov r5, r1
	mov r4, #0
	beq _0232BAEC
	cmp r6, #0
	beq _0232BAA4
	ldr r1, [r6]
	ldr r0, _0232BBBC ; =0x4E465452
	cmp r1, r0
	moveq r0, #1
	beq _0232BAA8
_0232BAA4:
	mov r0, #0
_0232BAA8:
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	cmp r0, #0
	beq _0232BAF0
	cmp r6, #0
	beq _0232BAD8
	ldrh r1, [r6, #6]
	ldr r0, _0232BBC0 ; =0x00000101
	cmp r1, r0
	movhs r0, #1
	bhs _0232BADC
_0232BAD8:
	mov r0, #0
_0232BADC:
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	b _0232BAF0
_0232BAEC:
	mov r0, r4
_0232BAF0:
	cmp r0, #0
	bne _0232BB70
	cmp r6, #0
	beq _0232BB5C
	beq _0232BB18
	ldr r1, [r6]
	ldr r0, _0232BBBC ; =0x4E465452
	cmp r1, r0
	moveq r0, #1
	beq _0232BB1C
_0232BB18:
	mov r0, #0
_0232BB1C:
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	cmp r0, #0
	beq _0232BB60
	cmp r6, #0
	beq _0232BB48
	ldrh r0, [r6, #6]
	cmp r0, #0x100
	movhs r0, #1
	bhs _0232BB4C
_0232BB48:
	mov r0, #0
_0232BB4C:
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	b _0232BB60
_0232BB5C:
	mov r0, #0
_0232BB60:
	cmp r0, #0
	bne _0232BB6C
	bl OS_Terminate
_0232BB6C:
	mov r4, #1
_0232BB70:
	mov r0, r6
	bl NNSi_G2dUnpackNFT
	ldr r1, _0232BBC4 ; =0x46494E46
	mov r0, r6
	bl NNS_G2dFindBinaryBlock
	cmp r0, #0
	moveq r0, #0
	streq r0, [r5]
	ldmeqia sp!, {r4, r5, r6, pc}
	add r0, r0, #8
	str r0, [r5]
	cmp r4, #0
	beq _0232BBB4
	ldr r0, [r5]
	mov r1, #0
	ldr r0, [r0, #8]
	strb r1, [r0, #7]
_0232BBB4:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0232BBBC: .word 0x4E465452
_0232BBC0: .word 0x00000101
_0232BBC4: .word 0x46494E46
	arm_func_end NNSi_G2dGetUnpackedFont

	arm_func_start NNSi_G2dUnpackNFT
NNSi_G2dUnpackNFT: ; 0x0232BBC8
	stmdb sp!, {r4, r5, r6, lr}
	ldrh r1, [r0, #0xc]
	ldrh r3, [r0, #0xe]
	mov r2, #0
	add r1, r0, r1
	cmp r3, #0
	ldmleia sp!, {r4, r5, r6, pc}
	ldr r3, _0232BC94 ; =0x46494E46
	ldr ip, _0232BC98 ; =0x43574448
	ldr r4, _0232BC9C ; =0x434D4150
	ldr lr, _0232BCA0 ; =0x43474C50
_0232BBF4:
	ldr r5, [r1]
	cmp r5, r4
	bhi _0232BC0C
	bhs _0232BC68
	cmp r5, lr
	b _0232BC78
_0232BC0C:
	cmp r5, ip
	bhi _0232BC1C
	beq _0232BC54
	b _0232BC78
_0232BC1C:
	cmp r5, r3
	bne _0232BC78
	ldr r5, [r1, #0x10]
	add r5, r5, r0
	str r5, [r1, #0x10]
	ldr r5, [r1, #0x14]
	cmp r5, #0
	addne r5, r5, r0
	strne r5, [r1, #0x14]
	ldr r5, [r1, #0x18]
	cmp r5, #0
	addne r5, r5, r0
	strne r5, [r1, #0x18]
	b _0232BC78
_0232BC54:
	ldr r5, [r1, #0xc]
	cmp r5, #0
	addne r5, r5, r0
	strne r5, [r1, #0xc]
	b _0232BC78
_0232BC68:
	ldr r5, [r1, #0x10]
	cmp r5, #0
	addne r5, r5, r0
	strne r5, [r1, #0x10]
_0232BC78:
	ldrh r5, [r0, #0xe]
	ldr r6, [r1, #4]
	add r2, r2, #1
	cmp r2, r5
	add r1, r1, r6
	blt _0232BBF4
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0232BC94: .word 0x46494E46
_0232BC98: .word 0x43574448
_0232BC9C: .word 0x434D4150
_0232BCA0: .word 0x43474C50
	arm_func_end NNSi_G2dUnpackNFT
