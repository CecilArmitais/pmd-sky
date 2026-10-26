	.include "asm/macros.inc"
	.include "include/ghttpEncryption.inc"

	.text

	arm_func_start ghttpSetRequestEncryptionEngine
ghttpSetRequestEncryptionEngine: ; 0x022F9EE8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r1
	bl ghiRequestToConnection
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r4, #0x194]
	cmp r1, r5
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r4, #0x190]
	cmp r0, #0
	cmpne r1, r5
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	cmp r5, #0
	bne _022F9F48
	ldr r0, [r4, #0x14]
	ldr r1, _022F9F9C ; =ov00_0231A804
	mov r2, #8
	bl strncmp
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
_022F9F48:
	str r5, [r4, #0x194]
	cmp r5, #0
	bne _022F9F64
	mov r0, #0
	str r0, [r4, #0x190]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
_022F9F64:
	mov r2, #0
	ldr r1, _022F9FA0 ; =ghiEncryptorSslInitFunc
	str r2, [r4, #0x190]
	ldr r0, _022F9FA4 ; =ghiEncryptorSslCleanupFunc
	str r1, [r4, #0x1a0]
	ldr r1, _022F9FA8 ; =ghiEncryptorSslEncryptFunc
	str r0, [r4, #0x1a4]
	ldr r0, _022F9FAC ; =ghiEncryptorSslDecryptFunc
	str r1, [r4, #0x1a8]
	str r0, [r4, #0x1ac]
	str r2, [r4, #0x198]
	str r2, [r4, #0x19c]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F9F9C: .word ov00_0231A804
_022F9FA0: .word ghiEncryptorSslInitFunc
_022F9FA4: .word ghiEncryptorSslCleanupFunc
_022F9FA8: .word ghiEncryptorSslEncryptFunc
_022F9FAC: .word ghiEncryptorSslDecryptFunc
	arm_func_end ghttpSetRequestEncryptionEngine

	arm_func_start ghiEncryptorWriteNBOLength
ghiEncryptorWriteNBOLength: ; 0x022F9FB0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov ip, r1, lsr #0x18
	mov r4, r1, lsl #0x18
	mov r3, r1, lsr #8
	mov lr, r1, lsl #8
	and r1, r3, #0xff00
	and ip, ip, #0xff
	and r3, lr, #0xff0000
	orr r1, ip, r1
	orr r1, r3, r1
	and r4, r4, #0xff000000
	orr r1, r4, r1
	str r1, [sp]
	cmp r2, #4
	add r3, sp, #0
	addhi sp, sp, #4
	ldmhiia sp!, {r3, r4, pc}
	rsb r1, r2, #4
	add r1, r3, r1
	bl memcpy
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end ghiEncryptorWriteNBOLength

	arm_func_start ghiEncryptorReadNBOLength
ghiEncryptorReadNBOLength: ; 0x022FA00C
	stmdb sp!, {r4, lr}
	mov r4, r1
	cmp r2, #4
	movhi r0, #0
	ldmhiia sp!, {r4, pc}
	rsb r1, r2, #4
	add r1, r4, r1
	bl ghiReadDataFromBufferFixed
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr ip, [r4]
	mov r0, #1
	mov r2, ip, lsr #0x18
	mov r1, ip, lsr #8
	mov r3, ip, lsl #8
	mov ip, ip, lsl #0x18
	and r2, r2, #0xff
	and r1, r1, #0xff00
	and r3, r3, #0xff0000
	orr r1, r2, r1
	and r2, ip, #0xff000000
	orr r1, r3, r1
	orr r1, r2, r1
	str r1, [r4]
	ldmia sp!, {r4, pc}
	arm_func_end ghiEncryptorReadNBOLength

	arm_func_start ghiEncryptorParseASN1Sequence
ghiEncryptorParseASN1Sequence: ; 0x022FA074
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r4, r1
	mov r3, #0
	add r1, sp, #0
	mov r2, #1
	mov r5, r0
	strb r3, [sp]
	bl ghiReadDataFromBufferFixed
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldrsb r0, [sp]
	cmp r0, #0x30
	addne sp, sp, #8
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	add r1, sp, #0
	mov r0, r5
	mov r2, #1
	bl ghiReadDataFromBufferFixed
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldrsb r2, [sp]
	and r0, r2, #0x80
	cmp r0, #0x80
	bne _022FA144
	eor r0, r2, #0x80
	strb r0, [sp]
	ldrsb r2, [sp]
	mov r3, #0
	add r1, sp, #4
	mov r0, r5
	str r3, [sp, #4]
	bl ghiEncryptorReadNBOLength
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r5, #0xc]
	ldr r0, [r5, #0x10]
	ldr r2, [sp, #4]
	sub r0, r1, r0
	cmp r2, r0
	movgt r0, #0
	add sp, sp, #8
	strle r2, [r4]
	movle r0, #1
	ldmia sp!, {r3, r4, r5, pc}
_022FA144:
	ldr r1, [r5, #0xc]
	ldr r0, [r5, #0x10]
	sub r0, r1, r0
	cmp r2, r0
	movgt r0, #0
	strle r2, [r4]
	movle r0, #1
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end ghiEncryptorParseASN1Sequence

	arm_func_start ghiEncryptorGenerateEncryptionKeys
ghiEncryptorGenerateEncryptionKeys: ; 0x022FA168
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x114
	mov r4, r0
	add r0, sp, #0xac
	bl SHA1Reset_Gsi
	ldr r1, _022FA698 ; =ov00_0231A810
	add r0, sp, #0xac
	mov r2, #1
	bl SHA1Input_Ghi
	add r1, r4, #0x2a4
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x30
	bl SHA1Input_Ghi
	add r1, r4, #0x284
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl SHA1Input_Ghi
	add r1, r4, #0x264
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl SHA1Input_Ghi
	add r0, sp, #0xac
	add r1, sp, #0x40
	bl SHA1Result_Gsi
	add r0, sp, #0x54
	bl MD5Init
	add r1, r4, #0x2a4
	add r0, sp, #0x54
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update
	add r0, sp, #0x54
	add r1, sp, #0x40
	mov r2, #0x14
	bl MD5Update
	add r0, r4, #0x2d4
	add r0, r0, #0x400
	add r1, sp, #0x54
	bl MD5Final
	add r0, sp, #0xac
	bl SHA1Reset_Gsi
	ldr r1, _022FA69C ; =ov00_0231A814
	add r0, sp, #0xac
	mov r2, #2
	bl SHA1Input_Ghi
	add r1, r4, #0x2a4
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x30
	bl SHA1Input_Ghi
	add r1, r4, #0x284
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl SHA1Input_Ghi
	add r1, r4, #0x264
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl SHA1Input_Ghi
	add r0, sp, #0xac
	add r1, sp, #0x40
	bl SHA1Result_Gsi
	add r0, sp, #0x54
	bl MD5Init
	add r1, r4, #0x2a4
	add r0, sp, #0x54
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update
	add r0, sp, #0x54
	add r1, sp, #0x40
	mov r2, #0x14
	bl MD5Update
	add r0, r4, #0x2e4
	add r0, r0, #0x400
	add r1, sp, #0x54
	bl MD5Final
	add r0, sp, #0xac
	bl SHA1Reset_Gsi
	ldr r1, _022FA6A0 ; =ov00_0231A818
	add r0, sp, #0xac
	mov r2, #3
	bl SHA1Input_Ghi
	add r1, r4, #0x2a4
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x30
	bl SHA1Input_Ghi
	add r1, r4, #0x284
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl SHA1Input_Ghi
	add r1, r4, #0x264
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl SHA1Input_Ghi
	add r0, sp, #0xac
	add r1, sp, #0x40
	bl SHA1Result_Gsi
	add r0, sp, #0x54
	bl MD5Init
	add r1, r4, #0x2a4
	add r0, sp, #0x54
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update
	add r0, sp, #0x54
	add r1, sp, #0x40
	mov r2, #0x14
	bl MD5Update
	add r0, r4, #0x2f4
	add r0, r0, #0x400
	add r1, sp, #0x54
	bl MD5Final
	add r0, sp, #0xac
	bl SHA1Reset_Gsi
	ldr r1, _022FA698 ; =ov00_0231A810
	add r0, sp, #0xac
	mov r2, #1
	bl SHA1Input_Ghi
	add r1, r4, #0x2d4
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x30
	bl SHA1Input_Ghi
	add r1, r4, #0x264
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl SHA1Input_Ghi
	add r1, r4, #0x284
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl SHA1Input_Ghi
	add r0, sp, #0xac
	add r1, sp, #0x40
	bl SHA1Result_Gsi
	add r0, sp, #0x54
	bl MD5Init
	add r1, r4, #0x2d4
	add r0, sp, #0x54
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update
	add r0, sp, #0x54
	add r1, sp, #0x40
	mov r2, #0x14
	bl MD5Update
	add r0, sp, #0
	add r1, sp, #0x54
	bl MD5Final
	add r0, sp, #0xac
	bl SHA1Reset_Gsi
	ldr r1, _022FA69C ; =ov00_0231A814
	add r0, sp, #0xac
	mov r2, #2
	bl SHA1Input_Ghi
	add r1, r4, #0x2d4
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x30
	bl SHA1Input_Ghi
	add r1, r4, #0x264
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl SHA1Input_Ghi
	add r1, r4, #0x284
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl SHA1Input_Ghi
	add r0, sp, #0xac
	add r1, sp, #0x40
	bl SHA1Result_Gsi
	add r0, sp, #0x54
	bl MD5Init
	add r1, r4, #0x2d4
	add r0, sp, #0x54
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update
	add r0, sp, #0x54
	add r1, sp, #0x40
	mov r2, #0x14
	bl MD5Update
	add r0, sp, #0x10
	add r1, sp, #0x54
	bl MD5Final
	add r0, sp, #0xac
	bl SHA1Reset_Gsi
	ldr r1, _022FA6A0 ; =ov00_0231A818
	add r0, sp, #0xac
	mov r2, #3
	bl SHA1Input_Ghi
	add r0, r4, #0x2d4
	add r1, r0, #0x400
	add r0, sp, #0xac
	mov r2, #0x30
	bl SHA1Input_Ghi
	add r1, r4, #0x264
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl SHA1Input_Ghi
	add r1, r4, #0x284
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl SHA1Input_Ghi
	add r0, sp, #0xac
	add r1, sp, #0x40
	bl SHA1Result_Gsi
	add r0, sp, #0x54
	bl MD5Init
	add r1, r4, #0x2d4
	add r0, sp, #0x54
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update
	add r0, sp, #0x54
	add r1, sp, #0x40
	mov r2, #0x14
	bl MD5Update
	add r0, sp, #0x20
	add r1, sp, #0x54
	bl MD5Final
	add r0, sp, #0xac
	bl SHA1Reset_Gsi
	ldr r1, _022FA6A4 ; =ov00_0231A81C
	add r0, sp, #0xac
	mov r2, #4
	bl SHA1Input_Ghi
	add r1, r4, #0x2d4
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x30
	bl SHA1Input_Ghi
	add r1, r4, #0x264
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl SHA1Input_Ghi
	add r1, r4, #0x284
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl SHA1Input_Ghi
	add r0, sp, #0xac
	add r1, sp, #0x40
	bl SHA1Result_Gsi
	add r0, sp, #0x54
	bl MD5Init
	add r1, r4, #0x2d4
	add r0, sp, #0x54
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update
	add r0, sp, #0x54
	add r1, sp, #0x40
	mov r2, #0x14
	bl MD5Update
	add r0, sp, #0x30
	add r1, sp, #0x54
	bl MD5Final
	add ip, r4, #0x320
	add r3, sp, #0
	mov r2, #8
_022FA5B4:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	bne _022FA5B4
	add r3, sp, #0x10
	add ip, r4, #0x334
	mov r2, #8
_022FA5E0:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	bne _022FA5E0
	add r3, sp, #0x20
	add ip, r4, #0x348
	mov r2, #8
_022FA60C:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	bne _022FA60C
	add r3, sp, #0x30
	add ip, r4, #0x358
	mov r2, #8
_022FA638:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	bne _022FA638
	mov r0, #0x10
	str r0, [r4, #0x388]
	str r0, [r4, #0x38c]
	str r0, [r4, #0x390]
	str r0, [r4, #0x394]
	ldr r2, [r4, #0x390]
	add r0, r4, #0x3a0
	add r1, r4, #0x348
	bl RC4Init_Gsi
	add r0, r4, #0xa2
	ldr r2, [r4, #0x394]
	add r0, r0, #0x400
	add r1, r4, #0x358
	bl RC4Init_Gsi
	add sp, sp, #0x114
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022FA698: .word ov00_0231A810
_022FA69C: .word ov00_0231A814
_022FA6A0: .word ov00_0231A818
_022FA6A4: .word ov00_0231A81C
	arm_func_end ghiEncryptorGenerateEncryptionKeys

	arm_func_start ghiEncryptorSslInitFunc
ghiEncryptorSslInitFunc: ; 0x022FA6A8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x34
	mov r6, r0
	ldr r2, [r6, #0x5c]
	ldr r0, [r6, #0x60]
	mov r5, r1
	sub r0, r2, r0
	cmp r0, #0x32
	addlo sp, sp, #0x34
	movlo r0, #2
	ldmloia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r0, _022FA8A8 ; =0x00000704
	bl gsimalloc
	cmp r0, #0
	str r0, [r5]
	addeq sp, sp, #0x34
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r2, _022FA8A8 ; =0x00000704
	mov r1, #0
	bl memset
	ldr r4, [r5]
	mov r1, #1
	add r0, r4, #0x1a4
	str r1, [r5, #8]
	mov r1, #0
	add r0, r0, #0x400
	str r1, [r5, #0xc]
	bl MD5Init
	add r0, r4, #0x1fc
	add r0, r0, #0x400
	bl SHA1Reset_Gsi
	mov r0, #0x16
	mov r1, #3
	mov r2, #0
	strb r0, [sp]
	strb r1, [sp, #1]
	strb r2, [sp, #2]
	add r0, sp, #3
	mov r1, #0x2d
	mov r2, #2
	bl ghiEncryptorWriteNBOLength
	mov r0, #1
	strb r0, [sp, #5]
	mov r0, #0
	mov r2, #3
	strb r0, [sp, #0xa]
	add r0, sp, #6
	mov r1, #0x29
	strb r2, [sp, #9]
	bl ghiEncryptorWriteNBOLength
	add r0, sp, #0xb
	mov r1, #0
	mov r2, #4
	bl ghiEncryptorWriteNBOLength
	bl current_time
	bl Util_RandSeed
	mov r8, #0
	add sb, sp, #0
	mov r7, r8
	mov r5, #0xff
_022FA79C:
	mov r0, r7
	mov r1, r5
	bl Util_RandInt
	add r8, r8, #1
	strb r0, [sb, #0xf]
	cmp r8, #0x1c
	add sb, sb, #1
	blt _022FA79C
	add ip, sp, #0xb
	ldrb r2, [ip]
	ldrb r1, [ip, #1]
	add r0, r4, #0x288
	add r5, r0, #0x400
	strb r2, [r4, #0x684]
	strb r1, [r4, #0x685]
	ldrb r1, [ip, #2]
	ldrb r0, [ip, #3]
	add r3, sp, #0xf
	mov r2, #0xe
	strb r1, [r4, #0x686]
	strb r0, [r4, #0x687]
_022FA7F0:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [r5]
	strb r0, [r5, #1]
	add r5, r5, #2
	bne _022FA7F0
	ldr r0, _022FA8AC ; =ov00_02318490
	mov ip, #0
	ldr r0, [r0]
	add r1, sp, #0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov lr, r0, asr #8
	mov r2, r0, lsl #8
	add r0, r4, #0x1a4
	mov r3, #0x200
	mov r5, #1
	and lr, lr, #0xff
	and r2, r2, #0xff00
	orr lr, lr, r2
	add r0, r0, #0x400
	add r1, r1, #5
	mov r2, #0x2d
	strb ip, [sp, #0x2b]
	strh r3, [sp, #0x2c]
	strh lr, [sp, #0x2e]
	strb r5, [sp, #0x30]
	strb ip, [sp, #0x31]
	bl MD5Update
	add r1, sp, #0
	add r0, r4, #0x1fc
	add r0, r0, #0x400
	add r1, r1, #5
	mov r2, #0x2d
	bl SHA1Input_Ghi
	add r1, sp, #0
	add r0, r6, #0x54
	mov r2, #0x32
	bl ghiAppendDataToBuffer
	cmp r0, #0
	moveq r0, #2
	movne r0, r5
	add sp, sp, #0x34
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022FA8A8: .word 0x00000704
_022FA8AC: .word ov00_02318490
	arm_func_end ghiEncryptorSslInitFunc

	arm_func_start ghiEncryptorSslCleanupFunc
ghiEncryptorSslCleanupFunc: ; 0x022FA8B0
	stmdb sp!, {r4, lr}
	movs r4, r1
	beq _022FA8E0
	ldr r0, [r4]
	cmp r0, #0
	beq _022FA8D4
	bl gsifree
	mov r0, #0
	str r0, [r4]
_022FA8D4:
	mov r0, #0
	str r0, [r4, #8]
	str r0, [r4, #0xc]
_022FA8E0:
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end ghiEncryptorSslCleanupFunc

	arm_func_start ghiEncryptorSslEncryptFunc
ghiEncryptorSslEncryptFunc: ; 0x022FA8E8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x6c
	mov sb, r2
	mov r8, r3
	cmp r1, #0
	ldr r7, [sp, #0x88]
	ldr r6, [sp, #0x8c]
	beq _022FAAE0
	ldr r4, [r1]
	cmp r4, #0
	ldrne r0, [r1, #0xc]
	cmpne r0, #0
	bne _022FA950
	ldr r0, [r6]
	cmp r8, r0
	addgt sp, sp, #0x6c
	movgt r0, #2
	ldmgtia sp!, {r4, r5, r6, r7, r8, sb, pc}
	mov r0, r7
	mov r1, sb
	mov r2, r8
	bl memcpy
	ldr r0, [r6]
	add r0, r0, r8
	str r0, [r6]
	b _022FAAE0
_022FA950:
	mov r0, r8, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp]
	ldr r1, [r6]
	add r0, r8, #5
	cmp r1, r0
	addlt sp, sp, #0x6c
	mov r1, #0
	movlt r0, #2
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, pc}
	mov r0, #0x17
	strb r0, [r7]
	mov r0, #3
	strb r0, [r7, #1]
	add r0, sp, #0x14
	strb r1, [r7, #2]
	add r5, r1, #5
	bl MD5Init
	ldr r2, [r4, #0x388]
	add r0, sp, #0x14
	add r1, r4, #0x320
	bl MD5Update
	ldr r1, _022FAAEC ; =ov00_0231A824
	add r0, sp, #0x14
	mov r2, #0x30
	bl MD5Update
	add r0, sp, #0x14
	add r1, r4, #0x310
	mov r2, #8
	bl MD5Update
	ldr r1, _022FAAF0 ; =ov00_0231A858
	add r0, sp, #0x14
	mov r2, #1
	bl MD5Update
	add r0, sp, #0x14
	add r1, sp, #0
	mov r2, #2
	bl MD5Update
	add r0, sp, #0x14
	mov r1, sb
	mov r2, r8
	bl MD5Update
	add r0, sp, #2
	add r1, sp, #0x14
	bl MD5Final
	add r0, sp, #0x14
	bl MD5Init
	ldr r2, [r4, #0x388]
	add r0, sp, #0x14
	add r1, r4, #0x320
	bl MD5Update
	ldr r1, _022FAAF4 ; =ov00_0231A85C
	add r0, sp, #0x14
	mov r2, #0x30
	bl MD5Update
	add r0, sp, #0x14
	add r1, sp, #2
	mov r2, #0x10
	bl MD5Update
	add r0, sp, #2
	add r1, sp, #0x14
	bl MD5Final
	mov r1, sb
	add r0, r4, #0x3a0
	add r2, r7, r5
	mov r3, r8
	bl RC4Encrypt_Gsi
	add r5, r5, r8
	add r0, r4, #0x3a0
	add r1, sp, #2
	add r2, r7, r5
	mov r3, #0x10
	bl RC4Encrypt_Gsi
	add r1, r5, #0x10
	add r0, r7, #3
	sub r1, r1, #5
	mov r2, #2
	bl ghiEncryptorWriteNBOLength
	add r0, r5, #0x10
	ldr r1, [r6]
	mov r5, #7
	sub r0, r1, r0
	str r0, [r6]
	mov r0, #0
	mov r2, r0
_022FAAB8:
	add r3, r4, r5
	ldrb r1, [r3, #0x310]
	cmp r1, #0xff
	subeq r5, r5, #1
	streqb r2, [r3, #0x310]
	addne r1, r1, #1
	movne r5, r0
	strneb r1, [r3, #0x310]
	cmp r5, #0
	bge _022FAAB8
_022FAAE0:
	mov r0, #1
	add sp, sp, #0x6c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022FAAEC: .word ov00_0231A824
_022FAAF0: .word ov00_0231A858
_022FAAF4: .word ov00_0231A85C
	arm_func_end ghiEncryptorSslEncryptFunc

	arm_func_start ghiEncryptorSslDecryptFunc
ghiEncryptorSslDecryptFunc: ; 0x022FAAF8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x28
	movs fp, r1
	mov sb, r0
	ldr r0, [sp, #0x50]
	ldrne r1, [fp]
	mov r5, #0
	mov r8, r2
	mov r7, r3
	mov r6, r5
	str r0, [sp, #0x50]
	ldr sl, [sp, #0x54]
	cmpne r1, #0
	bne _022FAB5C
	ldr r2, [r7]
	ldr r0, [sp, #0x50]
	mov r1, r8
	bl memcpy
	ldr r1, [r7]
	mov r0, #0
	str r1, [sl]
	str r0, [r7]
	add sp, sp, #0x28
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FAB5C:
	addeq sp, sp, #0x28
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r7]
	cmp r0, #0
	ble _022FAD04
	add r4, r1, #0xa2
_022FAB78:
	mov r0, #0
	strh r0, [sp]
	ldr r0, [r7]
	sub r0, r0, r5
	cmp r0, #5
	blo _022FAD04
	add r1, r8, r5
	ldrb r3, [r1, #3]
	ldrb r2, [r1, #4]
	add r0, sp, #0
	strb r2, [r0, #1]
	strb r3, [r0]
	ldrh r3, [sp]
	mov r0, r3, asr #8
	and r2, r0, #0xff
	mov r0, r3, lsl #8
	and r0, r0, #0xff00
	orr r0, r2, r0
	strh r0, [sp]
	ldrh r3, [sp]
	ldr r0, [r7]
	add r2, r5, r3
	add r2, r2, #5
	cmp r0, r2
	blt _022FAD04
	ldr r0, [sb, #0x19c]
	cmp r0, #0
	beq _022FAC14
	ldr r2, [sl]
	sub r2, r2, r6
	cmp r2, r3
	bge _022FAC14
	str r5, [r7]
	cmp r6, #0
	movgt r0, #1
	add sp, sp, #0x28
	str r6, [sl]
	movle r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FAC14:
	ldrb r1, [r1]
	sub r1, r1, #0x14
	cmp r1, #3
	addls pc, pc, r1, lsl #2
	b _022FACE4
_022FAC28: ; jump table
	b _022FACCC ; case 0
	b _022FACDC ; case 1
	b _022FAC38 ; case 2
	b _022FAC88 ; case 3
_022FAC38:
	cmp r0, #0
	add r5, r5, #5
	beq _022FAC54
	add r1, r8, r5
	add r0, r4, #0x400
	mov r2, r1
	bl RC4Encrypt_Gsi
_022FAC54:
	ldrh r3, [sp]
	mov r0, sb
	add r1, sp, #4
	add r2, r8, r5
	bl ghiInitReadOnlyBuffer
	mov r0, sb
	mov r1, fp
	add r2, sp, #4
	bl ghiEncryptorProcessSSLHandshake
	cmp r0, #1
	beq _022FACF0
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FAC88:
	cmp r0, #0
	add r5, r5, #5
	beq _022FACA4
	add r1, r8, r5
	add r0, r4, #0x400
	mov r2, r1
	bl RC4Encrypt_Gsi
_022FACA4:
	ldrh r2, [sp]
	ldr r0, [sp, #0x50]
	add r1, r8, r5
	add r0, r0, r6
	sub r2, r2, #0x10
	bl memcpy
	ldrh r0, [sp]
	sub r0, r0, #0x10
	add r6, r6, r0
	b _022FACF0
_022FACCC:
	mov r0, #1
	str r0, [sb, #0x19c]
	add r5, r5, #5
	b _022FACF0
_022FACDC:
	add r5, r5, #5
	b _022FACF0
_022FACE4:
	add sp, sp, #0x28
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FACF0:
	ldrh r1, [sp]
	ldr r0, [r7]
	add r5, r5, r1
	cmp r5, r0
	blt _022FAB78
_022FAD04:
	str r5, [r7]
	str r6, [sl]
	ldr r0, [r7]
	cmp r0, #0
	movlt r0, #3
	movge r0, #1
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end ghiEncryptorSslDecryptFunc

	arm_func_start ghiCertificateChainIsValid
ghiCertificateChainIsValid: ; 0x022FAD24
	mov r0, #1
	bx lr
	arm_func_end ghiCertificateChainIsValid

	arm_func_start ghiEncryptorProcessSSLHandshake
ghiEncryptorProcessSSLHandshake: ; 0x022FAD2C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x50
	mov r4, r2
	ldr r2, [r4, #0x10]
	ldr r3, [r4, #0xc]
	mov r5, r0
	mov r0, r2
	str r2, [sp]
	cmp r0, r3
	ldr r7, [r1]
	bge _022FBCF8
_022FAD58:
	mov r3, #0
	add r1, sp, #5
	mov r0, r4
	mov r2, #1
	strb r3, [sp, #5]
	bl ghiReadDataFromBufferFixed
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb r0, [sp, #5]
	cmp r0, #2
	bne _022FAF0C
	mov r0, #0
	str r0, [sp, #0x28]
	str r0, [sp, #0x24]
	strb r0, [sp, #4]
	ldr r0, [r7]
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r1, sp, #0x28
	mov r0, r4
	mov r2, #3
	bl ghiEncryptorReadNBOLength
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0xc]
	ldr r0, [r4, #0x10]
	ldr r2, [sp, #0x28]
	sub r1, r1, r0
	cmp r2, r1
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r1, r7, #0x264
	add r3, r0, #2
	mov r0, r4
	add r1, r1, #0x400
	mov r2, #0x20
	str r3, [r4, #0x10]
	bl ghiReadDataFromBufferFixed
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r1, sp, #4
	mov r0, r4
	mov r2, #1
	bl ghiReadDataFromBufferFixed
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb r2, [sp, #4]
	mov r0, r4
	add r1, r7, #4
	bl ghiReadDataFromBufferFixed
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb r3, [sp, #4]
	add r1, sp, #0x24
	mov r0, r4
	mov r2, #2
	str r3, [r7]
	bl ghiEncryptorReadNBOLength
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r6, [sp, #0x24]
	add r3, r7, #0x100
	add r1, sp, #4
	mov r0, r4
	mov r2, #1
	strh r6, [r3, #4]
	bl ghiReadDataFromBufferFixed
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb r0, [sp, #4]
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	ldr r0, [sp]
	ldr r3, [r4, #4]
	sub r6, r1, r0
	ldr r1, [sp]
	add r0, r7, #0x1a4
	mov r2, r6
	add r0, r0, #0x400
	add r1, r3, r1
	bl MD5Update
	add r0, r7, #0x1fc
	ldr r3, [r4, #4]
	ldr r1, [sp]
	mov r2, r6
	add r0, r0, #0x400
	add r1, r3, r1
	bl SHA1Input_Ghi
	b _022FBCE4
_022FAF0C:
	cmp r0, #0xb
	bne _022FB6A0
	mov r8, #0
	add r1, sp, #0x20
	mov r0, r4
	mov r2, #3
	str r8, [sp, #0x20]
	str r8, [sp, #0x1c]
	bl ghiEncryptorReadNBOLength
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r1, sp, #0x1c
	mov r0, r4
	mov r2, #3
	bl ghiEncryptorReadNBOLength
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [sp, #0x1c]
	ldr r1, [sp, #0x20]
	add r0, r2, #3
	cmp r1, r0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	ldr r0, [r4, #0xc]
	add sb, r1, r2
	sub r0, r0, r1
	cmp r2, r0
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r1, sb
	bge _022FB630
	add r6, sp, #0x14
_022FAFA8:
	mov r0, #0
	str r0, [sp, #0x18]
	mov r0, r4
	add r1, sp, #0x18
	mov r2, #3
	bl ghiEncryptorReadNBOLength
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr fp, [r4, #0x10]
	ldr r0, [r4, #0xc]
	ldr r1, [sp, #0x18]
	sub r0, r0, fp
	cmp r1, r0
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, _022FBD10 ; =0x0000FFFF
	cmp r1, r0
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r8, r8, #1
	cmp r8, #1
	bne _022FB61C
	mov r0, #0
	str r0, [sp, #0x14]
	mov r0, r4
	mov r1, r6
	bl ghiEncryptorParseASN1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r4
	mov r1, r6
	bl ghiEncryptorParseASN1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	ldr r0, [r4, #0xc]
	sub r0, r0, r1
	cmp r0, #5
	addlt sp, sp, #0x50
	movlt r0, #3
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #0xa0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #3
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #2
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #1
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	add r1, r0, #1
	add r0, r1, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #2
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x10]
	mov r0, r2
	add r1, r0, #1
	str r1, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb sl, [r0, r2]
	add r0, r1, sl
	cmp r0, sb
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r4
	add r1, r1, sl
	str r1, [r4, #0x10]
	mov r1, r6
	bl ghiEncryptorParseASN1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x10]
	ldr r1, [sp, #0x14]
	mov r0, r4
	add r1, r2, r1
	str r1, [r4, #0x10]
	mov r1, r6
	bl ghiEncryptorParseASN1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x10]
	ldr r1, [sp, #0x14]
	mov r0, r4
	add r1, r2, r1
	str r1, [r4, #0x10]
	mov r1, r6
	bl ghiEncryptorParseASN1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x10]
	ldr r1, [sp, #0x14]
	mov r0, r4
	add r1, r2, r1
	str r1, [r4, #0x10]
	mov r1, r6
	bl ghiEncryptorParseASN1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x10]
	ldr r1, [sp, #0x14]
	mov r0, r4
	add r1, r2, r1
	str r1, [r4, #0x10]
	mov r1, r6
	bl ghiEncryptorParseASN1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r4
	mov r1, r6
	bl ghiEncryptorParseASN1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #0x14]
	cmp r0, #0xd
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #6
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r2, [r4, #4]
	ldrb r0, [r2, r1]
	cmp r0, #9
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	ldr r1, _022FBD14 ; =ov00_02318484
	add r0, r2, r0
	mov r2, #9
	bl memcmp
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	add r1, r0, #9
	add r0, r1, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #5
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	sub r0, sb, r1
	cmp r0, #2
	addlt sp, sp, #0x50
	movlt r0, #3
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #3
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #0x81
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	sub r0, sb, r0
	cmp sl, r0
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	add r1, r0, #1
	add r0, r1, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r4
	mov r1, r6
	bl ghiEncryptorParseASN1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x10]
	mov r0, r2
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r1, [r4, #4]
	ldrsb r0, [r1, r2]
	cmp r0, #2
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	ldrsb r1, [r1, r0]
	and r1, r1, #0x80
	cmp r1, #0x80
	mov r1, r0
	add r1, r1, #1
	bne _022FB488
	str r1, [r4, #0x10]
	ldr r1, [r4, #4]
	ldrsb r0, [r1, r0]
	and r0, r0, #0x7f
	cmp r0, #4
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #0
	sub r0, r0, #1
	mov sl, #0
	ble _022FB494
_022FB45C:
	ldr r2, [r4, #0x10]
	cmp r0, #0
	mov r1, r2
	add r1, r1, #1
	str r1, [r4, #0x10]
	ldr r1, [r4, #4]
	sub r0, r0, #1
	ldrb r1, [r1, r2]
	orr sl, r1, sl, lsl #8
	bgt _022FB45C
	b _022FB494
_022FB488:
	str r1, [r4, #0x10]
	ldr r1, [r4, #4]
	ldrb sl, [r1, r0]
_022FB494:
	ldr r1, [r4, #0x10]
	add r0, r1, sl
	cmp r0, sb
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrsb r0, [r0, r1]
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	sub r2, sl, #1
	cmp r2, #0x800
	addhi sp, sp, #0x50
	movhi r0, #3
	ldmhiia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r2, lsr #2
	str r0, [r7, #0x108]
	ldr r3, [r4, #4]
	ldr r1, [r4, #0x10]
	add r0, r7, #0x108
	add r1, r3, r1
	bl gsLargeIntSetFromMemoryStream
	ldr r1, [r4, #0x10]
	sub r0, sl, #1
	add r2, r1, r0
	add r0, r2, #1
	str r0, [r4, #0x10]
	ldr r1, [r4, #4]
	ldrsb r0, [r1, r2]
	cmp r0, #2
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	ldrsb r1, [r1, r0]
	and r1, r1, #0x80
	cmp r1, #0x80
	mov r1, r0
	add r1, r1, #1
	bne _022FB5A4
	str r1, [r4, #0x10]
	ldr r1, [r4, #4]
	ldrsb r0, [r1, r0]
	and r0, r0, #0x7f
	cmp r0, #4
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #0
	sub r0, r0, #1
	mov sl, #0
	ble _022FB5B0
_022FB578:
	ldr r2, [r4, #0x10]
	cmp r0, #0
	mov r1, r2
	add r1, r1, #1
	str r1, [r4, #0x10]
	ldr r1, [r4, #4]
	sub r0, r0, #1
	ldrb r1, [r1, r2]
	orr sl, r1, sl, lsl #8
	bgt _022FB578
	b _022FB5B0
_022FB5A4:
	str r1, [r4, #0x10]
	ldr r1, [r4, #4]
	ldrb sl, [r1, r0]
_022FB5B0:
	ldr r0, [r4, #0x10]
	add r0, r0, sl
	cmp r0, sb
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp sl, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp sl, #0x800
	addhi sp, sp, #0x50
	movhi r0, #3
	ldmhiia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	sub r0, sl, #1
	mov r0, r0, lsr #2
	add r0, r0, #1
	str r0, [r7, #0x20c]
	add r0, r7, #0x20c
	ldr r3, [r4, #4]
	ldr r1, [r4, #0x10]
	mov r2, sl
	add r1, r3, r1
	bl gsLargeIntSetFromMemoryStream
	ldr r0, [r4, #0x10]
	add r0, r0, sl
	str r0, [r4, #0x10]
_022FB61C:
	ldr r0, [sp, #0x18]
	add r1, fp, r0
	str r1, [r4, #0x10]
	cmp r1, sb
	blt _022FAFA8
_022FB630:
	cmp r1, sb
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r7
	bl ghiCertificateChainIsValid
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	ldr r0, [sp]
	ldr r3, [r4, #4]
	sub r6, r1, r0
	ldr r1, [sp]
	add r0, r7, #0x1a4
	mov r2, r6
	add r0, r0, #0x400
	add r1, r3, r1
	bl MD5Update
	add r0, r7, #0x1fc
	ldr r3, [r4, #4]
	ldr r1, [sp]
	mov r2, r6
	add r0, r0, #0x400
	add r1, r3, r1
	bl SHA1Input_Ghi
	b _022FBCE4
_022FB6A0:
	cmp r0, #0xe
	bne _022FBCC8
	mov r3, #0
	add r1, sp, #8
	mov r0, r4
	mov r2, #3
	str r3, [sp, #8]
	bl ghiEncryptorReadNBOLength
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #8]
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #4]
	ldr r1, [sp]
	ldr r3, [r4, #0x10]
	add r1, r2, r1
	ldr r2, [sp]
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	sub r2, r3, r2
	bl MD5Update
	add r0, r7, #0x1fc
	ldr r2, [r4, #4]
	ldr r1, [sp]
	ldr r3, [r4, #0x10]
	add r1, r2, r1
	ldr r2, [sp]
	add r0, r0, #0x400
	sub r2, r3, r2
	bl SHA1Input_Ghi
	ldr r0, [r7, #0x108]
	mov r0, r0, lsl #2
	add r2, r0, #9
	str r2, [sp, #8]
	ldr r1, [r5, #0x5c]
	ldr r0, [r5, #0x60]
	sub r0, r1, r0
	cmp r0, r2
	bge _022FB784
_022FB750:
	ldr r1, [r5, #0x68]
	add r0, r5, #0x54
	bl ghiResizeBuffer
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r5, #0x5c]
	ldr r1, [r5, #0x60]
	ldr r0, [sp, #8]
	sub r1, r2, r1
	cmp r1, r0
	blt _022FB750
_022FB784:
	mov r0, #3
	strb r0, [r7, #0x6a4]
	mov r0, #0
	strb r0, [r7, #0x6a5]
	mov sb, #2
	mov r8, r0
	mov r6, #0x100
_022FB7A0:
	bl current_time
	bl Util_RandSeed
	mov r0, r8
	mov r1, r6
	bl Util_RandInt
	add r1, r7, sb
	add sb, sb, #1
	strb r0, [r1, #0x6a4]
	cmp sb, #0x30
	blt _022FB7A0
	ldr r1, [r5, #0x60]
	ldr r2, [r5, #0x58]
	add r0, r1, #9
	str r0, [r5, #0x60]
	mov r0, #0x16
	strb r0, [r2, r1]
	add r6, r2, r1
	mov r0, #3
	strb r0, [r6, #1]
	mov r0, #0
	strb r0, [r6, #2]
	ldr r1, [r7, #0x108]
	add r0, r6, #3
	mov r1, r1, lsl #2
	add r1, r1, #4
	mov r2, #2
	bl ghiEncryptorWriteNBOLength
	mov r0, #0x10
	strb r0, [r6, #5]
	ldr r1, [r7, #0x108]
	add r0, r6, #6
	mov r1, r1, lsl #2
	mov r2, #3
	bl ghiEncryptorWriteNBOLength
	add r0, r7, #0x2a4
	add r1, r0, #0x400
	ldr r8, [r5, #0x58]
	ldr r3, [r5, #0x60]
	add r0, r7, #0x108
	mov r2, #0x30
	add r3, r8, r3
	bl gsCryptRSAEncryptBuffer
	add r0, r7, #0x1a4
	ldr r2, [r5, #0x60]
	ldr r1, [r7, #0x108]
	add r0, r0, #0x400
	add r1, r2, r1, lsl #2
	str r1, [r5, #0x60]
	ldr r2, [r7, #0x108]
	add r1, r6, #5
	mov r2, r2, lsl #2
	add r2, r2, #4
	bl MD5Update
	ldr r2, [r7, #0x108]
	add r0, r7, #0x1fc
	mov r2, r2, lsl #2
	add r1, r6, #5
	add r0, r0, #0x400
	add r2, r2, #4
	bl SHA1Input_Ghi
	ldr r2, [r5, #0x58]
	ldr r1, [r5, #0x60]
	mov r0, #0x14
	strb r0, [r2, r1]
	add r1, r2, r1
	mov r0, #3
	strb r0, [r1, #1]
	mov r0, #0
	strb r0, [r1, #2]
	strb r0, [r1, #3]
	mov r2, #1
	strb r2, [r1, #4]
	ldr r0, [r5, #0x60]
	add r1, r0, #5
	add r0, r1, #1
	str r0, [r5, #0x60]
	ldr r0, [r5, #0x58]
	strb r2, [r0, r1]
	mov r0, r7
	bl ghiEncryptorGenerateEncryptionKeys
	ldr r2, [r5, #0x58]
	ldr r1, [r5, #0x60]
	mov r0, #0x16
	strb r0, [r2, r1]
	add r6, r2, r1
	mov r2, #3
	strb r2, [r6, #1]
	mov r0, #0
	strb r0, [r6, #2]
	strb r0, [r6, #3]
	mov r0, #0x38
	strb r0, [r6, #4]
	ldr r0, [r5, #0x60]
	mov r3, #0x14
	add r8, r0, #5
	add r0, r8, #1
	str r0, [r5, #0x60]
	ldr r0, [r5, #0x58]
	mov r1, #0x24
	strb r3, [r0, r8]
	ldr r3, [r5, #0x58]
	ldr r0, [r5, #0x60]
	add r0, r3, r0
	bl ghiEncryptorWriteNBOLength
	ldr r1, [r5, #0x60]
	add r0, r7, #0x1a4
	add r3, r1, #3
	ldr r1, _022FBD18 ; =ov00_0231A890
	add r0, r0, #0x400
	mov r2, #4
	str r3, [r5, #0x60]
	bl MD5Update
	add r0, r7, #0x1a4
	add r1, r7, #0x2d4
	add r0, r0, #0x400
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update
	add r0, r7, #0x1a4
	ldr r1, _022FBD1C ; =ov00_0231A824
	add r0, r0, #0x400
	mov r2, #0x30
	bl MD5Update
	add r1, r7, #0x1a4
	add r0, sp, #0x40
	add r1, r1, #0x400
	bl MD5Final
	add r0, r7, #0x1fc
	ldr r1, _022FBD18 ; =ov00_0231A890
	add r0, r0, #0x400
	mov r2, #4
	bl SHA1Input_Ghi
	add r0, r7, #0x1fc
	add r1, r7, #0x2d4
	add r0, r0, #0x400
	add r1, r1, #0x400
	mov r2, #0x30
	bl SHA1Input_Ghi
	add r0, r7, #0x1fc
	ldr r1, _022FBD1C ; =ov00_0231A824
	add r0, r0, #0x400
	mov r2, #0x28
	bl SHA1Input_Ghi
	add r0, r7, #0x1fc
	add r0, r0, #0x400
	add r1, sp, #0x2c
	bl SHA1Result_Gsi
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	bl MD5Init
	add r0, r7, #0x1a4
	add r1, r7, #0x2d4
	add r0, r0, #0x400
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update
	add r0, r7, #0x1a4
	ldr r1, _022FBD20 ; =ov00_0231A85C
	add r0, r0, #0x400
	mov r2, #0x30
	bl MD5Update
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, sp, #0x40
	mov r2, #0x10
	bl MD5Update
	add r1, r7, #0x1a4
	add r0, sp, #0x40
	add r1, r1, #0x400
	bl MD5Final
	add r0, r7, #0x1fc
	add r0, r0, #0x400
	bl SHA1Reset_Gsi
	add r0, r7, #0x1fc
	add r1, r7, #0x2d4
	add r0, r0, #0x400
	add r1, r1, #0x400
	mov r2, #0x30
	bl SHA1Input_Ghi
	add r0, r7, #0x1fc
	ldr r1, _022FBD20 ; =ov00_0231A85C
	add r0, r0, #0x400
	mov r2, #0x28
	bl SHA1Input_Ghi
	add r0, r7, #0x1fc
	add r0, r0, #0x400
	add r1, sp, #0x2c
	mov r2, #0x14
	bl SHA1Input_Ghi
	add r0, r7, #0x1fc
	add r0, r0, #0x400
	add r1, sp, #0x2c
	bl SHA1Result_Gsi
	ldr r1, [r5, #0x58]
	ldr r0, [r5, #0x60]
	add r3, sp, #0x40
	add r8, r1, r0
	mov r2, #8
_022FBAB8:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [r8]
	strb r0, [r8, #1]
	add r8, r8, #2
	bne _022FBAB8
	ldr r0, [r5, #0x60]
	add r3, sp, #0x2c
	add r1, r0, #0x10
	str r1, [r5, #0x60]
	ldr r0, [r5, #0x58]
	mov r2, #0xa
_022FBAF0:
	add r8, r0, r1
_022FBAF4:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [r8]
	strb r0, [r8, #1]
	add r8, r8, #2
	bne _022FBAF4
	ldr r1, [r5, #0x60]
	add r0, r7, #0x1a4
	add r1, r1, #0x14
	add r0, r0, #0x400
	str r1, [r5, #0x60]
	bl MD5Init
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, r7, #0x320
	mov r2, #0x10
	bl MD5Update
	add r0, r7, #0x1a4
	ldr r1, _022FBD1C ; =ov00_0231A824
	add r0, r0, #0x400
	mov r2, #0x30
	bl MD5Update
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, r7, #0x310
	mov r2, #8
	bl MD5Update
	mov r0, #0x16
	strb r0, [sp, #0xc]
	mov r0, #0
	strb r0, [sp, #0xd]
	strb r0, [sp, #0x10]
	strb r0, [sp, #0x11]
	mov r0, #0x28
	strb r0, [sp, #0xe]
	mov r0, #0x14
	strb r0, [sp, #0xf]
	mov r0, #0x24
	strb r0, [sp, #0x12]
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, sp, #0xc
	mov r2, #7
	bl MD5Update
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, sp, #0x40
	mov r2, #0x10
	bl MD5Update
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, sp, #0x2c
	mov r2, #0x14
	bl MD5Update
	add r1, r7, #0x1a4
	add r0, sp, #0x40
	add r1, r1, #0x400
	bl MD5Final
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	bl MD5Init
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, r7, #0x320
	mov r2, #0x10
	bl MD5Update
	add r0, r7, #0x1a4
	ldr r1, _022FBD20 ; =ov00_0231A85C
	add r0, r0, #0x400
	mov r2, #0x30
	bl MD5Update
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, sp, #0x40
	mov r2, #0x10
	bl MD5Update
	add r1, r7, #0x1a4
	add r0, sp, #0x40
	add r1, r1, #0x400
	bl MD5Final
	ldr r1, [r5, #0x58]
	ldr r0, [r5, #0x60]
	add r3, sp, #0x40
	add r8, r1, r0
	mov r2, #8
_022FBC50:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [r8]
	strb r0, [r8, #1]
	add r8, r8, #2
	bne _022FBC50
	ldr r0, [r5, #0x60]
	mov r3, #0
	add r0, r0, #0x10
	str r0, [r5, #0x60]
	strb r3, [r7, #0x310]
	strb r3, [r7, #0x311]
	strb r3, [r7, #0x312]
	strb r3, [r7, #0x313]
	strb r3, [r7, #0x314]
	strb r3, [r7, #0x315]
	strb r3, [r7, #0x316]
	add r0, r7, #0x314
	mov r1, #1
	mov r2, #4
	strb r3, [r7, #0x317]
	bl ghiEncryptorWriteNBOLength
	add r1, r6, #5
	add r0, r7, #0x3a0
	mov r2, r1
	mov r3, #0x38
	bl RC4Encrypt_Gsi
	b _022FBCE4
_022FBCC8:
	cmp r0, #0x14
	ldreq r0, [r4, #0xc]
	streq r0, [r4, #0x10]
	beq _022FBCE4
	add sp, sp, #0x50
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FBCE4:
	ldr r0, [r4, #0x10]
	ldr r3, [r4, #0xc]
	str r0, [sp]
	cmp r0, r3
	blt _022FAD58
_022FBCF8:
	ldr r0, [sp]
	cmp r0, r3
	moveq r0, #1
	movne r0, #3
	add sp, sp, #0x50
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022FBD10: .word 0x0000FFFF
_022FBD14: .word ov00_02318484
_022FBD18: .word ov00_0231A890
_022FBD1C: .word ov00_0231A824
_022FBD20: .word ov00_0231A85C
	arm_func_end ghiEncryptorProcessSSLHandshake