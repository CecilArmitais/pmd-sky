	.include "asm/macros.inc"
	.include "include/util.inc"

	.text

	arm_func_start WCM_CompareBssID
WCM_CompareBssID: ; 0x022D7468
	mov ip, #0
_022D746C:
	ldrb r3, [r0, ip]
	ldrb r2, [r1, ip]
	cmp r3, r2
	movne r0, #0
	bxne lr
	add ip, ip, #1
	cmp ip, #6
	blt _022D746C
	mov r0, #1
	bx lr
	arm_func_end WCM_CompareBssID

	arm_func_start WCM_GetLinkLevel
WCM_GetLinkLevel: ; 0x022D7494
	stmdb sp!, {r3, r4, r5, lr}
	bl OS_DisableInterrupts
	mov r4, r0
	bl WCMi_GetSystemWork
	cmp r0, #0
	mov r5, #0
	beq _022D74C8
	add r0, r0, #0x2000
	ldr r0, [r0, #0x260]
	cmp r0, #9
	bne _022D74C8
	bl WcmGetLinkLevel
	mov r5, r0
_022D74C8:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end WCM_GetLinkLevel

	arm_func_start WCMi_GetRssiAverage
WCMi_GetRssiAverage: ; 0x022D74D8
	stmdb sp!, {r3, lr}
	ldr r1, _022D7550 ; =ov00_02326C7C
	mov r0, #0
	ldrb r1, [r1]
	cmp r1, #0x10
	bls _022D751C
	ldr r3, _022D7554 ; =ov00_02326C80
	mov r2, r0
_022D74F8:
	ldrb r1, [r3], #1
	add r2, r2, #1
	cmp r2, #0x10
	add r0, r0, r1
	blt _022D74F8
	mov r1, r0, asr #3
	add r0, r0, r1, lsr #28
	mov r0, r0, asr #4
	b _022D7548
_022D751C:
	cmp r1, #0
	beq _022D7548
	mov ip, r0
	ble _022D7544
	ldr r3, _022D7554 ; =ov00_02326C80
_022D7530:
	ldrb r2, [r3], #1
	add ip, ip, #1
	cmp ip, r1
	add r0, r0, r2
	blt _022D7530
_022D7544:
	bl _s32_div_f
_022D7548:
	and r0, r0, #0xff
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D7550: .word ov00_02326C7C
_022D7554: .word ov00_02326C80
	arm_func_end WCMi_GetRssiAverage

	arm_func_start WcmGetLinkLevel
WcmGetLinkLevel: ; 0x022D7558
	stmdb sp!, {r3, lr}
	bl WCMi_GetRssiAverage
	mov r1, #0
	cmp r0, #0x1c
	movhs r1, #3
	bhs _022D7584
	cmp r0, #0x16
	movhs r1, #2
	bhs _022D7584
	cmp r0, #0x10
	movhs r1, #1
_022D7584:
	mov r0, r1
	ldmia sp!, {r3, pc}
	arm_func_end WcmGetLinkLevel

	arm_func_start WCMi_ShelterRssi
WCMi_ShelterRssi: ; 0x022D758C
	stmdb sp!, {r3, lr}
	ldr r2, _022D75E4 ; =ov00_02326C7C
	tst r0, #2
	ldrb ip, [r2]
	mov r0, r0, asr #2
	addeq r0, r0, #0x19
	mov r1, ip, lsr #0x1f
	and lr, r0, #0xff
	rsb r0, r1, ip, lsl #28
	ldr r3, _022D75E8 ; =ov00_02326C80
	add r0, r1, r0, ror #28
	strb lr, [r3, r0]
	add r0, ip, #1
	cmp ip, #0x10
	strlob r0, [r2]
	ldmloia sp!, {r3, pc}
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #28
	add r0, r1, r0, ror #28
	add r0, r0, #0x10
	strb r0, [r2]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D75E4: .word ov00_02326C7C
_022D75E8: .word ov00_02326C80
	arm_func_end WCMi_ShelterRssi

