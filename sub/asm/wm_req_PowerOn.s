	.include "asm/macros.inc"
	.include "asm/include/wm_req_PowerOn.inc"

	.text

	arm_func_start WMSP_PowerOn
WMSP_PowerOn: ; 0x027E805C
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r0, _027E8100 ; =_027F8878
	ldr r4, [r0, #0x550]
	ldrh r0, [r4]
	cmp r0, #1
	beq _027E8094
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #5
	strh r1, [r0]
	mov r1, #3
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
	b _027E80F4
_027E8094:
	add r0, sp, #2
	add r1, sp, #0
	bl WMSPi_CommonWlIdle
	cmp r0, #0
	bne _027E80D4
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #5
	strh r1, [r0]
	mov r1, #1
	strh r1, [r0, #2]
	ldrh r1, [sp, #2]
	strh r1, [r0, #4]
	ldrh r1, [sp]
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E80F4
_027E80D4:
	mov r0, #2
	strh r0, [r4]
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #5
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	bl WMSP_ReturnResult2Wm9
_027E80F4:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	.align 2, 0
_027E8100: .word _027F8878
	arm_func_end WMSP_PowerOn

	arm_func_start WMSPi_CommonWlIdle
WMSPi_CommonWlIdle: ; 0x027E8104
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x200
	ldr r2, _027E82EC ; =_027F8878
	mov r7, r0
	add r0, sp, #0
	mov r6, r1
	ldr r5, [r2, #0x550]
	bl sub_027E28C8
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E8148
	mov r1, #0x304
	strh r1, [r7]
	ldrh r1, [r0, #4]
	mov r0, #0
	strh r1, [r6]
	b _027E82E0
_027E8148:
	add r0, sp, #0
	bl sub_027E2898
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E8174
	ldr r1, _027E82F0 ; =0x00000302
	strh r1, [r7]
	ldrh r1, [r0, #4]
	mov r0, #0
	strh r1, [r6]
	b _027E82E0
_027E8174:
	ldr r2, _027E82F4 ; =0x04808124
	mov r0, #0xc8
	strh r0, [r2]
	mov r0, #0x7d0
	strh r0, [r2, #4]
	ldr r1, _027E82F8 ; =0x00000202
	add r0, sp, #0
	strh r1, [r2, #0x2c]
	bl sub_027E2854
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E81BC
	ldr r1, _027E82FC ; =0x00000283
	strh r1, [r7]
	ldrh r1, [r0, #4]
	mov r0, #0
	strh r1, [r6]
	b _027E82E0
_027E81BC:
	ldrh r2, [r0, #6]
	add r0, r5, #0x100
	mov r1, r2, lsl #0xf
	strh r2, [r0, #0xf4]
	mov r0, r1, lsr #0x10
	bl WMSP_GetAllowedChannel
	add r1, r5, #0x100
	strh r0, [r1, #0xf6]
	ldr r1, _027E8300 ; =0x0000FFFF
	add r0, sp, #0
	mov r2, #0x28
	mov r3, #5
	bl WMSP_WL_ParamSetLifeTime
	ldr r1, _027E8304 ; =0x001FF621
	mov r0, #0
	str r1, [r5, #0x7b8]
	str r0, [r5, #0x7bc]
	add r1, r5, #0x100
	mov r2, #2
	strh r2, [r1, #0xec]
	mov r2, #1
	add r0, sp, #0
	strh r2, [r1, #0xee]
	bl sub_027E28F4
	mov r4, r0
	ldrh r0, [r4, #4]
	cmp r0, #0
	beq _027E8244
	ldr r1, _027E8308 ; =0x00000306
	mov r0, #0
	strh r1, [r7]
	ldrh r1, [r4, #4]
	strh r1, [r6]
	b _027E82E0
_027E8244:
	add r0, r4, #6
	add r1, r5, #0x20
	mov r2, #8
	bl MIi_CpuCopy16
	ldrh r1, [r4, #0xe]
	add r0, sp, #0
	strh r1, [r5, #0x28]
	ldrh r1, [r4, #0x10]
	strh r1, [r5, #0x2c]
	ldrh r1, [r4, #0x12]
	strh r1, [r5, #0x2e]
	ldrh r1, [r4, #0x14]
	strh r1, [r5, #0x2a]
	bl sub_027E283C
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E82A0
	ldr r1, _027E830C ; =0x00000281
	strh r1, [r7]
	ldrh r1, [r0, #4]
	mov r0, #0
	strh r1, [r6]
	b _027E82E0
_027E82A0:
	add r0, r0, #6
	add r1, r5, #0xe0
	mov r2, #6
	bl MI_CpuCopy8
	add r0, sp, #0
	mov r1, #1
	bl WMSP_WL_ParamSetBeaconSendRecvInd
	ldrh r1, [r0, #4]
	cmp r1, #0
	moveq r0, #1
	beq _027E82E0
	ldr r1, _027E8310 ; =0x00000215
	strh r1, [r7]
	ldrh r1, [r0, #4]
	mov r0, #0
	strh r1, [r6]
_027E82E0:
	add sp, sp, #0x200
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027E82EC: .word _027F8878
_027E82F0: .word 0x00000302
_027E82F4: .word 0x04808124
_027E82F8: .word 0x00000202
_027E82FC: .word 0x00000283
_027E8300: .word 0x0000FFFF
_027E8304: .word 0x001FF621
_027E8308: .word 0x00000306
_027E830C: .word 0x00000281
_027E8310: .word 0x00000215
	arm_func_end WMSPi_CommonWlIdle
