	.include "asm/macros.inc"
	.include "overlay_02_usbap.inc"

	.text

	arm_func_start Dwci_UsbaplBegin
Dwci_UsbaplBegin: ; 0x02348CB0
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x54
	mov r4, r0
	ldr r0, _02348E18 ; =0x00001BA0
	mov r1, #0x20
	bl DWCi_HEAPlAllocEx
	ldr r2, _02348E1C ; =ov02_0235AB58
	add r1, r0, #0x1000
	str r0, [r2]
	str r4, [r1, #0x370]
	bl OS_GetTick
	ldr r4, _02348E1C ; =ov02_0235AB58
	mov r2, #3
	ldr r3, [r4]
	add r3, r3, #0x1000
	str r0, [r3, #0xb88]
	str r1, [r3, #0xb8c]
	ldr r0, [r4]
	ldr r1, _02348E20 ; =UsbAc_CbWm
	bl WM_Initialize
	cmp r0, #2
	bne _02348E04
_02348D08:
	ldr r0, [r4]
	add r0, r0, #0x3b8
	add r0, r0, #0x1000
	bl WM_ReadStatus
	ldr ip, [r4]
	add r0, ip, #0x1300
	ldrh r0, [r0, #0xb8]
	cmp r0, #2
	bne _02348D08
	add r0, ip, #0x374
	ldr r5, _02348E24 ; =ov02_02352E10
	add lr, r0, #0x1000
	mov r4, #4
_02348D3C:
	ldmia r5!, {r0, r1, r2, r3}
	stmia lr!, {r0, r1, r2, r3}
	subs r4, r4, #1
	bne _02348D3C
	ldr r0, [r5]
	add r1, ip, #0xf00
	str r0, [lr]
	add r0, ip, #0x1000
	str r1, [r0, #0x374]
	bl WM_GetDispersionScanPeriod
	ldr r1, _02348E1C ; =ov02_0235AB58
	ldr r1, [r1]
	add r1, r1, #0x1300
	strh r0, [r1, #0x7c]
	add r0, sp, #0
	bl OS_GetOwnerInfo
	ldr r1, _02348E1C ; =ov02_0235AB58
	ldr r0, _02348E28 ; =ov02_02352E04
	ldr r1, [r1]
	mov r2, #8
	add r1, r1, #0x388
	add r1, r1, #0x1000
	bl MI_CpuCopy8
	ldr r2, _02348E1C ; =ov02_0235AB58
	mov r3, #1
	ldr r1, [r2]
	add r0, sp, #4
	add r1, r1, #0x1000
	strb r3, [r1, #0x391]
	ldr r1, [r2]
	ldrh r2, [sp, #0x1a]
	add r1, r1, #0x394
	add r1, r1, #0x1000
	mov r2, r2, lsl #1
	bl MI_CpuCopy8
	bl UsbAc_StartScan
	cmp r0, #0
	beq _02348E04
	mov r0, #0
	ldr r1, _02348E2C ; =UsbAc_TaskFirst
	mov r2, r0
	mov r3, #0x78
	bl Dwci_TsklForm
	ldr r1, _02348E1C ; =ov02_0235AB58
	add sp, sp, #0x54
	ldr r1, [r1]
	add r1, r1, #0x1000
	str r0, [r1, #0xb90]
	mov r0, #1
	ldmia sp!, {r4, r5, pc}
_02348E04:
	ldr r0, _02348E30 ; =ov02_0235AB58
	bl DWCi_HEAPlFree_
	mov r0, #0
	add sp, sp, #0x54
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_02348E18: .word 0x00001BA0
_02348E1C: .word ov02_0235AB58
_02348E20: .word UsbAc_CbWm
_02348E24: .word ov02_02352E10
_02348E28: .word ov02_02352E04
_02348E2C: .word UsbAc_TaskFirst
_02348E30: .word ov02_0235AB58
	arm_func_end Dwci_UsbaplBegin

	arm_func_start UsbAc_StartScan
UsbAc_StartScan: ; 0x02348E34
	stmdb sp!, {r3, lr}
	ldr r1, _02348E60 ; =ov02_0235AB58
	ldr r0, _02348E64 ; =UsbAc_CbWm
	ldr r1, [r1]
	add r1, r1, #0x374
	add r1, r1, #0x1000
	bl WM_StartScanEx
	cmp r0, #2
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_02348E60: .word ov02_0235AB58
_02348E64: .word UsbAc_CbWm
	arm_func_end UsbAc_StartScan

	arm_func_start Dwci_UsbaplEnd
Dwci_UsbaplEnd: ; 0x02348E68
	stmdb sp!, {r4, lr}
	ldr r1, _02348F40 ; =ov02_0235AB58
	mov r2, #1
	ldr r0, [r1]
	add r0, r0, #0x1000
	strb r2, [r0, #0xb94]
	ldr r0, [r1]
	add r0, r0, #0x3b8
	add r0, r0, #0x1000
	bl WM_ReadStatus
	ldr r0, _02348F40 ; =ov02_0235AB58
	ldr r0, [r0]
	add r0, r0, #0x1300
	ldrh r0, [r0, #0xb8]
	cmp r0, #2
	beq _02348EE4
	ldr r0, _02348F44 ; =UsbAc_CbWm
	bl WM_Reset
	cmp r0, #2
	movne r0, #0
	ldmneia sp!, {r4, pc}
	ldr r4, _02348F40 ; =ov02_0235AB58
_02348EC0:
	ldr r0, [r4]
	add r0, r0, #0x3b8
	add r0, r0, #0x1000
	bl WM_ReadStatus
	ldr r0, [r4]
	add r0, r0, #0x1300
	ldrh r0, [r0, #0xb8]
	cmp r0, #2
	bne _02348EC0
_02348EE4:
	ldr r0, _02348F44 ; =UsbAc_CbWm
	bl WM_End
	cmp r0, #2
	movne r0, #0
	ldmneia sp!, {r4, pc}
	ldr r0, _02348F40 ; =ov02_0235AB58
	ldr r0, [r0]
	add r0, r0, #0x1000
	ldr r1, [r0, #0xb90]
	cmp r1, #0
	beq _02348F18
	mov r0, #0
	bl Dwci_TsklDeleteEx
_02348F18:
	ldr r0, _02348F40 ; =ov02_0235AB58
	ldr r0, [r0]
	add r0, r0, #0x1000
_02348F24:
	ldrb r1, [r0, #0xb94]
	cmp r1, #2
	bne _02348F24
	ldr r0, _02348F48 ; =ov02_0235AB58
	bl DWCi_HEAPlFree_
	mov r0, #1
	ldmia sp!, {r4, pc}
	.align 2, 0
_02348F40: .word ov02_0235AB58
_02348F44: .word UsbAc_CbWm
_02348F48: .word ov02_0235AB58
	arm_func_end Dwci_UsbaplEnd

	arm_func_start Dwci_UsbaplSetCallback
Dwci_UsbaplSetCallback: ; 0x02348F4C
	ldr r1, _02348F60 ; =ov02_0235AB58
	ldr r1, [r1]
	add r1, r1, #0x1000
	str r0, [r1, #0x370]
	bx lr
	.align 2, 0
_02348F60: .word ov02_0235AB58
	arm_func_end Dwci_UsbaplSetCallback

	arm_func_start UsbAc_CbWm
UsbAc_CbWm: ; 0x02348F64
	stmdb sp!, {r3, lr}
	ldrh r1, [r0, #2]
	cmp r1, #0
	ldmneia sp!, {r3, pc}
	ldr r1, _02348FF0 ; =ov02_0235AB58
	ldr r1, [r1]
	add r1, r1, #0x1000
	ldrb r2, [r1, #0xb94]
	cmp r2, #0
	beq _02348FA0
	ldrh r0, [r0]
	cmp r0, #2
	moveq r0, #2
	streqb r0, [r1, #0xb94]
	ldmia sp!, {r3, pc}
_02348FA0:
	ldrh r2, [r0]
	cmp r2, #0x26
	ldmneia sp!, {r3, pc}
	ldrh r2, [r0, #8]
	cmp r2, #4
	beq _02348FE0
	cmp r2, #5
	bne _02348FE8
	ldrb r1, [r1, #0xb96]
	cmp r1, #0
	beq _02348FD4
	bl UsbAc_ScanWait
	b _02348FD8
_02348FD4:
	bl UsbAc_ScanFirst
_02348FD8:
	bl UsbAc_StartScan
	ldmia sp!, {r3, pc}
_02348FE0:
	bl UsbAc_StartScan
	ldmia sp!, {r3, pc}
_02348FE8:
	bl OS_Terminate
	ldmia sp!, {r3, pc}
	.align 2, 0
_02348FF0: .word ov02_0235AB58
	arm_func_end UsbAc_CbWm

	arm_func_start UsbAc_ScanFirst
UsbAc_ScanFirst: ; 0x02348FF4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov fp, r0
	ldrh r0, [fp, #0xe]
	mov r7, #0
	cmp r0, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0234900C:
	add r0, fp, r7, lsl #2
	ldr r6, [r0, #0x10]
	mov r1, #0xc0
	mov r0, r6
	bl DC_InvalidateRange
	ldr r1, _02349140 ; =ov02_02352E04
	add r0, r6, #0xc
	mov r2, #8
	bl memcmp
	cmp r0, #0
	bne _0234912C
	ldr r0, _02349144 ; =ov02_0235AB58
	mov r5, #0
	ldr sb, [r0]
	mov r4, #6
	add r8, sb, #0x1300
_0234904C:
	mov r1, r8
	mov r2, r4
	add r0, r6, #4
	bl memcmp
	cmp r0, #0
	bne _023490A4
	rsb r0, r5, r5, lsl #3
	add r0, sb, r0
	add r0, r0, #0x1000
	ldrb r0, [r0, #0x306]
	cmp r0, #0
	bne _0234912C
	ldrb r0, [r6, #0x15]
	tst r0, #1
	beq _0234912C
	add r0, sb, #0x1000
	ldr r1, [r0, #0x370]
	cmp r1, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, #1
	blx r1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023490A4:
	add r5, r5, #1
	cmp r5, #0x10
	add r8, r8, #7
	blt _0234904C
	ldr r5, _02349148 ; =ov02_02352DFC
	add r8, sb, #0x1300
	mov sl, #0
	mov r4, #6
_023490C4:
	mov r0, r8
	mov r1, r5
	mov r2, r4
	bl memcmp
	cmp r0, #0
	bne _0234911C
	rsb r4, sl, sl, lsl #3
	add r1, sb, #0x1300
	add r0, r6, #4
	add r1, r1, r4
	mov r2, #6
	bl MI_CpuCopy8
	ldrb r0, [r6, #0x15]
	tst r0, #1
	ldr r0, _02349144 ; =ov02_0235AB58
	movne r1, #1
	ldr r0, [r0]
	moveq r1, #0
	add r0, r0, r4
	add r0, r0, #0x1000
	strb r1, [r0, #0x306]
	b _0234912C
_0234911C:
	add sl, sl, #1
	cmp sl, #0x10
	add r8, r8, #7
	blt _023490C4
_0234912C:
	ldrh r0, [fp, #0xe]
	add r7, r7, #1
	cmp r7, r0
	blt _0234900C
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02349140: .word ov02_02352E04
_02349144: .word ov02_0235AB58
_02349148: .word ov02_02352DFC
	arm_func_end UsbAc_ScanFirst

	arm_func_start UsbAc_ScanWait
UsbAc_ScanWait: ; 0x0234914C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r1, _02349250 ; =ov02_0235AB58
	mov sl, r0
	ldr r2, [r1]
	add r1, r2, #0x1000
	ldrb r0, [r1, #0xb95]
	cmp r0, #0
	beq _02349180
	ldr r1, [r1, #0x370]
	cmp r1, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	blx r1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02349180:
	add r0, r2, #0xf00
	mov r1, #0x400
	bl DC_InvalidateRange
	ldrh fp, [sl, #0xe]
	mov r6, #0
	cmp fp, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, _02349250 ; =ov02_0235AB58
	mov r4, #6
	ldr sb, [r0]
_023491A8:
	add r0, sl, r6, lsl #2
	ldr r5, [r0, #0x10]
	ldr r1, _02349254 ; =ov02_02352E04
	mov r2, #8
	add r0, r5, #0xc
	bl memcmp
	cmp r0, #0
	bne _02349240
	ldrb r0, [r5, #0x15]
	tst r0, #1
	beq _02349240
	mov r7, #0
	add r8, sb, #0x1300
_023491DC:
	mov r1, r8
	mov r2, r4
	add r0, r5, #4
	bl memcmp
	cmp r0, #0
	bne _02349230
	rsb r0, r7, r7, lsl #3
	add r0, sb, r0
	add r0, r0, #0x1000
	ldrb r0, [r0, #0x306]
	cmp r0, #0
	bne _02349240
	add r0, sb, #0x1000
	ldr r1, [r0, #0x370]
	cmp r1, #0
	moveq r1, #1
	streqb r1, [r0, #0xb95]
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, #1
	blx r1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02349230:
	add r7, r7, #1
	cmp r7, #0x10
	add r8, r8, #7
	blt _023491DC
_02349240:
	add r6, r6, #1
	cmp r6, fp
	blt _023491A8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02349250: .word ov02_0235AB58
_02349254: .word ov02_02352E04
	arm_func_end UsbAc_ScanWait

	arm_func_start UsbAc_TaskFirst
UsbAc_TaskFirst: ; 0x02349258
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	str r0, [sp]
	bl OS_GetTick
	ldr r2, _02349388 ; =ov02_0235AB58
	ldr r3, _0234938C ; =0x0017F898
	ldr sl, [r2]
	mov r7, #0
	add r2, sl, #0x1000
	ldr r4, [r2, #0xb88]
	ldr r2, [r2, #0xb8c]
	adds r3, r4, r3
	adc r2, r2, #0
	cmp r1, r2
	cmpeq r0, r3
	ldmloia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r4, _02349390 ; =ov02_02352DFC
	mov r6, r7
	mov r5, r7
	mov sb, sl
	add r8, sl, #0x1300
	mov fp, #6
_023492AC:
	mov r0, r8
	mov r1, r4
	mov r2, fp
	bl memcmp
	cmp r0, #0
	beq _023492D8
	add r0, sb, #0x1000
	ldrb r0, [r0, #0x306]
	cmp r0, #0
	movne r6, #1
	moveq r7, #1
_023492D8:
	add r5, r5, #1
	cmp r5, #0x10
	add r8, r8, #7
	add sb, sb, #7
	blt _023492AC
	cmp r6, #0
	cmpne r7, #0
	beq _02349314
	add r0, sl, #0x1000
	ldr r1, [r0, #0x370]
	cmp r1, #0
	beq _02349358
	mov r0, #2
	blx r1
	b _02349358
_02349314:
	cmp r6, #0
	beq _02349338
	add r0, sl, #0x1000
	ldr r1, [r0, #0x370]
	cmp r1, #0
	beq _02349358
	mov r0, #1
	blx r1
	b _02349358
_02349338:
	cmp r7, #0
	bne _02349358
	add r0, sl, #0x1000
	ldr r1, [r0, #0x370]
	cmp r1, #0
	beq _02349358
	mov r0, #0
	blx r1
_02349358:
	ldr r3, _02349388 ; =ov02_0235AB58
	mov r0, #0
	ldr r2, [r3]
	ldr r1, [sp]
	add r2, r2, #0x1000
	str r0, [r2, #0xb90]
	ldr r2, [r3]
	mov r3, #1
	add r2, r2, #0x1000
	strb r3, [r2, #0xb96]
	bl Dwci_TsklDelete
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02349388: .word ov02_0235AB58
_0234938C: .word 0x0017F898
_02349390: .word ov02_02352DFC
	arm_func_end UsbAc_TaskFirst
