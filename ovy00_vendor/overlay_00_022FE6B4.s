	.include "asm/macros.inc"
	.include "include/overlay_00_022FE6B4.inc"

	.text

	arm_func_start GhiParseChunkSize
GhiParseChunkSize: ; 0x022FE6B4
	stmdb sp!, {r3, lr}
	ldr r1, _022FE6D8 ; =ov00_0231ABB0
	add r2, sp, #0
	add r0, r0, #0x138
	bl STD_TSScanf
	cmp r0, #1
	mvnne r0, #0
	ldreq r0, [sp]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FE6D8: .word ov00_0231ABB0
	arm_func_end GhiParseChunkSize

	arm_func_start GhiAppendToChunkHeaderBuffer
GhiAppendToChunkHeaderBuffer: ; 0x022FE6DC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	cmp r2, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r3, [r5, #0x144]
	cmp r3, #0xa
	ldmgeia sp!, {r3, r4, r5, pc}
	rsb r4, r3, #0xa
	cmp r4, r2
	movge r4, r2
	add r0, r5, #0x138
	mov r2, r4
	add r0, r0, r3
	bl memcpy
	ldr r0, [r5, #0x144]
	mov r1, #0
	add r0, r0, r4
	str r0, [r5, #0x144]
	add r0, r5, r0
	strb r1, [r0, #0x138]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GhiAppendToChunkHeaderBuffer

	arm_func_start GhiProcessIncomingFileData
GhiProcessIncomingFileData: ; 0x022FE730
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r6, r0
	ldr r3, [r6, #0x134]
	mov r5, r1
	mov r4, r2
	cmp r3, #0
	beq _022FE8B0
	cmp r4, #0
	ble _022FE8A8
	mov r8, #0
	mov fp, #1
	mov sb, #3
	mvn r7, #0
_022FE764:
	ldr r0, [r6, #0x14c]
	cmp r0, #0
	bne _022FE7F8
	mov r0, r5
	mov r1, #0xa
	bl strchr
	movs sl, r0
	beq _022FE7E0
	mov r0, r6
	mov r1, r5
	sub r2, sl, r5
	bl GhiAppendToChunkHeaderBuffer
	add r1, sl, #1
	sub r2, r1, r5
	mov r0, r6
	sub r4, r4, r2
	mov r5, r1
	bl GhiParseChunkSize
	str r0, [r6, #0x148]
	cmp r0, r7
	bne _022FE7D0
	mov r0, #1
	str r0, [r6, #0x120]
	mov r0, #7
	str r0, [r6, #0x3c]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE7D0:
	cmp r0, #0
	streq sb, [r6, #0x14c]
	strne fp, [r6, #0x14c]
	b _022FE8A0
_022FE7E0:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl GhiAppendToChunkHeaderBuffer
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE7F8:
	cmp r0, #1
	bne _022FE848
	ldr sl, [r6, #0x148]
	mov r0, r6
	cmp sl, r4
	movge sl, r4
	mov r1, r5
	mov r2, sl
	bl GhiDeliverIncomingFileData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r6, #0x148]
	add r5, r5, sl
	subs r0, r0, sl
	str r0, [r6, #0x148]
	moveq r0, #2
	sub r4, r4, sl
	streq r0, [r6, #0x14c]
	b _022FE8A0
_022FE848:
	cmp r0, #2
	bne _022FE88C
	mov r0, r5
	mov r1, #0xa
	bl strchr
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	strb r8, [r6, #0x138]
	str r8, [r6, #0x144]
	add r0, r0, #1
	sub r1, r0, r5
	str r8, [r6, #0x148]
	mov r5, r0
	str r8, [r6, #0x14c]
	sub r4, r4, r1
	b _022FE8A0
_022FE88C:
	cmp r0, #3
	moveq r0, #1
	streq r0, [r6, #0x120]
	movne r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE8A0:
	cmp r4, #0
	bgt _022FE764
_022FE8A8:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE8B0:
	bl GhiDeliverIncomingFileData
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GhiProcessIncomingFileData

	arm_func_start GhiDoReceivingHeaders
GhiDoReceivingHeaders: ; 0x022FE8B8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	mov sl, r0
	mov r0, #0x1000
	mov r7, #1
	bl gsimalloc__cfg
	str r0, [sp, #4]
	cmp r0, #0
	bne _022FE8F0
	mov r0, r7
	str r0, [sl, #0x120]
	add sp, sp, #0x18
	str r0, [sl, #0x3c]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE8F0:
	ldr r1, [sp, #4]
	mov r3, #0x1000
	add r2, sp, #8
	mov r0, sl
	str r3, [sp, #8]
	bl GhiDoReceive
	mov r6, r0
	cmp r6, #3
	cmpne r6, #1
	beq _022FEDA0
	cmp r6, #0
	bne _022FE980
	ldr r0, [sl, #0x194]
	cmp r0, #0
	beq _022FE968
	ldr r2, [sp, #8]
	ldr r1, [sp, #4]
	add r0, sl, #0xc0
	bl ghiAppendDataToBuffer
	cmp r0, #0
	beq _022FEDA0
	mov r0, sl
	bl GhiDecryptReceivedData
	cmp r0, #0
	bne _022FE980
	mov r0, r7
	str r0, [sl, #0x120]
	mov r0, #0x11
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FE968:
	ldr r2, [sp, #8]
	ldr r1, [sp, #4]
	add r0, sl, #0x9c
	bl ghiAppendDataToBuffer
	cmp r0, #0
	beq _022FEDA0
_022FE980:
	ldr r1, [sl, #0x114]
	ldr r2, _022FEDB0 ; =0x51EB851F
	mov r0, r1, lsr #0x1f
	smull r1, r3, r2, r1
	add r3, r0, r3, asr #5
	cmp r3, #1
	ldr r5, [sl, #0xa0]
	ldr r4, [sl, #0x11c]
	bne _022FE9E0
	ldr r1, _022FEDB4 ; =ov00_0231AB3C
	add r0, r5, r4
	mov r2, #2
	bl strncmp
	cmp r0, #0
	beq _022FE9D4
	ldr r1, _022FEDB8 ; =ov00_0231ABB4
	add r0, r5, r4
	mov r2, #2
	bl strncmp
	cmp r0, #0
	bne _022FE9E0
_022FE9D4:
	add r0, r5, r4
	mov r7, #0
	b _022FE9EC
_022FE9E0:
	ldr r1, _022FEDBC ; =ov00_0231ABB8
	add r0, r5, r4
	bl strstr
_022FE9EC:
	cmp r0, #0
	bne _022FEA00
	ldr r1, _022FEDB8 ; =ov00_0231ABB4
	add r0, r5, r4
	bl strstr
_022FEA00:
	cmp r0, #0
	beq _022FED7C
	cmp r7, #1
	addeq r0, r0, #2
	mov r1, #0
	strb r1, [r0]
	ldr r1, [sl, #0xa0]
	add r6, r0, #2
	sub r0, r0, r1
	ldr r7, [sl, #0xa8]
	add r0, r0, #1
	str r0, [sl, #0xa8]
	str r0, [sl, #0xac]
	ldr r2, [sl, #0x114]
	sub r1, r6, r1
	ldr r3, _022FEDB0 ; =0x51EB851F
	mov r0, r2, lsr #0x1f
	smull r2, r8, r3, r2
	add r8, r0, r8, asr #5
	cmp r8, #1
	sub r7, r7, r1
	bne _022FEAC4
	cmp r7, #0
	beq _022FEA78
	ldr r0, [sl, #0xa0]
	mov r1, r6
	add r2, r7, #1
	bl memmove
	str r7, [sl, #0xa8]
	b _022FEA80
_022FEA78:
	add r0, sl, #0x9c
	bl GhiResetBuffer
_022FEA80:
	ldr r0, [sl, #0x17c]
	cmp r0, #0
	beq _022FEAA8
	mov r1, #0
	mov r0, sl
	mov r2, r1
	str r1, [sl, #0x17c]
	mov r3, #6
	str r3, [sl, #0x10]
	bl GhiCallProgressCallback
_022FEAA8:
	mov r1, #0
	mov r3, #8
	mov r0, sl
	mov r2, r1
	str r3, [sl, #0x10]
	bl GhiCallProgressCallback
	b _022FEDA0
_022FEAC4:
	cmp r8, #3
	bne _022FEC14
	ldr r0, [sl, #0x130]
	cmp r0, #0xa
	ble _022FEAEC
	mov r0, #1
	str r0, [sl, #0x120]
	mov r0, #0xb
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FEAEC:
	ldr r1, _022FEDC0 ; =ov00_0231ABC0
	add r0, r5, r4
	bl strstr
	cmp r0, #0
	beq _022FEC14
	add r4, r0, #9
	ldr r1, _022FEDC4 ; =_020AEDB0
	mov r2, #0
	b _022FEB14
_022FEB10:
	add r4, r4, #1
_022FEB14:
	ldrsb r0, [r4]
	cmp r0, #0
	blt _022FEB28
	cmp r0, #0x80
	blt _022FEB30
_022FEB28:
	mov r0, r2
	b _022FEB3C
_022FEB30:
	mov r0, r0, lsl #1
	ldrh r0, [r1, r0]
	and r0, r0, #0x100
_022FEB3C:
	cmp r0, #0
	bne _022FEB10
	mov r3, r4
	ldr r1, _022FEDC4 ; =_020AEDB0
	mov r2, #0
	b _022FEB58
_022FEB54:
	add r3, r3, #1
_022FEB58:
	ldrsb r0, [r3]
	cmp r0, #0
	beq _022FEB8C
	blt _022FEB70
	cmp r0, #0x80
	blt _022FEB78
_022FEB70:
	mov r0, r2
	b _022FEB84
_022FEB78:
	mov r0, r0, lsl #1
	ldrh r0, [r1, r0]
	and r0, r0, #0x100
_022FEB84:
	cmp r0, #0
	beq _022FEB54
_022FEB8C:
	mov r0, #0
	strb r0, [r3]
	ldrsb r0, [r4]
	cmp r0, #0x2f
	bne _022FEBF0
	ldr r0, [sl, #0x18]
	bl strlen
	mov r5, r0
	mov r0, r4
	bl strlen
	add r1, r5, #0xe
	add r0, r1, r0
	bl gsimalloc__cfg
	str r0, [sl, #0x12c]
	cmp r0, #0
	moveq r0, #1
	streq r0, [sl, #0x120]
	streq r0, [sl, #0x3c]
	str r4, [sp]
	ldrh r3, [sl, #0x20]
	ldr r0, [sl, #0x12c]
	ldr r2, [sl, #0x18]
	ldr r1, _022FEDC8 ; =ov00_0231ABCC
	bl OS_SPrintf
	b _022FEDA0
_022FEBF0:
	mov r0, r4
	bl goastrdup
	str r0, [sl, #0x12c]
	cmp r0, #0
	bne _022FEDA0
	mov r0, #1
	str r0, [sl, #0x120]
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FEC14:
	ldr r1, _022FEDCC ; =ov00_0231ABDC
	add r0, r5, r4
	bl strstr
	movs fp, r0
	beq _022FECEC
	ldr r8, _022FEDD0 ; =ov00_023184AC
	add r1, sp, #0xc
	mov r3, #5
_022FEC34:
	ldrb r2, [r8]
	ldrb r0, [r8, #1]
	add r8, r8, #2
	strb r2, [r1]
	strb r0, [r1, #1]
	add r1, r1, #2
	subs r3, r3, #1
	bne _022FEC34
	ldrb r2, [r8]
	add r8, fp, #0x10
	add r0, sp, #0xc
	mov sb, r8
	strb r2, [r1]
	bl strlen
	b _022FEC74
_022FEC70:
	add sb, sb, #1
_022FEC74:
	cmp sb, #0
	ldrnesb r1, [sb]
	cmpne r1, #0
	cmpne r1, #0xa
	cmpne r1, #0xd
	cmpne r1, #0x20
	bne _022FEC70
	sub r2, sb, r8
	cmp r2, r0
	ble _022FECB0
	mov r0, #1
	str r0, [sl, #0x120]
	mov r0, #0x10
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FECB0:
	cmp r0, r2
	bne _022FECE0
	add r1, sp, #0xc
	mov r0, r8
	bl strncmp
	cmp r0, #0
	blt _022FECE0
	mov r0, #1
	str r0, [sl, #0x120]
	mov r0, #0x10
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FECE0:
	mov r0, r8
	bl atoi
	str r0, [sl, #0x128]
_022FECEC:
	ldr r1, _022FEDD4 ; =ov00_0231ABEC
	add r0, r5, r4
	bl strstr
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	str r0, [sl, #0x134]
	cmp r0, #0
	beq _022FED24
	mov r0, #0
	strb r0, [sl, #0x138]
	str r0, [sl, #0x144]
	str r0, [sl, #0x148]
	str r0, [sl, #0x14c]
_022FED24:
	ldr r0, [sl, #0xc]
	sub r0, r0, #3
	cmp r0, #1
	movls r0, #1
	strls r0, [sl, #0x120]
	bls _022FEDA0
	mov r0, #0xa
	str r0, [sl, #0x10]
	cmp fp, #0
	beq _022FED60
	ldr r0, [sl, #0x128]
	cmp r0, #0
	moveq r0, #1
	streq r0, [sl, #0x120]
	beq _022FEDA0
_022FED60:
	cmp r7, #0
	ble _022FEDA0
	mov r0, sl
	mov r1, r6
	mov r2, r7
	bl GhiProcessIncomingFileData
	b _022FEDA0
_022FED7C:
	cmp r6, #2
	bne _022FEDA0
	mov r0, #1
	str r0, [sl, #0x120]
	mov r0, #7
	str r0, [sl, #0x3c]
	ldr r0, [sl, #0x4c]
	bl GOAGetLastError
	str r0, [sl, #0x50]
_022FEDA0:
	ldr r0, [sp, #4]
	bl gsifree__cfg
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022FEDB0: .word 0x51EB851F
_022FEDB4: .word ov00_0231AB3C
_022FEDB8: .word ov00_0231ABB4
_022FEDBC: .word ov00_0231ABB8
_022FEDC0: .word ov00_0231ABC0
_022FEDC4: .word _020AEDB0
_022FEDC8: .word ov00_0231ABCC
_022FEDCC: .word ov00_0231ABDC
_022FEDD0: .word ov00_023184AC
_022FEDD4: .word ov00_0231ABEC
	arm_func_end GhiDoReceivingHeaders

	arm_func_start GhiDoReceivingFile
GhiDoReceivingFile: ; 0x022FEDD8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov sb, r0
	bl current_time
	mov r7, r0
	mov r0, #0x2000
	mov r8, #0
	bl gsimalloc__cfg
	movs r6, r0
	bne _022FEE0C
	mov r0, #1
	str r0, [sb, #0x120]
	str r0, [sb, #0x3c]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022FEE0C:
	mov r5, #0x2000
	add r4, sp, #0
	b _022FEF04
_022FEE18:
	mov r0, sb
	mov r1, r6
	mov r2, r4
	str r5, [sp]
	bl GhiDoReceive
	cmp r0, #3
	cmpne r0, #1
	beq _022FEF1C
	cmp r0, #2
	bne _022FEE68
	mov r0, #1
	str r0, [sb, #0x120]
	ldr r1, [sb, #0x128]
	cmp r1, #0
	ble _022FEF1C
	ldr r0, [sb, #0x124]
	cmp r0, r1
	movlt r0, #0xf
	strlt r0, [sb, #0x3c]
	b _022FEF1C
_022FEE68:
	ldr r0, [sb, #0x194]
	cmp r0, #0
	beq _022FEEE4
	ldr r2, [sp]
	mov r1, r6
	add r0, sb, #0xc0
	bl ghiAppendDataToBuffer
	cmp r0, #0
	beq _022FEF1C
	ldr r1, [sb, #0xac]
	mov r0, sb
	str r1, [sb, #0xa8]
	bl GhiDecryptReceivedData
	cmp r0, #0
	bne _022FEEB8
	mov r0, #1
	str r0, [sb, #0x120]
	mov r0, #0x11
	str r0, [sb, #0x3c]
	b _022FEF1C
_022FEEB8:
	ldr r3, [sb, #0xac]
	ldr r0, [sb, #0xa8]
	subs r2, r0, r3
	beq _022FEEFC
	ldr r1, [sb, #0xa0]
	mov r0, sb
	add r1, r1, r3
	bl GhiProcessIncomingFileData
	cmp r0, #0
	beq _022FEF1C
	b _022FEEFC
_022FEEE4:
	ldr r2, [sp]
	mov r0, sb
	mov r1, r6
	bl GhiProcessIncomingFileData
	cmp r0, #0
	beq _022FEF1C
_022FEEFC:
	bl current_time
	sub r8, r0, r7
_022FEF04:
	ldr r0, [sb, #0x120]
	cmp r0, #0
	bne _022FEF1C
	ldr r0, [sb, #0x184]
	cmp r8, r0
	blo _022FEE18
_022FEF1C:
	mov r0, r6
	bl gsifree__cfg
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end GhiDoReceivingFile

	arm_func_start GpInitialize
GpInitialize: ; 0x022FEF28
	stmdb sp!, {r3, lr}
	ldr ip, _022FEF54 ; =ov00_02328800
	ldr ip, [ip]
	cmp ip, #1
	movne r0, #2
	ldmneia sp!, {r3, pc}
	cmp r0, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	bl GpiInitialize
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FEF54: .word ov00_02328800
	arm_func_end GpInitialize

