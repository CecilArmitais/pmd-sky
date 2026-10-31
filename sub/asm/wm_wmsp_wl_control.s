	.include "asm/macros.inc"
	.include "asm/include/wm_wmsp_wl_control.inc"

	.text

	arm_func_start WMSP_WL_MlmeReset
WMSP_WL_MlmeReset: ; 0x027E1D68
	stmdb sp!, {r4, lr}
	mov r2, #0
	strh r2, [r0]
	strh r2, [r0, #2]
	strh r2, [r0, #4]
	strh r2, [r0, #6]
	strh r2, [r0, #8]
	strh r2, [r0, #0xa]
	strh r2, [r0, #0xc]
	mov r3, #1
	strh r3, [r0, #0xe]
	strh r1, [r0, #0x10]
	ldrh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	strh r3, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end WMSP_WL_MlmeReset

	arm_func_start WMSP_WL_MlmePowerManagement
WMSP_WL_MlmePowerManagement: ; 0x027E1DBC
	stmdb sp!, {r4, lr}
	mov r4, #0
	strh r4, [r0]
	strh r4, [r0, #2]
	strh r4, [r0, #4]
	strh r4, [r0, #6]
	strh r4, [r0, #8]
	strh r4, [r0, #0xa]
	mov ip, #1
	strh ip, [r0, #0xc]
	mov r4, #3
	strh r4, [r0, #0xe]
	strh r1, [r0, #0x10]
	strh r2, [r0, #0x12]
	strh r3, [r0, #0x14]
	ldrh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	strh ip, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end WMSP_WL_MlmePowerManagement

	arm_func_start WMSP_WL_MlmeScan
WMSP_WL_MlmeScan: ; 0x027E1E1C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	mov r0, #0
	strh r0, [r4]
	strh r0, [r4, #2]
	strh r0, [r4, #4]
	strh r0, [r4, #6]
	strh r0, [r4, #8]
	strh r0, [r4, #0xa]
	mov r5, #2
	mov r7, r1
	mov r0, r2
	strh r5, [r4, #0xc]
	mov r5, #0x1f
	add r1, r4, #0x10
	mov r2, #6
	mov r6, r3
	strh r5, [r4, #0xe]
	bl MIi_CpuCopy16
	ldr r0, [sp, #0x18]
	add r1, r4, #0x18
	mov r2, #0x20
	strh r6, [r4, #0x16]
	bl MIi_CpuCopy16
	ldrh r2, [sp, #0x1c]
	ldr r0, [sp, #0x20]
	add r1, r4, #0x3a
	strh r2, [r4, #0x38]
	mov r2, #0x10
	bl MIi_CpuCopy16
	ldrh r1, [sp, #0x24]
	mov r0, r7, lsr #1
	strh r1, [r4, #0x4a]
	mov r1, #0
	strh r1, [r4, #0x4c]
	ldrh r2, [r4, #0xe]
	ldrh r1, [r4, #0xc]
	add r5, r4, r2, lsl #1
	strh r1, [r5, #0x10]
	sub r1, r0, #0x2c
	mov r0, r4
	strh r1, [r5, #0x12]
	bl WMSP_WlRequest
	add r0, r5, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	arm_func_end WMSP_WL_MlmeScan

	arm_func_start WMSP_WL_MlmeJoin
WMSP_WL_MlmeJoin: ; 0x027E1ED4
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	mov r3, #0
	strh r3, [r4]
	strh r3, [r4, #2]
	strh r3, [r4, #4]
	strh r3, [r4, #6]
	strh r3, [r4, #8]
	strh r3, [r4, #0xa]
	mov r0, #3
	strh r0, [r4, #0xc]
	mov r0, #0x22
	strh r0, [r4, #0xe]
	strh r1, [r4, #0x10]
	mov r0, r2
	strh r3, [r4, #0x12]
	add r1, r4, #0x14
	mov r2, #0x44
	bl MIi_CpuCopy16
	ldrh r1, [r4, #0xe]
	ldrh r0, [r4, #0xc]
	add r5, r4, r1, lsl #1
	strh r0, [r5, #0x10]
	mov r1, #5
	mov r0, r4
	strh r1, [r5, #0x12]
	bl WMSP_WlRequest
	add r0, r5, #0x10
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end WMSP_WL_MlmeJoin

	arm_func_start WMSP_WL_MlmeAuthenticate
WMSP_WL_MlmeAuthenticate: ; 0x027E1F4C
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r0
	mov r0, #0
	strh r0, [r4]
	strh r0, [r4, #2]
	strh r0, [r4, #4]
	strh r0, [r4, #6]
	strh r0, [r4, #8]
	strh r0, [r4, #0xa]
	mov r0, #4
	strh r0, [r4, #0xc]
	mov r5, #5
	mov r6, r2
	mov r0, r1
	strh r5, [r4, #0xe]
	add r1, r4, #0x10
	mov r2, #6
	mov r5, r3
	bl MIi_CpuCopy16
	strh r6, [r4, #0x16]
	strh r5, [r4, #0x18]
	ldrh r1, [r4, #0xe]
	ldrh r0, [r4, #0xc]
	add r5, r4, r1, lsl #1
	strh r0, [r5, #0x10]
	mov r1, #6
	mov r0, r4
	strh r1, [r5, #0x12]
	bl WMSP_WlRequest
	add r0, r5, #0x10
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	arm_func_end WMSP_WL_MlmeAuthenticate

	arm_func_start WMSP_WL_MlmeDeAuthenticate
WMSP_WL_MlmeDeAuthenticate: ; 0x027E1FCC
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	mov r0, #0
	strh r0, [r4]
	strh r0, [r4, #2]
	strh r0, [r4, #4]
	strh r0, [r4, #6]
	strh r0, [r4, #8]
	strh r0, [r4, #0xa]
	mov r0, #5
	strh r0, [r4, #0xc]
	mov r3, #4
	mov r5, r2
	mov r0, r1
	strh r3, [r4, #0xe]
	add r1, r4, #0x10
	mov r2, #6
	bl MIi_CpuCopy16
	strh r5, [r4, #0x16]
	ldrh r1, [r4, #0xe]
	ldrh r0, [r4, #0xc]
	add r5, r4, r1, lsl #1
	strh r0, [r5, #0x10]
	mov r1, #4
	mov r0, r4
	strh r1, [r5, #0x12]
	bl WMSP_WlRequest
	add r0, r5, #0x10
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end WMSP_WL_MlmeDeAuthenticate

	arm_func_start WMSP_WL_MlmeAssociate
WMSP_WL_MlmeAssociate: ; 0x027E2044
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r0
	mov r0, #0
	strh r0, [r4]
	strh r0, [r4, #2]
	strh r0, [r4, #4]
	strh r0, [r4, #6]
	strh r0, [r4, #8]
	mov r6, r2
	strh r0, [r4, #0xa]
	mov r2, #6
	mov r0, r1
	strh r2, [r4, #0xc]
	mov r1, #5
	strh r1, [r4, #0xe]
	add r1, r4, #0x10
	mov r5, r3
	bl MIi_CpuCopy16
	strh r6, [r4, #0x16]
	strh r5, [r4, #0x18]
	ldrh r1, [r4, #0xe]
	ldrh r0, [r4, #0xc]
	add r5, r4, r1, lsl #1
	strh r0, [r5, #0x10]
	mov r1, #3
	mov r0, r4
	strh r1, [r5, #0x12]
	bl WMSP_WlRequest
	add r0, r5, #0x10
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	arm_func_end WMSP_WL_MlmeAssociate

	arm_func_start WMSP_WL_MlmeStart
WMSP_WL_MlmeStart: ; 0x027E20C0
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	mov ip, #0
	strh ip, [r4]
	strh ip, [r4, #2]
	strh ip, [r4, #4]
	strh ip, [r4, #6]
	ldrh r0, [sp, #0x20]
	strh ip, [r4, #8]
	add r0, r0, #1
	add r0, r0, r0, lsr #31
	mov r5, r0, asr #1
	mov r0, r2
	strh ip, [r4, #0xa]
	mov r2, #9
	strh r2, [r4, #0xc]
	add r2, r5, #0x17
	strh r2, [r4, #0xe]
	strh r1, [r4, #0x10]
	add r1, r4, #0x12
	mov r2, #0x20
	mov r5, r3
	bl MIi_CpuCopy16
	ldrh r1, [sp, #0x10]
	strh r5, [r4, #0x32]
	ldrh r0, [sp, #0x14]
	strh r1, [r4, #0x34]
	ldrh r1, [sp, #0x18]
	strh r0, [r4, #0x36]
	ldrh r0, [sp, #0x1c]
	strh r1, [r4, #0x38]
	ldrh r2, [sp, #0x20]
	strh r0, [r4, #0x3a]
	ldr r0, [sp, #0x24]
	strh r2, [r4, #0x3c]
	add r1, r4, #0x3e
	bl MIi_CpuCopy16
	ldrh r1, [r4, #0xe]
	ldrh r0, [r4, #0xc]
	add r5, r4, r1, lsl #1
	strh r0, [r5, #0x10]
	mov r1, #1
	mov r0, r4
	strh r1, [r5, #0x12]
	bl WMSP_WlRequest
	add r0, r5, #0x10
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end WMSP_WL_MlmeStart

	arm_func_start WMSP_WL_MlmeMeasureChannel
WMSP_WL_MlmeMeasureChannel: ; 0x027E2180
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	mov r5, #0
	strh r5, [r4]
	strh r5, [r4, #2]
	strh r5, [r4, #4]
	strh r5, [r4, #6]
	strh r5, [r4, #8]
	strh r5, [r4, #0xa]
	mov r0, #0xa
	strh r0, [r4, #0xc]
	mov r0, #0xc
	strh r0, [r4, #0xe]
	strh r5, [r4, #0x10]
	strh r1, [r4, #0x12]
	strh r2, [r4, #0x14]
	ldr r0, [sp, #0x10]
	strh r3, [r4, #0x16]
	add r1, r4, #0x18
	mov r2, #0x10
	bl MIi_CpuCopy16
	ldrh r1, [r4, #0xe]
	ldrh r0, [r4, #0xc]
	add r5, r4, r1, lsl #1
	strh r0, [r5, #0x10]
	mov r1, #0x12
	mov r0, r4
	strh r1, [r5, #0x12]
	bl WMSP_WlRequest
	add r0, r5, #0x10
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end WMSP_WL_MlmeMeasureChannel

	arm_func_start WMSP_WL_MaData
WMSP_WL_MaData: ; 0x027E2200
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	mov r0, #0
	strh r0, [r4]
	strh r0, [r4, #2]
	strh r0, [r4, #4]
	strh r0, [r4, #6]
	strh r0, [r4, #8]
	strh r0, [r4, #0xa]
	mov r5, r1
	mov r0, #0x100
	strh r0, [r4, #0xc]
	mov r1, #0x18
	mov r0, r5
	strh r1, [r4, #0xe]
	add r1, r4, #0x10
	mov r2, #0x30
	bl MIi_CpuCopy16
	mov r0, #0
	strh r0, [r5, #2]
	strh r0, [r5, #4]
	strh r0, [r5, #8]
	strh r0, [r5, #0xa]
	strh r0, [r5, #0xc]
	strh r0, [r5, #0x10]
	strh r0, [r5, #0x12]
	strh r0, [r5, #0x14]
	strh r0, [r5, #0x16]
	strh r0, [r5, #0x24]
	strh r0, [r5, #0x26]
	strh r0, [r5, #0x28]
	strh r0, [r5, #0x2a]
	ldrh r1, [r4, #0xe]
	ldrh r0, [r4, #0xc]
	add r5, r4, r1, lsl #1
	strh r0, [r5, #0x10]
	mov r1, #2
	mov r0, r4
	strh r1, [r5, #0x12]
	bl WMSP_WlRequest
	add r0, r5, #0x10
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end WMSP_WL_MaData

	arm_func_start WMSP_WL_MaKeyData
WMSP_WL_MaKeyData: ; 0x027E22AC
	stmdb sp!, {r4, lr}
	mov ip, #0
	strh ip, [r0]
	strh ip, [r0, #2]
	strh ip, [r0, #4]
	strh ip, [r0, #6]
	strh ip, [r0, #8]
	ldr r4, _027E2310 ; =0x00000101
	strh ip, [r0, #0xa]
	strh r4, [r0, #0xc]
	mov r4, #4
	strh r4, [r0, #0xe]
	strh r1, [r0, #0x10]
	strh r2, [r0, #0x12]
	str r3, [r0, #0x14]
	ldrh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	mov r1, #1
	strh r1, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E2310: .word 0x00000101
	arm_func_end WMSP_WL_MaKeyData

	arm_func_start WMSP_WL_MaMp
WMSP_WL_MaMp: ; 0x027E2314
	stmdb sp!, {r4, lr}
	mov ip, #0
	strh ip, [r0]
	strh ip, [r0, #2]
	strh ip, [r0, #4]
	strh ip, [r0, #6]
	strh ip, [r0, #8]
	ldr r4, _027E23A8 ; =0x00000102
	strh ip, [r0, #0xa]
	strh r4, [r0, #0xc]
	mov r4, #0xa
	strh r4, [r0, #0xe]
	strh r1, [r0, #0x10]
	strh r2, [r0, #0x12]
	ldrh r2, [sp, #8]
	strh r3, [r0, #0x14]
	ldrh r1, [sp, #0xc]
	strh r2, [r0, #0x16]
	ldrh r2, [sp, #0x10]
	strh r1, [r0, #0x18]
	ldrh r1, [sp, #0x14]
	strh r2, [r0, #0x1a]
	ldrh r2, [sp, #0x18]
	strh r1, [r0, #0x1c]
	ldr r1, [sp, #0x1c]
	strh r2, [r0, #0x1e]
	str r1, [r0, #0x20]
	ldrh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	mov r1, #1
	strh r1, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E23A8: .word 0x00000102
	arm_func_end WMSP_WL_MaMp

	arm_func_start WMSP_WL_MaClearData
WMSP_WL_MaClearData: ; 0x027E23AC
	stmdb sp!, {r4, lr}
	mov r2, #0
	strh r2, [r0]
	strh r2, [r0, #2]
	strh r2, [r0, #4]
	strh r2, [r0, #6]
	strh r2, [r0, #8]
	strh r2, [r0, #0xa]
	mov r2, #0x104
	strh r2, [r0, #0xc]
	mov r3, #1
	strh r3, [r0, #0xe]
	strh r1, [r0, #0x10]
	ldrh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	strh r3, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end WMSP_WL_MaClearData

	arm_func_start WMSP_WL_ParamSetAll
WMSP_WL_ParamSetAll: ; 0x027E2404
	stmdb sp!, {r4, lr}
	mov r1, #0
	strh r1, [r0]
	strh r1, [r0, #2]
	strh r1, [r0, #4]
	strh r1, [r0, #6]
	strh r1, [r0, #8]
	strh r1, [r0, #0xa]
	mov r1, #0x200
	mov r2, #0x48
	strh r1, [r0, #0xc]
	strh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	mov r1, #1
	strh r1, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end WMSP_WL_ParamSetAll

	arm_func_start WMSP_WL_ParamSetWepKeyId
WMSP_WL_ParamSetWepKeyId: ; 0x027E2458
	stmdb sp!, {r4, lr}
	mov r3, #0
	strh r3, [r0]
	strh r3, [r0, #2]
	strh r3, [r0, #4]
	strh r3, [r0, #6]
	strh r3, [r0, #8]
	ldr r2, _027E24B0 ; =0x00000207
	strh r3, [r0, #0xa]
	strh r2, [r0, #0xc]
	mov r3, #1
	strh r3, [r0, #0xe]
	strh r1, [r0, #0x10]
	ldrh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	strh r3, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E24B0: .word 0x00000207
	arm_func_end WMSP_WL_ParamSetWepKeyId

	arm_func_start WMSP_WL_ParamSetBeaconLostThreshold
WMSP_WL_ParamSetBeaconLostThreshold: ; 0x027E24B4
	stmdb sp!, {r4, lr}
	mov r3, #0
	strh r3, [r0]
	strh r3, [r0, #2]
	strh r3, [r0, #4]
	strh r3, [r0, #6]
	strh r3, [r0, #8]
	ldr r2, _027E250C ; =0x0000020B
	strh r3, [r0, #0xa]
	strh r2, [r0, #0xc]
	mov r3, #1
	strh r3, [r0, #0xe]
	strh r1, [r0, #0x10]
	ldrh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	strh r3, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E250C: .word 0x0000020B
	arm_func_end WMSP_WL_ParamSetBeaconLostThreshold

	arm_func_start WMSP_WL_ParamSetSsidMask
WMSP_WL_ParamSetSsidMask: ; 0x027E2510
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	mov r0, #0
	strh r0, [r4]
	strh r0, [r4, #2]
	strh r0, [r4, #4]
	strh r0, [r4, #6]
	strh r0, [r4, #8]
	ldr r2, _027E2580 ; =0x0000020D
	strh r0, [r4, #0xa]
	mov r0, r1
	strh r2, [r4, #0xc]
	mov r1, #0x10
	strh r1, [r4, #0xe]
	add r1, r4, #0x10
	mov r2, #0x20
	bl MIi_CpuCopy16
	ldrh r1, [r4, #0xe]
	ldrh r0, [r4, #0xc]
	add r5, r4, r1, lsl #1
	strh r0, [r5, #0x10]
	mov r1, #1
	mov r0, r4
	strh r1, [r5, #0x12]
	bl WMSP_WlRequest
	add r0, r5, #0x10
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E2580: .word 0x0000020D
	arm_func_end WMSP_WL_ParamSetSsidMask

	arm_func_start WMSP_WL_ParamSetPreambleType
WMSP_WL_ParamSetPreambleType: ; 0x027E2584
	stmdb sp!, {r4, lr}
	mov r3, #0
	strh r3, [r0]
	strh r3, [r0, #2]
	strh r3, [r0, #4]
	strh r3, [r0, #6]
	strh r3, [r0, #8]
	ldr r2, _027E25DC ; =0x0000020E
	strh r3, [r0, #0xa]
	strh r2, [r0, #0xc]
	mov r3, #1
	strh r3, [r0, #0xe]
	strh r1, [r0, #0x10]
	ldrh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	strh r3, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E25DC: .word 0x0000020E
	arm_func_end WMSP_WL_ParamSetPreambleType

	arm_func_start WMSP_WL_ParamSetLifeTime
WMSP_WL_ParamSetLifeTime: ; 0x027E25E0
	stmdb sp!, {r4, lr}
	mov ip, #0
	strh ip, [r0]
	strh ip, [r0, #2]
	strh ip, [r0, #4]
	strh ip, [r0, #6]
	strh ip, [r0, #8]
	ldr r4, _027E2644 ; =0x00000211
	strh ip, [r0, #0xa]
	strh r4, [r0, #0xc]
	mov r4, #3
	strh r4, [r0, #0xe]
	strh r1, [r0, #0x10]
	strh r2, [r0, #0x12]
	strh r3, [r0, #0x14]
	ldrh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	mov r1, #1
	strh r1, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E2644: .word 0x00000211
	arm_func_end WMSP_WL_ParamSetLifeTime

	arm_func_start WMSP_WL_ParamSetMaxConnectableChild
WMSP_WL_ParamSetMaxConnectableChild: ; 0x027E2648
	stmdb sp!, {r4, lr}
	mov r3, #0
	strh r3, [r0]
	strh r3, [r0, #2]
	strh r3, [r0, #4]
	strh r3, [r0, #6]
	strh r3, [r0, #8]
	ldr r2, _027E26A0 ; =0x00000212
	strh r3, [r0, #0xa]
	strh r2, [r0, #0xc]
	mov r3, #1
	strh r3, [r0, #0xe]
	strh r1, [r0, #0x10]
	ldrh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	strh r3, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E26A0: .word 0x00000212
	arm_func_end WMSP_WL_ParamSetMaxConnectableChild

	arm_func_start WMSP_WL_ParamSetBeaconSendRecvInd
WMSP_WL_ParamSetBeaconSendRecvInd: ; 0x027E26A4
	stmdb sp!, {r4, lr}
	mov r3, #0
	strh r3, [r0]
	strh r3, [r0, #2]
	strh r3, [r0, #4]
	strh r3, [r0, #6]
	strh r3, [r0, #8]
	ldr r2, _027E26FC ; =0x00000215
	strh r3, [r0, #0xa]
	strh r2, [r0, #0xc]
	mov r3, #1
	strh r3, [r0, #0xe]
	strh r1, [r0, #0x10]
	ldrh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	strh r3, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E26FC: .word 0x00000215
	arm_func_end WMSP_WL_ParamSetBeaconSendRecvInd

	arm_func_start WMSP_WL_ParamSetNullKeyResponseMode
WMSP_WL_ParamSetNullKeyResponseMode: ; 0x027E2700
	stmdb sp!, {r4, lr}
	mov r3, #0
	strh r3, [r0]
	strh r3, [r0, #2]
	strh r3, [r0, #4]
	strh r3, [r0, #6]
	strh r3, [r0, #8]
	ldr r2, _027E2758 ; =0x00000216
	strh r3, [r0, #0xa]
	strh r2, [r0, #0xc]
	mov r3, #1
	strh r3, [r0, #0xe]
	strh r1, [r0, #0x10]
	ldrh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	strh r3, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E2758: .word 0x00000216
	arm_func_end WMSP_WL_ParamSetNullKeyResponseMode

	arm_func_start WMSP_WL_ParamSetBeaconPeriod
WMSP_WL_ParamSetBeaconPeriod: ; 0x027E275C
	stmdb sp!, {r4, lr}
	mov r3, #0
	strh r3, [r0]
	strh r3, [r0, #2]
	strh r3, [r0, #4]
	strh r3, [r0, #6]
	strh r3, [r0, #8]
	ldr r2, _027E27B4 ; =0x00000242
	strh r3, [r0, #0xa]
	strh r2, [r0, #0xc]
	mov r3, #1
	strh r3, [r0, #0xe]
	strh r1, [r0, #0x10]
	ldrh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	strh r3, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E27B4: .word 0x00000242
	arm_func_end WMSP_WL_ParamSetBeaconPeriod

	arm_func_start WMSP_WL_ParamSetGameInfo
WMSP_WL_ParamSetGameInfo: ; 0x027E27B8
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	mov ip, #0
	strh ip, [r4]
	strh ip, [r4, #2]
	strh ip, [r4, #4]
	strh ip, [r4, #6]
	strh ip, [r4, #8]
	add r0, r1, #1
	add r0, r0, r0, lsr #31
	mov r3, r0, asr #1
	mov r0, r2
	ldr r5, _027E2838 ; =0x00000245
	strh ip, [r4, #0xa]
	strh r5, [r4, #0xc]
	add r2, r3, #1
	strh r2, [r4, #0xe]
	strh r1, [r4, #0x10]
	mov r2, r1
	add r1, r4, #0x12
	bl MIi_CpuCopy16
	ldrh r1, [r4, #0xe]
	ldrh r0, [r4, #0xc]
	add r5, r4, r1, lsl #1
	strh r0, [r5, #0x10]
	mov r1, #1
	mov r0, r4
	strh r1, [r5, #0x12]
	bl WMSP_WlRequest
	add r0, r5, #0x10
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E2838: .word 0x00000245
	arm_func_end WMSP_WL_ParamSetGameInfo

	arm_func_start sub_027E283C
sub_027E283C: ; 0x027E283C
	ldr ip, _027E284C ; =WMSPi_WL_NoArg
	ldr r1, _027E2850 ; =0x00000281
	mov r2, #4
	bx ip
	.align 2, 0
_027E284C: .word WMSPi_WL_NoArg
_027E2850: .word 0x00000281
	arm_func_end sub_027E283C

	arm_func_start sub_027E2854
sub_027E2854: ; 0x027E2854
	ldr ip, _027E2864 ; =WMSPi_WL_NoArg
	ldr r1, _027E2868 ; =0x00000283
	mov r2, #3
	bx ip
	.align 2, 0
_027E2864: .word WMSPi_WL_NoArg
_027E2868: .word 0x00000283
	arm_func_end sub_027E2854

	arm_func_start sub_027E286C
sub_027E286C: ; 0x027E286C
	ldr ip, _027E287C ; =WMSPi_WL_NoArg
	mov r1, #0x284
	mov r2, #2
	bx ip
	.align 2, 0
_027E287C: .word WMSPi_WL_NoArg
	arm_func_end sub_027E286C

	arm_func_start sub_027E2880
sub_027E2880: ; 0x027E2880
	ldr ip, _027E2890 ; =WMSPi_WL_NoArg
	ldr r1, _027E2894 ; =0x00000301
	mov r2, #1
	bx ip
	.align 2, 0
_027E2890: .word WMSPi_WL_NoArg
_027E2894: .word 0x00000301
	arm_func_end sub_027E2880

	arm_func_start sub_027E2898
sub_027E2898: ; 0x027E2898
	ldr ip, _027E28A8 ; =WMSPi_WL_NoArg
	ldr r1, _027E28AC ; =0x00000302
	mov r2, #1
	bx ip
	.align 2, 0
_027E28A8: .word WMSPi_WL_NoArg
_027E28AC: .word 0x00000302
	arm_func_end sub_027E2898

	arm_func_start sub_027E28B0
sub_027E28B0: ; 0x027E28B0
	ldr ip, _027E28C0 ; =WMSPi_WL_NoArg
	ldr r1, _027E28C4 ; =0x00000303
	mov r2, #1
	bx ip
	.align 2, 0
_027E28C0: .word WMSPi_WL_NoArg
_027E28C4: .word 0x00000303
	arm_func_end sub_027E28B0

	arm_func_start sub_027E28C8
sub_027E28C8: ; 0x027E28C8
	ldr ip, _027E28D8 ; =WMSPi_WL_NoArg
	mov r1, #0x304
	mov r2, #1
	bx ip
	.align 2, 0
_027E28D8: .word WMSPi_WL_NoArg
	arm_func_end sub_027E28C8

	arm_func_start sub_027E28DC
sub_027E28DC: ; 0x027E28DC
	ldr ip, _027E28EC ; =WMSPi_WL_NoArg
	ldr r1, _027E28F0 ; =0x00000305
	mov r2, #1
	bx ip
	.align 2, 0
_027E28EC: .word WMSPi_WL_NoArg
_027E28F0: .word 0x00000305
	arm_func_end sub_027E28DC

	arm_func_start sub_027E28F4
sub_027E28F4: ; 0x027E28F4
	ldr ip, _027E2904 ; =WMSPi_WL_NoArg
	ldr r1, _027E2908 ; =0x00000306
	mov r2, #9
	bx ip
	.align 2, 0
_027E2904: .word WMSPi_WL_NoArg
_027E2908: .word 0x00000306
	arm_func_end sub_027E28F4

	arm_func_start sub_027E290C
sub_027E290C: ; 0x027E290C
	ldr ip, _027E291C ; =WMSPi_WL_NoArg
	ldr r1, _027E2920 ; =0x00000307
	mov r2, #0x5c
	bx ip
	.align 2, 0
_027E291C: .word WMSPi_WL_NoArg
_027E2920: .word 0x00000307
	arm_func_end sub_027E290C

	arm_func_start sub_027E2924
sub_027E2924: ; 0x027E2924
	ldr ip, _027E2934 ; =WMSPi_WL_NoArg
	mov r1, #0x308
	mov r2, #2
	bx ip
	.align 2, 0
_027E2934: .word WMSPi_WL_NoArg
	arm_func_end sub_027E2924

	arm_func_start WMSP_WL_DevTestSignal
WMSP_WL_DevTestSignal: ; 0x027E2938
	stmdb sp!, {r4, lr}
	mov ip, #0
	strh ip, [r0]
	strh ip, [r0, #2]
	strh ip, [r0, #4]
	strh ip, [r0, #6]
	strh ip, [r0, #8]
	ldr r4, _027E29A4 ; =0x00000309
	strh ip, [r0, #0xa]
	strh r4, [r0, #0xc]
	mov r4, #4
	strh r4, [r0, #0xe]
	strh r1, [r0, #0x10]
	strh r2, [r0, #0x12]
	ldrh r1, [sp, #8]
	strh r3, [r0, #0x14]
	strh r1, [r0, #0x16]
	ldrh r2, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r2, lsl #1
	strh r1, [r4, #0x10]
	mov r1, #1
	strh r1, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E29A4: .word 0x00000309
	arm_func_end WMSP_WL_DevTestSignal

	arm_func_start WMSPi_WL_NoArg
WMSPi_WL_NoArg: ; 0x027E29A8
	stmdb sp!, {r4, lr}
	mov r3, #0
	strh r3, [r0]
	strh r3, [r0, #2]
	strh r3, [r0, #4]
	strh r3, [r0, #6]
	strh r3, [r0, #8]
	strh r3, [r0, #0xa]
	strh r1, [r0, #0xc]
	strh r3, [r0, #0xe]
	ldrh r1, [r0, #0xc]
	add r4, r0, r3, lsl #1
	strh r1, [r4, #0x10]
	strh r2, [r4, #0x12]
	bl WMSP_WlRequest
	add r0, r4, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end WMSPi_WL_NoArg
