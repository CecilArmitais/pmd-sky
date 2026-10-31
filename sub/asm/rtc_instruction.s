	.include "asm/macros.inc"
	.include "asm/include/rtc_instruction.inc"

	.text

	arm_func_start RTC_Reset
RTC_Reset: ; 0x027F662C
	stmdb sp!, {r3, lr}
	mov r0, #0x8000
	bl sub_037FE5A8
	ldrh r0, [sp]
	bic r0, r0, #1
	orr r0, r0, #1
	strh r0, [sp]
	bl RTCi_GpioStart
	mov r0, #6
	mov r1, #0
	bl RTCi_GpioSendCommand
	add r0, sp, #0
	mov r1, #1
	bl RTCi_GpioSendData
	bl RTCi_GpioEnd
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end RTC_Reset

	arm_func_start RTC_SetHourFormat
RTC_SetHourFormat: ; 0x027F6670
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	mov r4, r0
	and r4, r4, #1
	cmp r4, #1
	bne _027F6788
	mov r0, #0x8000
	bl sub_037FE5A8
	add r2, sp, #0
	mov r0, #0x86
	mov r1, #0
	mov r3, #1
	bl RtcGpioTransfer
	ldrh r0, [sp]
	mov r1, r0, lsl #0x1e
	mov r1, r1, lsr #0x1f
	cmp r1, r4
	beq _027F6788
	bic r1, r0, #2
	mov r0, r4, lsl #0x1f
	orr r1, r1, r0, lsr #30
	mov r0, #0x8000
	strh r1, [sp]
	bl sub_037FE5A8
	bl RTCi_GpioStart
	mov r0, #6
	mov r1, #0
	bl RTCi_GpioSendCommand
	add r0, sp, #0
	mov r1, #1
	bl RTCi_GpioSendData
	bl RTCi_GpioEnd
	mov r0, #0x86
	mov r1, #0x10
	add r2, sp, #4
	mov r3, #3
	bl RtcGpioTransfer
	cmp r4, #0
	add r0, sp, #4
	bne _027F6718
	bl RtcChangeAlarmFormat24to12
	b _027F671C
_027F6718:
	bl RtcChangeAlarmFormat12to24
_027F671C:
	bl RTCi_GpioStart
	mov r0, #6
	mov r1, #0x10
	bl RTCi_GpioSendCommand
	add r0, sp, #4
	mov r1, #3
	bl RTCi_GpioSendData
	bl RTCi_GpioEnd
	mov r0, #0x86
	mov r1, #0x50
	add r2, sp, #4
	mov r3, #3
	bl RtcGpioTransfer
	cmp r4, #0
	add r0, sp, #4
	bne _027F6764
	bl RtcChangeAlarmFormat24to12
	b _027F6768
_027F6764:
	bl RtcChangeAlarmFormat12to24
_027F6768:
	bl RTCi_GpioStart
	mov r0, #6
	mov r1, #0x50
	bl RTCi_GpioSendCommand
	add r0, sp, #4
	mov r1, #3
	bl RTCi_GpioSendData
	bl RTCi_GpioEnd
_027F6788:
	add sp, sp, #8
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RTC_SetHourFormat

	arm_func_start RTC_ReadDateTime
RTC_ReadDateTime: ; 0x027F6794
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	mov r2, r4
	mov r0, #0x86
	mov r1, #0x20
	mov r3, #7
	bl RtcGpioTransfer
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RTC_ReadDateTime

	arm_func_start RTC_WriteDateTime
RTC_WriteDateTime: ; 0x027F67C0
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	bl RTCi_GpioStart
	mov r0, #6
	mov r1, #0x20
	bl RTCi_GpioSendCommand
	mov r0, r4
	mov r1, #7
	bl RTCi_GpioSendData
	bl RTCi_GpioEnd
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RTC_WriteDateTime

	arm_func_start RTC_ReadDate
RTC_ReadDate: ; 0x027F67F8
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	mov r2, r4
	mov r0, #0x86
	mov r1, #0x20
	mov r3, #4
	bl RtcGpioTransfer
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RTC_ReadDate

	arm_func_start RTC_ReadTime
RTC_ReadTime: ; 0x027F6824
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	mov r2, r4
	mov r0, #0x86
	mov r1, #0x60
	mov r3, #3
	bl RtcGpioTransfer
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RTC_ReadTime

	arm_func_start RTC_WriteTime
