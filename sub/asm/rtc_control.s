	.include "asm/macros.inc"
	.include "asm/include/rtc_control.inc"

	.text

	arm_func_start RTC_Init
RTC_Init: ; 0x027F5CC4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0xc
	ldr r1, _027F5F00 ; =_027F8E28
	mov r8, r0
	ldrh r0, [r1]
	cmp r0, #0
	bne _027F5EF4
	mov r2, #1
	strh r2, [r1]
	add r0, sp, #8
	str r2, [r1, #0x1d8]
	bl RTC_ReadStatus1
	add r0, sp, #0xa
	bl RTC_ReadStatus2
	ldrh r0, [sp, #8]
	mov r1, r0, lsl #0x18
	movs r1, r1, lsr #0x1f
	bne _027F5D28
	mov r0, r0, lsl #0x19
	movs r0, r0, lsr #0x1f
	bne _027F5D28
	ldrh r0, [sp, #0xa]
	mov r0, r0, lsl #0x18
	movs r0, r0, lsr #0x1f
	beq _027F5D40
_027F5D28:
	ldrh r1, [sp, #8]
	add r0, sp, #8
	bic r1, r1, #1
	orr r1, r1, #1
	strh r1, [sp, #8]
	bl RTC_WriteStatus1
_027F5D40:
	ldrh r0, [sp, #8]
	mov r1, r0, lsl #0x1b
	movs r1, r1, lsr #0x1f
	bne _027F5D5C
	mov r0, r0, lsl #0x1a
	movs r0, r0, lsr #0x1f
	beq _027F5D7C
_027F5D5C:
	ldrh r1, [sp, #0xa]
	add r0, sp, #0xa
	bic r1, r1, #0xf
	strh r1, [sp, #0xa]
	ldrh r1, [sp, #0xa]
	bic r1, r1, #0x40
	strh r1, [sp, #0xa]
	bl RTC_WriteStatus2
_027F5D7C:
	ldr r0, _027F5F04 ; =0x027FFDE8
	bl RTC_ReadDateTime
	ldr r0, _027F5F04 ; =0x027FFDE8
	ldr r0, [r0]
	mov r0, r0, lsl #0xa
	mov r0, r0, lsr #0x1a
	bl RtcBCD2HEX
	ldr r1, _027F5F04 ; =0x027FFDE8
	mov r5, r0
	ldr r0, [r1]
	mov r0, r0, lsl #0x13
	mov r0, r0, lsr #0x1b
	bl RtcBCD2HEX
	ldr r1, _027F5F04 ; =0x027FFDE8
	mov r6, r0
	ldr r0, [r1]
	mov r0, r0, lsl #0x18
	mov r0, r0, lsr #0x18
	bl RtcBCD2HEX
	sub r1, r6, #1
	cmp r1, #1
	add r7, r0, #0x7d0
	subls r7, r7, #1
	mov r0, r7
	mov r1, #0x190
	addls r6, r6, #0xc
	bl _u32_div_f
	mov r4, r0
	mov r0, r7
	mov r1, #0x64
	bl _u32_div_f
	mov r1, #0xd
	mul r1, r6, r1
	mov r6, r0
	add r0, r1, #8
	mov r1, #5
	bl _u32_div_f
	add r1, r7, r7, lsr #2
	sub r1, r1, r6
	add r1, r4, r1
	add r0, r1, r0
	add r0, r5, r0
	mov r1, #7
	bl _u32_div_f
	ldr r0, _027F5F04 ; =0x027FFDE8
	ldr r2, [r0]
	mov r3, r2, lsl #5
	mov r3, r3, lsr #0x1d
	cmp r3, r1
	beq _027F5E58
	bic r2, r2, #0x7000000
	mov r1, r1, lsl #0x1d
	orr r1, r2, r1, lsr #5
	str r1, [r0]
	bl RTC_WriteDateTime
_027F5E58:
	mov r0, #1
	bl RTC_SetHourFormat
	ldr r0, _027F5F00 ; =_027F8E28
	mov r1, #0
	str r1, [r0, #0x1d8]
	bl sub_037FE2B4
	ldr r1, _027F5F08 ; =RtcPxiCallback
	mov r0, #5
	bl PXI_SetFifoRecvCallback
	ldr r0, _027F5F0C ; =_027F8E2C
	ldr r1, _027F5F10 ; =_027F8E4C
	mov r2, #4
	bl OS_InitMessageQueue
	mov r0, #0x100
	stmia sp, {r0, r8}
	ldr r0, _027F5F14 ; =_027F8E5C
	ldr r1, _027F5F18 ; =RtcThread
	ldr r3, _027F5F1C ; =_027F9000
	mov r2, #0
	bl OS_CreateThread
	ldr r0, _027F5F14 ; =_027F8E5C
	bl OS_WakeupThreadDirect
	mov r0, #0x8000
	bl sub_037FE5A8
	mov r0, #0x40
	mov r1, #0
	bl EXIi_SetBitRcnt0L
	mov r0, #0x100
	mov r1, r0
	bl EXIi_SetBitRcnt0L
	bl OS_DisableInterrupts
	mov r4, r0
	ldr r1, _027F5F20 ; =RtcAlarmIntr
	mov r0, #0x80
	bl OS_SetIrqFunction
	mov r0, #0x80
	bl OS_EnableIrqMask
	mov r0, r4
	bl OS_RestoreInterrupts
_027F5EF4:
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_027F5F00: .word _027F8E28
_027F5F04: .word 0x027FFDE8
_027F5F08: .word RtcPxiCallback
_027F5F0C: .word _027F8E2C
_027F5F10: .word _027F8E4C
_027F5F14: .word _027F8E5C
_027F5F18: .word RtcThread
_027F5F1C: .word _027F9000
_027F5F20: .word RtcAlarmIntr
	arm_func_end RTC_Init

	arm_func_start RtcPxiCallback
RtcPxiCallback: ; 0x027F5F24
	stmdb sp!, {r4, lr}
	cmp r2, #0
	bne _027F6054
	and r0, r1, #0x7f00
	mov r0, r0, lsl #8
	mov r4, r0, lsr #0x10
	cmp r4, #0x29
	addls pc, pc, r4, lsl #2
	b _027F6048
_027F5F48: ; jump table
	b _027F5FF0 ; case 0
	b _027F5FF0 ; case 1
	b _027F6048 ; case 2
	b _027F6048 ; case 3
	b _027F6048 ; case 4
	b _027F6048 ; case 5
	b _027F6048 ; case 6
	b _027F6048 ; case 7
	b _027F6048 ; case 8
	b _027F6048 ; case 9
	b _027F6048 ; case 10
	b _027F6048 ; case 11
	b _027F6048 ; case 12
	b _027F6048 ; case 13
	b _027F6048 ; case 14
	b _027F6048 ; case 15
	b _027F5FF0 ; case 16
	b _027F5FF0 ; case 17
	b _027F5FF0 ; case 18
	b _027F5FF0 ; case 19
	b _027F5FF0 ; case 20
	b _027F5FF0 ; case 21
	b _027F5FF0 ; case 22
	b _027F5FF0 ; case 23
	b _027F5FF0 ; case 24
	b _027F5FF0 ; case 25
	b _027F6048 ; case 26
	b _027F6048 ; case 27
	b _027F6048 ; case 28
	b _027F6048 ; case 29
	b _027F6048 ; case 30
	b _027F6048 ; case 31
	b _027F6048 ; case 32
	b _027F6048 ; case 33
	b _027F6048 ; case 34
	b _027F5FF0 ; case 35
	b _027F5FF0 ; case 36
	b _027F5FF0 ; case 37
	b _027F5FF0 ; case 38
	b _027F5FF0 ; case 39
	b _027F5FF0 ; case 40
	b _027F5FF0 ; case 41
_027F5FF0:
	ldr r0, _027F605C ; =_027F8E28
	ldr r1, [r0, #0x1d8]
	cmp r1, #0
	beq _027F6010
	mov r0, r4
	mov r1, #3
	bl RtcReturnResult
	b _027F6054
_027F6010:
	ldr r3, _027F6060 ; =_027F8F28
	mov r1, #1
	str r1, [r0, #0x1d8]
	mov r1, #0
	ldr r0, _027F6064 ; =_027F8E2C
	mov r2, r1
	strh r4, [r3, #0xdc]
	bl OS_SendMessage
	cmp r0, #0
	bne _027F6054
	mov r0, r4
	mov r1, #4
	bl RtcReturnResult
	b _027F6054
_027F6048:
	mov r0, r4
	mov r1, #1
	bl RtcReturnResult
_027F6054:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027F605C: .word _027F8E28
_027F6060: .word _027F8F28
_027F6064: .word _027F8E2C
	arm_func_end RtcPxiCallback

	arm_func_start RtcReturnResult
RtcReturnResult: ; 0x027F6068
	stmdb sp!, {r4, r5, r6, lr}
	mov r0, r0, lsl #8
	and r0, r0, #0x7f00
	orr r2, r0, #0x8000
	and r0, r1, #0xff
	orr r6, r2, r0
	mov r5, #5
	mov r4, #0
_027F6088:
	mov r0, r5
	mov r1, r6
	mov r2, r4
	bl PXI_SendWordByFifo
	cmp r0, #0
	blt _027F6088
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	arm_func_end RtcReturnResult

	arm_func_start RtcThread
RtcThread: ; 0x027F60A8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr sb, _027F651C ; =0x027FFDE8
	mov r8, #0
	ldr r4, _027F6520 ; =_027F8E28
	mov r7, r8
	mov r6, r8
	mov r5, r8
	mov sl, r8
	mov fp, r8
_027F60CC:
	ldr r0, _027F6524 ; =_027F8E2C
	add r1, sp, #0
	mov r2, #1
	bl OS_ReceiveMessage
	ldr r0, _027F6528 ; =_027F8F28
	ldrh r0, [r0, #0xdc]
	cmp r0, #0x29
	addls pc, pc, r0, lsl #2
	b _027F6508
_027F60F0: ; jump table
	b _027F6198 ; case 0
	b _027F61B0 ; case 1
	b _027F6508 ; case 2
	b _027F6508 ; case 3
	b _027F6508 ; case 4
	b _027F6508 ; case 5
	b _027F6508 ; case 6
	b _027F6508 ; case 7
	b _027F6508 ; case 8
	b _027F6508 ; case 9
	b _027F6508 ; case 10
	b _027F6508 ; case 11
	b _027F6508 ; case 12
	b _027F6508 ; case 13
	b _027F6508 ; case 14
	b _027F6508 ; case 15
	b _027F61D8 ; case 16
	b _027F61F8 ; case 17
	b _027F6218 ; case 18
	b _027F6238 ; case 19
	b _027F6274 ; case 20
	b _027F62B0 ; case 21
	b _027F62EC ; case 22
	b _027F630C ; case 23
	b _027F632C ; case 24
	b _027F634C ; case 25
	b _027F6508 ; case 26
	b _027F6508 ; case 27
	b _027F6508 ; case 28
	b _027F6508 ; case 29
	b _027F6508 ; case 30
	b _027F6508 ; case 31
	b _027F636C ; case 32
	b _027F638C ; case 33
	b _027F63B4 ; case 34
	b _027F63D4 ; case 35
	b _027F6410 ; case 36
	b _027F644C ; case 37
	b _027F6488 ; case 38
	b _027F64A8 ; case 39
	b _027F64C8 ; case 40
	b _027F64E8 ; case 41
_027F6198:
	bl RTC_Reset
	mov r0, #0
	mov r1, r0
	str r0, [r4, #0x1d8]
	bl RtcReturnResult
	b _027F60CC
_027F61B0:
	ldrh r0, [sb]
	mov r0, r0, lsl #0x1e
	mov r0, r0, lsr #0x1f
	bl RTC_SetHourFormat
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #1
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F61D8:
	mov r0, sb
	bl RTC_ReadDateTime
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x10
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F61F8:
	mov r0, sb
	bl RTC_ReadDate
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x11
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F6218:
	add r0, sb, #4
	bl RTC_ReadTime
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x12
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F6238:
	add r0, sb, #4
	bl RTC_ReadPulse
	cmp r0, #0
	bne _027F625C
	mov r0, #0x13
	mov r1, #2
	str r8, [r4, #0x1d8]
	bl RtcReturnResult
	b _027F60CC
_027F625C:
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x13
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F6274:
	add r0, sb, #4
	bl RTC_ReadAlarm1
	cmp r0, #0
	bne _027F6298
	mov r0, #0x14
	mov r1, #2
	str r7, [r4, #0x1d8]
	bl RtcReturnResult
	b _027F60CC
_027F6298:
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x14
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F62B0:
	add r0, sb, #4
	bl RTC_ReadAlarm2
	cmp r0, #0
	bne _027F62D4
	mov r0, #0x15
	mov r1, #2
	str r6, [r4, #0x1d8]
	bl RtcReturnResult
	b _027F60CC
_027F62D4:
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x15
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F62EC:
	mov r0, sb
	bl RTC_ReadStatus1
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x16
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F630C:
	add r0, sb, #2
	bl RTC_ReadStatus2
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x17
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F632C:
	add r0, sb, #4
	bl RTC_ReadAdjust
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x18
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F634C:
	add r0, sb, #4
	bl RTC_ReadFree
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x19
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F636C:
	mov r0, sb
	bl RTC_WriteDateTime
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x20
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F638C:
	add r0, sb, #4
	bl RTC_ReadTime
	mov r0, sb
	bl RTC_WriteDateTime
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x21
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F63B4:
	add r0, sb, #4
	bl RTC_WriteTime
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x22
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F63D4:
	add r0, sb, #4
	bl RTC_WritePulse
	cmp r0, #0
	bne _027F63F8
	mov r0, #0x23
	mov r1, #2
	str r5, [r4, #0x1d8]
	bl RtcReturnResult
	b _027F60CC
_027F63F8:
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x23
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F6410:
	add r0, sb, #4
	bl RTC_WriteAlarm1
	cmp r0, #0
	bne _027F6434
	mov r0, #0x24
	mov r1, #2
	str sl, [r4, #0x1d8]
	bl RtcReturnResult
	b _027F60CC
_027F6434:
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x24
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F644C:
	add r0, sb, #4
	bl RTC_WriteAlarm2
	cmp r0, #0
	bne _027F6470
	mov r0, #0x25
	mov r1, #2
	str fp, [r4, #0x1d8]
	bl RtcReturnResult
	b _027F60CC
_027F6470:
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x25
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F6488:
	mov r0, sb
	bl RTC_WriteStatus1
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x26
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F64A8:
	add r0, sb, #2
	bl RTC_WriteStatus2
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x27
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F64C8:
	add r0, sb, #4
	bl RTC_WriteAdjust
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x28
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F64E8:
	add r0, sb, #4
	bl RTC_WriteFree
	mov r0, #0
	str r0, [r4, #0x1d8]
	mov r0, #0x29
	mov r1, #0
	bl RtcReturnResult
	b _027F60CC
_027F6508:
	mov r1, #0
	str r1, [r4, #0x1d8]
	mov r1, #1
	bl RtcReturnResult
	b _027F60CC
	.align 2, 0
_027F651C: .word 0x027FFDE8
_027F6520: .word _027F8E28
_027F6524: .word _027F8E2C
_027F6528: .word _027F8F28
	arm_func_end RtcThread

	arm_func_start RtcAlarmIntr
RtcAlarmIntr: ; 0x027F652C
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	add r0, sp, #2
	bl RTC_ReadStatus1
	ldrh r0, [sp, #2]
	mov r1, r0, lsl #0x1b
	movs r1, r1, lsr #0x1f
	bne _027F6558
	mov r0, r0, lsl #0x1a
	movs r0, r0, lsr #0x1f
	beq _027F65B0
_027F6558:
	add r0, sp, #0
	bl RTC_ReadStatus2
	ldrh r0, [sp, #2]
	mov r4, #0
	mov r0, r0, lsl #0x1b
	movs r0, r0, lsr #0x1f
	ldrneh r0, [sp]
	orrne r4, r4, #1
	bicne r0, r0, #0xf
	strneh r0, [sp]
	ldrh r0, [sp, #2]
	mov r0, r0, lsl #0x1a
	movs r0, r0, lsr #0x1f
	ldrneh r0, [sp]
	orrne r4, r4, #2
	bicne r0, r0, #0x40
	strneh r0, [sp]
	add r0, sp, #0
	bl RTC_WriteStatus2
	mov r1, r4
	mov r0, #0x30
	bl RtcReturnResult
_027F65B0:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	arm_func_end RtcAlarmIntr

	arm_func_start RtcBCD2HEX
RtcBCD2HEX: ; 0x027F65BC
	stmdb sp!, {r4, lr}
	mov ip, #0
	mov r2, ip
	b _027F65E8
_027F65CC:
	mov r1, r2, lsl #2
	mov r1, r0, lsr r1
	and r1, r1, #0xf
	cmp r1, #0xa
	movhs r0, #0
	bhs _027F6624
	add r2, r2, #1
_027F65E8:
	cmp r2, #8
	blt _027F65CC
	mov r4, #0
	mov lr, #1
	mov r2, #0xa
_027F65FC:
	mov r1, r4, lsl #2
	mov r1, r0, lsr r1
	and r3, r1, #0xf
	mul r1, lr, r2
	mla ip, lr, r3, ip
	add r4, r4, #1
	mov lr, r1
	cmp r4, #8
	blt _027F65FC
	mov r0, ip
_027F6624:
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RtcBCD2HEX
