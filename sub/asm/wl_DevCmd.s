	.include "asm/macros.inc"
	.include "asm/include/wl_DevCmd.inc"

	.text

	arm_func_start DEV_ShutdownReqCmd
DEV_ShutdownReqCmd: ; 0x027EEED8
	stmdb sp!, {r3, lr}
	ldr r2, _027EEF14 ; =0x0380FFF4
	mov r0, #1
	strh r0, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r1, [r1, #0x4c]
	cmp r1, #0
	cmpne r1, #0x10
	bne _027EEF0C
	mov r0, #0
	bl WSetStaState
	mov r0, #0
_027EEF0C:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EEF14: .word 0x0380FFF4
	arm_func_end DEV_ShutdownReqCmd

	arm_func_start DEV_IdleReqCmd
DEV_IdleReqCmd: ; 0x027EEF18
	stmdb sp!, {r3, lr}
	ldr r2, _027EEF70 ; =0x0380FFF4
	mov r0, #1
	strh r0, [r1, #2]
	ldr r1, [r2]
	add r1, r1, #0x300
	ldrh r2, [r1, #0x4c]
	cmp r2, #0x20
	bhi _027EEF68
	ldrh r1, [r1, #0x56]
	cmp r1, #0
	bne _027EEF68
	mov r0, #0
	bl FLASH_VerifyCheckSum
	cmp r0, #0
	movne r0, #0xe
	bne _027EEF68
	mov r0, #0x10
	bl WSetStaState
	mov r0, #0
_027EEF68:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EEF70: .word 0x0380FFF4
	arm_func_end DEV_IdleReqCmd

	arm_func_start DEV_Class1ReqCmd
DEV_Class1ReqCmd: ; 0x027EEF74
	stmdb sp!, {r3, lr}
	ldr r0, _027EEFC4 ; =0x0380FFF4
	mov r2, #1
	strh r2, [r1, #2]
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r1, [r0, #0x4c]
	cmp r1, #0x10
	beq _027EEFA8
	cmp r1, #0x20
	ldreqh r0, [r0, #0x56]
	cmpeq r0, #0
	bne _027EEFB8
_027EEFA8:
	mov r0, #0x20
	bl WSetStaState
	mov r0, #0
	b _027EEFBC
_027EEFB8:
	mov r0, #1
_027EEFBC:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EEFC4: .word 0x0380FFF4
	arm_func_end DEV_Class1ReqCmd

	arm_func_start DEV_RebootReqCmd
DEV_RebootReqCmd: ; 0x027EEFC8
	stmdb sp!, {r3, lr}
	ldr r0, _027EF000 ; =0x0380FFF4
	mov r2, #1
	strh r2, [r1, #2]
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x4c]
	cmp r0, #0x20
	blo _027EEFF0
	bl WStop
_027EEFF0:
	bl WlessLibReboot
	mov r0, #0
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EF000: .word 0x0380FFF4
	arm_func_end DEV_RebootReqCmd

	arm_func_start DEV_ClearWlInfoReqCmd
DEV_ClearWlInfoReqCmd: ; 0x027EF004
	stmdb sp!, {r3, lr}
	ldr r0, _027EF038 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x4c]
	cmp r0, #0
	mov r0, #1
	beq _027EF030
	strh r0, [r1, #2]
	bl WInitCounter
	mov r0, #0
_027EF030:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EF038: .word 0x0380FFF4
	arm_func_end DEV_ClearWlInfoReqCmd

	arm_func_start DEV_GetVerInfoReqCmd
DEV_GetVerInfoReqCmd: ; 0x027EF03C
	stmdb sp!, {r4, lr}
	ldr r0, _027EF0D0 ; =_027F7868
	mov r4, r1
	mov r3, #9
	add r1, r4, #6
	mov r2, #8
	strh r3, [r4, #2]
	bl MIi_CpuCopy16
	ldr r1, _027EF0D4 ; =0x04808000
	ldr r0, _027EF0D8 ; =0x0380FFF4
	ldrh r1, [r1]
	strh r1, [r4, #0xe]
	ldr r0, [r0]
	add r0, r0, #0x600
	ldrh r0, [r0, #0x90]
	tst r0, #0x8000
	moveq r1, #0x6d
	ldreq r0, _027EF0DC ; =0x0000933D
	streqh r1, [r4, #0x10]
	beq _027EF09C
	mov r0, #0
	bl BBP_Read
	strh r0, [r4, #0x10]
	bl CalcBbpCRC
_027EF09C:
	strh r0, [r4, #0x12]
	ldr r0, _027EF0D8 ; =0x0380FFF4
	ldr r1, [r0]
	add r0, r1, #0x600
	ldrh r0, [r0, #0x90]
	tst r0, #0x4000
	addne r0, r1, #0x500
	ldrneh r0, [r0, #0xf8]
	moveq r0, #2
	strh r0, [r4, #0x14]
	mov r0, #0
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EF0D0: .word _027F7868
_027EF0D4: .word 0x04808000
_027EF0D8: .word 0x0380FFF4
_027EF0DC: .word 0x0000933D
	arm_func_end DEV_GetVerInfoReqCmd

	arm_func_start DEV_GetWlInfoReqCmd
DEV_GetWlInfoReqCmd: ; 0x027EF0E0
	stmdb sp!, {r4, lr}
	ldr r0, _027EF138 ; =0x0380FFF4
	mov r4, r1
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x4c]
	cmp r0, #0
	moveq r0, #1
	beq _027EF130
	mov r0, #0x5c
	strh r0, [r4, #2]
	bl WUpdateCounter
	ldr r0, _027EF138 ; =0x0380FFF4
	add r1, r4, #8
	ldr r0, [r0]
	mov r2, #0xb4
	add r0, r0, #0x13c
	add r0, r0, #0x400
	bl MIi_CpuCopy32
	mov r0, #0
_027EF130:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EF138: .word 0x0380FFF4
	arm_func_end DEV_GetWlInfoReqCmd

	arm_func_start DEV_GetStateReqCmd
DEV_GetStateReqCmd: ; 0x027EF13C
	ldr r0, _027EF160 ; =0x0380FFF4
	mov r2, #2
	strh r2, [r1, #2]
	ldr r2, [r0]
	mov r0, #0
	add r2, r2, #0x300
	ldrh r2, [r2, #0x4c]
	strh r2, [r1, #6]
	bx lr
	.align 2, 0
_027EF160: .word 0x0380FFF4
	arm_func_end DEV_GetStateReqCmd

	arm_func_start DEV_TestSignalReqCmd
DEV_TestSignalReqCmd: ; 0x027EF164
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	ldr r2, _027EF48C ; =0x0380FFF4
	mov r5, r0
	ldr r2, [r2]
	mov r0, #1
	strh r0, [r1, #2]
	add r4, r2, #0x344
	ldrh r1, [r4, #8]
	and r1, r1, #0xf0
	cmp r1, #0x10
	bne _027EF480
	ldrh r0, [r5, #0x10]
	cmp r0, #1
	movhi r0, #5
	bhi _027EF480
	ldrh r0, [r5, #0x14]
	cmp r0, #0xa
	cmpne r0, #0x14
	movne r0, #5
	bne _027EF480
	ldrh r0, [r5, #0x12]
	cmp r0, #4
	movhi r0, #5
	bhi _027EF480
	mov r0, #0
	bl FLASH_VerifyCheckSum
	cmp r0, #0
	movne r0, #0xe
	bne _027EF480
	ldrh r0, [r5, #0x10]
	cmp r0, #0
	beq _027EF3F4
	cmp r0, #1
	bne _027EF47C
	ldrh r0, [r4, #8]
	cmp r0, #0x10
	movne r0, #1
	bne _027EF480
	mov r0, #0
	str r0, [sp]
	add r2, sp, #0
	mov r0, #0x65
	mov r1, #1
	bl FLASH_DirectRead
	ldr r6, [sp]
	mov r0, #1
	bl BBP_Read
	cmp r6, r0
	beq _027EF240
	mov r1, r6
	mov r0, #1
	bl BBP_Write
	ldr r0, _027EF490 ; =0x00001388
	bl sub_027EA9A8
_027EF240:
	ldrh r0, [r5, #0x12]
	cmp r0, #4
	addls pc, pc, r0, lsl #2
	b _027EF47C
_027EF250: ; jump table
	b _027EF264 ; case 0
	b _027EF264 ; case 1
	b _027EF264 ; case 2
	b _027EF2FC ; case 3
	b _027EF2FC ; case 4
_027EF264:
	mov r0, #0x11
	strh r0, [r4, #8]
	ldrh r0, [r5, #0x16]
	mov r1, #1
	bl WSetChannel
	ldr r1, _027EF494 ; =0x04808040
	mov r2, #0x8000
	ldr r0, _027EF498 ; =0x000005DC
	strh r2, [r1]
	bl sub_027EA9A8
	ldrh r1, [r5, #0x14]
	mov r0, #2
	strh r1, [r4, #0x16]
	bl BBP_Read
	str r0, [sp]
	ldrh r1, [r5, #0x12]
	ldr r2, _027EF49C ; =0x048081A4
	cmp r1, #1
	orrls r0, r0, #0x10
	strls r0, [sp]
	ldrh r0, [r5, #0x14]
	strh r0, [r2]
	ldrh r0, [r5, #0x12]
	cmp r0, #1
	strneh r0, [r2, #-2]
	bne _027EF2E0
	ldr r1, [sp]
	mov r0, #3
	orr r1, r1, #0x20
	str r1, [sp]
	strh r0, [r2, #-2]
_027EF2E0:
	ldr r1, [sp]
	mov r0, #2
	bl BBP_Write
	ldr r1, _027EF4A0 ; =0x00000823
	ldr r0, _027EF4A4 ; =0x048081A0
	strh r1, [r0]
	b _027EF47C
_027EF2FC:
	ldr r0, _027EF48C ; =0x0380FFF4
	ldr r0, [r0]
	add r4, r0, #0x344
	bl WStart
	bl WStop
	mov r0, #6
	bl BBP_Read
	strh r0, [r4, #0xac]
	ldrh r0, [r5, #0x12]
	cmp r0, #4
	bne _027EF334
	mov r0, #6
	mov r1, #0
	bl BBP_Write
_027EF334:
	ldr r1, _027EF4A8 ; =0x04804000
	mov r0, #0
	mov r2, #0xc
	bl MIi_CpuClear16
	ldr r1, _027EF4A8 ; =0x04804000
	mov r0, #0x14
	strh r0, [r1, #8]
	mov r0, #0x7d0
	strh r0, [r1, #0xa]
	add r3, r1, #0xc
	ldr r1, _027EF4AC ; =0x00005555
	ldr r0, _027EF4B0 ; =0x000007EC
	mov r2, #0
_027EF368:
	add r2, r2, #2
	cmp r2, r0
	strh r1, [r3], #2
	blo _027EF368
	ldr r1, _027EF4A8 ; =0x04804000
	mov r2, #8
	ldr r0, _027EF4B4 ; =0x04808194
	strh r2, [r1, #0xc]
	mov r1, #6
	strh r1, [r0]
	mov r0, #0x12
	strh r0, [r4, #8]
	mov r1, #1
	strh r1, [r4, #0x18]
	ldrh r0, [r5, #0x16]
	bl WSetChannel
	ldr r1, _027EF494 ; =0x04808040
	mov r2, #0x8000
	ldr r0, _027EF498 ; =0x000005DC
	strh r2, [r1]
	bl sub_027EA9A8
	mov r2, #1
	ldr r3, _027EF4B8 ; =0x04808012
	mov r0, #2
	strh r0, [r3]
	strh r2, [r3, #-0xe]
	ldr r1, _027EF4A8 ; =0x04804000
	rsb r0, r2, #0x4000
	and r0, r1, r0
	mov r0, r0, lsl #0xf
	mov r0, r0, lsr #0x10
	strh r2, [r3, #0x9c]
	orr r0, r0, #0x8000
	strh r0, [r3, #0x8e]
	b _027EF47C
_027EF3F4:
	ldrh r0, [r4, #8]
	cmp r0, #0x11
	bne _027EF43C
	bl ClearPeriodicTimeOut
	ldr r1, _027EF4A4 ; =0x048081A0
	mov r2, #0
	strh r2, [r1]
	mov r0, #1
	strh r0, [r1, #2]
	sub r0, r1, #0x160
	strh r2, [r0]
	mov r0, #2
	bl BBP_Read
	bic r1, r0, #0x30
	mov r0, #2
	str r1, [sp]
	bl BBP_Write
	b _027EF474
_027EF43C:
	cmp r0, #0x12
	bne _027EF46C
	ldr r1, _027EF4BC ; =0x04808004
	mov r0, #0
	strh r0, [r4, #0x18]
_027EF450:
	ldrh r0, [r1]
	cmp r0, #0
	bne _027EF450
	ldrh r1, [r4, #0xac]
	mov r0, #6
	bl BBP_Write
	b _027EF474
_027EF46C:
	mov r0, #1
	b _027EF480
_027EF474:
	mov r0, #0x10
	strh r0, [r4, #8]
_027EF47C:
	mov r0, #0
_027EF480:
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027EF48C: .word 0x0380FFF4
_027EF490: .word 0x00001388
_027EF494: .word 0x04808040
_027EF498: .word 0x000005DC
_027EF49C: .word 0x048081A4
_027EF4A0: .word 0x00000823
_027EF4A4: .word 0x048081A0
_027EF4A8: .word 0x04804000
_027EF4AC: .word 0x00005555
_027EF4B0: .word 0x000007EC
_027EF4B4: .word 0x04808194
_027EF4B8: .word 0x04808012
_027EF4BC: .word 0x04808004
	arm_func_end DEV_TestSignalReqCmd

	arm_func_start IntrCarrierSuppresionSignal
IntrCarrierSuppresionSignal: ; 0x027EF4C0
	ldr r0, _027EF52C ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r0, [r0, #0x5c]
	cmp r0, #0
	beq _027EF4FC
	ldr r0, _027EF530 ; =0x04804000
	mov r2, #0
	strh r2, [r0]
	ldr r1, _027EF534 ; =0x048080A0
	strh r2, [r0, #4]
	ldrh r0, [r1]
	orr r0, r0, #0x8000
	strh r0, [r1]
	bx lr
_027EF4FC:
	ldr r2, _027EF538 ; =0x048080AC
	mov r3, #1
	strh r3, [r2]
	mov r1, #0
	strh r1, [r2, #-0xa8]
	mov r0, #2
	strh r0, [r2, #-0x9a]
	rsb r0, r3, #0x10000
	strh r0, [r2, #-0x9c]
	strh r1, [r2, #0xe8]
	strh r1, [r2, #-0x6c]
	bx lr
	.align 2, 0
_027EF52C: .word 0x0380FFF4
_027EF530: .word 0x04804000
_027EF534: .word 0x048080A0
_027EF538: .word 0x048080AC
	arm_func_end IntrCarrierSuppresionSignal

	arm_func_start DEV_TestRxReqCmd
DEV_TestRxReqCmd: ; 0x027EF53C
	stmdb sp!, {r4, lr}
	ldr r2, _027EF5E8 ; =0x0380FFF4
	mov r3, #1
	ldr r2, [r2]
	strh r3, [r1, #2]
	add r4, r2, #0x344
	ldrh r2, [r4, #8]
	and r1, r2, #0xf0
	cmp r1, #0x10
	movne r0, r3
	bne _027EF5E0
	ldrh r1, [r0, #0x10]
	cmp r1, #0
	beq _027EF5B4
	cmp r1, #1
	bne _027EF5DC
	cmp r2, #0x10
	movne r0, r3
	bne _027EF5E0
	ldrh r0, [r0, #0x12]
	mov r1, r3
	bl WSetChannel
	mov r0, #0
	strh r0, [r4, #0xc]
	bl WStart
	mov r0, #0x8000
	bl WSetForcePowerState
	mov r0, #0x11
	strh r0, [r4, #8]
	b _027EF5DC
_027EF5B4:
	cmp r2, #0x11
	bne _027EF5CC
	mov r0, #0
	bl WSetForcePowerState
	bl WStop
	b _027EF5D4
_027EF5CC:
	mov r0, r3
	b _027EF5E0
_027EF5D4:
	mov r0, #0x10
	strh r0, [r4, #8]
_027EF5DC:
	mov r0, #0
_027EF5E0:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027EF5E8: .word 0x0380FFF4
	arm_func_end DEV_TestRxReqCmd
