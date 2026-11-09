	.include "asm/macros.inc"
	.include "asm/include/spi_mic.inc"

	.text

	arm_func_start MIC_Init
MIC_Init: ; 0x03805360
	ldr r0, _0380539C ; =_0380B1FC
	mov r3, #0
	str r3, [r0, #0x20]
	ldr r0, _038053A0 ; =_0380B1FC
	mov r2, r3
_03805374:
	mov r1, r3, lsl #1
	add r3, r3, #1
	strh r2, [r0, r1]
	cmp r3, #0x10
	blt _03805374
	ldr r1, _038053A4 ; =0x0400010E
	ldrh r0, [r1]
	bic r0, r0, #0x80
	strh r0, [r1]
	bx lr
	.align 2, 0
_0380539C: .word _0380B1FC
_038053A0: .word _0380B1FC
_038053A4: .word 0x0400010E
	arm_func_end MIC_Init

	arm_func_start MIC_AnalyzeCommand
MIC_AnalyzeCommand: ; 0x038053A8
	stmdb sp!, {r4, lr}
	tst r0, #0x2000000
	beq _038053D4
	ldr r1, _03805660 ; =_0380B1FC
	mov r4, #0
	mov r3, r4
_038053C0:
	mov r2, r4, lsl #1
	add r4, r4, #1
	strh r3, [r1, r2]
	cmp r4, #0x10
	blt _038053C0
_038053D4:
	ldr r1, _03805660 ; =_0380B1FC
	and r2, r0, #0xf0000
	mov r2, r2, lsr #0x10
	mov r2, r2, lsl #1
	strh r0, [r1, r2]
	tst r0, #0x1000000
	beq _03805658
	ldr r1, _03805664 ; =_0380B1FC
	ldrh r2, [r1]
	and r0, r2, #0xff00
	mov r0, r0, lsl #8
	mov r4, r0, lsr #0x10
	sub r0, r4, #0x40
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _0380564C
_03805414: ; jump table
	b _03805424 ; case 0
	b _03805460 ; case 1
	b _03805564 ; case 2
	b _038055C8 ; case 3
_03805424:
	mov r1, r4
	and r3, r2, #0xff
	mov r0, #2
	mov r2, #1
	bl SPIi_SetEntry
	cmp r0, #0
	bne _0380544C
	mov r0, r4
	mov r1, #4
	bl SPIi_ReturnResult
_0380544C:
	ldr r0, _03805668 ; =0x027FFF94
	mov r1, #0
	strh r1, [r0]
	str r1, [r0, #-4]
	b _03805658
_03805460:
	ldr r0, [r1, #0x20]
	cmp r0, #0
	beq _0380547C
	mov r0, r4
	mov r1, #3
	bl SPIi_ReturnResult
	b _03805658
_0380547C:
	and r0, r2, #0xff
	strh r0, [r1, #0x24]
	ldrh r2, [r1, #2]
	ldrh r0, [r1, #4]
	orr r3, r0, r2, lsl #16
	cmp r3, #0x2000000
	blo _038054A0
	cmp r3, #0x2400000
	blo _038054B0
_038054A0:
	mov r0, r4
	mov r1, #2
	bl SPIi_ReturnResult
	b _03805658
_038054B0:
	str r3, [r1, #0x28]
	ldrh r2, [r1, #6]
	ldrh r0, [r1, #8]
	orr r2, r0, r2, lsl #16
	add r0, r3, r2
	cmp r0, #0x2400000
	bls _038054DC
	mov r0, r4
	mov r1, #2
	bl SPIi_ReturnResult
	b _03805658
_038054DC:
	str r2, [r1, #0x30]
	ldrh r2, [r1, #0xa]
	ldrh r0, [r1, #0xc]
	orr r0, r0, r2, lsl #16
	bl MicSetTimerValue
	cmp r0, #0
	bne _03805508
	mov r0, r4
	mov r1, #2
	bl SPIi_ReturnResult
	b _03805658
_03805508:
	ldr r3, _03805664 ; =_0380B1FC
	mov r2, #0
	str r2, [r3, #0x2c]
	ldrh r0, [r3, #0x24]
	mov r1, r4
	and ip, r0, #7
	mov r0, #2
	strh ip, [r3, #0x26]
	bl SPIi_SetEntry
	cmp r0, #0
	bne _03805544
	mov r0, r4
	mov r1, #4
	bl SPIi_ReturnResult
	b _03805658
_03805544:
	ldr r1, _03805668 ; =0x027FFF94
	mov r2, #0
	strh r2, [r1]
	ldr r0, _03805664 ; =_0380B1FC
	str r2, [r1, #-4]
	mov r1, #1
	str r1, [r0, #0x20]
	b _03805658
_03805564:
	ldr r0, [r1, #0x20]
	cmp r0, #2
	beq _03805580
	mov r0, r4
	mov r1, #3
	bl SPIi_ReturnResult
	b _03805658
_03805580:
	mov r1, r4
	mov r0, #2
	mov r2, #0
	bl SPIi_SetEntry
	cmp r0, #0
	bne _038055A8
	mov r0, r4
	mov r1, #4
	bl SPIi_ReturnResult
	b _03805658
_038055A8:
	ldr r0, _03805664 ; =_0380B1FC
	mov r2, #3
	ldr r1, _0380566C ; =0x0400010E
	str r2, [r0, #0x20]
	ldrh r0, [r1]
	bic r0, r0, #0x80
	strh r0, [r1]
	b _03805658
_038055C8:
	ldr r0, [r1, #0x20]
	cmp r0, #2
	beq _038055E4
	mov r0, r4
	mov r1, #3
	bl SPIi_ReturnResult
	b _03805658
_038055E4:
	ldrh r2, [r1, #2]
	ldrh r0, [r1, #4]
	orr r0, r0, r2, lsl #16
	bl MicSetTimerValue
	cmp r0, #0
	bne _0380560C
	mov r0, r4
	mov r1, #2
	bl SPIi_ReturnResult
	b _03805658
_0380560C:
	bl OS_DisableInterrupts
	ldr r3, _0380566C ; =0x0400010E
	ldr r1, _03805664 ; =_0380B1FC
	ldrh r2, [r3]
	bic r2, r2, #0x80
	strh r2, [r3]
	ldrh r2, [r1, #0x34]
	strh r2, [r3, #-2]
	ldrh r1, [r1, #0x36]
	orr r1, r1, #0xc0
	strh r1, [r3]
	bl OS_RestoreInterrupts
	mov r0, r4
	mov r1, #0
	bl SPIi_ReturnResult
	b _03805658
_0380564C:
	mov r0, r4
	mov r1, #1
	bl SPIi_ReturnResult
_03805658:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_03805660: .word _0380B1FC
_03805664: .word _0380B1FC
_03805668: .word 0x027FFF94
_0380566C: .word 0x0400010E
	arm_func_end MIC_AnalyzeCommand

	arm_func_start MicSetTimerValue
MicSetTimerValue: ; 0x03805670
	cmp r0, #0x10000
	bhs _03805694
	ldr r1, _03805710 ; =_0380B1FC
	mov r2, #0
	strh r2, [r1, #0x36]
	rsb r0, r0, #0x10000
	strh r0, [r1, #0x34]
	mov r0, #1
	bx lr
_03805694:
	cmp r0, #0x400000
	bhs _038056BC
	ldr r1, _03805710 ; =_0380B1FC
	mov r3, #1
	mov r0, r0, lsr #6
	rsb r2, r0, #0x10000
	strh r3, [r1, #0x36]
	mov r0, r3
	strh r2, [r1, #0x34]
	bx lr
_038056BC:
	cmp r0, #0x1000000
	bhs _038056E4
	ldr r1, _03805710 ; =_0380B1FC
	mov r2, #2
	mov r0, r0, lsr #8
	strh r2, [r1, #0x36]
	rsb r0, r0, #0x10000
	strh r0, [r1, #0x34]
	mov r0, #1
	bx lr
_038056E4:
	cmp r0, #0x4000000
	movhs r0, #0
	bxhs lr
	ldr r1, _03805710 ; =_0380B1FC
	mov r2, #3
	mov r0, r0, lsr #0xa
	strh r2, [r1, #0x36]
	rsb r0, r0, #0x10000
	strh r0, [r1, #0x34]
	mov r0, #1
	bx lr
	.align 2, 0
_03805710: .word _0380B1FC
	arm_func_end MicSetTimerValue

	arm_func_start MIC_ExecuteProcess
MIC_ExecuteProcess: ; 0x03805714
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	ldr r2, [r4, #4]
	cmp r2, #0x40
	beq _0380573C
	cmp r2, #0x41
	beq _038057EC
	cmp r2, #0x42
	beq _03805884
	b _03805920
_0380573C:
	bl OS_DisableInterrupts
	mov r5, r0
	mov r0, #2
	bl SPIi_CheckException
	cmp r0, #0
	bne _03805774
	mov r0, r5
	bl OS_RestoreInterrupts
	ldr r0, [r4, #4]
	mov r1, #4
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	b _03805920
_03805774:
	mov r0, #2
	bl SPIi_GetException
	mov r0, r5
	bl OS_RestoreInterrupts
	ldr r0, [r4, #8]
	and r0, r0, #1
	cmp r0, #1
	bne _038057A8
	bl MIC_ExecSampling12
	ldr r1, [r4, #8]
	tst r1, #2
	eorne r0, r0, #0x8000
	b _038057B8
_038057A8:
	bl MIC_ExecSampling8
	ldr r1, [r4, #8]
	tst r1, #2
	eorne r0, r0, #0x80
_038057B8:
	ldr r1, _03805928 ; =0x027FFF94
	movne r0, r0, lsl #0x10
	movne r0, r0, lsr #0x10
	strh r0, [r1]
	str r1, [r1, #-4]
	ldr r0, [r4, #4]
	mov r1, #0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	mov r0, #2
	bl SPIi_ReleaseException
	b _03805920
_038057EC:
	ldr r0, _0380592C ; =_0380B1FC
	ldr r1, [r0, #0x20]
	cmp r1, #1
	bne _03805870
	mov r1, #0
	strh r1, [r0, #0x3a]
	strh r1, [r0, #0x38]
	bl OS_DisableInterrupts
	mov r5, r0
	mov r0, #0x40
	bl OS_EnableIrqMask
	ldr r1, _03805930 ; =MIC_TimerHandler
	mov r0, #0x40
	bl MIC_SetIrqFunction
	bl MIC_EnableMultipleInterrupt
	ldr r1, _0380592C ; =_0380B1FC
	ldr r2, _03805934 ; =0x0400010C
	ldrh r3, [r1, #0x34]
	mov r0, r5
	strh r3, [r2]
	ldrh r1, [r1, #0x36]
	orr r1, r1, #0xc0
	strh r1, [r2, #2]
	bl OS_RestoreInterrupts
	ldr r0, [r4, #4]
	mov r1, #0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl SPIi_ReturnResult
	ldr r0, _0380592C ; =_0380B1FC
	mov r1, #2
	str r1, [r0, #0x20]
	b _03805920
_03805870:
	mov r0, r2, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, #3
	bl SPIi_ReturnResult
	b _03805920
_03805884:
	ldr r0, _0380592C ; =_0380B1FC
	ldr r1, [r0, #0x20]
	sub r0, r1, #3
	cmp r0, #1
	bhi _03805900
	ldr r1, _03805938 ; =0x0400010E
	ldrh r0, [r1]
	bic r0, r0, #0x80
	strh r0, [r1]
	bl OS_DisableInterrupts
	mov r4, r0
	mov r0, #0x40
	mov r1, #0
	bl MIC_SetIrqFunction
	bl MIC_DisableMultipleInterrupt
	mov r0, r4
	bl OS_RestoreInterrupts
	ldr r0, _0380592C ; =_0380B1FC
	mov r1, #0
	ldr r0, [r0, #0x20]
	cmp r0, #3
	bne _038058E8
	mov r0, #0x42
	bl SPIi_ReturnResult
	b _038058F0
_038058E8:
	mov r0, #0x51
	bl SPIi_ReturnResult
_038058F0:
	ldr r0, _0380592C ; =_0380B1FC
	mov r1, #0
	str r1, [r0, #0x20]
	b _03805920
_03805900:
	cmp r1, #3
	mov r1, #3
	bne _03805918
	mov r0, #0x42
	bl SPIi_ReturnResult
	b _03805920
_03805918:
	mov r0, #0x51
	bl SPIi_ReturnResult
_03805920:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_03805928: .word 0x027FFF94
_0380592C: .word _0380B1FC
_03805930: .word MIC_TimerHandler
_03805934: .word 0x0400010C
_03805938: .word 0x0400010E
	arm_func_end MIC_ExecuteProcess

	arm_func_start MIC_TimerHandler
MIC_TimerHandler: ; 0x0380593C
	stmdb sp!, {r3, lr}
	bl MicTimerHandler
	ldr r3, _03805968 ; =0x0380FFF8
	ldr r0, _0380596C ; =0x04000214
	ldr r2, [r3]
	mov r1, #0x40
	orr r2, r2, #0x40
	str r2, [r3]
	str r1, [r0]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03805968: .word 0x0380FFF8
_0380596C: .word 0x04000214
	arm_func_end MIC_TimerHandler

	arm_func_start MicTimerHandler
MicTimerHandler: ; 0x03805970
	stmdb sp!, {r4, r5, r6, r7, lr}
	ldr r4, _03805B00 ; =_0380B1FC
	ldrh r5, [r4, #0x26]
	and r0, r5, #4
	cmp r0, #4
	ldrh r6, [r4, #0x38]
	bne _03805990
	b _03805994
_03805990:
	ldrh r7, [r4, #0x3a]
_03805994:
	beq _0380599C
	b _038059A0
_0380599C:
	ldr r7, _03805B04 ; =0x0000FFFF
_038059A0:
	bl SPIi_CheckEntry
	cmp r0, #0
	bne _03805A0C
	mov r0, #2
	bl SPIi_CheckException
	cmp r0, #0
	beq _03805A0C
	and r0, r5, #1
	cmp r0, #1
	bne _038059EC
	bl MIC_ExecSampling12
	tst r5, #2
	beq _038059D8
	b _038059DC
_038059D8:
	mov r7, r0
_038059DC:
	bne _038059E4
	b _038059E8
_038059E4:
	eor r7, r0, #0x8000
_038059E8:
	b _03805A0C
_038059EC:
	bl MIC_ExecSampling8
	tst r5, #2
	beq _038059FC
	b _03805A00
_038059FC:
	mov r7, r0
_03805A00:
	bne _03805A08
	b _03805A0C
_03805A08:
	eor r7, r0, #0x80
_03805A0C:
	and r0, r5, #1
	ldr r3, _03805B08 ; =0x027FFC00
	ldr r1, [r4, #0x2c]
	cmp r0, #1
	bne _03805A3C
	ldr r2, [r4, #0x28]
	strh r7, [r2, r1]!
	str r2, [r3, #0x390]
	add r3, r3, #0x394
	strh r7, [r3]
	add r1, r1, #2
	b _03805A74
_03805A3C:
	and r7, r7, #0xff
	tst r1, #1
	bne _03805A54
	mov r6, r7
	add r1, r1, #1
	b _03805A74
_03805A54:
	orr r0, r6, r7, lsl #8
	ldr r2, [r4, #0x28]
	sub r1, r1, #1
	strh r0, [r2, r1]!
	str r2, [r3, #0x390]
	add r3, r3, #0x394
	strh r0, [r3]
	add r1, r1, #2
_03805A74:
	strh r6, [r4, #0x38]
	strh r7, [r4, #0x3a]
	ldr r0, [r4, #0x30]
	cmp r1, r0
	bhs _03805A8C
	b _03805A90
_03805A8C:
	mov r1, #0
_03805A90:
	str r1, [r4, #0x2c]
	blo _03805AF8
	ldrh r0, [r4, #0x24]
	and r0, r0, #0x10
	cmp r0, #0x10
	bne _03805AB8
	mov r0, #0x51
	mov r1, #0
	bl SPIi_ReturnResult
	b _03805AF8
_03805AB8:
	mov r0, #2
	mov r1, #0x42
	mov r2, #0
	bl SPIi_SetEntry
	cmp r0, #0
	bne _03805AE0
	mov r0, #0x51
	mov r1, #4
	bl SPIi_ReturnResult
	b _03805AF8
_03805AE0:
	mov r0, #4
	str r0, [r4, #0x20]
	ldr r1, _03805B0C ; =0x0400010E
	ldrh r0, [r1]
	bic r0, r0, #0x80
	strh r0, [r1]
_03805AF8:
	ldmia sp!, {r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_03805B00: .word _0380B1FC
_03805B04: .word 0x0000FFFF
_03805B08: .word 0x027FFC00
_03805B0C: .word 0x0400010E
	arm_func_end MicTimerHandler
