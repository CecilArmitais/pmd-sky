	.include "asm/macros.inc"
	.include "include/overlay_00_022DA578.inc"

	.text

	arm_func_start WDSGetRssi8
WDSGetRssi8: ; 0x022DA578
	tst r0, #2
	mov r0, r0, asr #2
	addeq r0, r0, #0x19
	and r0, r0, #0xff
	bx lr
	arm_func_end WDSGetRssi8

	arm_func_start WdsScanCallback
WdsScanCallback: ; 0x022DA58C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r1, _022DA86C ; =ov00_02326CA4
	mov r6, r0
	ldr r0, [r1]
	mov r1, #0x400
	add r0, r0, #0xf00
	bl DC_InvalidateRange
	ldrh r0, [r6, #2]
	cmp r0, #0
	ldreqh r0, [r6, #8]
	cmpeq r0, #5
	bne _022DA830
	ldrh r0, [r6, #0xe]
	mov r5, #0
	cmp r0, #0
	bls _022DA830
_022DA5D0:
	add r0, r6, r5, lsl #2
	ldr r0, [r0, #0x10]
	ldrh r1, [r0, #0x40]
	cmp r1, #1
	ldreq r2, [r0, #0x44]
	ldreq r1, _022DA870 ; =0x00000857
	cmpeq r2, r1
	bne _022DA820
	ldr r1, _022DA86C ; =ov00_02326CA4
	mov r4, #0
	ldr ip, [r1]
	mov r3, r4
	add r2, ip, #0x1000
	ldr r1, [r2, #0xa88]
	cmp r1, #0
	bls _022DA63C
	ldrh r7, [r0, #0x48]
_022DA614:
	add r1, ip, r3, lsl #1
	add r1, r1, #0x1a00
	ldrh r1, [r1, #0x68]
	cmp r1, r7
	moveq r4, #1
	beq _022DA63C
	ldr r1, [r2, #0xa88]
	add r3, r3, #1
	cmp r3, r1
	blo _022DA614
_022DA63C:
	cmp r4, #1
	beq _022DA820
	ldr r1, _022DA86C ; =ov00_02326CA4
	mov r2, #0x70
	ldr r1, [r1]
	add r0, r0, #0x50
	add r3, r1, #0x1000
	add r1, r1, #0x348
	ldr r3, [r3, #0xa8c]
	add r1, r1, #0x1000
	mla r1, r3, r2, r1
	bl MI_CpuCopy8
	ldr r0, _022DA874 ; =ov00_02318264
	add r1, sp, #0
	mov r2, #4
	bl MI_CpuCopy8
	add r0, r6, r5, lsl #2
	ldr r0, [r0, #0x10]
	add r1, sp, #4
	add r0, r0, #6
	mov r2, #4
	bl MI_CpuCopy8
	ldr r0, _022DA86C ; =ov00_02326CA4
	add r1, sp, #0
	ldr r0, [r0]
	mov r2, #8
	add r0, r0, #0x96
	add r0, r0, #0x1c00
	bl CRYPTO_RC4Init
	ldr r0, _022DA86C ; =ov00_02326CA4
	mov r2, #0x70
	ldr r3, [r0]
	add r0, r3, #0x348
	add r4, r0, #0x1000
	add r0, r3, #0x1000
	ldr r1, [r0, #0xa8c]
	add r0, r3, #0x96
	mul r3, r1, r2
	add r1, r4, r3
	add r0, r0, #0x1c00
	add r3, r4, r3
	bl Crypto_RC4Encrypt
	ldr r0, _022DA86C ; =ov00_02326CA4
	mov r1, #0x70
	ldr ip, [r0]
	mov r3, #0x6e
	add r0, ip, #0x348
	add r4, r0, #0x1000
	add r0, ip, #0x1000
	ldr r2, [r0, #0xa8c]
	add r0, ip, #0x96
	mul r7, r2, r1
	add r1, ip, #0x294
	add r0, r0, #0x1a00
	add r1, r1, #0x1800
	add r2, r4, r7
	bl MATHi_CRC16UpdateRev
	ldr r0, _022DA86C ; =ov00_02326CA4
	add r1, r4, r7
	ldr r0, [r0]
	mov r2, #0x6e
	add r0, r0, #0x96
	add r0, r0, #0x1a00
	bl MATH_CalcCRC16
	ldr r1, _022DA86C ; =ov00_02326CA4
	mov r2, #0x70
	ldr r4, [r1]
	add r1, r4, #0x1000
	ldr r1, [r1, #0xa8c]
	mul r3, r1, r2
	add r1, r4, r3
	add r1, r1, #0x1300
	ldrh r1, [r1, #0xb6]
	cmp r0, r1
	cmpne r1, #0
	beq _022DA784
	add r0, r4, #0x348
	add r0, r0, #0x1000
	add r0, r0, r3
	mov r1, #0
	bl MI_CpuFill8
	b _022DA820
_022DA784:
	add r0, r6, r5, lsl #2
	ldr r0, [r0, #0x10]
	ldrh r0, [r0, #2]
	and r0, r0, #0xff
	bl WDSGetRssi8
	add r1, r4, #0x1000
	ldr r1, [r1, #0xa8c]
	ldr r3, _022DA86C ; =ov00_02326CA4
	add r1, r4, r1, lsl #1
	add r1, r1, #0x1a00
	strh r0, [r1, #0x48]
	ldr r2, [r3]
	add r1, r6, r5, lsl #2
	add r0, r2, #0x1000
	ldr r1, [r1, #0x10]
	ldr r0, [r0, #0xa8c]
	ldrh r1, [r1, #0x48]
	add r0, r2, r0, lsl #1
	add r0, r0, #0x1a00
	strh r1, [r0, #0x68]
	ldr r0, [r3]
	add r2, r0, #0x1000
	ldr r0, [r2, #0xa8c]
	add r0, r0, #1
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #28
	add r0, r1, r0, ror #28
	str r0, [r2, #0xa8c]
	ldr r0, [r3]
	add r0, r0, #0x1000
	ldr r1, [r0, #0xa88]
	add r1, r1, #1
	str r1, [r0, #0xa88]
	ldr r0, [r3]
	add r0, r0, #0x1000
	ldr r1, [r0, #0xa88]
	cmp r1, #0x10
	movgt r1, #0x10
	strgt r1, [r0, #0xa88]
_022DA820:
	ldrh r0, [r6, #0xe]
	add r5, r5, #1
	cmp r5, r0
	blo _022DA5D0
_022DA830:
	ldr r1, _022DA86C ; =ov00_02326CA4
	mov r2, #2
	ldr r0, [r1]
	add r0, r0, #0x1000
	str r2, [r0, #0xa90]
	ldr r0, [r1]
	add r0, r0, #0x1000
	ldr r1, [r0, #0x344]
	cmp r1, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, r6
	blx r1
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022DA86C: .word ov00_02326CA4
_022DA870: .word 0x00000857
_022DA874: .word ov00_02318264
	arm_func_end WdsScanCallback

	arm_func_start Wds_GetWorkAreaSize
Wds_GetWorkAreaSize: ; 0x022DA878
	ldr r0, _022DA880 ; =0x00001DA0
	bx lr
	.align 2, 0
_022DA880: .word 0x00001DA0
	arm_func_end Wds_GetWorkAreaSize

	arm_func_start Wds_Initialize
Wds_Initialize: ; 0x022DA884
	stmdb sp!, {r4, r5, r6, lr}
	movs r6, r1
	mov r5, r2
	mov r4, r3
	mvneq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r1, _022DA914 ; =ov00_02326CA4
	str r0, [r1]
	bl Wds_GetWorkAreaSize
	ldr r1, _022DA914 ; =ov00_02326CA4
	mov r2, r0
	ldr r0, [r1]
	mov r1, #0
	bl MI_CpuFill8
	ldr r2, _022DA914 ; =ov00_02326CA4
	mov r3, #0
	ldr r0, [r2]
	ldr r1, _022DA918 ; =0x0000A001
	add r0, r0, #0x1000
	str r3, [r0, #0xa90]
	ldr r0, [r2]
	add r0, r0, #0x1a00
	strh r3, [r0, #0x94]
	ldr r0, [r2]
	add r0, r0, #0x96
	add r0, r0, #0x1a00
	bl MATHi_CRC16InitTableRev
	ldr r0, _022DA914 ; =ov00_02326CA4
	mov r1, r6
	ldr r0, [r0]
	mov r2, r5
	mov r3, r4
	bl WM_InitializeForListening
	cmp r0, #2
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022DA914: .word ov00_02326CA4
_022DA918: .word 0x0000A001
	arm_func_end Wds_Initialize

	arm_func_start WDS_End
WDS_End: ; 0x022DA91C
	stmdb sp!, {r3, lr}
	cmp r0, #0
	mvneq r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r2, _022DA958 ; =ov00_02326CA4
	mov ip, #3
	ldr r1, [r2]
	mov r3, #0
	add r1, r1, #0x1000
	str ip, [r1, #0xa90]
	str r3, [r2]
	bl WM_End
	cmp r0, #2
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DA958: .word ov00_02326CA4
	arm_func_end WDS_End

	arm_func_start WDS_StartScan
WDS_StartScan: ; 0x022DA95C
	stmdb sp!, {r4, lr}
	movs r4, r0
	mvneq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, _022DAA1C ; =ov00_02326CA4
	mov r2, #0x400
	ldr r0, [r1]
	add r3, r0, #0xf00
	add r0, r0, #0x1000
	str r3, [r0, #0x300]
	ldr r0, [r1]
	add r0, r0, #0x1300
	strh r2, [r0, #4]
	bl WM_GetAllowedChannel
	ldr r1, _022DAA1C ; =ov00_02326CA4
	ldr r1, [r1]
	add r1, r1, #0x1300
	strh r0, [r1, #6]
	bl WM_GetDispersionScanPeriod
	ldr r3, _022DAA1C ; =ov00_02326CA4
	mov ip, #1
	ldr r2, [r3]
	mov r1, #0xff
	add r2, r2, #0x1300
	strh r0, [r2, #8]
	ldr r0, [r3]
	mov r2, #6
	add r0, r0, #0x1300
	strh ip, [r0, #0x10]
	ldr r0, [r3]
	add r0, r0, #0xa
	add r0, r0, #0x1300
	bl MI_CpuFill8
	ldr r2, _022DAA1C ; =ov00_02326CA4
	mov r3, #1
	ldr r1, [r2]
	ldr r0, _022DAA20 ; =WdsScanCallback
	add r1, r1, #0x1000
	str r4, [r1, #0x344]
	ldr r1, [r2]
	add r1, r1, #0x1000
	str r3, [r1, #0xa90]
	ldr r1, [r2]
	add r1, r1, #0x1300
	bl WM_StartScanEx
	cmp r0, #2
	moveq r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DAA1C: .word ov00_02326CA4
_022DAA20: .word WdsScanCallback
	arm_func_end WDS_StartScan

	arm_func_start WDS_EndScan
WDS_EndScan: ; 0x022DAA24
	stmdb sp!, {r3, lr}
	cmp r0, #0
	mvneq r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r1, _022DAA58 ; =ov00_02326CA4
	mov r2, #2
	ldr r1, [r1]
	add r1, r1, #0x1000
	str r2, [r1, #0xa90]
	bl WM_EndScan
	cmp r0, #2
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DAA58: .word ov00_02326CA4
	arm_func_end WDS_EndScan

	arm_func_start WDS_GetApInfoByIndex
WDS_GetApInfoByIndex: ; 0x022DAA5C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _022DAAF4 ; =ov00_02326CA4
	mov r5, r0
	ldr r0, [r2]
	mov r4, r1
	add r0, r0, #0x1000
	ldr r1, [r0, #0xa90]
	cmp r1, #2
	mvnne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	cmp r5, #0
	blt _022DAA98
	ldr r0, [r0, #0xa88]
	cmp r5, r0
	blt _022DAAA0
_022DAA98:
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022DAAA0:
	mov r0, r4
	mov r1, #0
	mov r2, #0x78
	bl MI_CpuFill8
	mov r0, #1
	ldr r3, _022DAAF4 ; =ov00_02326CA4
	str r0, [r4]
	ldr r0, [r3]
	mov r2, #0x70
	add r0, r0, r5, lsl #1
	add r0, r0, #0x1a00
	ldrh r0, [r0, #0x48]
	add r1, r4, #6
	strh r0, [r4, #4]
	ldr r0, [r3]
	add r0, r0, #0x348
	add r0, r0, #0x1000
	mla r0, r5, r2, r0
	bl MI_CpuCopy8
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DAAF4: .word ov00_02326CA4
	arm_func_end WDS_GetApInfoByIndex

	arm_func_start WDS_GetApInfoAll
WDS_GetApInfoAll: ; 0x022DAAF8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _022DAB98 ; =ov00_02326CA4
	mov r5, r0
	ldr r1, [r1]
	add r1, r1, #0x1000
	ldr r1, [r1, #0xa90]
	cmp r1, #2
	mvnne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r1, #0
	mov r2, #0x780
	bl MI_CpuFill8
	mov r0, #0
	mov r1, r5
	mov r4, r0
_022DAB34:
	add r0, r0, #1
	cmp r0, #0x10
	str r4, [r1], #0x78
	blt _022DAB34
	ldr r7, _022DAB98 ; =ov00_02326CA4
	ldr r0, [r7]
	add r0, r0, #0x1000
	ldr r0, [r0, #0xa88]
	cmp r0, #0
	ble _022DAB90
	mvn r6, #0
_022DAB60:
	mov r0, r4
	mov r1, r5
	bl WDS_GetApInfoByIndex
	cmp r0, r6
	beq _022DAB90
	ldr r0, [r7]
	add r4, r4, #1
	add r0, r0, #0x1000
	ldr r0, [r0, #0xa88]
	add r5, r5, #0x78
	cmp r4, r0
	blt _022DAB60
_022DAB90:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022DAB98: .word ov00_02326CA4
	arm_func_end WDS_GetApInfoAll

	arm_func_start Dwc_AC_StartupGetWdsInfo
Dwc_AC_StartupGetWdsInfo: ; 0x022DAB9C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl Wds_GetWorkAreaSize
	mov r1, r0
	mov r0, #1
	bl DWC_Alloc
	ldr r2, _022DAC04 ; =ov00_02326CA8
	ldr r1, _022DAC08 ; =0x00000794
	str r0, [r2, #4]
	mov r0, #1
	bl DWC_Alloc
	ldr r2, _022DAC04 ; =ov00_02326CA8
	mov r1, #0
	str r0, [r2]
	ldr r2, _022DAC08 ; =0x00000794
	bl MI_CpuFill8
	ldr r1, _022DAC04 ; =ov00_02326CA8
	mov r2, #0
	ldr r3, [r1]
	mov r0, #1
	str r5, [r3]
	ldr r3, [r1]
	str r4, [r3, #0x790]
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DAC04: .word ov00_02326CA8
_022DAC08: .word 0x00000794
	arm_func_end Dwc_AC_StartupGetWdsInfo

	arm_func_start Dwc_AC_ProcessGetWdsInfo
Dwc_AC_ProcessGetWdsInfo: ; 0x022DAC0C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r1, _022DAF24 ; =ov00_02326CA8
	ldr r0, [r1, #4]
	cmp r0, #0
	ldrne r3, [r1]
	cmpne r3, #0
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r2, [r1, #8]
	mov r6, #1
	cmp r2, #0xb
	addls pc, pc, r2, lsl #2
	b _022DAF1C
_022DAC40: ; jump table
	b _022DAC70 ; case 0
	b _022DAF1C ; case 1
	b _022DAC9C ; case 2
	b _022DAF1C ; case 3
	b _022DACF4 ; case 4
	b _022DAD58 ; case 5
	b _022DAF1C ; case 6
	b _022DAD80 ; case 7
	b _022DAF1C ; case 8
	b _022DAE54 ; case 9
	b _022DAEF0 ; case 10
	b _022DAF18 ; case 11
_022DAC70:
	str r6, [r1, #8]
	ldr r3, [r3, #0x790]
	ldr r1, _022DAF28 ; =WDS_Initialize_CB
	mov r2, #0
	bl Wds_Initialize
	cmp r0, #0
	beq _022DAF1C
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xb
	str r1, [r0, #8]
	b _022DAF1C
_022DAC9C:
	ldr r0, _022DAF2C ; =WDS_StartScan_CB
	mov r2, #3
	str r2, [r1, #8]
	bl WDS_StartScan
	cmp r0, #0
	bne _022DACE4
	ldr r0, _022DAF24 ; =ov00_02326CA8
	ldr r1, [r0]
	ldr r0, [r1, #8]
	ldr r1, [r1, #4]
	cmp r0, #0
	cmpeq r1, #0
	bne _022DAF1C
	bl OS_GetTick
	ldr r2, _022DAF24 ; =ov00_02326CA8
	ldr r2, [r2]
	stmib r2, {r0, r1}
	b _022DAF1C
_022DACE4:
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xa
	str r1, [r0, #8]
	b _022DAF1C
_022DACF4:
	bl OS_GetTick
	ldr r3, _022DAF24 ; =ov00_02326CA8
	ldr r2, _022DAF30 ; =0x000082EA
	ldr r4, [r3]
	mov r3, #0
	ldr r5, [r4, #4]
	ldr r4, [r4, #8]
	subs r5, r0, r5
	sbc r0, r1, r4
	mov r1, r0, lsl #6
	orr r1, r1, r5, lsr #26
	mov r0, r5, lsl #6
	bl _ll_udiv
	ldr r2, _022DAF34 ; =0x00000BB8
	cmp r1, #0
	cmpeq r0, r2
	bhs _022DAD48
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #2
	str r1, [r0, #8]
	b _022DAF1C
_022DAD48:
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #5
	str r1, [r0, #8]
	b _022DAF1C
_022DAD58:
	ldr r0, _022DAF38 ; =WDS_EndScan_CB
	mov r2, #6
	str r2, [r1, #8]
	bl WDS_EndScan
	cmp r0, #0
	beq _022DAF1C
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xa
	str r1, [r0, #8]
	b _022DAF1C
_022DAD80:
	add r0, r3, #0xc
	bl WDS_GetApInfoAll
	cmp r0, #0
	mov r4, #0
	ldrne r0, _022DAF24 ; =ov00_02326CA8
	movne r1, #0xa
	strne r1, [r0, #8]
	ldr r8, _022DAF24 ; =ov00_02326CA8
	sub r1, r4, #1
	ldr r0, [r8]
	mov r5, r4
	mov r7, r4
	str r1, [r0, #0x78c]
_022DADB4:
	ldr r2, [r8]
	add r1, r2, r7
	ldr r0, [r1, #0xc]
	cmp r0, #0
	beq _022DAE18
	ldrb r0, [r1, #0x78]
	tst r0, #2
	beq _022DAE18
	ldrb r0, [r1, #0x77]
	cmp r0, #3
	bhi _022DAE18
	add r0, r2, #0x32
	add r0, r0, r7
	bl IsValidApnum
	cmp r0, #0
	beq _022DAE18
	ldr r1, [r8]
	add r0, r1, r7
	ldrh r0, [r0, #0x10]
	cmp r0, r5
	blo _022DAE18
	str r4, [r1, #0x78c]
	ldr r0, [r8]
	add r0, r0, r7
	ldrh r5, [r0, #0x10]
_022DAE18:
	add r4, r4, #1
	cmp r4, #0x10
	add r7, r7, #0x78
	blt _022DADB4
	ldr r1, _022DAF24 ; =ov00_02326CA8
	mov r2, #8
	ldr r0, _022DAF3C ; =WDS_End_CB
	str r2, [r1, #8]
	bl WDS_End
	cmp r0, #0
	beq _022DAF1C
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xb
	str r1, [r0, #8]
	b _022DAF1C
_022DAE54:
	ldr r2, [r3, #0x78c]
	cmp r2, #0
	movlt r0, #0xb
	strlt r0, [r1, #8]
	blt _022DAF1C
	add r1, r3, #0x12
	mov r0, #0x78
	mla r0, r2, r0, r1
	ldr r1, [r3]
	mov r2, #0x20
	bl MI_CpuCopy8
	ldr r1, _022DAF24 ; =ov00_02326CA8
	mov r0, #0x78
	ldr r4, [r1]
	mov r2, #0x20
	ldr r1, [r4]
	ldr r3, [r4, #0x78c]
	add r4, r4, #0x56
	mla r0, r3, r0, r4
	add r1, r1, #0x20
	bl MI_CpuCopy8
	ldr r1, _022DAF24 ; =ov00_02326CA8
	mov r0, #0x78
	ldr r4, [r1]
	mov r2, #0xa
	ldr r5, [r4, #0x78c]
	ldr r3, [r4]
	mla r4, r5, r0, r4
	ldrb r4, [r4, #0x77]
	str r4, [r3, #0x40]
	ldr r4, [r1]
	ldr r1, [r4]
	ldr r3, [r4, #0x78c]
	add r4, r4, #0x32
	mla r0, r3, r0, r4
	add r1, r1, #0x44
	bl MI_CpuCopy8
	mov r6, #2
	b _022DAF1C
_022DAEF0:
	ldr r0, _022DAF40 ; =WDS_Error_End_CB
	mov r2, #8
	str r2, [r1, #8]
	bl WDS_End
	cmp r0, #0
	beq _022DAF1C
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xb
	str r1, [r0, #8]
	b _022DAF1C
_022DAF18:
	mov r6, #3
_022DAF1C:
	mov r0, r6
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022DAF24: .word ov00_02326CA8
_022DAF28: .word WDS_Initialize_CB
_022DAF2C: .word WDS_StartScan_CB
_022DAF30: .word 0x000082EA
_022DAF34: .word 0x00000BB8
_022DAF38: .word WDS_EndScan_CB
_022DAF3C: .word WDS_End_CB
_022DAF40: .word WDS_Error_End_CB
	arm_func_end Dwc_AC_ProcessGetWdsInfo

	arm_func_start Dwc_AC_CancelGetWdsInfo
Dwc_AC_CancelGetWdsInfo: ; 0x022DAF44
	ldr r0, _022DAF5C ; =ov00_02326CA8
	ldr r1, [r0, #8]
	cmp r1, #4
	moveq r1, #5
	streq r1, [r0, #8]
	bx lr
	.align 2, 0
_022DAF5C: .word ov00_02326CA8
	arm_func_end Dwc_AC_CancelGetWdsInfo

	arm_func_start DWC_AC_CleanupGetWDSInfo
DWC_AC_CleanupGetWDSInfo: ; 0x022DAF60
	stmdb sp!, {r3, lr}
	ldr r0, _022DAFB8 ; =ov00_02326CA8
	ldr r1, [r0, #4]
	cmp r1, #0
	beq _022DAF8C
	mov r0, #1
	mov r2, #0
	bl DWC_Free
	ldr r0, _022DAFB8 ; =ov00_02326CA8
	mov r1, #0
	str r1, [r0, #4]
_022DAF8C:
	ldr r0, _022DAFB8 ; =ov00_02326CA8
	ldr r1, [r0]
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #1
	mov r2, #0
	bl DWC_Free
	ldr r0, _022DAFB8 ; =ov00_02326CA8
	mov r1, #0
	str r1, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DAFB8: .word ov00_02326CA8
	arm_func_end DWC_AC_CleanupGetWDSInfo

	arm_func_start IsValidApnum
IsValidApnum: ; 0x022DAFBC
	mov r2, #0
_022DAFC0:
	ldrb r1, [r0, r2]
	cmp r1, #0x20
	blo _022DAFD4
	cmp r1, #0x7e
	bls _022DAFDC
_022DAFD4:
	mov r0, #0
	bx lr
_022DAFDC:
	add r2, r2, #1
	cmp r2, #0xa
	blt _022DAFC0
	mov r0, #1
	bx lr
	arm_func_end IsValidApnum

	arm_func_start WDS_Initialize_CB
WDS_Initialize_CB: ; 0x022DAFF0
	ldr r0, _022DB000 ; =ov00_02326CA8
	mov r1, #2
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB000: .word ov00_02326CA8
	arm_func_end WDS_Initialize_CB

	arm_func_start WDS_StartScan_CB
WDS_StartScan_CB: ; 0x022DB004
	ldr r0, _022DB014 ; =ov00_02326CA8
	mov r1, #4
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB014: .word ov00_02326CA8
	arm_func_end WDS_StartScan_CB

	arm_func_start WDS_EndScan_CB
WDS_EndScan_CB: ; 0x022DB018
	ldr r0, _022DB028 ; =ov00_02326CA8
	mov r1, #7
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB028: .word ov00_02326CA8
	arm_func_end WDS_EndScan_CB

	arm_func_start WDS_End_CB
WDS_End_CB: ; 0x022DB02C
	ldr r0, _022DB03C ; =ov00_02326CA8
	mov r1, #9
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB03C: .word ov00_02326CA8
	arm_func_end WDS_End_CB

	arm_func_start WDS_Error_End_CB
WDS_Error_End_CB: ; 0x022DB040
	ldr r0, _022DB050 ; =ov00_02326CA8
	mov r1, #0xb
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB050: .word ov00_02326CA8
	arm_func_end WDS_Error_End_CB

	arm_func_start Dwc_Init
Dwc_Init: ; 0x022DB054
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r0, _022DB0CC ; =_02000C34
	mov r5, #0
	bl OSi_ReferSymbol
	mov r0, r6
	bl DWC_BM_Init
	mov r4, r0
	bl DWC_Auth_CheckWiFiIDNeedCreate
	cmp r0, #0
	beq _022DB08C
	mov r0, r6
	bl DWCi_AUTH_MakeWiFiID
	mov r5, #1
_022DB08C:
	cmp r4, #0
	bge _022DB0A4
	cmp r5, #0
	movne r4, #2
	moveq r4, #3
	b _022DB0B0
_022DB0A4:
	cmp r5, #0
	movne r4, #1
	moveq r4, #0
_022DB0B0:
	ldr r0, _022DB0D0 ; =DWCi_GsMalloc
	ldr r1, _022DB0D4 ; =DWCi_GsFree
	ldr r2, _022DB0D8 ; =DWCi_GsRealloc
	ldr r3, _022DB0DC ; =DWCi_GsMemalign
	bl GsiMemoryCallbacksSet
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022DB0CC: .word _02000C34
_022DB0D0: .word DWCi_GsMalloc
_022DB0D4: .word DWCi_GsFree
_022DB0D8: .word DWCi_GsRealloc
_022DB0DC: .word DWCi_GsMemalign
	arm_func_end Dwc_Init
