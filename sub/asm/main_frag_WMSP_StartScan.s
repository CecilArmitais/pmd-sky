	.include "asm/macros.inc"
	.include "asm/include/main_frag_WMSP_StartScan.inc"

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
	bl sub_027E2924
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
	bl sub_027E28B0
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