RTC_WriteTime: ; 0x027F6850
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	bl RTCi_GpioStart
	mov r0, #6
	mov r1, #0x60
	bl RTCi_GpioSendCommand
	mov r0, r4
	mov r1, #3
	bl RTCi_GpioSendData
	bl RTCi_GpioEnd
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RTC_WriteTime

	arm_func_start RTC_ReadPulse
RTC_ReadPulse: ; 0x027F6888
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	add r2, sp, #0
	mov r0, #0x86
	mov r1, #0x40
	mov r3, #1
	bl RtcGpioTransfer
	ldrh r0, [sp]
	mov r0, r0, lsl #0x1c
	mov r0, r0, lsr #0x1c
	and r0, r0, #0xb
	cmp r0, #1
	movne r0, #0
	bne _027F68E4
	mov r2, r4
	mov r0, #0x86
	mov r1, #0x10
	mov r3, #1
	bl RtcGpioTransfer
	mov r0, #1
_027F68E4:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	arm_func_end RTC_ReadPulse

	arm_func_start RTC_WritePulse
RTC_WritePulse: ; 0x027F68F0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	add r2, sp, #0
	mov r0, #0x86
	mov r1, #0x40
	mov r3, #1
	bl RtcGpioTransfer
	ldrh r0, [sp]
	mov r0, r0, lsl #0x1c
	mov r0, r0, lsr #0x1c
	and r0, r0, #0xb
	cmp r0, #1
	movne r0, #0
	bne _027F6958
	bl RTCi_GpioStart
	mov r0, #6
	mov r1, #0x10
	bl RTCi_GpioSendCommand
	mov r0, r4
	mov r1, #1
	bl RTCi_GpioSendData
	bl RTCi_GpioEnd
	mov r0, #1
_027F6958:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	arm_func_end RTC_WritePulse

	arm_func_start RTC_ReadAlarm1
RTC_ReadAlarm1: ; 0x027F6964
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	add r2, sp, #0
	mov r0, #0x86
	mov r1, #0x40
	mov r3, #1
	bl RtcGpioTransfer
	ldrh r0, [sp]
	mov r0, r0, lsl #0x1c
	mov r0, r0, lsr #0x1c
	cmp r0, #4
	movne r0, #0
	bne _027F69BC
	mov r2, r4
	mov r0, #0x86
	mov r1, #0x10
	mov r3, #3
	bl RtcGpioTransfer
	mov r0, #1
_027F69BC:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	arm_func_end RTC_ReadAlarm1

	arm_func_start RTC_WriteAlarm1
RTC_WriteAlarm1: ; 0x027F69C8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	add r2, sp, #0
	mov r0, #0x86
	mov r1, #0x40
	mov r3, #1
	bl RtcGpioTransfer
	ldrh r0, [sp]
	mov r0, r0, lsl #0x1c
	mov r0, r0, lsr #0x1c
	cmp r0, #4
	movne r0, #0
	bne _027F6A2C
	bl RTCi_GpioStart
	mov r0, #6
	mov r1, #0x10
	bl RTCi_GpioSendCommand
	mov r0, r4
	mov r1, #3
	bl RTCi_GpioSendData
	bl RTCi_GpioEnd
	mov r0, #1
_027F6A2C:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	arm_func_end RTC_WriteAlarm1

	arm_func_start RTC_ReadAlarm2
RTC_ReadAlarm2: ; 0x027F6A38
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	add r2, sp, #0
	mov r0, #0x86
	mov r1, #0x40
	mov r3, #1
	bl RtcGpioTransfer
	ldrh r0, [sp]
	mov r0, r0, lsl #0x19
	movs r0, r0, lsr #0x1f
	moveq r0, #0
	beq _027F6A8C
	mov r2, r4
	mov r0, #0x86
	mov r1, #0x50
	mov r3, #3
	bl RtcGpioTransfer
	mov r0, #1
_027F6A8C:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	arm_func_end RTC_ReadAlarm2

	arm_func_start RTC_WriteAlarm2
RTC_WriteAlarm2: ; 0x027F6A98
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	add r2, sp, #0
	mov r0, #0x86
	mov r1, #0x40
	mov r3, #1
	bl RtcGpioTransfer
	ldrh r0, [sp]
	mov r0, r0, lsl #0x19
	movs r0, r0, lsr #0x1f
	moveq r0, #0
	beq _027F6AF8
	bl RTCi_GpioStart
	mov r0, #6
	mov r1, #0x50
	bl RTCi_GpioSendCommand
	mov r0, r4
	mov r1, #3
	bl RTCi_GpioSendData
	bl RTCi_GpioEnd
	mov r0, #1
