	.include "asm/macros.inc"
	.include "include/system.inc"

	.text

	arm_func_start WCM_Init
WCM_Init: ; 0x022D4A70
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	bl OS_DisableInterrupts
	ldr r2, _022D4B84 ; =ov00_02326C4C
	mov r4, r0
	ldr r1, [r2]
	cmp r1, #0
	beq _022D4AA0
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022D4AA0:
	cmp r6, #0
	bne _022D4AB4
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022D4AB4:
	tst r6, #0x1f
	beq _022D4AC8
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022D4AC8:
	cmp r5, #0x2300
	bhs _022D4ADC
	bl OS_RestoreInterrupts
	mov r0, #6
	ldmia sp!, {r4, r5, r6, pc}
_022D4ADC:
	str r6, [r2]
	add r0, r6, #0x2000
	mov r1, #1
	str r1, [r0, #0x260]
	ldr r1, [r2]
	mov r0, #0
	add r1, r1, #0x2200
	strh r0, [r1, #0x80]
	ldr r1, [r2]
	add r1, r1, #0x2200
	strh r0, [r1, #0x68]
	ldr r1, [r2]
	add r1, r1, #0x2000
	strb r0, [r1, #0x26a]
	ldr r1, [r2]
	add r1, r1, #0x2000
	strb r0, [r1, #0x26b]
	ldr r1, [r2]
	add r1, r1, #0x2200
	strh r0, [r1, #0x82]
	ldr r1, [r2]
	add r1, r1, #0x2200
	strh r0, [r1, #0xf8]
	bl WcmInitOption
	bl WCMi_InitCpsif
	bl OS_IsTickAvailable
	cmp r0, #0
	bne _022D4B50
	bl OS_InitTick
_022D4B50:
	bl OS_IsAlarmAvailable
	cmp r0, #0
	bne _022D4B60
	bl OS_InitAlarm
_022D4B60:
	ldr r0, _022D4B84 ; =ov00_02326C4C
	ldr r0, [r0]
	add r0, r0, #0x2cc
	add r0, r0, #0x2000
	bl OS_CreateAlarm
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022D4B84: .word ov00_02326C4C
	arm_func_end WCM_Init

	arm_func_start WCM_Finish
WCM_Finish: ; 0x022D4B88
	stmdb sp!, {r3, lr}
	bl OS_DisableInterrupts
	ldr r2, _022D4BDC ; =ov00_02326C4C
	ldr r1, [r2]
	cmp r1, #0
	bne _022D4BAC
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r3, pc}
_022D4BAC:
	add r1, r1, #0x2000
	ldr r1, [r1, #0x260]
	cmp r1, #1
	beq _022D4BC8
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r3, pc}
_022D4BC8:
	mov r1, #0
	str r1, [r2]
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D4BDC: .word ov00_02326C4C
	arm_func_end WCM_Finish

	arm_func_start WCM_StartupAsync
WCM_StartupAsync: ; 0x022D4BE0
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	bl OS_DisableInterrupts
	ldr r1, _022D4DD8 ; =ov00_02326C4C
	mov r4, r0
	ldr r1, [r1]
	cmp r1, #0
	bne _022D4C10
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022D4C10:
	add r1, r1, #0x2000
	ldr r1, [r1, #0x260]
	cmp r1, #1
	beq _022D4C34
	cmp r1, #2
	beq _022D4C44
	cmp r1, #3
	beq _022D4C50
	b _022D4C5C
_022D4C34:
	mov r0, r6
	mov r1, r5
	bl WcmConfigure
	b _022D4C68
_022D4C44:
	bl OS_RestoreInterrupts
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_022D4C50:
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022D4C5C:
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022D4C68:
	ldr r0, _022D4DD8 ; =ov00_02326C4C
	ldr r0, [r0]
	add r1, r0, #0x2000
	ldr r1, [r1, #0x26c]
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	bl WM_Init
	cmp r0, #6
	addls pc, pc, r0, lsl #2
	b _022D4CD4
_022D4C90: ; jump table
	b _022D4CEC ; case 0
	b _022D4CD4 ; case 1
	b _022D4CD4 ; case 2
	b _022D4CAC ; case 3
	b _022D4CC4 ; case 4
	b _022D4CD4 ; case 5
	b _022D4CD4 ; case 6
_022D4CAC:
	mov r0, #0xb
	bl WcmSetPhase
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #7
	ldmia sp!, {r4, r5, r6, pc}
_022D4CC4:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #5
	ldmia sp!, {r4, r5, r6, pc}
_022D4CD4:
	mov r0, #0xb
	bl WcmSetPhase
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #7
	ldmia sp!, {r4, r5, r6, pc}
_022D4CEC:
	bl WM_GetAllowedChannel
	cmp r0, #0
	bne _022D4D2C
	bl WM_Finish
	cmp r0, #0
	beq _022D4D1C
	mov r0, #0xb
	bl WcmSetPhase
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #7
	ldmia sp!, {r4, r5, r6, pc}
_022D4D1C:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #5
	ldmia sp!, {r4, r5, r6, pc}
_022D4D2C:
	ldr r0, _022D4DDC ; =WcmWmcbIndication
	bl WM_SetIndCallback
	cmp r0, #0
	beq _022D4D54
	mov r0, #0xb
	bl WcmSetPhase
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #7
	ldmia sp!, {r4, r5, r6, pc}
_022D4D54:
	ldr r0, _022D4DE0 ; =WcmWmcbCommon
	bl WM_Enable
	cmp r0, #2
	beq _022D4D78
	cmp r0, #3
	beq _022D4DB0
	cmp r0, #8
	beq _022D4D98
	b _022D4DB0
_022D4D78:
	mov r0, #2
	bl WcmSetPhase
	ldr r0, _022D4DD8 ; =ov00_02326C4C
	mov r1, #1
	ldr r0, [r0]
	add r0, r0, #0x2200
	strh r1, [r0, #0x80]
	b _022D4DC8
_022D4D98:
	mov r0, #0xc
	bl WcmSetPhase
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022D4DB0:
	mov r0, #0xb
	bl WcmSetPhase
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #7
	ldmia sp!, {r4, r5, r6, pc}
_022D4DC8:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022D4DD8: .word ov00_02326C4C
_022D4DDC: .word WcmWmcbIndication
_022D4DE0: .word WcmWmcbCommon
	arm_func_end WCM_StartupAsync

	arm_func_start WCM_CleanupAsync
WCM_CleanupAsync: ; 0x022D4DE4
	stmdb sp!, {r4, lr}
	bl OS_DisableInterrupts
	ldr r1, _022D4ECC ; =ov00_02326C4C
	mov r4, r0
	ldr r1, [r1]
	cmp r1, #0
	bne _022D4E0C
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r4, pc}
_022D4E0C:
	add r1, r1, #0x2000
	ldr r1, [r1, #0x260]
	cmp r1, #1
	beq _022D4E38
	cmp r1, #3
	beq _022D4E50
	cmp r1, #4
	bne _022D4E44
	bl OS_RestoreInterrupts
	mov r0, #2
	ldmia sp!, {r4, pc}
_022D4E38:
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r4, pc}
_022D4E44:
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r4, pc}
_022D4E50:
	ldr r0, _022D4ED0 ; =WcmWmcbCommon
	bl WM_PowerOff
	cmp r0, #2
	beq _022D4E74
	cmp r0, #3
	beq _022D4EA4
	cmp r0, #8
	beq _022D4E94
	b _022D4EA4
_022D4E74:
	mov r0, #4
	bl WcmSetPhase
	ldr r0, _022D4ECC ; =ov00_02326C4C
	mov r1, #2
	ldr r0, [r0]
	add r0, r0, #0x2200
	strh r1, [r0, #0x80]
	b _022D4EBC
_022D4E94:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #4
	ldmia sp!, {r4, pc}
_022D4EA4:
	mov r0, #0xb
	bl WcmSetPhase
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #7
	ldmia sp!, {r4, pc}
_022D4EBC:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #3
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D4ECC: .word ov00_02326C4C
_022D4ED0: .word WcmWmcbCommon
	arm_func_end WCM_CleanupAsync

	arm_func_start WCM_SearchAsync
WCM_SearchAsync: ; 0x022D4ED4
	stmdb sp!, {r3, lr}
	cmp r0, #0
	cmpne r1, #0
	bne _022D4EEC
	bl WCM_EndSearchAsync
	ldmia sp!, {r3, pc}
_022D4EEC:
	bl WCM_BeginSearchAsync
	ldmia sp!, {r3, pc}
	arm_func_end WCM_SearchAsync

	arm_func_start WCM_BeginSearchAsync
WCM_BeginSearchAsync: ; 0x022D4EF4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	bl OS_DisableInterrupts
	ldr r1, _022D5064 ; =ov00_02326C4C
	mov r4, r0
	ldr r1, [r1]
	cmp r1, #0
	bne _022D4F28
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D4F28:
	add r1, r1, #0x2000
	ldr r1, [r1, #0x260]
	cmp r1, #3
	beq _022D4F98
	cmp r1, #5
	beq _022D4F4C
	cmp r1, #6
	beq _022D4F6C
	b _022D4F8C
_022D4F4C:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl WcmEditScanExParam
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D4F6C:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl WcmEditScanExParam
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D4F8C:
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D4F98:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl WcmEditScanExParam
	ldr r0, _022D5064 ; =ov00_02326C4C
	ldr r0, [r0]
	add r1, r0, #0x2200
	add r0, r0, #0x2000
	ldrh r1, [r1, #0x8c]
	ldr r0, [r0, #0x288]
	bl DC_InvalidateRange
	ldr r2, _022D5064 ; =ov00_02326C4C
	ldr r0, _022D5068 ; =WcmWmcbScanEx
	ldr r1, [r2]
	add r1, r1, #0x2000
	ldr r3, [r1, #0x284]
	add r3, r3, #1
	str r3, [r1, #0x284]
	ldr r1, [r2]
	add r1, r1, #0x288
	add r1, r1, #0x2000
	bl WM_StartScanEx
	cmp r0, #2
	beq _022D500C
	cmp r0, #3
	beq _022D503C
	cmp r0, #8
	beq _022D502C
	b _022D503C
_022D500C:
	mov r0, #5
	bl WcmSetPhase
	ldr r0, _022D5064 ; =ov00_02326C4C
	mov r1, #3
	ldr r0, [r0]
	add r0, r0, #0x2200
	strh r1, [r0, #0x80]
	b _022D5054
_022D502C:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #4
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D503C:
	mov r0, #0xb
	bl WcmSetPhase
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #7
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D5054:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022D5064: .word ov00_02326C4C
_022D5068: .word WcmWmcbScanEx
	arm_func_end WCM_BeginSearchAsync

	arm_func_start WCM_EndSearchAsync
WCM_EndSearchAsync: ; 0x022D506C
	stmdb sp!, {r4, lr}
	bl OS_DisableInterrupts
	ldr r1, _022D510C ; =ov00_02326C4C
	mov r4, r0
	ldr r1, [r1]
	cmp r1, #0
	bne _022D5094
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r4, pc}
_022D5094:
	add r1, r1, #0x2000
	ldr r1, [r1, #0x260]
	cmp r1, #3
	beq _022D50E4
	cmp r1, #6
	beq _022D50B8
	cmp r1, #7
	beq _022D50D8
	b _022D50F0
_022D50B8:
	mov r0, #7
	bl WcmSetPhase
	ldr r0, _022D510C ; =ov00_02326C4C
	mov r1, #4
	ldr r0, [r0]
	add r0, r0, #0x2200
	strh r1, [r0, #0x80]
	b _022D50FC
_022D50D8:
	bl OS_RestoreInterrupts
	mov r0, #2
	ldmia sp!, {r4, pc}
_022D50E4:
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r4, pc}
_022D50F0:
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r4, pc}
_022D50FC:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #3
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D510C: .word ov00_02326C4C
	arm_func_end WCM_EndSearchAsync

	arm_func_start WCM_ConnectAsync
WCM_ConnectAsync: ; 0x022D5110
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	bl OS_DisableInterrupts
	ldr r2, _022D5308 ; =ov00_02326C4C
	mov r4, r0
	ldr ip, [r2]
	cmp ip, #0
	bne _022D5144
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D5144:
	add r1, ip, #0x2000
	ldr r3, [r1, #0x260]
	cmp r3, #3
	beq _022D5168
	cmp r3, #8
	beq _022D5258
	cmp r3, #9
	beq _022D5264
	b _022D5270
_022D5168:
	cmp r7, #0
	bne _022D517C
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D517C:
	ldrh r3, [r7, #0x3c]
	cmp r3, #0
	beq _022D5194
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D5194:
	cmp r6, #0
	beq _022D520C
	ldrb r3, [r6]
	cmp r3, #4
	ldrlob r0, [r6, #1]
	cmplo r0, #4
	blo _022D51C0
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D51C0:
	strb r3, [r1, #0x250]
	ldr r0, [r2]
	ldrb r1, [r6, #1]
	add r0, r0, #0x2000
	strb r1, [r0, #0x251]
	ldr r1, [r2]
	mov r2, #0x50
	add r0, r1, #0x2000
	ldrb r0, [r0, #0x250]
	cmp r0, #0
	bne _022D51FC
	add r0, r1, #0x2200
	mov r1, #0
	bl MI_CpuFill8
	b _022D521C
_022D51FC:
	add r0, r6, #2
	add r1, r1, #0x2200
	bl MI_CpuCopy8
	b _022D521C
_022D520C:
	add r0, ip, #0x2200
	mov r1, #0
	mov r2, #0x52
	bl MI_CpuFill8
_022D521C:
	ldr r1, _022D5308 ; =ov00_02326C4C
	mov r0, r7
	ldr r1, [r1]
	mov r2, #0xc0
	add r1, r1, #0x2140
	bl MI_CpuCopy8
	ldr r1, _022D5308 ; =ov00_02326C4C
	mov r0, r5
	ldr r1, [r1]
	add r1, r1, #0x2100
	ldrh r2, [r1, #0x6e]
	orr r2, r2, #3
	strh r2, [r1, #0x70]
	bl WCM_UpdateOption
	b _022D527C
_022D5258:
	bl OS_RestoreInterrupts
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D5264:
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D5270:
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D527C:
	ldr r1, _022D530C ; =0x0000FFFF
	ldr r0, _022D5310 ; =WcmWmcbCommon
	mov r3, r1
	mov r2, #0x50
	str r1, [sp]
	bl WM_SetLifeTime
	cmp r0, #2
	beq _022D52B0
	cmp r0, #3
	beq _022D52E0
	cmp r0, #8
	beq _022D52D0
	b _022D52E0
_022D52B0:
	mov r0, #8
	bl WcmSetPhase
	ldr r0, _022D5308 ; =ov00_02326C4C
	mov r1, #5
	ldr r0, [r0]
	add r0, r0, #0x2200
	strh r1, [r0, #0x80]
	b _022D52F8
_022D52D0:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #4
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D52E0:
	mov r0, #0xb
	bl WcmSetPhase
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #7
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D52F8:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022D5308: .word ov00_02326C4C
_022D530C: .word 0x0000FFFF
_022D5310: .word WcmWmcbCommon
	arm_func_end WCM_ConnectAsync

	arm_func_start WCM_DisconnectAsync
WCM_DisconnectAsync: ; 0x022D5314
	stmdb sp!, {r4, lr}
	bl OS_DisableInterrupts
	ldr r1, _022D5428 ; =ov00_02326C4C
	mov r4, r0
	ldr r1, [r1]
	cmp r1, #0
	bne _022D533C
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r4, pc}
_022D533C:
	add r1, r1, #0x2000
	ldr r2, [r1, #0x260]
	cmp r2, #3
	beq _022D5368
	cmp r2, #9
	beq _022D5380
	cmp r2, #0xa
	bne _022D5374
	bl OS_RestoreInterrupts
	mov r0, #2
	ldmia sp!, {r4, pc}
_022D5368:
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r4, pc}
_022D5374:
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r4, pc}
_022D5380:
	ldrb r0, [r1, #0x26b]
	cmp r0, #1
	bne _022D53AC
	mov r0, #0xa
	bl WcmSetPhase
	ldr r0, _022D5428 ; =ov00_02326C4C
	mov r1, #6
	ldr r0, [r0]
	add r0, r0, #0x2200
	strh r1, [r0, #0x80]
	b _022D5418
_022D53AC:
	ldr r0, _022D542C ; =WcmWmcbEndDCF
	bl WM_EndDCF
	cmp r0, #2
	beq _022D53D0
	cmp r0, #3
	beq _022D5400
	cmp r0, #8
	beq _022D53F0
	b _022D5400
_022D53D0:
	mov r0, #0xa
	bl WcmSetPhase
	ldr r0, _022D5428 ; =ov00_02326C4C
	mov r1, #6
	ldr r0, [r0]
	add r0, r0, #0x2200
	strh r1, [r0, #0x80]
	b _022D5418
_022D53F0:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #4
	ldmia sp!, {r4, pc}
_022D5400:
	mov r0, #0xb
	bl WcmSetPhase
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #7
	ldmia sp!, {r4, pc}
_022D5418:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #3
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D5428: .word ov00_02326C4C
_022D542C: .word WcmWmcbEndDCF
	arm_func_end WCM_DisconnectAsync

	arm_func_start WCM_TerminateAsync
WCM_TerminateAsync: ; 0x022D5430
	stmdb sp!, {r3, r4, r5, lr}
	bl OS_DisableInterrupts
	ldr r1, _022D5634 ; =ov00_02326C4C
	mov r4, r0
	ldr r1, [r1]
	cmp r1, #0
	bne _022D5458
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
_022D5458:
	add r1, r1, #0x2000
	ldr r2, [r1, #0x260]
	cmp r2, #0xd
	addls pc, pc, r2, lsl #2
	b _022D54E8
_022D546C: ; jump table
	b _022D54E8 ; case 0
	b _022D54B0 ; case 1
	b _022D54E8 ; case 2
	b _022D54F8 ; case 3
	b _022D54E8 ; case 4
	b _022D54E8 ; case 5
	b _022D54BC ; case 6
	b _022D54E8 ; case 7
	b _022D54E8 ; case 8
	b _022D54F8 ; case 9
	b _022D54E8 ; case 10
	b _022D54E8 ; case 11
	b _022D54F8 ; case 12
	b _022D54A4 ; case 13
_022D54A4:
	bl OS_RestoreInterrupts
	mov r0, #2
	ldmia sp!, {r3, r4, r5, pc}
_022D54B0:
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022D54BC:
	mov r0, #0xd
	bl WcmSetPhase
	ldr r1, _022D5634 ; =ov00_02326C4C
	mov r2, #9
	ldr r1, [r1]
	mov r0, r4
	add r1, r1, #0x2200
	strh r2, [r1, #0x80]
	bl OS_RestoreInterrupts
	mov r0, #3
	ldmia sp!, {r3, r4, r5, pc}
_022D54E8:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
_022D54F8:
	ldrb r0, [r1, #0x26b]
	cmp r0, #1
	bne _022D5524
	mov r0, #0xd
	bl WcmSetPhase
	ldr r0, _022D5634 ; =ov00_02326C4C
	mov r1, #9
	ldr r0, [r0]
	add r0, r0, #0x2200
	strh r1, [r0, #0x80]
	b _022D5624
_022D5524:
	bl WMi_GetStatusAddress
	mov r5, r0
	mov r1, #2
	bl DC_InvalidateRange
	ldrh r0, [r5]
	cmp r0, #0
	beq _022D5554
	cmp r0, #1
	beq _022D558C
	cmp r0, #2
	beq _022D5598
	b _022D55A4
_022D5554:
	bl WM_Finish
	cmp r0, #0
	bne _022D55C0
	mov r0, #1
	bl WcmSetPhase
	ldr r1, _022D5634 ; =ov00_02326C4C
	mov r2, #0
	ldr r1, [r1]
	mov r0, r4
	add r1, r1, #0x2200
	strh r2, [r1, #0x80]
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022D558C:
	ldr r0, _022D5638 ; =WcmWmcbCommon
	bl WM_Disable
	b _022D55C0
_022D5598:
	ldr r0, _022D5638 ; =WcmWmcbCommon
	bl WM_PowerOff
	b _022D55C0
_022D55A4:
	ldr r1, _022D5634 ; =ov00_02326C4C
	ldr r0, _022D563C ; =WcmWmcbReset
	ldr r1, [r1]
	mov r2, #1
	add r1, r1, #0x2000
	strb r2, [r1, #0x26b]
	bl WM_Reset
_022D55C0:
	cmp r0, #2
	beq _022D55DC
	cmp r0, #3
	beq _022D560C
	cmp r0, #8
	beq _022D55FC
	b _022D560C
_022D55DC:
	mov r0, #0xd
	bl WcmSetPhase
	ldr r0, _022D5634 ; =ov00_02326C4C
	mov r1, #9
	ldr r0, [r0]
	add r0, r0, #0x2200
	strh r1, [r0, #0x80]
	b _022D5624
_022D55FC:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #4
	ldmia sp!, {r3, r4, r5, pc}
_022D560C:
	mov r0, #0xb
	bl WcmSetPhase
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #7
	ldmia sp!, {r3, r4, r5, pc}
_022D5624:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #3
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D5634: .word ov00_02326C4C
_022D5638: .word WcmWmcbCommon
_022D563C: .word WcmWmcbReset
	arm_func_end WCM_TerminateAsync

	arm_func_start WCM_GetPhase
WCM_GetPhase: ; 0x022D5640
	stmdb sp!, {r4, lr}
	bl OS_DisableInterrupts
	ldr r1, _022D566C ; =ov00_02326C4C
	mov r4, #0
	ldr r1, [r1]
	cmp r1, #0
	addne r1, r1, #0x2000
	ldrne r4, [r1, #0x260]
	bl OS_RestoreInterrupts
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D566C: .word ov00_02326C4C
	arm_func_end WCM_GetPhase

	arm_func_start WCM_UpdateOption
WCM_UpdateOption: ; 0x022D5670
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	ldr r1, _022D5704 ; =ov00_02326C4C
	mov r2, #0
	ldr r3, [r1]
	add r1, r3, #0x2000
	cmp r3, #0
	ldr r4, [r1, #0x264]
	bne _022D56A4
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022D56A4:
	tst r5, #0x8000
	beq _022D56C4
	ldr r1, _022D5708 ; =0x00003FFE
	orr r2, r2, #0xfe
	tst r5, r1
	orreq r5, r5, #0x82
	orr r2, r2, #0x3f00
	orreq r5, r5, #0xa000
_022D56C4:
	tst r5, #0x20000
	orrne r2, r2, #0x10000
	tst r5, #0x80000
	orrne r2, r2, #0x40000
	tst r5, #0x200000
	orrne r2, r2, #0x100000
	tst r5, #0x800000
	orrne r2, r2, #0x400000
	mvn r1, r2
	and r1, r4, r1
	orr r2, r5, r1
	add r1, r3, #0x2000
	str r2, [r1, #0x264]
	bl OS_RestoreInterrupts
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D5704: .word ov00_02326C4C
_022D5708: .word 0x00003FFE
	arm_func_end WCM_UpdateOption

	arm_func_start WCMi_GetSystemWork
WCMi_GetSystemWork: ; 0x022D570C
	ldr r0, _022D5718 ; =ov00_02326C4C
	ldr r0, [r0]
	bx lr
	.align 2, 0
_022D5718: .word ov00_02326C4C
	arm_func_end WCMi_GetSystemWork

	arm_func_start WcmConfigure
WcmConfigure: ; 0x022D571C
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	mov r4, r1
	bne _022D576C
	ldr r1, _022D5838 ; =ov00_02326C4C
	mov r3, #3
	ldr r0, [r1]
	mov r2, #0
	add r0, r0, #0x2000
	str r3, [r0, #0x26c]
	ldr r0, [r1]
	add r0, r0, #0x2000
	str r2, [r0, #0x270]
	ldr r0, [r1]
	add r0, r0, #0x2000
	str r2, [r0, #0x274]
	ldr r0, [r1]
	add r0, r0, #0x2000
	str r2, [r0, #0x278]
	b _022D5824
_022D576C:
	ldr r1, _022D5838 ; =ov00_02326C4C
	ldr r2, [r5]
	ldr r0, [r1]
	and r2, r2, #3
	add r0, r0, #0x2000
	str r2, [r0, #0x26c]
	ldr r3, [r5, #4]
	ldr r0, [r5, #8]
	and r2, r3, #3
	rsb r2, r2, #4
	and r2, r2, #3
	add r2, r2, #0xc
	cmp r2, r0
	ldr r0, [r1]
	bls _022D57C4
	mov r2, #0
	add r0, r0, #0x2000
	str r2, [r0, #0x270]
	ldr r0, [r1]
	add r0, r0, #0x2000
	str r2, [r0, #0x274]
	b _022D5810
_022D57C4:
	add r2, r3, #3
	bic r2, r2, #3
	add r0, r0, #0x2000
	str r2, [r0, #0x270]
	ldr r2, [r5, #4]
	ldr r0, [r1]
	and r2, r2, #3
	rsb r2, r2, #4
	ldr r3, [r5, #8]
	and r2, r2, #3
	sub r2, r3, r2
	add r0, r0, #0x2000
	str r2, [r0, #0x274]
	ldr r0, [r1]
	mov r1, #0
	add r2, r0, #0x2000
	ldr r0, [r2, #0x270]
	ldr r2, [r2, #0x274]
	bl MI_CpuFill8
_022D5810:
	ldr r0, _022D5838 ; =ov00_02326C4C
	ldr r1, [r5, #0xc]
	ldr r0, [r0]
	add r0, r0, #0x2000
	str r1, [r0, #0x278]
_022D5824:
	ldr r0, _022D5838 ; =ov00_02326C4C
	ldr r0, [r0]
	add r0, r0, #0x2000
	str r4, [r0, #0x27c]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D5838: .word ov00_02326C4C
	arm_func_end WcmConfigure

	arm_func_start WcmEditScanExParam
WcmEditScanExParam: ; 0x022D583C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, r2
	mov r4, r1
	bl WCM_UpdateOption
	ldr r2, _022D59C8 ; =ov00_02326C4C
	mov r3, #0x400
	ldr r1, [r2]
	mov r0, #0
	add ip, r1, #0x1500
	add r1, r1, #0x2000
	str ip, [r1, #0x288]
	ldr r1, [r2]
	add r1, r1, #0x2200
	strh r3, [r1, #0x8c]
	bl WcmGetNextScanChannel
	ldr r1, _022D59C8 ; =ov00_02326C4C
	mov r2, #1
	mov r2, r2, lsl r0
	ldr r0, [r1]
	mov r2, r2, asr #1
	add r0, r0, #0x2200
	strh r2, [r0, #0x8e]
	ldr r0, [r1]
	add r0, r0, #0x2200
	ldrh r0, [r0, #0x68]
	cmp r0, #0
	bne _022D58B0
	bl WM_GetDispersionScanPeriod
_022D58B0:
	ldr r2, _022D59C8 ; =ov00_02326C4C
	ldr r1, [r2]
	add r1, r1, #0x2200
	strh r0, [r1, #0x90]
	ldr r1, [r2]
	add r0, r1, #0x2000
	ldr r0, [r0, #0x264]
	and r0, r0, #0x300000
	cmp r0, #0x300000
	movne r2, #1
	moveq r2, #0
	add r0, r1, #0x2200
	strh r2, [r0, #0x98]
	cmp r5, #0
	mov r2, #6
	bne _022D590C
	ldr r1, _022D59C8 ; =ov00_02326C4C
	ldr r0, _022D59CC ; =ov00_02318158
	ldr r1, [r1]
	add r1, r1, #0x92
	add r1, r1, #0x2200
	bl MI_CpuCopy8
	b _022D5924
_022D590C:
	ldr r1, _022D59C8 ; =ov00_02326C4C
	mov r0, r5
	ldr r1, [r1]
	add r1, r1, #0x92
	add r1, r1, #0x2200
	bl MI_CpuCopy8
_022D5924:
	cmp r4, #0
	ldrne r0, _022D59D0 ; =ov00_02318160
	mov r2, #0x20
	cmpne r4, r0
	bne _022D5968
	ldr r1, _022D59C8 ; =ov00_02326C4C
	ldr r0, _022D59D0 ; =ov00_02318160
	ldr r1, [r1]
	add r1, r1, #0x29c
	add r1, r1, #0x2000
	bl MI_CpuCopy8
	ldr r0, _022D59C8 ; =ov00_02326C4C
	mov r1, #0
	ldr r0, [r0]
	add r0, r0, #0x2200
	strh r1, [r0, #0x9a]
	b _022D59B0
_022D5968:
	ldr r1, _022D59C8 ; =ov00_02326C4C
	mov r0, r4
	ldr r1, [r1]
	add r1, r1, #0x29c
	add r1, r1, #0x2000
	bl MI_CpuCopy8
	mov r1, #0
_022D5984:
	ldrb r0, [r4]
	cmp r0, #0
	beq _022D59A0
	add r1, r1, #1
	cmp r1, #0x20
	add r4, r4, #1
	blt _022D5984
_022D59A0:
	ldr r0, _022D59C8 ; =ov00_02326C4C
	ldr r0, [r0]
	add r0, r0, #0x2200
	strh r1, [r0, #0x9a]
_022D59B0:
	ldr r0, _022D59C8 ; =ov00_02326C4C
	mov r1, #0
	ldr r0, [r0]
	add r0, r0, #0x2000
	str r1, [r0, #0x284]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D59C8: .word ov00_02326C4C
_022D59CC: .word ov00_02318158
_022D59D0: .word ov00_02318160
	arm_func_end WcmEditScanExParam

	arm_func_start WcmInitOption
WcmInitOption: ; 0x022D59D4
	ldr r0, _022D59EC ; =ov00_02326C4C
	ldr r1, _022D59F0 ; =0x00AAA082
	ldr r0, [r0]
	add r0, r0, #0x2000
	str r1, [r0, #0x264]
	bx lr
	.align 2, 0
_022D59EC: .word ov00_02326C4C
_022D59F0: .word 0x00AAA082
	arm_func_end WcmInitOption

	arm_func_start WcmGetNextScanChannel
WcmGetNextScanChannel: ; 0x022D59F4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r2, _022D5A7C ; =ov00_02326C4C
	ldr lr, _022D5A80 ; =0x4EC4EC4F
	ldr r2, [r2]
	mov r1, r0
	add r2, r2, #0x2000
	ldr r7, [r2, #0x264]
	mov r6, #0
	mov r5, #1
	mov ip, #0xd
_022D5A1C:
	mov r2, r1, lsr #0x1f
	smull r3, r4, lr, r1
	add r4, r2, r4, asr #2
	smull r2, r3, ip, r4
	sub r4, r1, r2
	add r2, r4, #1
	tst r7, r5, lsl r2
	bne _022D5A4C
	add r6, r6, #1
	cmp r6, #0xd
	add r1, r1, #1
	blt _022D5A1C
_022D5A4C:
	add r3, r0, r6
	ldr r2, _022D5A80 ; =0x4EC4EC4F
	mov r0, r3, lsr #0x1f
	smull r1, ip, r2, r3
	add ip, r0, ip, asr #2
	mov r2, #0xd
	smull r0, r1, r2, ip
	sub ip, r3, r0
	add r0, ip, #1
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022D5A7C: .word ov00_02326C4C
_022D5A80: .word 0x4EC4EC4F
	arm_func_end WcmGetNextScanChannel

	arm_func_start WcmNotify
WcmNotify: ; 0x022D5A84
	stmdb sp!, {r3, r4, r5, lr}
	ldr ip, _022D5AC4 ; =ov00_02326C4C
	mov r5, r0
	ldr r0, [ip]
	mov r4, r1
	add r1, r0, #0x2200
	ldrsh r0, [r1, #0x80]
	mov ip, #0
	mov lr, r2
	strh ip, [r1, #0x80]
	str r3, [sp]
	mov r1, r5
	mov r2, r4
	mov r3, lr
	bl WcmNotifyEx
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D5AC4: .word ov00_02326C4C
	arm_func_end WcmNotify

	arm_func_start WcmNotifyEx
WcmNotifyEx: ; 0x022D5AC8
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x10
	ldr ip, _022D5B18 ; =ov00_02326C4C
	ldr ip, [ip]
	add ip, ip, #0x2000
	ldr lr, [ip, #0x27c]
	cmp lr, #0
	addeq sp, sp, #0x10
	ldmeqia sp!, {r3, pc}
	ldr lr, [sp, #0x18]
	strh r0, [sp]
	str r2, [sp, #4]
	str r3, [sp, #8]
	str lr, [sp, #0xc]
	strh r1, [sp, #2]
	ldr r1, [ip, #0x27c]
	add r0, sp, #0
	blx r1
	add sp, sp, #0x10
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D5B18: .word ov00_02326C4C
	arm_func_end WcmNotifyEx

	arm_func_start WcmSetPhase
WcmSetPhase: ; 0x022D5B1C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	ldr r1, _022D5BA8 ; =ov00_02326C4C
	mov r4, r0
	ldr r1, [r1]
	add r0, r1, #0x2000
	ldr r0, [r0, #0x260]
	cmp r0, #9
	bne _022D5B58
	cmp r5, #9
	beq _022D5B58
	add r0, r1, #0x2cc
	add r0, r0, #0x2000
	bl OS_CancelAlarm
_022D5B58:
	ldr r0, _022D5BA8 ; =ov00_02326C4C
	ldr r0, [r0]
	add r0, r0, #0x2000
	ldr r1, [r0, #0x260]
	cmp r1, #0xb
	strne r5, [r0, #0x260]
	cmp r5, #9
	bne _022D5B9C
	mov r2, #0
	ldr r0, _022D5BA8 ; =ov00_02326C4C
	str r2, [sp]
	ldr r0, [r0]
	ldr r1, _022D5BAC ; =0x022F5341
	add r0, r0, #0x2cc
	ldr r3, _022D5BB0 ; =WcmKeepAliveAlarm
	add r0, r0, #0x2000
	bl OS_SetAlarm
_022D5B9C:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D5BA8: .word ov00_02326C4C
_022D5BAC: .word 0x022F5341
_022D5BB0: .word WcmKeepAliveAlarm
	arm_func_end WcmSetPhase

	arm_func_start WCMi_ResetKeepAliveAlarm
WCMi_ResetKeepAliveAlarm: ; 0x022D5BB4
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	bl OS_DisableInterrupts
	ldr r1, _022D5C1C ; =ov00_02326C4C
	mov r4, r0
	ldr r0, [r1]
	add r0, r0, #0x2cc
	add r0, r0, #0x2000
	bl OS_CancelAlarm
	ldr r0, _022D5C1C ; =ov00_02326C4C
	ldr r1, [r0]
	add r0, r1, #0x2000
	ldr r0, [r0, #0x260]
	cmp r0, #9
	bne _022D5C0C
	add r0, r1, #0x2cc
	mov r2, #0
	ldr r1, _022D5C20 ; =0x022F5341
	ldr r3, _022D5C24 ; =WcmKeepAliveAlarm
	add r0, r0, #0x2000
	str r2, [sp]
	bl OS_SetAlarm
_022D5C0C:
	mov r0, r4
	bl OS_RestoreInterrupts
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022D5C1C: .word ov00_02326C4C
_022D5C20: .word 0x022F5341
_022D5C24: .word WcmKeepAliveAlarm
	arm_func_end WCMi_ResetKeepAliveAlarm

	arm_func_start WcmKeepAliveAlarm
WcmKeepAliveAlarm: ; 0x022D5C28
	stmdb sp!, {r3, lr}
	bl WCMi_CpsifSendNullPacket
	bl WCMi_ResetKeepAliveAlarm
	ldmia sp!, {r3, pc}
	arm_func_end WcmKeepAliveAlarm

	arm_func_start WcmCountBits
WcmCountBits: ; 0x022D5C38
	mov r1, r0
	mov r0, #0
	mov r3, #1
_022D5C44:
	clz r2, r1
	rsbs r2, r2, #0x1f
	blo _022D5C54
	b _022D5C58
_022D5C54:
	bx lr
_022D5C58:
	bic r1, r1, r3, lsl r2
	add r0, r0, #1
	b _022D5C44
	arm_func_end WcmCountBits

	arm_func_start WcmCountLeadingZero
WcmCountLeadingZero: ; 0x022D5C64
	clz r0, r0
	bx lr
	arm_func_end WcmCountLeadingZero

	arm_func_start WcmWmReset
WcmWmReset: ; 0x022D5C6C
	stmdb sp!, {r3, lr}
	ldr r0, _022D5CC0 ; =ov00_02326C4C
	ldr r0, [r0]
	add r1, r0, #0x2000
	ldrb r0, [r1, #0x26b]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r2, #1
	ldr r0, _022D5CC4 ; =WcmWmcbReset
	strb r2, [r1, #0x26b]
	bl WM_Reset
	cmp r0, #2
	ldmeqia sp!, {r3, pc}
	mov r0, #0xb
	bl WcmSetPhase
	mov r1, #0
	mov r2, r1
	mov r0, #7
	mov r3, #0x610
	bl WcmNotify
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D5CC0: .word ov00_02326C4C
_022D5CC4: .word WcmWmcbReset
	arm_func_end WcmWmReset

	arm_func_start WcmWmcbIndication
WcmWmcbIndication: ; 0x022D5CC8
	stmdb sp!, {r3, lr}
	ldrh r1, [r0, #2]
	cmp r1, #8
	ldreqh r1, [r0, #4]
	cmpeq r1, #0x16
	ldreqh r0, [r0, #6]
	cmpeq r0, #0x25
	ldmneia sp!, {r3, pc}
	ldr r0, _022D5D3C ; =ov00_02326C4C
	ldr r0, [r0]
	add r0, r0, #0x2000
	ldr r0, [r0, #0x260]
	sub r0, r0, #8
	cmp r0, #4
	addls pc, pc, r0, lsl #2
	ldmia sp!, {r3, pc}
_022D5D08: ; jump table
	b _022D5D1C ; case 0
	b _022D5D28 ; case 1
	b _022D5D30 ; case 2
	ldmia sp!, {r3, pc} ; case 3
	b _022D5D28 ; case 4
_022D5D1C:
	mov r0, #0xc
	bl WcmSetPhase
	ldmia sp!, {r3, pc}
_022D5D28:
	bl WcmWmReset
	ldmia sp!, {r3, pc}
_022D5D30:
	mov r0, #0xc
	bl WcmSetPhase
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D5D3C: .word ov00_02326C4C
	arm_func_end WcmWmcbIndication

	arm_func_start WcmWmcbCommon
WcmWmcbCommon: ; 0x022D5D40
	stmdb sp!, {r3, lr}
	ldrh r1, [r0, #2]
	mov r2, #0x14
	cmp r1, #4
	addls pc, pc, r1, lsl #2
	b _022D5FA0
_022D5D58: ; jump table
	b _022D5D6C ; case 0
	b _022D5F68 ; case 1
	b _022D5FA0 ; case 2
	b _022D5FA0 ; case 3
	b _022D5FA0 ; case 4
_022D5D6C:
	ldrh r0, [r0]
	cmp r0, #0x19
	bgt _022D5DA4
	bge _022D5E68
	cmp r0, #6
	addls pc, pc, r0, lsl #2
	b _022D5EE0
_022D5D88: ; jump table
	b _022D5EE0 ; case 0
	b _022D5EE0 ; case 1
	b _022D5EE0 ; case 2
	b _022D5DC0 ; case 3
	b _022D5DD0 ; case 4
	b _022D5E24 ; case 5
	b _022D5E44 ; case 6
_022D5DA4:
	cmp r0, #0x1d
	bgt _022D5DB4
	beq _022D5E54
	b _022D5EE0
_022D5DB4:
	cmp r0, #0x27
	beq _022D5E90
	b _022D5EE0
_022D5DC0:
	ldr r0, _022D5FD8 ; =WcmWmcbCommon
	bl WM_PowerOn
	mov r2, r0
	b _022D5EE0
_022D5DD0:
	bl WM_Finish
	cmp r0, #0
	beq _022D5DE4
	cmp r0, #4
	b _022D5E04
_022D5DE4:
	mov r0, #1
	bl WcmSetPhase
	mov r0, #0
	ldr r3, _022D5FDC ; =0x00000663
	mov r1, r0
	mov r2, r0
	bl WcmNotify
	ldmia sp!, {r3, pc}
_022D5E04:
	mov r0, #0xb
	bl WcmSetPhase
	mov r1, #0
	ldr r3, _022D5FE0 ; =0x0000066C
	mov r2, r1
	mov r0, #7
	bl WcmNotify
	ldmia sp!, {r3, pc}
_022D5E24:
	mov r0, #3
	bl WcmSetPhase
	mov r0, #0
	ldr r3, _022D5FE4 ; =0x00000673
	mov r1, r0
	mov r2, r0
	bl WcmNotify
	ldmia sp!, {r3, pc}
_022D5E44:
	ldr r0, _022D5FD8 ; =WcmWmcbCommon
	bl WM_Disable
	mov r2, r0
	b _022D5EE0
_022D5E54:
	ldr r0, _022D5FD8 ; =WcmWmcbCommon
	mov r1, #0
	bl WM_SetBeaconIndication
	mov r2, r0
	b _022D5EE0
_022D5E68:
	ldr r1, _022D5FE8 ; =ov00_02326C4C
	ldr r0, _022D5FD8 ; =WcmWmcbCommon
	ldr r3, [r1]
	add r2, r3, #0x2000
	ldrb r1, [r2, #0x250]
	ldrb r2, [r2, #0x251]
	add r3, r3, #0x2200
	bl WM_SetWEPKeyEx
	mov r2, r0
	b _022D5EE0
_022D5E90:
	ldr r0, _022D5FE8 ; =ov00_02326C4C
	ldr r2, [r0]
	add r0, r2, #0x2000
	ldr r1, [r0, #0x264]
	and r0, r1, #0xc0000
	cmp r0, #0xc0000
	moveq r0, #1
	movne r0, #0
	mov r0, r0, lsl #0x10
	mov ip, r0, lsr #0x10
	and r1, r1, #0x30000
	cmp r1, #0x30000
	movne r3, #1
	add r1, r2, #0x2140
	ldr r0, _022D5FEC ; =WcmWmcbConnect
	moveq r3, #0
	mov r2, #0
	str ip, [sp]
	bl WM_StartConnectEx
	mov r2, r0
_022D5EE0:
	cmp r2, #2
	ldmeqia sp!, {r3, pc}
	cmp r2, #3
	beq _022D5F30
	cmp r2, #8
	bne _022D5F30
	mov r0, #0xc
	bl WcmSetPhase
	ldr r0, _022D5FE8 ; =ov00_02326C4C
	mov r2, #0
	ldr r1, [r0]
	add r0, r1, #0x2200
	ldrsh r0, [r0, #0x80]
	cmp r0, #5
	addeq r1, r1, #0x2140
	mov r0, #1
	movne r1, #0
	rsb r3, r0, #0x6b0
	bl WcmNotify
	ldmia sp!, {r3, pc}
_022D5F30:
	mov r0, #0xb
	bl WcmSetPhase
	ldr r0, _022D5FE8 ; =ov00_02326C4C
	ldr r3, _022D5FF0 ; =0x000006B8
	ldr r1, [r0]
	mov r2, #0
	add r0, r1, #0x2200
	ldrsh r0, [r0, #0x80]
	cmp r0, #5
	addeq r1, r1, #0x2140
	movne r1, #0
	mov r0, #7
	bl WcmNotify
	ldmia sp!, {r3, pc}
_022D5F68:
	mov r0, #0xc
	bl WcmSetPhase
	ldr r0, _022D5FE8 ; =ov00_02326C4C
	ldr r3, _022D5FF4 ; =0x000006DE
	ldr r1, [r0]
	mov r2, #0
	add r0, r1, #0x2200
	ldrsh r0, [r0, #0x80]
	cmp r0, #5
	addeq r1, r1, #0x2140
	movne r1, #0
	mov r0, #1
	bl WcmNotify
	ldmia sp!, {r3, pc}
_022D5FA0:
	mov r0, #0xb
	bl WcmSetPhase
	ldr r0, _022D5FE8 ; =ov00_02326C4C
	ldr r3, _022D5FF8 ; =0x000006E8
	ldr r1, [r0]
	mov r2, #0
	add r0, r1, #0x2200
	ldrsh r0, [r0, #0x80]
	cmp r0, #5
	addeq r1, r1, #0x2140
	movne r1, #0
	mov r0, #7
	bl WcmNotify
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D5FD8: .word WcmWmcbCommon
_022D5FDC: .word 0x00000663
_022D5FE0: .word 0x0000066C
_022D5FE4: .word 0x00000673
_022D5FE8: .word ov00_02326C4C
_022D5FEC: .word WcmWmcbConnect
_022D5FF0: .word 0x000006B8
_022D5FF4: .word 0x000006DE
_022D5FF8: .word 0x000006E8
	arm_func_end WcmWmcbCommon

	arm_func_start WcmWmcbScanEx
WcmWmcbScanEx: ; 0x022D5FFC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #4
	mov r5, r0
	ldrh r0, [r5, #2]
	mov r4, #0x14
	cmp r0, #4
	addls pc, pc, r0, lsl #2
	b _022D6294
_022D601C: ; jump table
	b _022D6030 ; case 0
	b _022D6288 ; case 1
	b _022D6294 ; case 2
	b _022D6294 ; case 3
	b _022D6294 ; case 4
_022D6030:
	ldr r0, _022D62B8 ; =ov00_02326C4C
	ldr r0, [r0]
	add r0, r0, #0x2000
	ldr r0, [r0, #0x260]
	cmp r0, #5
	bne _022D6064
	mov r0, #6
	bl WcmSetPhase
	mov r0, #0
	ldr r3, _022D62BC ; =0x00000704
	mov r1, r0
	mov r2, r0
	bl WcmNotify
_022D6064:
	ldr r1, _022D62B8 ; =ov00_02326C4C
	ldr r2, [r1]
	add r0, r2, #0x2000
	ldr r0, [r0, #0x260]
	cmp r0, #6
	beq _022D6090
	cmp r0, #7
	beq _022D6208
	cmp r0, #0xd
	beq _022D6218
	b _022D6224
_022D6090:
	add r0, r2, #0x2200
	mov r2, #7
	strh r2, [r0, #0x80]
	ldrh r0, [r5, #8]
	cmp r0, #5
	bne _022D611C
	ldr r0, [r1]
	add r1, r0, #0x2200
	add r0, r0, #0x2000
	ldrh r1, [r1, #0x8c]
	ldr r0, [r0, #0x288]
	bl DC_InvalidateRange
	ldrh r0, [r5, #0xe]
	mov r4, #0
	cmp r0, #0
	ble _022D611C
	ldr r8, _022D62C0 ; =0x0000071A
	mov r7, #7
	mov r6, r4
_022D60DC:
	add r0, r5, r4, lsl #1
	add r2, r5, r4, lsl #2
	ldrh r1, [r0, #0x50]
	ldr r0, [r2, #0x10]
	bl WCMi_EntryApList
	str r8, [sp]
	add r0, r5, r4, lsl #2
	ldr r2, [r0, #0x10]
	mov r0, r7
	mov r1, r6
	mov r3, r5
	bl WcmNotifyEx
	ldrh r0, [r5, #0xe]
	add r4, r4, #1
	cmp r4, r0
	blt _022D60DC
_022D611C:
	ldr r0, _022D62B8 ; =ov00_02326C4C
	ldr r0, [r0]
	add r0, r0, #0x2000
	ldr r1, [r0, #0x264]
	and r0, r1, #0xc00000
	cmp r0, #0xc00000
	bne _022D6188
	ldr r0, _022D62C4 ; =0x00003FFE
	and r0, r1, r0
	bl WcmCountBits
	movs r1, r0
	beq _022D6188
	ldr r0, _022D62B8 ; =ov00_02326C4C
	ldr r0, [r0]
	add r0, r0, #0x2000
	ldr r6, [r0, #0x284]
	mov r0, r6
	bl _u32_div_f
	cmp r1, #0
	bne _022D6188
	ldr r4, _022D62C8 ; =0x00000728
	mov r1, #0
	mov r2, r6
	mov r3, r1
	mov r0, #8
	str r4, [sp]
	bl WcmNotifyEx
_022D6188:
	ldrh r0, [r5, #0xa]
	bl WcmCountLeadingZero
	rsb r0, r0, #0x20
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl WcmGetNextScanChannel
	ldr r1, _022D62B8 ; =ov00_02326C4C
	mov r2, #1
	mov r2, r2, lsl r0
	ldr r0, [r1]
	mov r2, r2, asr #1
	add r0, r0, #0x2200
	strh r2, [r0, #0x8e]
	ldr r0, [r1]
	add r1, r0, #0x2200
	add r0, r0, #0x2000
	ldrh r1, [r1, #0x8c]
	ldr r0, [r0, #0x288]
	bl DC_InvalidateRange
	ldr r2, _022D62B8 ; =ov00_02326C4C
	ldr r0, _022D62CC ; =WcmWmcbScanEx
	ldr r1, [r2]
	add r1, r1, #0x2000
	ldr r3, [r1, #0x284]
	add r3, r3, #1
	str r3, [r1, #0x284]
	ldr r1, [r2]
	add r1, r1, #0x288
	add r1, r1, #0x2000
	bl WM_StartScanEx
	mov r4, r0
	b _022D6224
_022D6208:
	ldr r0, _022D62D0 ; =WcmWmcbEndScan
	bl WM_EndScan
	mov r4, r0
	b _022D6224
_022D6218:
	bl WcmWmReset
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022D6224:
	cmp r4, #2
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	cmp r4, #3
	beq _022D6264
	cmp r4, #8
	bne _022D6264
	mov r0, #0xc
	bl WcmSetPhase
	mov r1, #0
	ldr r3, _022D62D4 ; =0x00000753
	mov r2, r1
	mov r0, #1
	bl WcmNotify
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022D6264:
	mov r0, #0xb
	bl WcmSetPhase
	mov r1, #0
	ldr r3, _022D62D8 ; =0x0000075C
	mov r2, r1
	mov r0, #7
	bl WcmNotify
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022D6288:
	bl WcmWmReset
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022D6294:
	mov r0, #0xb
	bl WcmSetPhase
	mov r1, #0
	ldr r3, _022D62DC ; =0x0000076D
	mov r2, r1
	mov r0, #7
	bl WcmNotify
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022D62B8: .word ov00_02326C4C
_022D62BC: .word 0x00000704
_022D62C0: .word 0x0000071A
_022D62C4: .word 0x00003FFE
_022D62C8: .word 0x00000728
_022D62CC: .word WcmWmcbScanEx
_022D62D0: .word WcmWmcbEndScan
_022D62D4: .word 0x00000753
_022D62D8: .word 0x0000075C
_022D62DC: .word 0x0000076D
	arm_func_end WcmWmcbScanEx

	arm_func_start WcmWmcbEndScan
WcmWmcbEndScan: ; 0x022D62E0
	stmdb sp!, {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #4
	addls pc, pc, r0, lsl #2
	b _022D6330
_022D62F4: ; jump table
	b _022D6308 ; case 0
	b _022D6328 ; case 1
	b _022D6330 ; case 2
	b _022D6330 ; case 3
	b _022D6330 ; case 4
_022D6308:
	mov r0, #3
	bl WcmSetPhase
	mov r0, #0
	ldr r3, _022D6350 ; =0x00000783
	mov r1, r0
	mov r2, r0
	bl WcmNotify
	ldmia sp!, {r3, pc}
_022D6328:
	bl WcmWmReset
	ldmia sp!, {r3, pc}
_022D6330:
	mov r0, #0xb
	bl WcmSetPhase
	mov r1, #0
	ldr r3, _022D6354 ; =0x00000793
	mov r2, r1
	mov r0, #7
	bl WcmNotify
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D6350: .word 0x00000783
_022D6354: .word 0x00000793
	arm_func_end WcmWmcbEndScan

	arm_func_start WcmWmcbConnect
WcmWmcbConnect: ; 0x022D6358
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldrh r0, [r4, #2]
	cmp r0, #0xc
	addls pc, pc, r0, lsl #2
	b _022D6578
_022D6370: ; jump table
	b _022D63A4 ; case 0
	b _022D6554 ; case 1
	b _022D6578 ; case 2
	b _022D6578 ; case 3
	b _022D6578 ; case 4
	b _022D6578 ; case 5
	b _022D6568 ; case 6
	b _022D6578 ; case 7
	b _022D6578 ; case 8
	b _022D6578 ; case 9
	b _022D6578 ; case 10
	b _022D6568 ; case 11
	b _022D6568 ; case 12
_022D63A4:
	ldrh r0, [r4, #8]
	cmp r0, #9
	bgt _022D63E4
	cmp r0, #0
	addge pc, pc, r0, lsl #2
	b _022D652C
_022D63BC: ; jump table
	b _022D652C ; case 0
	b _022D652C ; case 1
	b _022D652C ; case 2
	b _022D652C ; case 3
	b _022D652C ; case 4
	b _022D652C ; case 5
	ldmia sp!, {r4, pc} ; case 6
	b _022D6460 ; case 7
	b _022D63F0 ; case 8
	b _022D63F0 ; case 9
_022D63E4:
	cmp r0, #0x1a
	ldmeqia sp!, {r4, pc}
	b _022D652C
_022D63F0:
	ldr r1, _022D65A0 ; =ov00_02326C4C
	ldr r2, [r1]
	add r0, r2, #0x2000
	ldr r0, [r0, #0x260]
	sub r0, r0, #8
	cmp r0, #4
	addls pc, pc, r0, lsl #2
	ldmia sp!, {r4, pc}
_022D6410: ; jump table
	b _022D6430 ; case 0
	b _022D643C ; case 1
	b _022D6424 ; case 2
	ldmia sp!, {r4, pc} ; case 3
	b _022D6458 ; case 4
_022D6424:
	add r0, r2, #0x2200
	mov r1, #0
	strh r1, [r0, #0x82]
_022D6430:
	mov r0, #0xc
	bl WcmSetPhase
	ldmia sp!, {r4, pc}
_022D643C:
	add r0, r2, #0x2200
	mov r2, #0
	strh r2, [r0, #0x82]
	ldr r0, [r1]
	mov r1, #6
	add r0, r0, #0x2200
	strh r1, [r0, #0x80]
_022D6458:
	bl WcmWmReset
	ldmia sp!, {r4, pc}
_022D6460:
	ldr r1, _022D65A0 ; =ov00_02326C4C
	ldr r3, [r1]
	add r0, r3, #0x2000
	ldr r0, [r0, #0x260]
	cmp r0, #0xc
	bne _022D6488
	mov r0, #8
	bl WcmSetPhase
	bl WcmWmReset
	ldmia sp!, {r4, pc}
_022D6488:
	ldrh r2, [r4, #0xa]
	cmp r2, #1
	blo _022D6524
	ldr r0, _022D65A4 ; =0x000007D7
	cmp r2, r0
	bhi _022D6524
	add r0, r3, #0x2200
	strh r2, [r0, #0x82]
	ldr r1, [r1]
	ldr r0, _022D65A8 ; =WcmWmcbStartDCF
	add r1, r1, #0x1500
	mov r2, #0x620
	bl WM_StartDCF
	cmp r0, #2
	ldmeqia sp!, {r4, pc}
	cmp r0, #3
	beq _022D64FC
	cmp r0, #8
	bne _022D64FC
	mov r0, #0xc
	bl WcmSetPhase
	ldr r0, _022D65A0 ; =ov00_02326C4C
	ldr r3, _022D65AC ; =0x000007ED
	ldr r1, [r0]
	mov r0, #1
	add r1, r1, #0x2140
	mov r2, #0
	bl WcmNotify
	ldmia sp!, {r4, pc}
_022D64FC:
	mov r0, #0xb
	bl WcmSetPhase
	ldr r0, _022D65A0 ; =ov00_02326C4C
	ldr r3, _022D65B0 ; =0x000007F6
	ldr r1, [r0]
	mov r0, #7
	add r1, r1, #0x2140
	mov r2, #0
	bl WcmNotify
	ldmia sp!, {r4, pc}
_022D6524:
	bl WcmWmReset
	ldmia sp!, {r4, pc}
_022D652C:
	mov r0, #0xb
	bl WcmSetPhase
	ldr r0, _022D65A0 ; =ov00_02326C4C
	ldrh r2, [r4, #8]
	ldr r0, [r0]
	ldr r3, _022D65B4 ; =0x00000804
	add r1, r0, #0x2140
	mov r0, #7
	bl WcmNotify
	ldmia sp!, {r4, pc}
_022D6554:
	ldr r0, _022D65A0 ; =ov00_02326C4C
	ldrh r1, [r4, #0xe]
	ldr r0, [r0]
	add r0, r0, #0x2200
	strh r1, [r0, #0xf8]
_022D6568:
	mov r0, #8
	bl WcmSetPhase
	bl WcmWmReset
	ldmia sp!, {r4, pc}
_022D6578:
	mov r0, #0xb
	bl WcmSetPhase
	ldr r0, _022D65A0 ; =ov00_02326C4C
	ldr r3, _022D65B8 ; =0x0000081B
	ldr r1, [r0]
	mov r0, #7
	add r1, r1, #0x2140
	mov r2, #0
	bl WcmNotify
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D65A0: .word ov00_02326C4C
_022D65A4: .word 0x000007D7
_022D65A8: .word WcmWmcbStartDCF
_022D65AC: .word 0x000007ED
_022D65B0: .word 0x000007F6
_022D65B4: .word 0x00000804
_022D65B8: .word 0x0000081B
	arm_func_end WcmWmcbConnect

	arm_func_start WcmWmcbDisconnect
WcmWmcbDisconnect: ; 0x022D65BC
	stmdb sp!, {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #4
	addls pc, pc, r0, lsl #2
	b _022D6650
_022D65D0: ; jump table
	b _022D65E4 ; case 0
	b _022D6640 ; case 1
	b _022D6650 ; case 2
	b _022D6640 ; case 3
	b _022D6650 ; case 4
_022D65E4:
	ldr r0, _022D6678 ; =ov00_02326C4C
	ldr r1, [r0]
	add r0, r1, #0x2000
	ldr r0, [r0, #0x260]
	cmp r0, #0xc
	bne _022D660C
	mov r0, #0xa
	bl WcmSetPhase
	bl WcmWmReset
	ldmia sp!, {r3, pc}
_022D660C:
	add r1, r1, #0x2200
	mov r2, #0
	mov r0, #3
	strh r2, [r1, #0x82]
	bl WcmSetPhase
	ldr r1, _022D6678 ; =ov00_02326C4C
	mov r0, #0
	ldr r1, [r1]
	ldr r3, _022D667C ; =0x0000083D
	mov r2, r0
	add r1, r1, #0x2140
	bl WcmNotify
	ldmia sp!, {r3, pc}
_022D6640:
	mov r0, #0xa
	bl WcmSetPhase
	bl WcmWmReset
	ldmia sp!, {r3, pc}
_022D6650:
	mov r0, #0xb
	bl WcmSetPhase
	ldr r0, _022D6678 ; =ov00_02326C4C
	ldr r3, _022D6680 ; =0x0000084F
	ldr r1, [r0]
	mov r0, #7
	add r1, r1, #0x2140
	mov r2, #0
	bl WcmNotify
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D6678: .word ov00_02326C4C
_022D667C: .word 0x0000083D
_022D6680: .word 0x0000084F
	arm_func_end WcmWmcbDisconnect

	arm_func_start WcmWmcbStartDCF
WcmWmcbStartDCF: ; 0x022D6684
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldrh r0, [r4, #2]
	cmp r0, #0
	beq _022D66A0
	cmp r0, #4
	b _022D675C
_022D66A0:
	ldrh r0, [r4, #4]
	cmp r0, #0xe
	beq _022D66B8
	cmp r0, #0xf
	beq _022D6708
	b _022D6734
_022D66B8:
	ldr r0, _022D6784 ; =ov00_02326C4C
	ldr r0, [r0]
	add r0, r0, #0x2000
	ldr r0, [r0, #0x260]
	cmp r0, #0xc
	bne _022D66E0
	mov r0, #8
	bl WcmSetPhase
	bl WcmWmReset
	ldmia sp!, {r4, pc}
_022D66E0:
	mov r0, #9
	bl WcmSetPhase
	ldr r1, _022D6784 ; =ov00_02326C4C
	mov r0, #0
	ldr r1, [r1]
	ldr r3, _022D6788 ; =0x00000872
	mov r2, r0
	add r1, r1, #0x2140
	bl WcmNotify
	ldmia sp!, {r4, pc}
_022D6708:
	ldr r0, [r4, #8]
	ldrh r0, [r0, #0xe]
	mov r0, r0, asr #8
	and r0, r0, #0xff
	bl WCMi_ShelterRssi
	ldr r0, [r4, #8]
	mov r1, #0x620
	bl DC_InvalidateRange
	ldr r0, [r4, #8]
	bl WCMi_CpsifRecvCallback
	ldmia sp!, {r4, pc}
_022D6734:
	mov r0, #0xb
	bl WcmSetPhase
	ldr r0, _022D6784 ; =ov00_02326C4C
	ldrh r2, [r4, #4]
	ldr r0, [r0]
	ldr r3, _022D678C ; =0x00000881
	add r1, r0, #0x2140
	mov r0, #7
	bl WcmNotify
	ldmia sp!, {r4, pc}
_022D675C:
	mov r0, #0xb
	bl WcmSetPhase
	ldr r0, _022D6784 ; =ov00_02326C4C
	ldr r3, _022D6790 ; =0x0000088C
	ldr r1, [r0]
	mov r0, #7
	add r1, r1, #0x2140
	mov r2, #0
	bl WcmNotify
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D6784: .word ov00_02326C4C
_022D6788: .word 0x00000872
_022D678C: .word 0x00000881
_022D6790: .word 0x0000088C
	arm_func_end WcmWmcbStartDCF

	arm_func_start WcmWmcbEndDCF
WcmWmcbEndDCF: ; 0x022D6794
	stmdb sp!, {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #4
	addls pc, pc, r0, lsl #2
	b _022D6878
_022D67A8: ; jump table
	b _022D67BC ; case 0
	b _022D6868 ; case 1
	b _022D6878 ; case 2
	b _022D6868 ; case 3
	b _022D6878 ; case 4
_022D67BC:
	ldr r0, _022D68A0 ; =ov00_02326C4C
	ldr r0, [r0]
	add r0, r0, #0x2000
	ldr r0, [r0, #0x260]
	cmp r0, #0xc
	bne _022D67E4
	mov r0, #0xa
	bl WcmSetPhase
	bl WcmWmReset
	ldmia sp!, {r3, pc}
_022D67E4:
	ldr r0, _022D68A4 ; =WcmWmcbDisconnect
	mov r1, #0
	bl WM_Disconnect
	cmp r0, #2
	ldmeqia sp!, {r3, pc}
	cmp r0, #3
	beq _022D6830
	cmp r0, #8
	bne _022D6840
	mov r0, #0xc
	bl WcmSetPhase
	ldr r0, _022D68A0 ; =ov00_02326C4C
	ldr r3, _022D68A8 ; =0x000008B4
	ldr r1, [r0]
	mov r0, #1
	add r1, r1, #0x2140
	mov r2, #0
	bl WcmNotify
	ldmia sp!, {r3, pc}
_022D6830:
	mov r0, #0xa
	bl WcmSetPhase
	bl WcmWmReset
	ldmia sp!, {r3, pc}
_022D6840:
	mov r0, #0xb
	bl WcmSetPhase
	ldr r1, _022D68A0 ; =ov00_02326C4C
	mov r0, #7
	ldr r1, [r1]
	mov r2, #0
	add r1, r1, #0x2140
	mov r3, #0x8c0
	bl WcmNotify
	ldmia sp!, {r3, pc}
_022D6868:
	mov r0, #0xa
	bl WcmSetPhase
	bl WcmWmReset
	ldmia sp!, {r3, pc}
_022D6878:
	mov r0, #0xb
	bl WcmSetPhase
	ldr r0, _022D68A0 ; =ov00_02326C4C
	ldr r3, _022D68AC ; =0x000008D3
	ldr r1, [r0]
	mov r0, #7
	add r1, r1, #0x2140
	mov r2, #0
	bl WcmNotify
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D68A0: .word ov00_02326C4C
_022D68A4: .word WcmWmcbDisconnect
_022D68A8: .word 0x000008B4
_022D68AC: .word 0x000008D3
	arm_func_end WcmWmcbEndDCF

	arm_func_start WcmWmcbReset
WcmWmcbReset: ; 0x022D68B0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldrh r0, [r0, #2]
	cmp r0, #0
	bne _022D6B88
	ldr r2, _022D6BAC ; =ov00_02326C4C
	mov r0, #0
	ldr r1, [r2]
	add r1, r1, #0x2000
	strb r0, [r1, #0x26b]
	ldr r1, [r2]
	add r1, r1, #0x2200
	strh r0, [r1, #0x82]
	ldr r3, [r2]
	add r1, r3, #0x2000
	ldr r1, [r1, #0x260]
	cmp r1, #0xd
	addls pc, pc, r1, lsl #2
	b _022D6B58
_022D68FC: ; jump table
	b _022D6B58 ; case 0
	b _022D6B58 ; case 1
	b _022D6B58 ; case 2
	b _022D6B58 ; case 3
	b _022D6B58 ; case 4
	b _022D6934 ; case 5
	b _022D6934 ; case 6
	b _022D6958 ; case 7
	b _022D697C ; case 8
	b _022D6A94 ; case 9
	b _022D6AC0 ; case 10
	b _022D6B58 ; case 11
	b _022D6A94 ; case 12
	b _022D6AEC ; case 13
_022D6934:
	mov r0, #3
	bl WcmSetPhase
	mov r1, #0
	ldr r3, _022D6BB0 ; =0x000008F5
	mov r2, r1
	mov r0, #1
	bl WcmNotify
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_022D6958:
	mov r0, #3
	bl WcmSetPhase
	mov r0, #0
	ldr r3, _022D6BB4 ; =0x000008FB
	mov r1, r0
	mov r2, r0
	bl WcmNotify
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_022D697C:
	add r1, r3, #0x2200
	ldrh r4, [r1, #0xf8]
	strh r0, [r1, #0xf8]
	cmp r4, #0x12
	bne _022D6A68
	ldr r1, [r2]
	add r1, r1, #0x2100
	ldrh r3, [r1, #0x70]
	and ip, r3, #0x24
	cmp ip, #0x24
	beq _022D6A68
	orr r3, r3, #0x24
	strh r3, [r1, #0x70]
	ldr lr, [r2]
	add r1, lr, #0x2000
	ldr r2, [r1, #0x264]
	and r1, r2, #0xc0000
	cmp r1, #0xc0000
	moveq r0, #1
	and r1, r2, #0x30000
	cmp r1, #0x30000
	mov r0, r0, lsl #0x10
	mov ip, r0, lsr #0x10
	movne r3, #1
	ldr r0, _022D6BB8 ; =WcmWmcbConnect
	moveq r3, #0
	add r1, lr, #0x2140
	mov r2, #0
	str ip, [sp]
	bl WM_StartConnectEx
	cmp r0, #2
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	cmp r0, #3
	beq _022D6A3C
	cmp r0, #8
	bne _022D6A3C
	mov r0, #0xc
	bl WcmSetPhase
	ldr r0, _022D6BAC ; =ov00_02326C4C
	ldr r3, _022D6BBC ; =0x0000091C
	ldr r0, [r0]
	mov r2, r4
	add r1, r0, #0x2140
	mov r0, #1
	bl WcmNotify
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_022D6A3C:
	mov r0, #0xb
	bl WcmSetPhase
	ldr r0, _022D6BAC ; =ov00_02326C4C
	ldr r3, _022D6BC0 ; =0x00000925
	ldr r0, [r0]
	mov r2, r4
	add r1, r0, #0x2140
	mov r0, #7
	bl WcmNotify
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_022D6A68:
	mov r0, #3
	bl WcmSetPhase
	ldr r0, _022D6BAC ; =ov00_02326C4C
	ldr r3, _022D6BC4 ; =0x0000092D
	ldr r0, [r0]
	mov r2, r4
	add r1, r0, #0x2140
	mov r0, #1
	bl WcmNotify
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_022D6A94:
	mov r0, #3
	bl WcmSetPhase
	ldr r0, _022D6BAC ; =ov00_02326C4C
	ldr r3, _022D6BC8 ; =0x00000935
	ldr r1, [r0]
	mov r0, #0
	add r1, r1, #0x2140
	mov r2, #1
	bl WcmNotify
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_022D6AC0:
	mov r0, #3
	bl WcmSetPhase
	ldr r1, _022D6BAC ; =ov00_02326C4C
	mov r0, #0
	ldr r1, [r1]
	ldr r3, _022D6BCC ; =0x0000093C
	mov r2, r0
	add r1, r1, #0x2140
	bl WcmNotify
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_022D6AEC:
	ldr r0, _022D6BD0 ; =WcmWmcbCommon
	bl WM_PowerOff
	cmp r0, #2
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	cmp r0, #3
	beq _022D6B34
	cmp r0, #8
	bne _022D6B34
	mov r0, #0xc
	bl WcmSetPhase
	mov r1, #0
	ldr r3, _022D6BD4 ; =0x0000094A
	mov r2, r1
	mov r0, #1
	bl WcmNotify
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_022D6B34:
	mov r0, #0xb
	bl WcmSetPhase
	mov r1, #0
	ldr r3, _022D6BD8 ; =0x00000953
	mov r2, r1
	mov r0, #7
	bl WcmNotify
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_022D6B58:
	mov r0, #0xb
	bl WcmSetPhase
	ldr r1, _022D6BAC ; =ov00_02326C4C
	mov r0, #7
	ldr r1, [r1]
	rsb r3, r0, #0x960
	add r1, r1, #0x2000
	ldr r2, [r1, #0x260]
	mov r1, #0
	bl WcmNotify
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
_022D6B88:
	mov r0, #0xb
	bl WcmSetPhase
	mov r1, #0
	mov r2, r1
	mov r0, #7
	mov r3, #0x960
	bl WcmNotify
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022D6BAC: .word ov00_02326C4C
_022D6BB0: .word 0x000008F5
_022D6BB4: .word 0x000008FB
_022D6BB8: .word WcmWmcbConnect
_022D6BBC: .word 0x0000091C
_022D6BC0: .word 0x00000925
_022D6BC4: .word 0x0000092D
_022D6BC8: .word 0x00000935
_022D6BCC: .word 0x0000093C
_022D6BD0: .word WcmWmcbCommon
_022D6BD4: .word 0x0000094A
_022D6BD8: .word 0x00000953
	arm_func_end WcmWmcbReset

