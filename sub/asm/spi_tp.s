	.include "asm/macros.inc"
	.include "asm/include/spi_tp.inc"

	.text

	arm_func_start TP_Init
TP_Init: ; 0x03803D50
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r0, _03803E1C ; =_03809D70
	mov r3, #0
	str r3, [r0, #0x24]
	mov r1, #0x14
	str r1, [r0, #0x28]
	str r1, [r0, #0x2c]
	ldr r0, _03803E20 ; =_03809D74
	mov r2, r3
_03803D74:
	mov r1, r3, lsl #1
	add r3, r3, #1
	strh r2, [r0, r1]
	cmp r3, #0x10
	blt _03803D74
	bl OS_IsVAlarmAvailable
	cmp r0, #0
	bne _03803D98
	bl OS_InitVAlarm
_03803D98:
	ldr r7, _03803E24 ; =_03809DA0
	ldr r5, _03803E28 ; =0x54505641
	mov r8, #0
	mov r4, #0x28
_03803DA8:
	mul r6, r8, r4
	add r0, r7, r6
	bl OS_CreateVAlarm
	mov r1, r5
	add r0, r7, r6
	bl OS_SetVAlarmTag
	add r8, r8, #1
	cmp r8, #4
	blt _03803DA8
	ldr r2, _03803E2C ; =0x040001C0
_03803DD0:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _03803DD0
	ldr r1, _03803E30 ; =0x00008A01
	ldr r0, _03803E34 ; =0x040001C2
	strh r1, [r2]
	mov r1, #0x84
	strh r1, [r0]
	sub r1, r0, #2
_03803DF4:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _03803DF4
	bl sub_03803E3C
	ldr r1, _03803E38 ; =0x00008201
	ldr r0, _03803E2C ; =0x040001C0
	strh r1, [r0]
	bl sub_03803E3C
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_03803E1C: .word _03809D70
_03803E20: .word _03809D74
_03803E24: .word _03809DA0
_03803E28: .word 0x54505641
_03803E2C: .word 0x040001C0
_03803E30: .word 0x00008A01
_03803E34: .word 0x040001C2
_03803E38: .word 0x00008201
	arm_func_end TP_Init

	arm_func_start sub_03803E3C
sub_03803E3C: ; 0x03803E3C
	ldr r0, _03803E5C ; =0x040001C2
	mov r1, #0
	strh r1, [r0]
	sub r1, r0, #2
_03803E4C:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _03803E4C
	bx lr
	.align 2, 0
_03803E5C: .word 0x040001C2
	arm_func_end sub_03803E3C

	arm_func_start TP_AnalyzeCommand
TP_AnalyzeCommand: ; 0x03803E60
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	tst r0, #0x2000000
	beq _03803E90
	ldr r1, _0380403C ; =_03809D74
	mov r4, #0
	mov r3, r4
_03803E7C:
	mov r2, r4, lsl #1
	add r4, r4, #1
	strh r3, [r1, r2]
	cmp r4, #0x10
	blt _03803E7C
_03803E90:
	ldr r1, _0380403C ; =_03809D74
	and r2, r0, #0xf0000
	mov r2, r2, lsr #0x10
	mov r2, r2, lsl #1
	strh r0, [r1, r2]
	tst r0, #0x1000000
	beq _03804030
	ldr r2, _03804040 ; =_03809D70
	ldrh r1, [r2, #4]
	and r0, r1, #0xff00
	mov r0, r0, lsl #8
	mov r4, r0, lsr #0x10
	cmp r4, #3
	addls pc, pc, r4, lsl #2
	b _03804024
_03803ECC: ; jump table
	b _03803F10 ; case 0
	b _03803F38 ; case 1
	b _03803FD4 ; case 2
	b _03803EDC ; case 3
_03803EDC:
	and r0, r1, #0xff
	mov r0, r0, lsl #0x10
	movs r3, r0, lsr #0x10
	mov r0, #3
	bne _03803EFC
	mov r1, #2
	bl SPIi_ReturnResult
	b _03804030
_03803EFC:
	str r3, [r2, #0x28]
	mov r1, #0
	str r3, [r2, #0x2c]
	bl SPIi_ReturnResult
	b _03804030
_03803F10:
	mov r0, #0
	mov r1, r4
	mov r2, r0
	bl SPIi_SetEntry
	cmp r0, #0
	bne _03804030
	mov r0, r4
	mov r1, #4
	bl SPIi_ReturnResult
	b _03804030
_03803F38:
	ldr r0, [r2, #0x24]
	cmp r0, #0
	beq _03803F54
	mov r0, r4
	mov r1, #3
	bl SPIi_ReturnResult
	b _03804030
_03803F54:
	and r0, r1, #0xff
	mov r0, r0, lsl #0x10
	movs r3, r0, lsr #0x10
	beq _03803F6C
	cmp r3, #4
	bls _03803F7C
_03803F6C:
	mov r0, r4
	mov r1, #2
	bl SPIi_ReturnResult
	b _03804030
_03803F7C:
	ldrh ip, [r2, #6]
	ldr r0, _03804044 ; =0x00000107
	cmp ip, r0
	blo _03803F9C
	mov r0, r4
	mov r1, #2
	bl SPIi_ReturnResult
	b _03804030
_03803F9C:
	mov r1, r4
	mov r0, #0
	mov r2, #2
	str ip, [sp]
	bl SPIi_SetEntry
	cmp r0, #0
	ldrne r0, _03804040 ; =_03809D70
	movne r1, #1
	strne r1, [r0, #0x24]
	bne _03804030
	mov r0, r4
	mov r1, #4
	bl SPIi_ReturnResult
	b _03804030
_03803FD4:
	ldr r0, [r2, #0x24]
	cmp r0, #2
	beq _03803FF0
	mov r0, r4
	mov r1, #3
	bl SPIi_ReturnResult
	b _03804030
_03803FF0:
	mov r0, #0
	mov r1, r4
	mov r2, r0
	bl SPIi_SetEntry
	cmp r0, #0
	ldrne r0, _03804040 ; =_03809D70
	movne r1, #3
	strne r1, [r0, #0x24]
	bne _03804030
	mov r0, r4
	mov r1, #4
	bl SPIi_ReturnResult
	b _03804030
_03804024:
	mov r0, r4
	mov r1, #1
	bl SPIi_ReturnResult
_03804030:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	.align 2, 0
_0380403C: .word _03809D74
_03804040: .word _03809D70
_03804044: .word 0x00000107
	arm_func_end TP_AnalyzeCommand

	arm_func_start TP_ExecuteProcess
TP_ExecuteProcess: ; 0x03804048
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	mov sl, r0
	ldr r1, [sl, #4]
	cmp r1, #2
	bhi _0380407C
	cmp r1, #0
	beq _03804094
	cmp r1, #1
	beq _03804200
	cmp r1, #2
	beq _038042C8
	b _03804314
_0380407C:
	cmp r1, #0x10
	bne _03804314
	ldr r0, _03804320 ; =_03809D70
	ldr r0, [r0, #0x24]
	cmp r0, #2
	bne _03804314
_03804094:
	bl OS_DisableInterrupts
	mov r4, r0
	mov r0, #0
	bl SPIi_CheckException
	cmp r0, #0
	bne _038040CC
	mov r0, r4
	bl OS_RestoreInterrupts
	ldr r0, [sl, #4]
	mov r1, #4
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	b _03804314
_038040CC:
	mov r0, #0
	bl SPIi_GetException
	mov r0, r4
	bl OS_RestoreInterrupts
	ldr r1, _03804320 ; =_03809D70
	add r0, sp, #8
	ldr r1, [r1, #0x28]
	add r2, sp, #4
	bl TP_ExecSampling
	ldr r0, [sp, #8]
	ldrh r2, [sp, #4]
	mov r1, r0, lsl #7
	movs r1, r1, lsr #0x1f
	ldreq r0, _03804320 ; =_03809D70
	moveq r1, #0
	streqb r1, [r0, #1]
	streqb r1, [r0]
	beq _038041AC
	mov r0, r0, lsl #5
	movs r0, r0, lsr #0x1e
	beq _0380415C
	ldr r0, _03804320 ; =_03809D70
	mov r3, #0
	strb r3, [r0]
	ldrb r1, [r0, #1]
	add r2, r1, #1
	and r1, r2, #0xff
	strb r2, [r0, #1]
	cmp r1, #4
	blo _038041AC
	strb r3, [r0, #1]
	ldr r1, [r0, #0x28]
	cmp r1, #0x23
	addlt r1, r1, #1
	strlt r1, [r0, #0x28]
	b _038041AC
_0380415C:
	ldr r0, _03804320 ; =_03809D70
	mov r4, #0
	strb r4, [r0, #1]
	ldr r3, [r0, #0x28]
	cmp r2, r3, asr #1
	strgeb r4, [r0]
	bge _038041AC
	ldrb r1, [r0]
	add r2, r1, #1
	and r1, r2, #0xff
	strb r2, [r0]
	cmp r1, #4
	blo _038041AC
	strb r4, [r0]
	ldr r1, [r0, #0x2c]
	cmp r3, r1
	subgt r1, r3, #1
	strgt r1, [r0, #0x28]
	movgt r1, #3
	strgtb r1, [r0, #1]
_038041AC:
	ldrh r0, [sp, #8]
	ldr r1, _03804324 ; =0x027FFFAA
	strh r0, [r1]
	ldrh r0, [sp, #0xa]
	strh r0, [r1, #2]
	ldr r0, [sl, #4]
	cmp r0, #0
	bne _038041E0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #0
	bl SPIi_ReturnResult
	b _038041F4
_038041E0:
	ldr r1, [sl, #8]
	mov r0, r0, lsl #0x10
	and r1, r1, #0xff
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
_038041F4:
	mov r0, #0
	bl SPIi_ReleaseException
	b _03804314
_03804200:
	ldr r0, _03804320 ; =_03809D70
	ldr r0, [r0, #0x24]
	cmp r0, #1
	bne _038042B4
	ldr r8, _03804328 ; =0x00000107
	ldr r6, _0380432C ; =_03809D74
	ldr r5, _03804330 ; =_03809DA0
	mov sb, #0
	mov r7, #0xd7
	mov fp, #0xa
	mov r4, #0x28
	b _03804284
_03804230:
	mul r0, sb, r8
	bl _u32_div_f
	ldr r2, [sl, #0xc]
	mov r1, r8
	add r0, r2, r0
	bl _u32_div_f
	mov r0, r1, lsl #0x10
	mov r0, r0, lsr #0x10
	cmp r0, #0xc8
	blo _03804260
	cmp r0, #0xd7
	movlo r0, r7
_03804260:
	add r1, r6, sb, lsl #1
	strh r0, [r1, #0xcc]
	str sb, [sp]
	mla r0, sb, r4, r5
	ldrsh r1, [r1, #0xcc]
	ldr r3, _03804334 ; =TpVAlarmHandler
	mov r2, fp
	bl OS_SetPeriodicVAlarm
	add sb, sb, #1
_03804284:
	ldr r1, [sl, #8]
	cmp sb, r1
	blo _03804230
	ldr r0, [sl, #4]
	mov r1, #0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	ldr r0, _03804320 ; =_03809D70
	mov r1, #2
	str r1, [r0, #0x24]
	b _03804314
_038042B4:
	mov r0, r1, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #3
	bl SPIi_ReturnResult
	b _03804314
_038042C8:
	ldr r0, _03804320 ; =_03809D70
	ldr r0, [r0, #0x24]
	cmp r0, #3
	bne _03804304
	ldr r0, _03804338 ; =0x54505641
	bl OS_CancelVAlarms
	ldr r0, [sl, #4]
	mov r1, #0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	ldr r0, _03804320 ; =_03809D70
	mov r1, #0
	str r1, [r0, #0x24]
	b _03804314
_03804304:
	mov r0, r1, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #3
	bl SPIi_ReturnResult
_03804314:
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_03804320: .word _03809D70
_03804324: .word 0x027FFFAA
_03804328: .word 0x00000107
_0380432C: .word _03809D74
_03804330: .word _03809DA0
_03804334: .word TpVAlarmHandler
_03804338: .word 0x54505641
	arm_func_end TP_ExecuteProcess

	arm_func_start TpVAlarmHandler
TpVAlarmHandler: ; 0x0380433C
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r4, r0
	mov r3, r4
	mov r0, #0
	mov r1, #0x10
	mov r2, #1
	bl SPIi_SetEntry
	cmp r0, #0
	bne _03804394
	ldr r0, [sp]
	ldr r3, _038043A0 ; =0x027FFFAA
	bic r0, r0, #0x6000000
	orr r0, r0, #0x6000000
	str r0, [sp]
	ldrh r0, [sp]
	ldrh r2, [sp, #2]
	strh r0, [r3]
	and r1, r4, #0xff
	mov r0, #0x10
	strh r2, [r3, #2]
	bl SPIi_ReturnResult
_03804394:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	.align 2, 0
_038043A0: .word 0x027FFFAA
	arm_func_end TpVAlarmHandler