_027F6AF8:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	arm_func_end RTC_WriteAlarm2

	arm_func_start RTC_ReadStatus1
RTC_ReadStatus1: ; 0x027F6B04
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	mov r2, r4
	mov r0, #0x86
	mov r1, #0
	mov r3, #1
	bl RtcGpioTransfer
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RTC_ReadStatus1

	arm_func_start RTC_WriteStatus1
RTC_WriteStatus1: ; 0x027F6B30
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	bl RTCi_GpioStart
	mov r0, #6
	mov r1, #0
	bl RTCi_GpioSendCommand
	mov r0, r4
	mov r1, #1
	bl RTCi_GpioSendData
	bl RTCi_GpioEnd
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RTC_WriteStatus1

	arm_func_start RTC_ReadStatus2
RTC_ReadStatus2: ; 0x027F6B68
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	mov r2, r4
	mov r0, #0x86
	mov r1, #0x40
	mov r3, #1
	bl RtcGpioTransfer
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RTC_ReadStatus2

	arm_func_start RTC_WriteStatus2
RTC_WriteStatus2: ; 0x027F6B94
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	bl RTCi_GpioStart
	mov r0, #6
	mov r1, #0x40
	bl RTCi_GpioSendCommand
	mov r0, r4
	mov r1, #1
	bl RTCi_GpioSendData
	bl RTCi_GpioEnd
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RTC_WriteStatus2

	arm_func_start RTC_ReadAdjust
RTC_ReadAdjust: ; 0x027F6BCC
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	mov r2, r4
	mov r0, #0x86
	mov r1, #0x30
	mov r3, #1
	bl RtcGpioTransfer
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RTC_ReadAdjust

	arm_func_start RTC_WriteAdjust
RTC_WriteAdjust: ; 0x027F6BF8
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	bl RTCi_GpioStart
	mov r0, #6
	mov r1, #0x30
	bl RTCi_GpioSendCommand
	mov r0, r4
	mov r1, #1
	bl RTCi_GpioSendData
	bl RTCi_GpioEnd
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RTC_WriteAdjust

	arm_func_start RTC_ReadFree
RTC_ReadFree: ; 0x027F6C30
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	mov r2, r4
	mov r0, #0x86
	mov r1, #0x70
	mov r3, #1
	bl RtcGpioTransfer
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RTC_ReadFree

	arm_func_start RTC_WriteFree
RTC_WriteFree: ; 0x027F6C5C
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x8000
	bl sub_037FE5A8
	bl RTCi_GpioStart
	mov r0, #6
	mov r1, #0x70
	bl RTCi_GpioSendCommand
	mov r0, r4
	mov r1, #1
	bl RTCi_GpioSendData
	bl RTCi_GpioEnd
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end RTC_WriteFree

	arm_func_start RtcChangeAlarmFormat24to12
RtcChangeAlarmFormat24to12: ; 0x027F6C94
	ldr r1, [r0]
	mov r2, r1, lsl #0x12
	mov r2, r2, lsr #0x1a
	cmp r2, #0x23
	addls pc, pc, r2, lsl #2
	b _027F6D90
_027F6CAC: ; jump table
	b _027F6D3C ; case 0
	b _027F6D3C ; case 1
	b _027F6D3C ; case 2
	b _027F6D3C ; case 3
	b _027F6D3C ; case 4
	b _027F6D3C ; case 5
	b _027F6D3C ; case 6
	b _027F6D3C ; case 7
	b _027F6D3C ; case 8
	b _027F6D3C ; case 9
	b _027F6D90 ; case 10
	b _027F6D90 ; case 11
	b _027F6D90 ; case 12
	b _027F6D90 ; case 13
	b _027F6D90 ; case 14
	b _027F6D90 ; case 15
	b _027F6D3C ; case 16
	b _027F6D3C ; case 17
	b _027F6D48 ; case 18
	b _027F6D48 ; case 19
	b _027F6D48 ; case 20
	b _027F6D48 ; case 21
	b _027F6D48 ; case 22
	b _027F6D48 ; case 23
	b _027F6D48 ; case 24
	b _027F6D48 ; case 25
	b _027F6D90 ; case 26
	b _027F6D90 ; case 27
	b _027F6D90 ; case 28
	b _027F6D90 ; case 29
	b _027F6D90 ; case 30
	b _027F6D90 ; case 31
	b _027F6D6C ; case 32
	b _027F6D6C ; case 33
	b _027F6D48 ; case 34
	b _027F6D48 ; case 35
