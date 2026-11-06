	.include "asm/macros.inc"
	.include "asm/include/wm_wmsp_indicate.inc"

	.text

	arm_func_start WMSP_IndicateThread
WMSP_IndicateThread: ; 0x027E0898
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x20
_027E08A0:
	ldr r0, _027E16F0 ; =_027F7878
	add r1, sp, #0x1c
	add r0, r0, #0x28
	mov r2, #1
	bl OS_ReceiveMessage
	ldr sb, [sp, #0x1c]
	cmp sb, #0
	bne _027E08C8
	bl OS_ExitThread
	b _027E19F0
_027E08C8:
	ldrh r1, [sb, #0xc]
	and r0, r1, #0xff00
	mov r0, r0, lsl #0x10
	movs r0, r0, lsr #0x10
	and r1, r1, #0xff
	cmpne r0, #0x100
	bne _027E19D8
	tst r1, #0x80
	beq _027E19D8
	ldr r0, _027E16F4 ; =_027F8878
	ldr r1, [r0, #0x54c]
	cmp r1, #0
	ldrne r8, [r0, #0x550]
	ldrneh r3, [r8]
	cmpne r3, #1
	beq _027E08A0
	ldrh r2, [sb, #0xc]
	ldr r1, _027E16F8 ; =0x00000182
	cmp r2, r1
	bgt _027E0964
	bge _027E101C
	cmp r2, #0x8d
	bgt _027E0958
	subs r0, r2, #0x84
	addpl pc, pc, r0, lsl #2
	b _027E19CC
_027E0930: ; jump table
	b _027E0990 ; case 0
	b _027E09B4 ; case 1
	b _027E0C40 ; case 2
	b _027E0DA4 ; case 3
	b _027E0DC8 ; case 4
	b _027E19CC ; case 5
	b _027E19CC ; case 6
	b _027E0DEC ; case 7
	b _027E0E1C ; case 8
	b _027E0E4C ; case 9
_027E0958:
	cmp r2, #0x180
	beq _027E0F64
	b _027E19CC
_027E0964:
	add r0, r1, #3
	cmp r2, r0
	bgt _027E0980
	bge _027E1670
	cmp r2, #0x184
	beq _027E1318
	b _027E19CC
_027E0980:
	add r0, r1, #4
	cmp r2, r0
	beq _027E18D4
	b _027E19CC
_027E0990:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	mov r1, #0x13
	strh r1, [r0, #4]
	bl WMSP_ReturnResult2Wm9
	b _027E19CC
_027E09B4:
	cmp r3, #7
	cmpne r3, #9
	bne _027E0B3C
	add r1, sp, #0x14
	add r0, sb, #0x10
	mov r2, #6
	bl MI_CpuCopy8
	mov r6, #0
	mov r5, r6
	add r4, r8, #0x100
	mov sl, #1
	b _027E0AB4
_027E09E4:
	bl OS_DisableInterrupts
	ldrh r2, [r4, #0x82]
	add r1, r5, #1
	mov r7, r0
	tst r2, sl, lsl r1
	beq _027E0AA8
	mov r0, #6
	mul r2, r5, r0
	add r0, r8, r2
	ldrb fp, [sp, #0x14]
	ldrb r3, [r0, #0x128]
	cmp fp, r3
	ldreqb fp, [sp, #0x15]
	ldreqb r3, [r0, #0x129]
	cmpeq fp, r3
	ldreqb fp, [sp, #0x16]
	ldreqb r3, [r0, #0x12a]
	cmpeq fp, r3
	ldreqb fp, [sp, #0x17]
	ldreqb r3, [r0, #0x12b]
	cmpeq fp, r3
	ldreqb fp, [sp, #0x18]
	ldreqb r3, [r0, #0x12c]
	cmpeq fp, r3
	ldreqb r3, [sp, #0x19]
	ldreqb r0, [r0, #0x12d]
	cmpeq r3, r0
	bne _027E0AA8
	add r3, r8, #0x100
	mov r0, r1, lsl #0x10
	mov r6, r0, lsr #0x10
	ldrh r0, [r3, #0x82]
	mvn r1, sl, lsl r6
	and r0, r0, r1
	strh r0, [r3, #0x82]
	ldrh r0, [r8, #0x86]
	add r3, r8, r6, lsl #3
	and r1, r0, r1
	add r0, r8, #0x128
	strh r1, [r8, #0x86]
	mov r1, #0
	str r1, [r3, #0x738]
	add r0, r0, r2
	mov r2, #6
	str r1, [r3, #0x73c]
	bl MI_CpuFill8
	mov r0, r7
	bl OS_RestoreInterrupts
	b _027E0ABC
_027E0AA8:
	mov r0, r7
	bl OS_RestoreInterrupts
	add r5, r5, #1
_027E0AB4:
	cmp r5, #0xf
	blt _027E09E4
_027E0ABC:
	cmp r6, #0
	beq _027E19CC
	bl WMSP_GetBuffer4Callback2Wm9
	mov r4, r0
	mov r0, #8
	strh r0, [r4]
	mov r0, #0
	strh r0, [r4, #2]
	mov r0, #9
	strh r0, [r4, #8]
	ldrh r1, [sb, #0x16]
	add r0, sb, #0x10
	strh r1, [r4, #0x12]
	strh r6, [r4, #0x10]
	add r1, r4, #0xa
	mov r2, #6
	bl MI_CpuCopy8
	ldrh r1, [r8, #0x30]
	mov r0, r4
	strh r1, [r4, #0x2c]
	ldrh r1, [r8, #0x32]
	strh r1, [r4, #0x2e]
	bl WMSP_ReturnResult2Wm9
	ldr r0, [r8, #0xc]
	cmp r0, #1
	bne _027E19CC
	mov r0, #1
	mov r0, r0, lsl r6
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl WMSP_CleanSendQueue
	b _027E19CC
_027E0B3C:
	mov r5, #0
	bl OS_DisableInterrupts
	add r1, r8, #0x100
	ldrh r1, [r1, #0x82]
	mov r4, r0
	cmp r1, #0
	bne _027E0B60
	bl OS_RestoreInterrupts
	b _027E19CC
_027E0B60:
	ldr r0, [r8, #0xc]
	cmp r0, #1
	bne _027E0B80
	mov r0, r5
	str r0, [r8, #0xc]
	mov r5, #1
	bl WMSP_CancelVAlarm
	bl WMSP_SetThreadPriorityLow
_027E0B80:
	add r0, r8, #0x100
	mov r1, #0
	strh r1, [r0, #0x82]
	strh r1, [r8, #0x86]
	str r1, [r8, #0x14]
	str r1, [r8, #0x10]
	str r1, [r8, #0x1c]
	str r1, [r8, #0x198]
	strh r1, [r0, #0x96]
	add r0, r8, #0x19c
	mov r2, #0x50
	bl MI_CpuFill8
	bl WMSP_ResetSizeVars
	mov r0, #0
	strh r0, [r8, #0xc2]
	mov r1, #3
	mov r0, r4
	strh r1, [r8]
	bl OS_RestoreInterrupts
	bl WMSP_GetBuffer4Callback2Wm9
	mov r4, r0
	mov r0, #0xc
	strh r0, [r4]
	mov r0, #0
	strh r0, [r4, #2]
	mov r0, #9
	strh r0, [r4, #8]
	ldrh r1, [sb, #0x16]
	add r0, r8, #0x100
	strh r1, [r4, #0xc]
	ldrh r1, [r0, #0x88]
	add r0, r8, #0x8a
	strh r1, [r4, #0xa]
	add r0, r0, #0x100
	add r1, r4, #0x10
	mov r2, #6
	bl MI_CpuCopy8
	ldrh r1, [r8, #0x30]
	mov r0, r4
	strh r1, [r4, #0x16]
	ldrh r1, [r8, #0x32]
	strh r1, [r4, #0x18]
	bl WMSP_ReturnResult2Wm9
	cmp r5, #0
	beq _027E19CC
	mov r0, #1
	bl WMSP_CleanSendQueue
	b _027E19CC
_027E0C40:
	ldrh r5, [sb, #0x16]
	cmp r5, #0
	beq _027E19CC
	cmp r5, #0x10
	bhs _027E19CC
	ldrh r0, [r8, #0xf6]
	cmp r0, #0
	bne _027E0CCC
	bl WMSP_GetInternalRequestBuf
	movs r4, r0
	moveq r0, #0
	beq _027E0C98
	mov r3, #0x22
	add r0, sb, #0x10
	add r1, r4, #4
	mov r2, #6
	str r3, [r4]
	bl MI_CpuCopy8
	ldr r0, _027E16FC ; =_027F7900
	mov r1, r4
	mov r2, #0
	bl OS_SendMessage
_027E0C98:
	cmp r0, #0
	bne _027E19CC
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r1, #0x16
	strh r1, [r0, #4]
	mov r1, #0x22
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E19CC
_027E0CCC:
	bl OS_DisableInterrupts
	add r1, r8, #0x100
	mov r4, #1
	ldrh r3, [r1, #0x82]
	mvn r2, r4, lsl r5
	orr r3, r3, r4, lsl r5
	strh r3, [r1, #0x82]
	ldrh r1, [r8, #0x86]
	mov r4, r0
	and r0, r1, r2
	strh r0, [r8, #0x86]
	bl OS_GetTick
	orr r2, r0, #1
	add r0, r8, r5, lsl #3
	add r3, r8, #0x128
	str r2, [r0, #0x738]
	orr r1, r1, #0
	str r1, [r0, #0x73c]
	sub r0, r5, #1
	mov r2, #6
	mla r1, r0, r2, r3
	add r0, sb, #0x10
	bl MI_CpuCopy8
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #1
	add r1, r8, #0x1f8
	add r1, r1, r5, lsl #4
	mov r2, #0x10
	bl MIi_CpuClear16
	bl WMSP_GetBuffer4Callback2Wm9
	mov r4, r0
	mov r0, #8
	strh r0, [r4]
	mov r0, #0
	strh r0, [r4, #2]
	mov r0, #7
	strh r0, [r4, #8]
	add r0, sb, #0x10
	add r1, r4, #0xa
	mov r2, #6
	bl MI_CpuCopy8
	strh r5, [r4, #0x10]
	add r0, sb, #0x22
	add r1, r4, #0x14
	mov r2, #0x18
	bl MIi_CpuCopy16
	ldrh r1, [r8, #0x30]
	mov r0, r4
	strh r1, [r4, #0x2c]
	ldrh r1, [r8, #0x32]
	strh r1, [r4, #0x2e]
	bl WMSP_ReturnResult2Wm9
	b _027E19CC
_027E0DA4:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	mov r1, #0x12
	strh r1, [r0, #4]
	bl WMSP_ReturnResult2Wm9
	b _027E19CC
_027E0DC8:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	mov r1, #0x11
	strh r1, [r0, #4]
	bl WMSP_ReturnResult2Wm9
	b _027E19CC
_027E0DEC:
	ldrh r0, [r8, #0xc2]
	cmp r0, #0
	beq _027E19CC
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xc
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	mov r1, #8
	strh r1, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	b _027E19CC
_027E0E1C:
	ldrh r0, [r8, #0xc2]
	cmp r0, #0
	beq _027E19CC
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #8
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	mov r1, #2
	strh r1, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	b _027E19CC
_027E0E4C:
	ldrb r0, [sb, #0x1f]
	bl WMSP_GetRssi8
	ldr r2, _027E1700 ; =0x027FFF98
	ldrh r1, [r2]
	eor r0, r0, r1, lsl #1
	eor r0, r0, r0, lsr #16
	strh r0, [r2]
	ldrh r0, [r8]
	cmp r0, #8
	cmpne r0, #0xa
	bne _027E19CC
	ldrh r1, [r8, #0xba]
	ldrh r0, [sb, #0x44]
	cmp r1, r0
	beq _027E0EF0
	bl WMSP_GetInternalRequestBuf
	movs r1, r0
	moveq r0, #0
	beq _027E0EBC
	mov r0, #0x25
	str r0, [r1]
	mov r0, #1
	ldr r3, _027E1704 ; =0x00008002
	str r0, [r1, #4]
	ldr r0, _027E16FC ; =_027F7900
	mov r2, #0
	str r3, [r1, #8]
	bl OS_SendMessage
_027E0EBC:
	cmp r0, #0
	bne _027E19CC
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r1, #0x16
	strh r1, [r0, #4]
	mov r1, #0x25
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E19CC
_027E0EF0:
	ldr r0, _027E16F4 ; =_027F8878
	ldr r0, [r0, #0x550]
	ldrh r0, [r0, #0xc2]
	cmp r0, #0
	beq _027E19CC
	bl WMSP_GetBuffer4Callback2Wm9
	mov r4, r0
	mov r0, #0x80
	strh r0, [r4]
	mov r0, #0
	strh r0, [r4, #2]
	mov r0, #0x10
	strh r0, [r4, #4]
	ldrh r0, [sb, #0x44]
	strh r0, [r4, #6]
	ldrh r0, [r8]
	strh r0, [r4, #8]
	ldrh r0, [sb, #0x16]
	strh r0, [r4, #0xa]
	cmp r0, #0x80
	bhi _027E0F58
	add r2, r0, #1
	add r0, sb, #0x3c
	add r1, r4, #0xc
	bic r2, r2, #1
	bl MIi_CpuCopy16
_027E0F58:
	mov r0, r4
	bl WMSP_ReturnResult2Wm9
	b _027E19CC
_027E0F64:
	ldr r0, [r8, #0x10]
	cmp r0, #0
	beq _027E19CC
	ldrb r0, [sb, #0x1f]
	bl WMSP_GetRssi8
	bl WMSP_AddRssiToList
	bl WMSP_GetAverageLinkLevel
	strh r0, [r8, #0xbc]
	add r0, sb, #0x2e
	bl WMSP_CheckMacAddress
	cmp r0, #1
	beq _027E19CC
	ldrh r1, [sb, #0x16]
	ldr r0, _027E1708 ; =0x000005E4
	cmp r1, r0
	bhi _027E19CC
	ldrh r1, [r8, #0xae]
	add r0, sb, #0x10
	eor r1, r1, #1
	strh r1, [r8, #0xae]
	ldrh r2, [r8, #0xae]
	ldrh r1, [sb, #0x16]
	add r2, r8, r2, lsl #2
	ldr r4, [r2, #0xb0]
	add r2, r1, #0x2d
	mov r1, r4
	bic r2, r2, #1
	bl MI_CpuCopy8
	add r0, sb, #0x28
	add r1, r4, #0x18
	mov r2, #6
	bl MI_CpuCopy8
	add r0, sb, #0x2e
	add r1, r4, #0x1e
	mov r2, #6
	bl MI_CpuCopy8
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x11
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	mov r1, #0xf
	strh r1, [r0, #4]
	str r4, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	b _027E19CC
_027E101C:
	ldrb r0, [sb, #0x1f]
	bl WMSP_GetRssi8
	ldrh r1, [r8, #0xbe]
	cmp r1, r0
	strhih r0, [r8, #0xbe]
	ldr r0, [r8, #0xc]
	cmp r0, #0
	beq _027E19CC
	ldrh r0, [r8, #0x60]
	cmp r0, #1
	moveq r0, #0
	streqh r0, [r8, #0x60]
	ldrh r0, [r8, #0x70]
	ldrh sl, [r8, #0x8e]
	eor r0, r0, #1
	strh r0, [r8, #0x70]
	ldrh r0, [r8, #0x70]
	ldrh r1, [sb, #0x16]
	add r3, r8, r0, lsl #2
	ldrh r0, [r8, #0x72]
	add r2, r1, #0x30
	ldr r4, [r3, #0x74]
	cmp r0, r2
	movlo r2, r0
	mov r1, r4
	add r0, sb, #0x10
	bl MI_CpuCopy8
	bl OS_DisableInterrupts
	ldrh r1, [r8, #0x84]
	mov fp, r0
	cmp r1, #1
	mov r5, #0
	bne _027E10AC
	ldr r0, _027E170C ; =_0380B408
	mov r5, #1
	bl OS_CancelAlarm
_027E10AC:
	mov r7, #1
	strh r7, [r8, #0x84]
	ldrh r0, [r4, #0xa]
	mov ip, #0
	strh r0, [r8, #0x82]
	ldrh r6, [sb, #0x18]
	ldr r0, _027E1710 ; =0x000082EA
	tst r6, #0x2000
	moveq r7, #0
	strh r7, [r8, #0x90]
	str ip, [sp]
	ldrh r2, [r4, #0xa]
	ldrh r1, [r4, #0xc]
	sub r1, r2, r1
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	add r1, r1, #0x80
	mov r1, r1, lsl #4
	umull r3, r2, r1, r0
	mla r2, r1, ip, r2
	mov r1, r1, asr #0x1f
	mla r2, r1, r0, r2
	mov r0, r3, lsr #6
	orr r0, r0, r2, lsl #26
	mov r3, r2, lsr #6
	mov r1, r0, lsr #0xa
	ldr r0, _027E170C ; =_0380B408
	mov r2, r3, lsr #0xa
	orr r1, r1, r3, lsl #22
	ldr r3, _027E1714 ; =WmspMaMultiPollAckAlarmCallback
	bl OS_SetAlarm
	and r0, r6, #0x2800
	cmp r0, #0x2800
	moveq r1, #1
	and r0, r6, #0x6000
	movne r1, #0
	cmp r0, #0x6000
	moveq r2, #1
	movne r2, #0
	cmp r2, #0
	movne r0, #0
	strneh r0, [r8, #0x8a]
	cmp r1, #0
	movne r0, #1
	moveq r0, #0
	strh r0, [r8, #0x8e]
	cmp r2, #0
	movne r0, #1
	moveq r0, #0
	strh r0, [r8, #0x8c]
	cmp r7, #0
	beq _027E11B8
	ldrh r0, [r4, #0x2c]
	sub r1, r0, #0x66
	mov r0, r1, asr #1
	add r0, r1, r0, lsr #30
	mov r0, r0, asr #2
	subs r1, r0, #0x20
	bmi _027E11B8
	ldrh r0, [r8, #0x32]
	cmp r1, #0x200
	movgt r1, #0x200
	cmp r1, r0
	beq _027E11B8
	mov r0, r1, lsl #0x10
	mov r0, r0, lsr #0x10
	bl WMSP_SetChildSize
_027E11B8:
	mov r0, fp
	bl OS_RestoreInterrupts
	cmp r5, #0
	beq _027E1204
	cmp sl, #1
	bne _027E11DC
	mov r0, r5
	mov r1, #0
	bl WMSP_FlushSendQueue
_027E11DC:
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xe
	strh r1, [r0]
	mov r1, #9
	strh r1, [r0, #2]
	mov r1, #0xd
	strh r1, [r0, #4]
	mov r1, #0
	str r1, [r0, #8]
	bl WMSP_ReturnResult2Wm9
_027E1204:
	cmp r7, #0
	bne _027E1230
	ldrh r0, [r4, #6]
	cmp r0, #2
	blo _027E19CC
	ldrh r0, [r4, #0x30]
	tst r0, #0x8000
	movne r0, #1
	moveq r0, #0
	strh r0, [r8, #0x5e]
	b _027E19CC
_027E1230:
	add r0, sb, #0x28
	add r1, r4, #0x18
	mov r2, #6
	bl MI_CpuCopy8
	add r0, sb, #0x2e
	add r1, r4, #0x1e
	mov r2, #6
	bl MI_CpuCopy8
	ldrh r0, [r4, #6]
	cmp r0, #2
	blo _027E12C0
	sub r0, r0, #2
	strh r0, [r4, #6]
	ldrh r0, [r4, #0x30]
	tst r0, #0x8000
	movne r0, #1
	moveq r0, #0
	strh r0, [r8, #0x5e]
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xe
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	mov r1, #0xc
	strh r1, [r0, #4]
	str r4, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	ldrh r3, [r4, #6]
	cmp r3, #0
	beq _027E12EC
	str r4, [sp]
	ldrh r1, [r4, #0x30]
	add r2, r4, #0x32
	mov r0, #0
	bl WMSP_ParsePortPacket
	b _027E12EC
_027E12C0:
	mov r0, #0
	strh r0, [r4, #6]
	strh r0, [r8, #0x5e]
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xe
	strh r1, [r0]
	strh r1, [r0, #2]
	mov r1, #0xc
	strh r1, [r0, #4]
	str r4, [r0, #8]
	bl WMSP_ReturnResult2Wm9
_027E12EC:
	ldr r0, [r8, #0x7bc]
	ldr r1, [r8, #0x7b8]
	cmp r0, #0
	cmpeq r1, #0
	beq _027E19CC
	bl OS_GetTick
	orr r0, r0, #1
	str r0, [r8, #0x738]
	orr r0, r1, #0
	str r0, [r8, #0x73c]
	b _027E19CC
_027E1318:
	ldr r0, [r8, #0xc]
	mov fp, #0
	cmp r0, #0
	beq _027E19CC
	ldrh r0, [sb, #0x12]
	cmp r0, #0
	bne _027E134C
	ldrh r1, [r8, #0x66]
	cmp r1, #1
	bne _027E1354
	ldrh r0, [sb, #0x10]
	cmp r0, #0
	beq _027E1354
_027E134C:
	bl WMSP_RequestResumeMP
	b _027E19CC
_027E1354:
	cmp r1, #0
	movne r0, #0
	strneh r0, [r8, #0x66]
	ldrh r1, [sb, #0x16]
	ldrh r0, [sb, #0x14]
	ldrh r3, [r8, #0x70]
	mul r2, r1, r0
	add r1, r8, r3, lsl #2
	ldr r4, [r1, #0x74]
	ldrh r0, [r8, #0x72]
	add r2, r2, #0xa
	cmp r0, r2
	movlo r2, r0
	mov r1, r4
	add r0, sb, #0x10
	bl MI_CpuCopy8
	ldr r0, _027E16F4 ; =_027F8878
	ldrh r1, [r4]
	ldr r7, [r0, #0x550]
	cmp r1, #0
	ldrh r5, [r7, #0xbe]
	bne _027E13F0
	ldrh r0, [sb, #0x14]
	cmp r0, #1
	blo _027E13F0
	add sl, sb, #0x1a
	mov r6, #0
	b _027E13E0
_027E13C4:
	ldrh r1, [sb, #0x16]
	mla r0, r1, r6, sl
	ldrb r0, [r0, #3]
	bl WMSP_GetRssi8
	cmp r0, r5
	movlo r5, r0
	add r6, r6, #1
_027E13E0:
	ldrh r0, [sb, #0x14]
	cmp r6, r0
	blt _027E13C4
	strh r5, [r7, #0xbe]
_027E13F0:
	bl OS_GetTick
	orr r0, r0, #1
	str r0, [sp, #8]
	ldr r0, _027E1718 ; =0x00008001
	orr r1, r1, #0
	rsb r0, r0, #0x18000
	ldrh r6, [r4]
	str r1, [sp, #0xc]
	add r5, r4, #0xa
	mov sl, #0
	str r0, [sp, #0x10]
	b _027E1588
_027E1420:
	ldrh r7, [r5, #4]
	ldrh r1, [r5]
	cmp r7, #1
	blo _027E1574
	cmp r7, #0xf
	bhi _027E1574
	cmp r1, #2
	blo _027E149C
	ldr r0, [sp, #0x10]
	cmp r1, r0
	beq _027E149C
	sub r0, r1, #2
	mov r0, r0, lsl #0x10
	movs r3, r0, lsr #0x10
	strh r3, [r5]
	ldrh r2, [r8, #0x86]
	mov r1, #1
	orr r1, r2, r1, lsl r7
	strh r1, [r8, #0x86]
	ldr r1, [sp, #8]
	add r0, r8, r7, lsl #3
	str r1, [r0, #0x738]
	ldr r1, [sp, #0xc]
	str r1, [r0, #0x73c]
	beq _027E1574
	mov r0, r7
	str r4, [sp]
	ldrh r1, [r5, #8]
	add r2, r5, #0xa
	bl WMSP_ParsePortPacket
	b _027E1574
_027E149C:
	cmp r1, #0
	bne _027E1574
	add r0, r8, r7, lsl #3
	ldr r2, [r0, #0x738]
	ldr r1, [r0, #0x73c]
	mov r0, #1
	mov r0, r0, lsl r7
	str r0, [sp, #4]
	mov r0, #1
	orr r6, r6, r0, lsl r7
	ldr ip, [r8, #0x7bc]
	ldr r0, [r8, #0x7b8]
	cmp ip, #0
	mov r3, #0
	cmpeq r0, #0
	beq _027E1574
	cmp r1, r3
	cmpeq r2, r3
	beq _027E1574
	ldr r3, [sp, #8]
	subs r3, r3, r2
	ldr r2, [sp, #0xc]
	sbc r1, r2, r1
	cmp r1, ip
	cmpeq r3, r0
	bls _027E1574
	bl WMSP_GetInternalRequestBuf
	movs r1, r0
	add r2, r8, r7, lsl #3
	mov r0, #0
	str r0, [r2, #0x738]
	str r0, [r2, #0x73c]
	beq _027E1544
	mov r0, #0x25
	str r0, [r1]
	ldr r0, [sp, #4]
	mov r2, #0
	str r0, [r1, #4]
	ldr r0, _027E1718 ; =0x00008001
	str r0, [r1, #8]
	ldr r0, _027E16FC ; =_027F7900
	bl OS_SendMessage
_027E1544:
	cmp r0, #0
	bne _027E1574
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r1, #0x16
	strh r1, [r0, #4]
	mov r1, #0x25
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
_027E1574:
	add r0, sl, #1
	mov r0, r0, lsl #0x10
	mov sl, r0, lsr #0x10
	ldrh r0, [r4, #6]
	add r5, r5, r0
_027E1588:
	ldrh r0, [r4, #4]
	cmp sl, r0
	blo _027E1420
	mov r0, r6, lsl #0x10
	mov r1, r0, lsr #0x10
	mov r0, #0
	bl WMSP_FlushSendQueue
	ldrh r0, [r4]
	cmp r0, #0
	movne fp, #1
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xe
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	mov r1, #0xb
	strh r1, [r0, #4]
	str r4, [r0, #8]
	bl WMSP_ReturnResult2Wm9
	ldrh r0, [r8, #0x70]
	eor r0, r0, #1
	strh r0, [r8, #0x70]
	bl OS_DisableInterrupts
	cmp fp, #0
	ldreqsh r1, [r8, #0x62]
	subeq r1, r1, #1
	streqh r1, [r8, #0x62]
	ldrsh r1, [r8, #0x64]
	cmp r1, #0
	subgt r1, r1, #1
	strgth r1, [r8, #0x64]
	ldrsh r1, [r8, #0x62]
	cmp r1, #0
	ldrgtsh r1, [r8, #0x64]
	cmpgt r1, #0
	movgt r4, #1
	movle r4, #0
	bl OS_RestoreInterrupts
	cmp r4, #0
	beq _027E19CC
	cmp fp, #1
	ldreqh r4, [sb, #0x10]
	ldrh r0, [r8, #0x44]
	ldrne r4, _027E171C ; =0x0000FFFF
	cmp r0, #0
	beq _027E1664
	ldr r0, _027E1720 ; =_0380B434
	bl OS_CancelAlarm
	str r4, [sp]
	ldr r1, [r8, #0x48]
	ldr r2, [r8, #0x4c]
	ldr r0, _027E1720 ; =_0380B434
	ldr r3, _027E1724 ; =WmspMPParentIntervalAlarmCallback
	bl OS_SetAlarm
	b _027E19CC
_027E1664:
	mov r0, r4
	bl WmspKickMPParent
	b _027E19CC
_027E1670:
	ldr r0, [r8, #0xc]
	mov r5, #0
	cmp r0, #0
	beq _027E19CC
	ldrh r0, [sb, #0xe]
	cmp r0, #0
	bne _027E16D0
	ldr r1, _027E1728 ; =0x048080F8
	mov r4, #1
	ldrh r0, [r1]
	ldrh r3, [r1, #2]
	ldrh r2, [r1]
	cmp r0, r2
	ldrhih r3, [r1, #2]
	mov r0, r2, asr #4
	orr r0, r0, r3, lsl #12
	ldrh r1, [r8, #0x82]
	mov r0, r0, lsl #0x10
	rsb r0, r1, r0, lsr #16
	mov r0, r0, lsl #0x10
	mov r0, r0, asr #0x10
	cmp r0, #0
	ble _027E19CC
	b _027E16D4
_027E16D0:
	mov r4, r5
_027E16D4:
	bl OS_DisableInterrupts
	ldrh r1, [r8, #0x84]
	mov r7, r0
	cmp r1, #0
	bne _027E172C
	bl OS_RestoreInterrupts
	b _027E19CC
	.align 2, 0
_027E16F0: .word _027F7878
_027E16F4: .word _027F8878
_027E16F8: .word 0x00000182
_027E16FC: .word _027F7900
_027E1700: .word 0x027FFF98
_027E1704: .word 0x00008002
_027E1708: .word 0x000005E4
_027E170C: .word _0380B408
_027E1710: .word 0x000082EA
_027E1714: .word WmspMaMultiPollAckAlarmCallback
_027E1718: .word 0x00008001
_027E171C: .word 0x0000FFFF
_027E1720: .word _0380B434
_027E1724: .word WmspMPParentIntervalAlarmCallback
_027E1728: .word 0x048080F8
_027E172C:
	ldr r0, _027E170C ; =_0380B408
	mov r1, #0
	strh r1, [r8, #0x84]
	ldrh r6, [r8, #0x90]
	bl OS_CancelAlarm
	mov r0, r7
	bl OS_RestoreInterrupts
	ldrh r3, [r8, #0x8c]
	mov r2, #1
	cmp r3, #0
	beq _027E1778
	cmp r4, #0
	bne _027E1774
	add r0, r8, #0x100
	ldrh r1, [sb, #0x3e]
	ldrh r0, [r0, #0x88]
	tst r1, r2, lsl r0
	bne _027E1778
_027E1774:
	mov r2, #0
_027E1778:
	cmp r3, #0
	movne r0, #0
	strneh r0, [r8, #0x8c]
	ldrh r0, [r8, #0x8e]
	cmp r0, #0
	beq _027E17B4
	mov r0, #0
	strh r0, [r8, #0x8e]
	cmp r2, #0
	movne r0, #1
	mov r1, r0, lsl #0x10
	mov r0, r4
	mov r1, r1, lsr #0x10
	bl WMSP_FlushSendQueue
	mov r5, r0
_027E17B4:
	cmp r6, #0
	beq _027E19CC
	bl WMSP_GetBuffer4Callback2Wm9
	mov r7, r0
	mov r0, #0xe
	strh r0, [r7]
	cmp r4, #0
	movne r0, #9
	strneh r0, [r7, #2]
	bne _027E1800
	add r0, r8, #0x100
	ldrh r2, [sb, #0x3e]
	ldrh r0, [r0, #0x88]
	mov r1, #1
	tst r2, r1, lsl r0
	movne r0, #0xf
	strneh r0, [r7, #2]
	moveq r0, #0
	streqh r0, [r7, #2]
_027E1800:
	mov r0, #0xd
	strh r0, [r7, #4]
	mov r0, #0
	str r0, [r7, #8]
	cmp r4, #0
	bne _027E1860
	ldrh r1, [sb, #0x1c]
	add r0, sb, #0x28
	strh r1, [r7, #0xc]
	ldrh r2, [sb, #0x1e]
	add r1, r7, #0x10
	strh r2, [r7, #0xe]
	mov r2, #6
	bl MI_CpuCopy8
	add r0, sb, #0x2e
	add r1, r7, #0x16
	mov r2, #6
	bl MI_CpuCopy8
	ldrh r0, [sb, #0x3a]
	strh r0, [r7, #0x1c]
	ldrh r0, [sb, #0x3c]
	strh r0, [r7, #0x1e]
	ldrh r0, [sb, #0x3e]
	strh r0, [r7, #0x20]
_027E1860:
	mov r0, r7
	bl WMSP_ReturnResult2Wm9
	cmp r6, #0
	beq _027E19CC
	cmp r5, #1
	ldrneh r0, [r8, #0x5e]
	cmpne r0, #0
	bne _027E18BC
	ldrh r0, [r8, #0x46]
	cmp r0, #0
	beq _027E18B4
	ldr r0, _027E1720 ; =_0380B434
	bl OS_CancelAlarm
	mov r0, #0
	str r0, [sp]
	ldr r1, [r8, #0x50]
	ldr r2, [r8, #0x54]
	ldr r0, _027E1720 ; =_0380B434
	ldr r3, _027E19FC ; =WmspMPChildIntervalAlarmCallback
	bl OS_SetAlarm
	b _027E19CC
_027E18B4:
	bl WmspKickMPChild
	b _027E19CC
_027E18BC:
	mov r1, #0
	strh r1, [r8, #0x5e]
	mov r0, #1
	strh r0, [r8, #0x60]
	strh r1, [r8, #0x88]
	b _027E19CC
_027E18D4:
	add r0, r8, #0x700
	ldrh r0, [r0, #0xcc]
	cmp r0, #1
	ldreqh r0, [sb, #0x10]
	cmpeq r0, #0x20
	bne _027E1948
	bl OS_DisableInterrupts
	mov r4, r0
	ldr r0, _027E170C ; =_0380B408
	bl OS_CancelAlarm
	mov r1, #0
	mov r0, r4
	strh r1, [r8, #0x84]
	bl OS_RestoreInterrupts
	mov r1, #0
	strh r1, [r8, #0x8a]
	mov r0, #1
	bl WMSP_FlushSendQueue
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	mov r1, #0x17
	strh r1, [r0, #4]
	mov r1, #1
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
	b _027E19CC
_027E1948:
	bl WMSP_GetInternalRequestBuf
	movs r1, r0
	moveq r0, #0
	beq _027E199C
	ldr r0, _027E1A00 ; =0x00008003
	mov r2, #0x25
	str r2, [r1]
	str r0, [r1, #8]
	ldrh r0, [r8]
	cmp r0, #9
	cmpne r0, #7
	ldreq r0, _027E1A04 ; =0x00007FFE
	streq r0, [r1, #4]
	beq _027E1990
	cmp r0, #0xa
	cmpne r0, #8
	moveq r0, #1
	streq r0, [r1, #4]
_027E1990:
	ldr r0, _027E16FC ; =_027F7900
	mov r2, #0
	bl OS_SendMessage
_027E199C:
	cmp r0, #0
	bne _027E19CC
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r1, #0x16
	strh r1, [r0, #4]
	mov r1, #0x25
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
_027E19CC:
	mov r0, sb
	bl WmspFreeBufOfWL
	b _027E08A0
_027E19D8:
	ldr r0, _027E16F0 ; =_027F7878
	mov r1, sb
	add r0, r0, #0x58
	mov r2, #1
	bl OS_SendMessage
	b _027E08A0
_027E19F0:
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027E19FC: .word WmspMPChildIntervalAlarmCallback
_027E1A00: .word 0x00008003
_027E1A04: .word 0x00007FFE
	arm_func_end WMSP_IndicateThread

	arm_func_start WmspFreeBufOfWL
WmspFreeBufOfWL: ; 0x027E1A08
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	ldr r1, _027E1A3C ; =_027F8878
	mov r4, r0
	ldr r0, [r1, #0x544]
	ldr r1, [r1, #0x548]
	mov r2, r5
	bl OS_FreeToHeap
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E1A3C: .word _027F8878
	arm_func_end WmspFreeBufOfWL

	arm_func_start WMSP_GetRssi8
WMSP_GetRssi8: ; 0x027E1A40
	tst r0, #2
	mov r0, r0, asr #2
	addeq r0, r0, #0x19
	and r0, r0, #0xff
	bx lr
	arm_func_end WMSP_GetRssi8

	arm_func_start WMSP_RequestResumeMP
WMSP_RequestResumeMP: ; 0x027E1A54
	stmdb sp!, {r4, lr}
	ldr r0, _027E1ACC ; =_027F8878
	ldr r4, [r0, #0x550]
	bl WMSP_GetInternalRequestBuf
	movs r1, r0
	moveq r0, #0
	beq _027E1A8C
	mov r0, #0x2d
	str r0, [r1]
	ldrh r3, [r4, #0x68]
	ldr r0, _027E1AD0 ; =_027F7900
	mov r2, #0
	str r3, [r1, #4]
	bl OS_SendMessage
_027E1A8C:
	cmp r0, #0
	movne r0, #1
	strneh r0, [r4, #0x66]
	bne _027E1AC4
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r1, #0x16
	strh r1, [r0, #4]
	mov r1, #0x2d
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
_027E1AC4:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E1ACC: .word _027F8878
_027E1AD0: .word _027F7900
	arm_func_end WMSP_RequestResumeMP

	arm_func_start WmspMPParentIntervalAlarmCallback
WmspMPParentIntervalAlarmCallback: ; 0x027E1AD4
	ldr ip, _027E1AE4 ; =WmspKickMPParent
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bx ip
	.align 2, 0
_027E1AE4: .word WmspKickMPParent
	arm_func_end WmspMPParentIntervalAlarmCallback

	arm_func_start WmspKickMPParent
WmspKickMPParent: ; 0x027E1AE8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl WMSP_GetInternalRequestBuf
	movs r1, r0
	ldr r4, _027E1B64 ; =_027F7878
	moveq r0, #0
	beq _027E1B1C
	mov r0, #0x2b
	str r0, [r1]
	add r0, r4, #0x88
	mov r2, #0
	str r5, [r1, #4]
	bl OS_SendMessage
_027E1B1C:
	cmp r0, #0
	bne _027E1B5C
	add r0, r4, #0x1000
	ldr r0, [r0, #0x54c]
	cmp r0, #0
	beq _027E1B5C
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r1, #0x16
	strh r1, [r0, #4]
	mov r1, #0x2b
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
_027E1B5C:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E1B64: .word _027F7878
	arm_func_end WmspKickMPParent

	arm_func_start WmspMaMultiPollAckAlarmCallback
WmspMaMultiPollAckAlarmCallback: ; 0x027E1B68
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _027E1BF0 ; =_027F8878
	mov r2, #0x40
	ldr r0, [r1, #0x544]
	ldr r1, [r1, #0x548]
	ldr r5, _027E1BF4 ; =_027F7878
	bl OS_AllocFromHeap
	mov r4, r0
	ldr r1, _027E1BF8 ; =0x00000185
	ldr r0, _027E1BFC ; =_027F78A0
	strh r1, [r4, #0xc]
	mov r2, #0
	mov r1, r4
	strh r2, [r4, #0xe]
	bl OS_SendMessage
	cmp r0, #0
	bne _027E1BE8
	mov r0, r4
	bl WmspFreeBufOfWL
	add r0, r5, #0x1000
	ldr r0, [r0, #0x54c]
	cmp r0, #0
	beq _027E1BE8
	bl WMSP_GetBuffer4Callback2Wm9
	mov r2, #0x80
	strh r2, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r1, #0x16
	strh r1, [r0, #4]
	strh r2, [r0, #6]
	bl WMSP_ReturnResult2Wm9
_027E1BE8:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E1BF0: .word _027F8878
_027E1BF4: .word _027F7878
_027E1BF8: .word 0x00000185
_027E1BFC: .word _027F78A0
	arm_func_end WmspMaMultiPollAckAlarmCallback

	arm_func_start WmspMPChildIntervalAlarmCallback
WmspMPChildIntervalAlarmCallback: ; 0x027E1C00
	ldr ip, _027E1C08 ; =WmspKickMPChild
	bx ip
	.align 2, 0
_027E1C08: .word WmspKickMPChild
	arm_func_end WmspMPChildIntervalAlarmCallback

	arm_func_start WmspKickMPChild
WmspKickMPChild: ; 0x027E1C0C
	stmdb sp!, {r4, lr}
	bl WMSP_GetInternalRequestBuf
	ldr r2, _027E1C94 ; =_027F8878
	movs r1, r0
	ldr r0, [r2, #0x550]
	mov r2, #0
	strh r2, [r0, #0x5e]
	strh r2, [r0, #0x60]
	ldr r4, _027E1C98 ; =_027F7878
	strh r2, [r0, #0x88]
	beq _027E1C4C
	mov r3, #0x2c
	add r0, r4, #0x88
	str r3, [r1]
	bl OS_SendMessage
	mov r2, r0
_027E1C4C:
	cmp r2, #0
	bne _027E1C8C
	add r0, r4, #0x1000
	ldr r0, [r0, #0x54c]
	cmp r0, #0
	beq _027E1C8C
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x80
	strh r1, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r1, #0x16
	strh r1, [r0, #4]
	mov r1, #0x2c
	strh r1, [r0, #6]
	bl WMSP_ReturnResult2Wm9
_027E1C8C:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E1C94: .word _027F8878
_027E1C98: .word _027F7878
	arm_func_end WmspKickMPChild

	arm_func_start WMSP_InitAlarm
WMSP_InitAlarm: ; 0x027E1C9C
	stmdb sp!, {r3, lr}
	ldr r0, _027E1CB8 ; =_0380B434
	bl OS_CreateAlarm
	ldr r0, _027E1CBC ; =_0380B408
	bl OS_CreateAlarm
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027E1CB8: .word _0380B434
_027E1CBC: .word _0380B408
	arm_func_end WMSP_InitAlarm
