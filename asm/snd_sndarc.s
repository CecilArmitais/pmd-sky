	.include "asm/macros.inc"
	.include "snd_sndarc.inc"

	.text

	arm_func_start NNS_SndArcInitOnMemory
NNS_SndArcInitOnMemory: ; 0x0232CAC0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	mov r0, r4
	mov r1, r5
	mov r2, #0x30
	bl MIi_CpuCopy32
	ldr r0, [r5, #0x18]
	mov r3, #0
	cmp r0, #0
	moveq r0, #0
	addne r0, r4, r0
	str r0, [r5, #0x8c]
	ldr r0, [r5, #0x20]
	cmp r0, #0
	moveq r0, #0
	addne r0, r4, r0
	str r0, [r5, #0x84]
	ldr r0, [r5, #0x10]
	cmp r0, #0
	moveq r0, #0
	addne r0, r4, r0
	str r0, [r5, #0x88]
	str r3, [r5, #0x90]
	ldr r2, [r5, #0x84]
	ldr r0, [r2, #8]
	cmp r0, #0
	bls _0232CB6C
	mov ip, r3
	mov r1, r3
_0232CB38:
	add r2, r2, #0xc
	ldr r0, [r2, ip]
	add r2, r2, ip
	cmp r0, #0
	moveq r0, r1
	addne r0, r4, r0
	str r0, [r2, #8]
	ldr r2, [r5, #0x84]
	add r3, r3, #1
	ldr r0, [r2, #8]
	add ip, ip, #0x10
	cmp r3, r0
	blo _0232CB38
_0232CB6C:
	mov r1, #0
	ldr r0, _0232CB80 ; =ov02_02357890
	str r1, [r5, #0x30]
	str r5, [r0]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0232CB80: .word ov02_02357890
	arm_func_end NNS_SndArcInitOnMemory

	arm_func_start NNS_SndArcSetCurrent
NNS_SndArcSetCurrent: ; 0x0232CB84
	ldr r1, _0232CB98 ; =ov02_02357890
	ldr r2, [r1]
	str r0, [r1]
	mov r0, r2
	bx lr
	.align 2, 0
_0232CB98: .word ov02_02357890
	arm_func_end NNS_SndArcSetCurrent

	arm_func_start NNS_SndArcGetCurrent
NNS_SndArcGetCurrent: ; 0x0232CB9C
	ldr r0, _0232CBA8 ; =ov02_02357890
	ldr r0, [r0]
	bx lr
	.align 2, 0
_0232CBA8: .word ov02_02357890
	arm_func_end NNS_SndArcGetCurrent

	arm_func_start NNS_SndArcGetSeqArcInfo
NNS_SndArcGetSeqArcInfo: ; 0x0232CBAC
	ldr r1, _0232CC0C ; =ov02_02357890
	ldr r3, [r1]
	ldr r2, [r3, #0x8c]
	ldr r1, [r2, #0xc]
	cmp r1, #0
	moveq r2, #0
	addne r2, r2, r1
	cmp r2, #0
	moveq r0, #0
	bxeq lr
	cmp r0, #0
	movlt r0, #0
	bxlt lr
	ldr r1, [r2]
	cmp r0, r1
	movhs r0, #0
	bxhs lr
	add r0, r2, r0, lsl #2
	ldr r1, [r0, #4]
	ldr r0, [r3, #0x8c]
	cmp r1, #0
	moveq r0, #0
	addne r0, r0, r1
	bx lr
	.align 2, 0
_0232CC0C: .word ov02_02357890
	arm_func_end NNS_SndArcGetSeqArcInfo

	arm_func_start NNS_SndArcGetBankInfo
NNS_SndArcGetBankInfo: ; 0x0232CC10
	ldr r1, _0232CC70 ; =ov02_02357890
	ldr r3, [r1]
	ldr r2, [r3, #0x8c]
	ldr r1, [r2, #0x10]
	cmp r1, #0
	moveq r2, #0
	addne r2, r2, r1
	cmp r2, #0
	moveq r0, #0
	bxeq lr
	cmp r0, #0
	movlt r0, #0
	bxlt lr
	ldr r1, [r2]
	cmp r0, r1
	movhs r0, #0
	bxhs lr
	add r0, r2, r0, lsl #2
	ldr r1, [r0, #4]
	ldr r0, [r3, #0x8c]
	cmp r1, #0
	moveq r0, #0
	addne r0, r0, r1
	bx lr
	.align 2, 0
_0232CC70: .word ov02_02357890
	arm_func_end NNS_SndArcGetBankInfo

	arm_func_start NNS_SndArcGetWaveArcInfo
NNS_SndArcGetWaveArcInfo: ; 0x0232CC74
	ldr r1, _0232CCD4 ; =ov02_02357890
	ldr r3, [r1]
	ldr r2, [r3, #0x8c]
	ldr r1, [r2, #0x14]
	cmp r1, #0
	moveq r2, #0
	addne r2, r2, r1
	cmp r2, #0
	moveq r0, #0
	bxeq lr
	cmp r0, #0
	movlt r0, #0
	bxlt lr
	ldr r1, [r2]
	cmp r0, r1
	movhs r0, #0
	bxhs lr
	add r0, r2, r0, lsl #2
	ldr r1, [r0, #4]
	ldr r0, [r3, #0x8c]
	cmp r1, #0
	moveq r0, #0
	addne r0, r0, r1
	bx lr
	.align 2, 0
_0232CCD4: .word ov02_02357890
	arm_func_end NNS_SndArcGetWaveArcInfo

	arm_func_start NNS_SndArcGetPlayerInfo
NNS_SndArcGetPlayerInfo: ; 0x0232CCD8
	ldr r1, _0232CD38 ; =ov02_02357890
	ldr r3, [r1]
	ldr r2, [r3, #0x8c]
	ldr r1, [r2, #0x18]
	cmp r1, #0
	moveq r2, #0
	addne r2, r2, r1
	cmp r2, #0
	moveq r0, #0
	bxeq lr
	cmp r0, #0
	movlt r0, #0
	bxlt lr
	ldr r1, [r2]
	cmp r0, r1
	movhs r0, #0
	bxhs lr
	add r0, r2, r0, lsl #2
	ldr r1, [r0, #4]
	ldr r0, [r3, #0x8c]
	cmp r1, #0
	moveq r0, #0
	addne r0, r0, r1
	bx lr
	.align 2, 0
_0232CD38: .word ov02_02357890
	arm_func_end NNS_SndArcGetPlayerInfo

	arm_func_start NNS_SndArcGetFileSize
NNS_SndArcGetFileSize: ; 0x0232CD3C
	ldr r1, _0232CD60 ; =ov02_02357890
	ldr r1, [r1]
	ldr r2, [r1, #0x84]
	ldr r1, [r2, #8]
	cmp r0, r1
	movhs r0, #0
	addlo r0, r2, r0, lsl #4
	ldrlo r0, [r0, #0x10]
	bx lr
	.align 2, 0
_0232CD60: .word ov02_02357890
	arm_func_end NNS_SndArcGetFileSize

	arm_func_start NNS_SndArcReadFile
NNS_SndArcReadFile: ; 0x0232CD64
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r4, _0232CE28 ; =ov02_02357890
	mov sb, r2
	ldr r7, [r4]
	mov sl, r1
	ldr r2, [r7, #0x84]
	mov r8, r3
	ldr r1, [r2, #8]
	cmp r0, r1
	mvnhs r0, #0
	ldmhsia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r5, [r7, #0x90]
	add r1, r2, #0xc
	cmp r5, #0
	moveq r5, sb
	add fp, r1, r0, lsl #4
	cmp sb, #0
	mov r4, #0
	ble _0232CE20
_0232CDB0:
	ldr r0, [fp, #4]
	sub r6, sb, r4
	cmp r6, r5
	movgt r6, r5
	sub r0, r0, r8
	cmp r6, r0
	movhi r6, r0
	cmp r6, #0
	beq _0232CE20
	ldr r1, [fp]
	mov r2, #0
	add r0, r7, #0x34
	add r1, r1, r8
	bl FS_SeekFile
	cmp r0, #0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r1, sl
	mov r2, r6
	add r0, r7, #0x34
	bl FS_ReadFile
	cmp r0, #0
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r4, r4, r0
	cmp r4, sb
	add r8, r8, r0
	add sl, sl, r0
	blt _0232CDB0
_0232CE20:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0232CE28: .word ov02_02357890
	arm_func_end NNS_SndArcReadFile

	arm_func_start NNS_SndArcGetFileAddress
NNS_SndArcGetFileAddress: ; 0x0232CE2C
	ldr r1, _0232CE50 ; =ov02_02357890
	ldr r1, [r1]
	ldr r2, [r1, #0x84]
	ldr r1, [r2, #8]
	cmp r0, r1
	movhs r0, #0
	addlo r0, r2, r0, lsl #4
	ldrlo r0, [r0, #0x14]
	bx lr
	.align 2, 0
_0232CE50: .word ov02_02357890
	arm_func_end NNS_SndArcGetFileAddress

	arm_func_start NNS_SndArcSetFileAddress
NNS_SndArcSetFileAddress: ; 0x0232CE54
	ldr r2, _0232CE6C ; =ov02_02357890
	ldr r2, [r2]
	ldr r2, [r2, #0x84]
	add r0, r2, r0, lsl #4
	str r1, [r0, #0x14]
	bx lr
	.align 2, 0
_0232CE6C: .word ov02_02357890
	arm_func_end NNS_SndArcSetFileAddress