_027F6D3C:
	bic r1, r1, #0x4000
	str r1, [r0]
	bx lr
_027F6D48:
	orr r2, r1, #0x4000
	mov r1, r2, lsl #0x12
	mov r1, r1, lsr #0x1a
	sub r1, r1, #0x12
	bic r2, r2, #0x3f00
	mov r1, r1, lsl #0x1a
	orr r1, r2, r1, lsr #18
	str r1, [r0]
	bx lr
_027F6D6C:
	orr r2, r1, #0x4000
	mov r1, r2, lsl #0x12
	mov r1, r1, lsr #0x1a
	sub r1, r1, #0x18
	bic r2, r2, #0x3f00
	mov r1, r1, lsl #0x1a
	orr r1, r2, r1, lsr #18
	str r1, [r0]
	bx lr
_027F6D90:
	ldr r1, [r0]
	bic r1, r1, #0x4000
	bic r1, r1, #0x3f00
	str r1, [r0]
	bx lr
	arm_func_end RtcChangeAlarmFormat24to12

	arm_func_start RtcChangeAlarmFormat12to24
RtcChangeAlarmFormat12to24: ; 0x027F6DA4
	ldr r2, [r0]
	mov r1, r2, lsl #0x12
	mov r3, r1, lsr #0x1a
	cmp r3, #0x23
	addls pc, pc, r3, lsl #2
	b _027F6EA0
_027F6DBC: ; jump table
	b _027F6E4C ; case 0
	b _027F6E4C ; case 1
	b _027F6E4C ; case 2
	b _027F6E4C ; case 3
	b _027F6E4C ; case 4
	b _027F6E4C ; case 5
	b _027F6E4C ; case 6
	b _027F6E4C ; case 7
	b _027F6E70 ; case 8
	b _027F6E70 ; case 9
	b _027F6EA0 ; case 10
	b _027F6EA0 ; case 11
	b _027F6EA0 ; case 12
	b _027F6EA0 ; case 13
	b _027F6EA0 ; case 14
	b _027F6EA0 ; case 15
	b _027F6E4C ; case 16
	b _027F6E4C ; case 17
	b _027F6E94 ; case 18
	b _027F6E94 ; case 19
	b _027F6E94 ; case 20
	b _027F6E94 ; case 21
	b _027F6E94 ; case 22
	b _027F6E94 ; case 23
	b _027F6E94 ; case 24
	b _027F6E94 ; case 25
	b _027F6EA0 ; case 26
	b _027F6EA0 ; case 27
	b _027F6EA0 ; case 28
	b _027F6EA0 ; case 29
	b _027F6EA0 ; case 30
	b _027F6EA0 ; case 31
	b _027F6E94 ; case 32
	b _027F6E94 ; case 33
	b _027F6E94 ; case 34
	b _027F6E94 ; case 35
_027F6E4C:
	mov r1, r2, lsl #0x11
	movs r1, r1, lsr #0x1f
	bxeq lr
	add r1, r3, #0x12
	bic r2, r2, #0x3f00
	mov r1, r1, lsl #0x1a
	orr r1, r2, r1, lsr #18
	str r1, [r0]
	bx lr
_027F6E70:
	mov r1, r2, lsl #0x11
	movs r1, r1, lsr #0x1f
	bxeq lr
	add r1, r3, #0x18
	bic r2, r2, #0x3f00
	mov r1, r1, lsl #0x1a
	orr r1, r2, r1, lsr #18
	str r1, [r0]
	bx lr
_027F6E94:
	orr r1, r2, #0x4000
	str r1, [r0]
	bx lr
_027F6EA0:
	ldr r1, [r0]
	bic r1, r1, #0x4000
	bic r1, r1, #0x3f00
	str r1, [r0]
	bx lr
	arm_func_end RtcChangeAlarmFormat12to24

	arm_func_start RtcGpioTransfer
RtcGpioTransfer: ; 0x027F6EB4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	mov r4, r3
	bl RTCi_GpioStart
	mov r0, r7
	mov r1, r6
	bl RTCi_GpioSendCommand
	cmp r7, #6
	beq _027F6EF8
	cmp r7, #0x86
	bne _027F6F04
	mov r0, r5
	mov r1, r4
	bl RTCi_GpioReceiveData
	b _027F6F04
_027F6EF8:
	mov r0, r5
	mov r1, r4
	bl RTCi_GpioSendData
_027F6F04:
	bl RTCi_GpioEnd
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	arm_func_end RtcGpioTransfer
