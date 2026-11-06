	.include "asm/macros.inc"
	.include "asm/include/wm_req_StartScan.inc"

	.text

	arm_func_start WMSP_StartScan
WMSP_StartScan: ; 0x027E34D0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x248
	ldr r1, _027E3820 ; =_027F8878
	add r4, sp, #0x48
	ldr r7, [r1, #0x550]
	ldrh r1, [r7]
	cmp r1, #2
	cmpne r1, #3
	cmpne r1, #5
	beq _027E351C
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xa
	strh r1, [r0]
	mov r1, #3
	strh r1, [r0, #2]
	mov r1, #4
	strh r1, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	b _027E3814
_027E351C:
	ldr r1, [r0, #4]
	add r2, r7, #0x100
	str r1, [r7, #0x184]
	ldrh r5, [r0, #2]
	add r1, sp, #0x10
	strh r5, [r2, #0x90]
	ldrh r6, [r0, #8]
	add r0, r0, #0xa
	mov r2, #6
	bl MI_CpuCopy8
	ldrh r1, [sp, #0x10]
	ldr r0, _027E3824 ; =0x0000FFFF
	cmp r1, r0
	beq _027E3560
	tst r1, #1
	bicne r0, r1, #1
	strneh r0, [sp, #0x10]
_027E3560:
	cmp r5, #0
	bne _027E358C
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xa
	strh r1, [r0]
	mov r1, #6
	strh r1, [r0, #2]
	mov r1, #4
	strh r1, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	b _027E3814
_027E358C:
	add r0, r7, #0x100
	ldrh r0, [r0, #0xf4]
	mov r1, #1
	tst r0, r1, lsl r5
	bne _027E35C4
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xa
	strh r1, [r0]
	mov r1, #6
	strh r1, [r0, #2]
	mov r1, #4
	strh r1, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	b _027E3814
_027E35C4:
	mov r0, #2
	strh r0, [r7, #0xe6]
	mov r0, r4
	bl WMSP_WL_DevGetStationState
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E35F0
	mov r0, #0x308
	mov r2, #0
	bl WmspError_StartScan__dup
	b _027E3814
_027E35F0:
	ldrh r0, [r0, #6]
	cmp r0, #0x10
	bne _027E366C
	mov r1, r4
	mov r0, #0xa
	bl WMSP_SetAllParams
	cmp r0, #0
	beq _027E3814
	mov r0, r4
	bl WMSP_WL_DevClass1
	ldrh r1, [r0, #4]
	mov r2, #0
	cmp r1, #0
	beq _027E3634
	ldr r0, _027E3828 ; =0x00000303
	bl WmspError_StartScan__dup
	b _027E3814
_027E3634:
	mov r0, #3
	mov r1, #1
	strh r0, [r7]
	mov r0, r4
	mov r3, r1
	bl WMSP_WL_MlmePowerManagement
	ldrh r1, [r0, #4]
	mov r0, #1
	cmp r1, #0
	beq _027E3668
	mov r2, #0
	bl WmspError_StartScan__dup
	b _027E3814
_027E3668:
	strh r0, [r7, #0xc6]
_027E366C:
	ldr r0, _027E3824 ; =0x0000FFFF
	mov r3, #5
	strh r3, [r7]
	add r1, sp, #0x26
	mov r2, #0x20
	bl MIi_CpuClear16
	add r0, sp, #0x17
	mov r1, #0
	mov r2, #0xf
	strb r5, [sp, #0x16]
	bl MI_CpuFill8
	add r1, sp, #0x26
	str r1, [sp]
	mov r1, #1
	str r1, [sp, #4]
	add r0, sp, #0x16
	str r0, [sp, #8]
	ldr r1, _027E382C ; =0x0000011E
	add r2, sp, #0x10
	str r6, [sp, #0xc]
	mov r0, r4
	mov r3, #0
	bl WMSP_WL_MlmeScan
	mov r4, r0
	ldrh r1, [r4, #4]
	cmp r1, #0
	beq _027E36E8
	mov r0, #2
	mov r2, #0
	bl WmspError_StartScan__dup
	b _027E3814
_027E36E8:
	bl WMSP_GetBuffer4Callback2Wm9
	ldrh r1, [r4, #8]
	mov r6, r0
	cmp r1, #0
	bne _027E3720
	mov r0, #0xa
	strh r0, [r6]
	mov r1, #0
	strh r1, [r6, #2]
	mov r0, #4
	strh r0, [r6, #8]
	strh r5, [r6, #0x10]
	strh r1, [r6, #0x12]
	b _027E380C
_027E3720:
	ldr r1, [r7, #0x184]
	mov r0, #0
	add r1, r1, #0x40
	mov r2, #0x80
	bl MIi_CpuClear16
	ldrh r2, [r4, #0xa]
	ldr r1, [r7, #0x184]
	add r0, r4, #0xa
	mov r2, r2, lsl #1
	bl MI_CpuCopy8
	mov r0, #0xa
	strh r0, [r6]
	mov r0, #0
	strh r0, [r6, #2]
	mov r0, #5
	strh r0, [r6, #8]
	ldrh r0, [r4, #0x40]
	strh r0, [r6, #0x10]
	ldrh r0, [r4, #0xc]
	and r0, r0, #0xff
	bl sub_027E3830
	mov r7, r0
	bl WMSP_GetLinkLevel
	strh r0, [r6, #0x12]
	mov r0, r7
	bl WMSP_AddRssiToRandomPool
	ldrh r1, [r4, #0x14]
	add r0, r4, #0xe
	strh r1, [r6, #0x14]
	add r1, r6, #0xa
	mov r2, #6
	bl MI_CpuCopy8
	add r0, r4, #0x16
	add r1, r6, #0x16
	mov r2, #0x20
	bl MIi_CpuCopy16
	ldrh r0, [r4, #0x46]
	strh r0, [r6, #0x36]
	cmp r0, #0x80
	bls _027E37E4
	mov r0, #0xa
	strh r0, [r6]
	mov r1, #0
	strh r1, [r6, #2]
	mov r0, #4
	strh r0, [r6, #8]
	strh r5, [r6, #0x10]
	strh r1, [r6, #0x12]
	b _027E380C
_027E37E4:
	add r1, r6, #0x38
	mov r0, #0
	mov r2, #0x80
	bl MIi_CpuClear16
	ldrh r1, [r6, #0x36]
	add r0, r4, #0x4a
	add r2, r1, #1
	add r1, r6, #0x38
	bic r2, r2, #1
	bl MIi_CpuCopy16
_027E380C:
	mov r0, r6
	bl WMSP_ReturnResult2Wm9
_027E3814:
	add sp, sp, #0x248
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027E3820: .word _027F8878
_027E3824: .word 0x0000FFFF
_027E3828: .word 0x00000303
_027E382C: .word 0x0000011E
	arm_func_end WMSP_StartScan

	arm_func_start sub_027E3830
sub_027E3830: ; 0x027E3830
	tst r0, #2
	mov r0, r0, asr #2
	addeq r0, r0, #0x19
	and r0, r0, #0xff
	bx lr
	arm_func_end sub_027E3830

	arm_func_start WMSP_AddRssiToRandomPool
WMSP_AddRssiToRandomPool: ; 0x027E3844
	ldr r2, _027E385C ; =0x027FFF98
	ldrh r1, [r2]
	eor r0, r0, r1, lsl #1
	eor r0, r0, r0, lsr #16
	strh r0, [r2]
	bx lr
	.align 2, 0
_027E385C: .word 0x027FFF98
	arm_func_end WMSP_AddRssiToRandomPool

	arm_func_start WMSP_StartScanEx
WMSP_StartScanEx: ; 0x027E3860
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc8
	sub sp, sp, #0x400
	ldr r1, _027E3D60 ; =_027F8878
	mov sb, r0
	ldr r8, [r1, #0x550]
	ldrh r0, [r8]
	cmp r0, #2
	cmpne r0, #3
	cmpne r0, #5
	beq _027E38B0
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x26
	strh r1, [r0]
	mov r1, #3
	strh r1, [r0, #2]
	mov r1, #4
	strh r1, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	b _027E3D50
_027E38B0:
	ldr r0, [sb, #4]
	add r1, sp, #0x18
	str r0, [r8, #0x184]
	ldrh sl, [sb, #2]
	add r0, r8, #0x100
	strh sl, [r0, #0x90]
	ldrh r3, [sb, #0xa]
	add r0, sb, #0xc
	str r3, [sp, #0x10]
	mov r2, #6
	bl MI_CpuCopy8
	ldrh r5, [sb, #0x12]
	ldrh fp, [sb, #0x36]
	cmp r5, #2
	beq _027E38F8
	cmp r5, #3
	beq _027E3904
	b _027E3910
_027E38F8:
	mov r6, #1
	mov r5, #0
	b _027E3914
_027E3904:
	mov r6, #1
	mov r5, r6
	b _027E3914
_027E3910:
	mov r6, #0
_027E3914:
	add r1, sp, #0x4e
	add r0, sb, #0x16
	mov r2, #0x20
	ldrh r4, [sb, #0x14]
	bl MI_CpuCopy8
	ldrh r1, [sp, #0x18]
	ldr r0, _027E3D64 ; =0x0000FFFF
	ldrh r7, [sb, #8]
	cmp r1, r0
	beq _027E3948
	tst r1, #1
	bicne r0, r1, #1
	strneh r0, [sp, #0x18]
_027E3948:
	add r0, r8, #0x100
	ldrh r1, [r0, #0xf4]
	mov r0, sl, lsl #0x11
	ands sl, r1, r0, lsr #16
	beq _027E398C
	ldr r0, [r8, #0xc8]
	tst r0, #1
	cmpne r5, #1
	bne _027E398C
	ldr r0, [sb, #4]
	cmp r0, #0
	beq _027E398C
	tst r0, #3
	bne _027E398C
	ldrh r0, [sb, #8]
	cmp r0, #0x40
	bhs _027E39B0
_027E398C:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x26
	strh r1, [r0]
	mov r1, #6
	strh r1, [r0, #2]
	mov r1, #4
	strh r1, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	b _027E3D50
_027E39B0:
	mov r0, #2
	strh r0, [r8, #0xe6]
	add r0, sp, #0x70
	bl WMSP_WL_DevGetStationState
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E39DC
	mov r0, #0x308
	mov r2, #1
	bl WmspError_StartScan__dup
	b _027E3D50
_027E39DC:
	ldrh r0, [r0, #6]
	cmp r0, #0x10
	bne _027E3A5C
	add r1, sp, #0x70
	mov r0, #0x26
	bl WMSP_SetAllParams
	cmp r0, #0
	beq _027E3D50
	add r0, sp, #0x70
	bl WMSP_WL_DevClass1
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E3A20
	ldr r0, _027E3D68 ; =0x00000303
	mov r2, #1
	bl WmspError_StartScan__dup
	b _027E3D50
_027E3A20:
	mov r0, #3
	mov r1, #1
	strh r0, [r8]
	add r0, sp, #0x70
	mov r3, r1
	mov r2, #0
	bl WMSP_WL_MlmePowerManagement
	ldrh r1, [r0, #4]
	mov r0, #1
	cmp r1, #0
	beq _027E3A58
	mov r2, r0
	bl WmspError_StartScan__dup
	b _027E3D50
_027E3A58:
	strh r0, [r8, #0xc6]
_027E3A5C:
	add r0, r8, #0x100
	ldrh r0, [r0, #0xee]
	cmp r5, #0
	bne _027E3AAC
	cmp r0, #1
	bne _027E3AE8
	add r0, sp, #0x70
	mov r1, #0
	bl WMSP_WL_ParamSetPreambleType
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E3A9C
	ldr r0, _027E3D6C ; =0x0000020E
	mov r2, #1
	bl WmspError_StartScan__dup
	b _027E3D50
_027E3A9C:
	add r0, r8, #0x100
	mov r1, #0
	strh r1, [r0, #0xee]
	b _027E3AE8
_027E3AAC:
	cmp r0, #0
	bne _027E3AE8
	add r0, sp, #0x70
	mov r1, #1
	bl WMSP_WL_ParamSetPreambleType
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E3ADC
	ldr r0, _027E3D6C ; =0x0000020E
	mov r2, #1
	bl WmspError_StartScan__dup
	b _027E3D50
_027E3ADC:
	add r0, r8, #0x100
	mov r1, #1
	strh r1, [r0, #0xee]
_027E3AE8:
	cmp r6, #1
	bne _027E3B40
	add r0, sp, #0x2e
	mov r1, #0xff
	mov r2, #0x20
	bl MI_CpuFill8
	cmp fp, #0x20
	bhi _027E3B18
	add r0, sp, #0x2e
	mov r2, fp
	mov r1, #0
	bl MI_CpuFill8
_027E3B18:
	add r1, sp, #0x2e
	add r0, sp, #0x70
	bl WMSP_WL_ParamSetSsidMask
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E3B40
	ldr r0, _027E3D70 ; =0x0000020D
	mov r2, #1
	bl WmspError_StartScan__dup
	b _027E3D50
_027E3B40:
	mov r6, #0
	mov r3, #5
	add r0, sp, #0x1e
	mov r1, r6
	mov r2, #0x10
	strh r3, [r8]
	bl MI_CpuFill8
	mov r3, #1
	add r1, sp, #0x1e
	mov r2, r3
_027E3B68:
	tst sl, r2, lsl r3
	addne r0, r6, #1
	movne r0, r0, lsl #0x10
	strneb r3, [r1, r6]
	movne r6, r0, lsr #0x10
	add r0, r3, #1
	mov r0, r0, lsl #0x10
	mov r3, r0, lsr #0x10
	cmp r3, #0xf
	blo _027E3B68
	sub r0, r7, #0x40
	mov r1, #0x42
	bl _u32_div_f
	add r2, sp, #0x4e
	stmia sp, {r2, r5}
	add r1, sp, #0x1e
	str r1, [sp, #8]
	ldr r1, [sp, #0x10]
	sub r5, r7, r0, lsl #1
	str r1, [sp, #0xc]
	add r2, sp, #0x18
	add r0, sp, #0x70
	mov r3, r4
	add r1, r5, #0x5e
	bl WMSP_WL_MlmeScan
	mov r5, r0
	ldrh r1, [r5, #4]
	cmp r1, #0
	beq _027E3BEC
	mov r0, #2
	mov r2, #1
	bl WmspError_StartScan__dup
	b _027E3D50
_027E3BEC:
	bl WMSP_GetBuffer4Callback2Wm9
	ldrh r1, [r5, #8]
	mov r6, r0
	cmp r1, #0
	bne _027E3C28
	mov r0, #0x26
	strh r0, [r6]
	mov r1, #0
	strh r1, [r6, #2]
	mov r0, #4
	strh r0, [r6, #8]
	strh r1, [r6, #0xe]
	mov r0, sl, asr #1
	strh r0, [r6, #0xa]
	b _027E3D48
_027E3C28:
	ldr sb, [r8, #0x184]
	mov r2, r7
	mov r1, sb
	mov r0, #0
	add r8, r5, #0xa
	bl MIi_CpuClear16
	mov r7, #0
	b _027E3D14
_027E3C48:
	ldrh r1, [r8]
	mov r0, r8
	mov r1, r1, lsl #0x11
	mov fp, r1, lsr #0x10
	mov r1, sb
	mov r2, fp
	bl MI_CpuCopy8
	cmp r4, #0
	beq _027E3CD0
	ldrh r2, [sb, #0xa]
	cmp r2, #0
	moveq r0, #0
	beq _027E3CB4
	cmp r2, #0x20
	movhi r0, #0
	bhi _027E3CB4
	mov r1, #0
	b _027E3CA8
_027E3C90:
	add r0, sb, r1
	ldrb r0, [r0, #0xc]
	cmp r0, #0
	movne r0, #1
	bne _027E3CB4
	add r1, r1, #1
_027E3CA8:
	cmp r1, r2
	blt _027E3C90
	mov r0, #0
_027E3CB4:
	cmp r0, #0
	bne _027E3CD0
	add r0, sp, #0x4e
	add r1, sb, #0xc
	mov r2, #0x20
	strh r4, [sb, #0xa]
	bl MI_CpuCopy8
_027E3CD0:
	add r0, r6, r7, lsl #2
	str sb, [r0, #0x10]
	ldrh r0, [r8, #2]
	and r0, r0, #0xff
	bl sub_027E3830
	str r0, [sp, #0x14]
	bl WMSP_GetLinkLevel
	add r1, r6, r7, lsl #1
	strh r0, [r1, #0x50]
	ldr r0, [sp, #0x14]
	bl WMSP_AddRssiToRandomPool
	add sb, sb, fp
	tst sb, #2
	addne r0, sb, #2
	add r8, r8, fp
	bicne sb, r0, #3
	add r7, r7, #1
_027E3D14:
	ldrh r0, [r5, #8]
	cmp r7, r0
	blt _027E3C48
	mov r0, #0x26
	strh r0, [r6]
	mov r0, #0
	strh r0, [r6, #2]
	mov r0, #5
	strh r0, [r6, #8]
	ldrh r1, [r5, #8]
	mov r0, sl, asr #1
	strh r1, [r6, #0xe]
	strh r0, [r6, #0xa]
_027E3D48:
	mov r0, r6
	bl WMSP_ReturnResult2Wm9
_027E3D50:
	add sp, sp, #0xc8
	add sp, sp, #0x400
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027E3D60: .word _027F8878
_027E3D64: .word 0x0000FFFF
_027E3D68: .word 0x00000303
_027E3D6C: .word 0x0000020E
_027E3D70: .word 0x0000020D
	arm_func_end WMSP_StartScanEx

	arm_func_start WmspError_StartScan__dup
WmspError_StartScan__dup: ; 0x027E3D74
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r2
	mov r6, r0
	mov r5, r1
	bl WMSP_GetBuffer4Callback2Wm9
	cmp r4, #0
	movne r1, #0x26
	moveq r1, #0xa
	strh r1, [r0]
	mov r1, #1
	strh r1, [r0, #2]
	mov r1, #4
	strh r1, [r0, #8]
	strh r6, [r0, #4]
	strh r5, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	arm_func_end WmspError_StartScan__dup
