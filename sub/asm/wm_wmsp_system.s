	.include "asm/macros.inc"
	.include "asm/include/wm_wmsp_system.inc"

	.text

	arm_func_start WM_sp_init
WM_sp_init: ; 0x027E0000
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r4, r1
	ldr r1, [r4]
	ldr r3, _027E018C ; =_027F8878
	mov r5, r0
	str r1, [r3, #0x540]
	ldr r1, [r5, #0x24]
	ldr r0, _027E0190 ; =_027F7878
	str r1, [r3, #0x544]
	ldr r2, [r5, #0x28]
	ldr r1, _027E0194 ; =_027F7898
	str r2, [r3, #0x548]
	mov ip, #0
	str ip, [r3, #0x54c]
	mov r2, #2
	str ip, [r3, #0x550]
	bl OS_InitMessageQueue
	ldr r0, _027E0198 ; =_027F78A0
	ldr r1, _027E019C ; =_027F78C0
	mov r2, #4
	bl OS_InitMessageQueue
	ldr r0, _027E01A0 ; =_027F78D0
	ldr r1, _027E01A4 ; =_027F78F0
	mov r2, #4
	bl OS_InitMessageQueue
	ldr r0, _027E01A8 ; =_027F7900
	ldr r1, _027E01AC ; =_027F7920
	mov r2, #0x20
	bl OS_InitMessageQueue
	ldr r1, _027E0190 ; =_027F7878
	ldr r0, _027E0198 ; =_027F78A0
	str r1, [r5, #0x10]
	str r0, [r5, #0x14]
	ldr r2, [r4, #8]
	ldr r1, _027E018C ; =_027F8878
	ldr r0, _027E01B0 ; =_027F8DA0
	str r2, [r1, #0x578]
	ldr r2, [r4, #0x18]
	str r2, [r1, #0x57c]
	ldr r2, [r4, #0x10]
	str r2, [r1, #0x580]
	ldr r2, [r4, #4]
	str r2, [r1, #0x584]
	ldr r2, [r4, #0x14]
	str r2, [r1, #0x588]
	ldr r2, [r4, #0xc]
	str r2, [r1, #0x58c]
	bl OS_InitMutex
	mov r0, #0x400
	str r0, [sp]
	ldr r1, [r4, #4]
	ldr r0, _027E01B4 ; =_0380B364
	str r1, [sp, #4]
	ldr r1, _027E01B8 ; =WMSP_IndicateThread
	ldr r3, _027E01B0 ; =_027F8DA0
	mov r2, #0
	bl OS_CreateThread
	ldr r0, _027E01B4 ; =_0380B364
	bl OS_WakeupThreadDirect
	mov r0, #0x1000
	str r0, [sp]
	ldr r1, [r4, #0xc]
	ldr r0, _027E01BC ; =_0380B2C0
	str r1, [sp, #4]
	ldr r1, _027E01C0 ; =WMSP_RequestThread
	ldr r3, _027E01C4 ; =_027F89A0
	mov r2, #0
	bl OS_CreateThread
	ldr r0, _027E01BC ; =_0380B2C0
	bl OS_WakeupThreadDirect
	mov r3, #0
	ldr r1, _027E0190 ; =_027F7878
	mov r2, r3
_027E0128:
	add r0, r1, r3
	add r0, r0, #0x1000
	add r3, r3, #1
	strb r2, [r0, #0x554]
	cmp r3, #0x20
	blt _027E0128
	ldr r0, _027E018C ; =_027F8878
	str r2, [r0, #0x574]
	bl sub_037FD798
	cmp r0, #0
	bne _027E0158
	bl OS_InitVAlarm
_027E0158:
	bl sub_037FE2B4
	ldr r1, _027E01C8 ; =WmspPxiCallback
	mov r0, #0xa
	bl PXI_SetFifoRecvCallback
	mov r0, #2
	str r0, [r5, #0x18]
	ldr r1, [r4, #0x14]
	mov r0, r5
	str r1, [r5, #0xc]
	bl WL_InitDriver
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E018C: .word _027F8878
_027E0190: .word _027F7878
_027E0194: .word _027F7898
_027E0198: .word _027F78A0
_027E019C: .word _027F78C0
_027E01A0: .word _027F78D0
_027E01A4: .word _027F78F0
_027E01A8: .word _027F7900
_027E01AC: .word _027F7920
_027E01B0: .word _027F8DA0
_027E01B4: .word _0380B364
_027E01B8: .word WMSP_IndicateThread
_027E01BC: .word _0380B2C0
_027E01C0: .word WMSP_RequestThread
_027E01C4: .word _027F89A0
_027E01C8: .word WmspPxiCallback
	arm_func_end WM_sp_init

	arm_func_start WMSP_WlRequest
WMSP_WlRequest: ; 0x027E01CC
	stmdb sp!, {r3, lr}
	mov r1, r0
	ldr r0, _027E023C ; =_027F7878
	mov r2, #1
	bl OS_SendMessage
	ldr r0, _027E0240 ; =_027F78D0
	add r1, sp, #0
	mov r2, #1
	bl OS_ReceiveMessage
	ldr r1, [sp]
	ldrh r0, [r1, #0xe]
	add r0, r1, r0, lsl #1
	ldrh r0, [r0, #0x14]
	cmp r0, #0xe
	bne _027E0230
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #0x13
	strh r1, [r0, #2]
	mov r1, #0x18
	strh r1, [r0, #4]
	bl WMSP_ReturnResult2Wm9
	bl SND_BeginSleep
	bl sub_037FDE70
_027E0230:
	ldr r0, [sp]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E023C: .word _027F7878
_027E0240: .word _027F78D0
	arm_func_end WMSP_WlRequest

	arm_func_start WmspPxiCallback
WmspPxiCallback: ; 0x027E0244
	stmdb sp!, {r4, lr}
	mov r4, r1
	cmp r2, #0
	bne _027E029C
	ldr r0, _027E02A4 ; =_027F7900
	mov r2, #0
	bl OS_SendMessage
	cmp r0, #0
	bne _027E029C
	ldr r0, _027E02A8 ; =_027F8878
	ldr r0, [r0, #0x54c]
	cmp r0, #0
	beq _027E029C
	bl WMSP_GetBuffer4Callback2Wm9
	ldrh r2, [r4]
	mov r1, #8
	strh r2, [r0]
	strh r1, [r0, #2]
	mov r1, #0
	strh r1, [r0, #4]
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
_027E029C:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E02A4: .word _027F7900
_027E02A8: .word _027F8878
	arm_func_end WmspPxiCallback

	arm_func_start WMSP_CheckMacAddress
WMSP_CheckMacAddress: ; 0x027E02AC
	ldr r1, _027E0308 ; =_027F8878
	ldrb r2, [r0]
	ldr r3, [r1, #0x550]
	ldrb r1, [r3, #0xe0]
	cmp r2, r1
	ldreqb r2, [r0, #1]
	ldreqb r1, [r3, #0xe1]
	cmpeq r2, r1
	ldreqb r2, [r0, #2]
	ldreqb r1, [r3, #0xe2]
	cmpeq r2, r1
	ldreqb r2, [r0, #3]
	ldreqb r1, [r3, #0xe3]
	cmpeq r2, r1
	ldreqb r2, [r0, #4]
	ldreqb r1, [r3, #0xe4]
	cmpeq r2, r1
	ldreqb r1, [r0, #5]
	ldreqb r0, [r3, #0xe5]
	cmpeq r1, r0
	moveq r0, #1
	movne r0, #0
	bx lr
	.align 2, 0
_027E0308: .word _027F8878
	arm_func_end WMSP_CheckMacAddress

	arm_func_start WMSP_CopyParentParam
WMSP_CopyParentParam: ; 0x027E030C
	stmdb sp!, {r3, lr}
	ldr r3, [r1, #8]
	mov r2, r0
	str r3, [r2, #4]
	ldrh r0, [r1, #0xc]
	strh r0, [r2, #8]
	ldrh r0, [r1, #0x12]
	cmp r0, #0
	movne r3, #2
	ldrh r0, [r1, #0xe]
	moveq r3, #0
	cmp r0, #0
	movne ip, #1
	ldrh r0, [r1, #0x14]
	moveq ip, #0
	cmp r0, #0
	movne lr, #4
	moveq lr, #0
	orr r0, ip, r3
	orr r0, lr, r0
	strb r0, [r2, #0xb]
	ldrh r3, [r1, #4]
	mov r0, #1
	strb r3, [r2, #0xa]
	strh r0, [r2]
	strb r0, [r2, #2]
	mov r0, #0
	strb r0, [r2, #3]
	ldrh r0, [r1, #0x34]
	strh r0, [r2, #0xc]
	ldrh r0, [r1, #0x12]
	cmp r0, #0
	beq _027E03A0
	ldrh r0, [r1, #0x36]
	cmp r0, #8
	movhs r0, #8
	bhs _027E03A4
_027E03A0:
	ldrh r0, [r1, #0x36]
_027E03A4:
	strh r0, [r2, #0xe]
	ldrb r3, [r2, #0xa]
	cmp r3, #0
	beq _027E03C8
	ldr r0, [r1]
	add r3, r3, #1
	add r1, r2, #0x10
	bic r2, r3, #1
	bl MI_CpuCopy8
_027E03C8:
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end WMSP_CopyParentParam

	arm_func_start WMSP_SetAllParams
WMSP_SetAllParams: ; 0x027E03D0
	stmdb sp!, {r4, r5, r6, lr}
	ldr r2, _027E0518 ; =_027F8878
	mov r5, r1
	ldr r4, [r2, #0x550]
	mov r6, r0
	add r0, r4, #0xe0
	add r1, r5, #0x10
	mov r2, #6
	bl MI_CpuCopy8
	mov r0, #7
	strh r0, [r5, #0x16]
	add r0, r4, #0x100
	ldrh r1, [r0, #0xf4]
	strh r1, [r5, #0x18]
	ldrh r1, [r0, #0xec]
	strh r1, [r5, #0x1e]
	ldrh r1, [r4, #0xe6]
	strh r1, [r5, #0x1c]
	ldr r1, [r4, #0x198]
	cmp r1, #0
	bne _027E0444
	mov r0, #0
	strh r0, [r5, #0x20]
	add r1, r5, #0x24
	mov r2, #0x50
	strh r0, [r5, #0x22]
	bl MIi_CpuClear16
	mov r0, #0
	b _027E0468
_027E0444:
	ldrh r1, [r0, #0x96]
	add r0, r4, #0x19c
	strh r1, [r5, #0x20]
	ldrh r2, [r4, #0xc4]
	add r1, r5, #0x24
	strh r2, [r5, #0x22]
	mov r2, #0x50
	bl MI_CpuCopy8
	mov r0, #1
_027E0468:
	strh r0, [r5, #0x9e]
	mov r0, #1
	strh r0, [r5, #0x74]
	strh r0, [r5, #0x76]
	ldrh r0, [r4, #0xe6]
	add r1, r5, #0x7c
	cmp r0, #1
	moveq r0, #0
	movne r0, #0x10
	strh r0, [r5, #0x78]
	mov r0, #0xa
	strh r0, [r5, #0x7a]
	cmp r6, #0x26
	mov r0, #0
	bne _027E04B0
	mov r2, #0x20
	bl MIi_CpuClear16
	b _027E04C8
_027E04B0:
	mov r2, #8
	bl MIi_CpuClear16
	ldr r0, _027E051C ; =0x0000FFFF
	add r1, r5, #0x84
	mov r2, #0x18
	bl MIi_CpuClear16
_027E04C8:
	add r0, r4, #0x100
	ldrh r1, [r0, #0xee]
	mov r0, r5
	strh r1, [r5, #0x9c]
	bl WMSP_WL_ParamSetAll
	ldrh r4, [r0, #4]
	cmp r4, #0
	moveq r0, #1
	beq _027E0510
	bl WMSP_GetBuffer4Callback2Wm9
	strh r6, [r0]
	mov r1, #1
	strh r1, [r0, #2]
	mov r1, #0x200
	strh r1, [r0, #4]
	strh r4, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	mov r0, #0
_027E0510:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027E0518: .word _027F8878
_027E051C: .word 0x0000FFFF
	arm_func_end WMSP_SetAllParams

	arm_func_start WMSP_AddRssiToList
WMSP_AddRssiToList: ; 0x027E0520
	ldr r1, _027E0558 ; =_027F8878
	ldr r3, _027E055C ; =_027F8DCC
	ldr ip, [r1, #0x574]
	ldr r2, _027E0560 ; =0x027FFF98
	strb r0, [r3, ip]
	ldr r3, [r1, #0x574]
	add r3, r3, #1
	and r3, r3, #0x1f
	str r3, [r1, #0x574]
	ldrh r1, [r2]
	eor r0, r0, r1, lsl #1
	eor r0, r0, r0, lsr #16
	strh r0, [r2]
	bx lr
	.align 2, 0
_027E0558: .word _027F8878
_027E055C: .word _027F8DCC
_027E0560: .word 0x027FFF98
	arm_func_end WMSP_AddRssiToList

	arm_func_start WMSP_FillRssiIntoList
WMSP_FillRssiIntoList: ; 0x027E0564
	ldr r2, _027E0594 ; =_027F7878
	mov r3, #0
_027E056C:
	add r1, r2, r3
	add r1, r1, #0x1000
	add r3, r3, #1
	strb r0, [r1, #0x554]
	cmp r3, #0x20
	blt _027E056C
	ldr r0, _027E0598 ; =_027F8878
	mov r1, #0
	str r1, [r0, #0x574]
	bx lr
	.align 2, 0
_027E0594: .word _027F7878
_027E0598: .word _027F8878
	arm_func_end WMSP_FillRssiIntoList

	arm_func_start WMSP_GetAverageLinkLevel
WMSP_GetAverageLinkLevel: ; 0x027E059C
	ldr r1, _027E05D0 ; =_027F7878
	mov r3, #0
	mov r2, r3
_027E05A8:
	add r0, r1, r2
	add r0, r0, #0x1000
	ldrb r0, [r0, #0x554]
	add r2, r2, #1
	cmp r2, #0x20
	add r3, r3, r0
	blt _027E05A8
	ldr ip, _027E05D4 ; =WMSP_GetLinkLevel
	mov r0, r3, lsr #5
	bx ip
	.align 2, 0
_027E05D0: .word _027F7878
_027E05D4: .word WMSP_GetLinkLevel
	arm_func_end WMSP_GetAverageLinkLevel

	arm_func_start WMSP_GetLinkLevel
WMSP_GetLinkLevel: ; 0x027E05D8
	ldr r1, _027E063C ; =_027F8878
	ldr r1, [r1, #0x54c]
	ldrb r1, [r1, #0x53]
	cmp r1, #8
	bne _027E0614
	cmp r0, #0x16
	movlo r0, #0
	bxlo lr
	cmp r0, #0x1c
	movlo r0, #1
	bxlo lr
	cmp r0, #0x22
	movlo r0, #2
	movhs r0, #3
	bx lr
_027E0614:
	cmp r0, #8
	movlo r0, #0
	bxlo lr
	cmp r0, #0xe
	movlo r0, #1
	bxlo lr
	cmp r0, #0x14
	movlo r0, #2
	movhs r0, #3
	bx lr
	.align 2, 0
_027E063C: .word _027F8878
	arm_func_end WMSP_GetLinkLevel

	arm_func_start WMSP_SetThreadPriorityLow
WMSP_SetThreadPriorityLow: ; 0x027E0640
	stmdb sp!, {r4, lr}
	bl OS_DisableInterrupts
	mov r4, r0
	bl OS_DisableScheduler
	ldr r1, _027E0694 ; =_027F8878
	ldr r0, _027E0698 ; =_0380B2C0
	ldr r1, [r1, #0x58c]
	bl OS_SetThreadPriority
	bl WL_GetThreadStruct
	ldr r1, _027E0694 ; =_027F8878
	ldr r1, [r1, #0x588]
	bl OS_SetThreadPriority
	ldr r1, _027E0694 ; =_027F8878
	ldr r0, _027E069C ; =_0380B364
	ldr r1, [r1, #0x584]
	bl OS_SetThreadPriority
	bl OS_EnableScheduler
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E0694: .word _027F8878
_027E0698: .word _0380B2C0
_027E069C: .word _0380B364
	arm_func_end WMSP_SetThreadPriorityLow

	arm_func_start WMSP_SetThreadPriorityHigh
WMSP_SetThreadPriorityHigh: ; 0x027E06A0
	stmdb sp!, {r4, lr}
	bl OS_DisableInterrupts
	mov r4, r0
	bl OS_DisableScheduler
	ldr r1, _027E06F4 ; =_027F8878
	ldr r0, _027E06F8 ; =_0380B364
	ldr r1, [r1, #0x578]
	bl OS_SetThreadPriority
	bl WL_GetThreadStruct
	ldr r1, _027E06F4 ; =_027F8878
	ldr r1, [r1, #0x57c]
	bl OS_SetThreadPriority
	ldr r1, _027E06F4 ; =_027F8878
	ldr r0, _027E06FC ; =_0380B2C0
	ldr r1, [r1, #0x580]
	bl OS_SetThreadPriority
	bl OS_EnableScheduler
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E06F4: .word _027F8878
_027E06F8: .word _0380B364
_027E06FC: .word _0380B2C0
	arm_func_end WMSP_SetThreadPriorityHigh

	arm_func_start WMSP_GetInternalRequestBuf
WMSP_GetInternalRequestBuf: ; 0x027E0700
	stmdb sp!, {r4, lr}
	mov r4, #0
	bl OS_DisableInterrupts
	ldr r1, _027E0768 ; =_027F8878
	ldr r2, [r1, #0x54c]
	cmp r2, #0
	beq _027E0758
	mov r3, r4
	b _027E0750
_027E0724:
	add r1, r2, r3, lsl #4
	ldr r1, [r1, #0xd0]
	tst r1, #0x8000
	beq _027E074C
	add r2, r2, #0xd0
	ldr r1, [r2, r3, lsl #4]
	add r4, r2, r3, lsl #4
	bic r1, r1, #0x8000
	str r1, [r2, r3, lsl #4]
	b _027E0758
_027E074C:
	add r3, r3, #1
_027E0750:
	cmp r3, #0x20
	blt _027E0724
_027E0758:
	bl OS_RestoreInterrupts
	mov r0, r4
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E0768: .word _027F8878
	arm_func_end WMSP_GetInternalRequestBuf

	arm_func_start WMSP_ResetSizeVars
WMSP_ResetSizeVars: ; 0x027E076C
	ldr r0, _027E079C ; =_027F8878
	mov r1, #0
	ldr r0, [r0, #0x550]
	strh r1, [r0, #0x38]
	strh r1, [r0, #0x3a]
	strh r1, [r0, #0x30]
	strh r1, [r0, #0x32]
	strh r1, [r0, #0x3c]
	strh r1, [r0, #0x3e]
	strh r1, [r0, #0x34]
	strh r1, [r0, #0x36]
	bx lr
	.align 2, 0
_027E079C: .word _027F8878
	arm_func_end WMSP_ResetSizeVars

	arm_func_start WMSP_SetParentMaxSize
WMSP_SetParentMaxSize: ; 0x027E07A0
	ldr r1, _027E07EC ; =_027F8878
	cmp r0, #0x200
	ldr r2, [r1, #0x550]
	movhi r0, #0x200
	strh r0, [r2, #0x30]
	strh r0, [r2, #0x34]
	add r1, r2, #0x100
	ldrh r1, [r1, #0x88]
	add r0, r0, #4
	cmp r1, #0
	moveq r0, r0, lsl #0x10
	moveq r0, r0, lsr #0x10
	streqh r0, [r2, #0x3c]
	streqh r0, [r2, #0x38]
	movne r0, r0, lsl #0x10
	movne r0, r0, lsr #0x10
	strneh r0, [r2, #0x3e]
	strneh r0, [r2, #0x3a]
	bx lr
	.align 2, 0
_027E07EC: .word _027F8878
	arm_func_end WMSP_SetParentMaxSize

	arm_func_start WMSP_SetChildMaxSize
WMSP_SetChildMaxSize: ; 0x027E07F0
	ldr r1, _027E083C ; =_027F8878
	cmp r0, #0x200
	ldr r2, [r1, #0x550]
	movhi r0, #0x200
	strh r0, [r2, #0x36]
	strh r0, [r2, #0x32]
	add r1, r2, #0x100
	ldrh r1, [r1, #0x88]
	add r0, r0, #2
	cmp r1, #0
	moveq r0, r0, lsl #0x10
	moveq r0, r0, lsr #0x10
	streqh r0, [r2, #0x3e]
	streqh r0, [r2, #0x3a]
	movne r0, r0, lsl #0x10
	movne r0, r0, lsr #0x10
	strneh r0, [r2, #0x3c]
	strneh r0, [r2, #0x38]
	bx lr
	.align 2, 0
_027E083C: .word _027F8878
	arm_func_end WMSP_SetChildMaxSize

	arm_func_start WMSP_SetParentSize
WMSP_SetParentSize: ; 0x027E0840
	ldr r1, _027E0868 ; =_027F8878
	ldr r2, [r1, #0x550]
	strh r0, [r2, #0x30]
	add r1, r2, #0x100
	ldrh r1, [r1, #0x88]
	add r0, r0, #4
	cmp r1, #0
	streqh r0, [r2, #0x38]
	strneh r0, [r2, #0x3a]
	bx lr
	.align 2, 0
_027E0868: .word _027F8878
	arm_func_end WMSP_SetParentSize

	arm_func_start WMSP_SetChildSize
WMSP_SetChildSize: ; 0x027E086C
	ldr r1, _027E0894 ; =_027F8878
	ldr r2, [r1, #0x550]
	strh r0, [r2, #0x32]
	add r1, r2, #0x100
	ldrh r1, [r1, #0x88]
	add r0, r0, #2
	cmp r1, #0
	streqh r0, [r2, #0x3a]
	strneh r0, [r2, #0x38]
	bx lr
	.align 2, 0
_027E0894: .word _027F8878
	arm_func_end WMSP_SetChildSize
