	.include "asm/macros.inc"
	.include "include/dwcac_dwc_ac.inc"

	.text

	arm_func_start DWC_AC_Create
DWC_AC_Create: ; 0x022D75EC
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r2, [r4]
	mov r0, #1
	mov r1, #0x24
	blx r2
	mov r1, r0
	ldr r3, _022D778C ; =ov00_02326C90
	mov r0, #0
	mov r2, #0x24
	str r1, [r3, #0xc]
	bl MIi_CpuClear32
	ldr r0, _022D778C ; =ov00_02326C90
	ldr r1, [r4]
	ldr r3, [r0, #0xc]
	mov r2, #1
	str r1, [r3]
	ldr r0, [r4, #4]
	ldr r1, _022D7790 ; =0x00000D18
	str r0, [r3, #4]
	strb r2, [r3, #9]
	strb r2, [r3, #0x16]
	mov r0, #0x10
	strb r2, [r3, #8]
	bl DWCi_AC_Alloc
	ldr r2, _022D778C ; =ov00_02326C90
	mov r1, #0x2300
	str r0, [r2, #0x10]
	mov r0, #2
	bl DWCi_AC_Alloc
	ldr r2, _022D778C ; =ov00_02326C90
	mov r1, #0x58
	str r0, [r2]
	mov r0, #4
	bl DWCi_AC_Alloc
	ldr r2, _022D778C ; =ov00_02326C90
	mov r1, #0xc
	str r0, [r2, #4]
	mov r0, #8
	bl DWCi_AC_Alloc
	ldr r1, _022D778C ; =ov00_02326C90
	ldr r2, _022D7790 ; =0x00000D18
	str r0, [r1, #8]
	ldr r1, [r1, #0x10]
	mov r0, #0
	bl MIi_CpuClear32
	mov r0, #0
	ldr r1, _022D778C ; =ov00_02326C90
	mov r2, #0x2300
	ldr r1, [r1]
	bl MIi_CpuClear32
	mov r0, #0
	ldr r1, _022D778C ; =ov00_02326C90
	mov r2, #0x58
	ldr r1, [r1, #4]
	bl MIi_CpuClear32
	mov r0, #0
	ldr r1, _022D778C ; =ov00_02326C90
	mov r2, #0xc
	ldr r1, [r1, #8]
	bl MIi_CpuClear32
	ldr r1, _022D778C ; =ov00_02326C90
	ldrb r2, [r4, #8]
	ldr r0, [r1, #0x10]
	strb r2, [r0, #0xd0a]
	ldrb r3, [r0, #0xd0b]
	ldrb r2, [r4, #9]
	bic r3, r3, #3
	and r2, r2, #3
	orr r2, r3, r2
	strb r2, [r0, #0xd0b]
	ldr r3, [r1, #8]
	ldr r2, [r4]
	mov r1, #0
	str r2, [r3]
	ldr r2, [r4, #4]
	str r2, [r3, #4]
	str r1, [r3, #8]
	ldrb r2, [r0, #0xd0c]
	ldrb r1, [r4, #0xa]
	bic r2, r2, #0xf
	and r1, r1, #0xf
	orr r2, r2, r1
	strb r2, [r0, #0xd0c]
	ldrb r1, [r4, #0xb]
	and r2, r2, #0xff
	bic r2, r2, #0x30
	mov r1, r1, lsl #0x1e
	orr r1, r2, r1, lsr #26
	strb r1, [r0, #0xd0c]
	bl DWCi_BM_GetApInfo
	ldr r0, _022D778C ; =ov00_02326C90
	mov r1, #0x2300
	ldr r0, [r0]
	bl WCM_Init
	cmp r0, #1
	beq _022D7778
	cmp r0, #4
	ble _022D7784
_022D7778:
	bl DWCi_AC_FreeAll
	mov r0, #0
	ldmia sp!, {r4, pc}
_022D7784:
	mov r0, #1
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D778C: .word ov00_02326C90
_022D7790: .word 0x00000D18
	arm_func_end DWC_AC_Create

	arm_func_start DWC_AC_Process
DWC_AC_Process: ; 0x022D7794
	stmdb sp!, {r3, r4, r5, lr}
	bl DWCi_AC_GetPhase
	mov r5, r0
	cmp r5, #1
	bne _022D77B4
	bl DWCi_AC_Start
	mov r5, r0
	b _022D7828
_022D77B4:
	cmp r5, #7
	bhs _022D77DC
	bl OS_DisableInterrupts
	mov r4, r0
	bl DWCi_AC_SearchAP
	mov r5, r0
	bl DWCi_AC_SetPhase
	mov r0, r4
	bl OS_RestoreInterrupts
	b _022D7828
_022D77DC:
	cmp r5, #9
	bhs _022D77F0
	bl DWCi_AC_ConnectAP
	mov r5, r0
	b _022D7828
_022D77F0:
	cmp r5, #0xa
	bhs _022D7804
	bl DWCi_AC_ConnectRetryAP
	mov r5, r0
	b _022D7828
_022D7804:
	cmp r5, #0x10
	bhs _022D7818
	bl DWCi_AC_ConnectTest
	mov r5, r0
	b _022D7828
_022D7818:
	cmp r5, #0x11
	bne _022D7828
	bl DWCi_AC_Error
	mov r5, r0
_022D7828:
	mov r0, r5
	bl DWCi_AC_SetPhase
	cmp r5, #0x10
	bne _022D784C
	bl CheckDuplicate
	mov r4, r0
	bl Free_Disused
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
_022D784C:
	cmp r5, #0x12
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	bl Free_Disused
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWC_AC_Process

	arm_func_start DWC_AC_GetStatus
DWC_AC_GetStatus: ; 0x022D7864
	stmdb sp!, {r3, lr}
	bl DWCi_AC_GetPhase
	cmp r0, #1
	movls r0, #0
	ldmlsia sp!, {r3, pc}
	cmp r0, #7
	movlo r0, #1
	ldmloia sp!, {r3, pc}
	cmp r0, #9
	moveq r0, #4
	ldmeqia sp!, {r3, pc}
	cmp r0, #0xa
	movlo r0, #2
	ldmloia sp!, {r3, pc}
	cmp r0, #0xb
	moveq r0, #4
	ldmeqia sp!, {r3, pc}
	cmp r0, #0x10
	movlo r0, #3
	ldmloia sp!, {r3, pc}
	moveq r0, #5
	ldmeqia sp!, {r3, pc}
	cmp r0, #0x11
	moveq r0, #4
	ldmeqia sp!, {r3, pc}
	bl DWCi_AC_GetResult
	ldmia sp!, {r3, pc}
	arm_func_end DWC_AC_GetStatus

	arm_func_start DWC_AC_GetApType
DWC_AC_GetApType: ; 0x022D78D0
	stmdb sp!, {r4, lr}
	mov r4, #0xff
	bl DWCi_AC_GetPhase
	cmp r0, #0xa
	blo _022D78F4
	cmp r0, #0x10
	ldrls r0, _022D78FC ; =ov00_02326C90
	ldrls r0, [r0, #0xc]
	ldrlsb r4, [r0, #0x17]
_022D78F4:
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D78FC: .word ov00_02326C90
	arm_func_end DWC_AC_GetApType

	arm_func_start DWC_AC_GetApSpotInfo
DWC_AC_GetApSpotInfo: ; 0x022D7900
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, #0
	bl DWCi_AC_GetPhase
	cmp r0, #0xa
	blo _022D794C
	cmp r0, #0x10
	bhi _022D794C
	ldr r0, _022D7954 ; =ov00_02326C90
	ldr r2, [r0, #0xc]
	ldrb r0, [r2, #0x17]
	cmp r0, #4
	cmpne r0, #8
	bne _022D794C
	mov r1, r5
	add r0, r2, #0x18
	mov r2, #0xa
	bl MI_CpuCopy8
	mov r4, #1
_022D794C:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D7954: .word ov00_02326C90
	arm_func_end DWC_AC_GetApSpotInfo

	arm_func_start DWC_AC_Destroy
DWC_AC_Destroy: ; 0x022D7958
	stmdb sp!, {r3, lr}
	bl DWCi_AC_GetPhase
	strb r0, [sp]
	ands r0, r0, #0xff
	cmpne r0, #0x12
	bne _022D797C
	bl DWCi_AC_FreeAll
	mov r0, #1
	ldmia sp!, {r3, pc}
_022D797C:
	add r0, sp, #0
	bl DWCi_AC_CloseNetwork
	ldrb r0, [sp]
	bl DWCi_AC_SetPhase
	mov r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end DWC_AC_Destroy

	arm_func_start DWC_AC_SetSpecifyApEx
DWC_AC_SetSpecifyApEx: ; 0x022D7994
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	mov r5, r3
	mov r0, #1
	mov r7, r1
	mov r6, r2
	bl DWCi_AC_GetMemPtr
	mov r4, r0
	cmp r5, #0
	mov r2, #0xa
	beq _022D79D0
	mov r0, r5
	add r1, r4, #0x18
	bl MI_CpuCopy8
	b _022D79DC
_022D79D0:
	add r0, r4, #0x18
	mov r1, #0
	bl MI_CpuFill8
_022D79DC:
	ldr r3, [sp, #0x18]
	mov r0, r8
	mov r1, r7
	mov r2, r6
	strb r3, [r4, #0x22]
	bl DWC_AC_SetSpecifyAp
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end DWC_AC_SetSpecifyApEx

	arm_func_start DWC_AC_SetSpecifyAp
DWC_AC_SetSpecifyAp: ; 0x022D79F8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r0, #0x10
	mov r6, r1
	mov r5, r2
	bl DWCi_AC_GetMemPtr
	mov r4, r0
	ldrb r3, [r4, #0xd0c]
	mov r1, #0
	mov r2, #0xf0
	bic r3, r3, #0xf
	orr r3, r3, #1
	strb r3, [r4, #0xd0c]
	bl MI_CpuFill8
	mov r2, #0
_022D7A34:
	ldrb r1, [r7, r2]
	cmp r1, #0
	beq _022D7A54
	add r0, r4, r2
	add r2, r2, #1
	strb r1, [r0, #0x40]
	cmp r2, #0x20
	blt _022D7A34
_022D7A54:
	cmp r6, #0
	cmpne r5, #0
	bne _022D7A70
	ldrb r0, [r4, #0xe6]
	bic r0, r0, #3
	strb r0, [r4, #0xe6]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D7A70:
	cmp r5, #1
	moveq r2, #5
	beq _022D7A88
	cmp r5, #2
	moveq r2, #0xd
	movne r2, #0x10
_022D7A88:
	mov r0, r6
	add r1, r4, #0x80
	bl MI_CpuCopy8
	ldrb r1, [r4, #0xe6]
	and r0, r5, #0xff
	and r0, r0, #3
	bic r1, r1, #3
	orr r0, r1, r0
	strb r0, [r4, #0xe6]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end DWC_AC_SetSpecifyAp

	arm_func_start DWCi_AC_InsertApInfo
DWCi_AC_InsertApInfo: ; 0x022D7AB0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #0x10
	mov r4, r1
	bl DWCi_AC_GetMemPtr
	mov r1, r0
	mov r0, r4
	add r1, r1, r5, lsl #8
	mov r2, #0xf0
	bl MIi_CpuCopy32
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCi_AC_InsertApInfo

	arm_func_start DWCi_AC_Alloc
DWCi_AC_Alloc: ; 0x022D7ADC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #1
	mov r4, r1
	bl DWCi_AC_GetMemPtr
	ldrb r1, [r0, #8]
	tst r1, r5
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	orr r1, r1, r5
	strb r1, [r0, #8]
	ldr r2, [r0]
	mov r0, r5
	mov r1, r4
	blx r2
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCi_AC_Alloc

	arm_func_start DWCi_AC_Free
DWCi_AC_Free: ; 0x022D7B1C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r0, #1
	mov r5, r1
	mov r4, r2
	bl DWCi_AC_GetMemPtr
	cmp r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldrb r2, [r0, #8]
	tst r2, r6
	ldmeqia sp!, {r4, r5, r6, pc}
	mvn r1, r6
	and r1, r2, r1
	strb r1, [r0, #8]
	ldr r3, [r0, #4]
	mov r0, r6
	mov r1, r5
	mov r2, r4
	blx r3
	cmp r6, #1
	ldreq r0, _022D7B7C ; =ov00_02326C90
	moveq r1, #0
	streq r1, [r0, #0xc]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022D7B7C: .word ov00_02326C90
	arm_func_end DWCi_AC_Free

	arm_func_start DWCi_AC_FreeAll
DWCi_AC_FreeAll: ; 0x022D7B80
	stmdb sp!, {r4, lr}
	mov r0, #1
	bl DWCi_AC_GetMemPtr
	movs r4, r0
	ldmeqia sp!, {r4, pc}
	ldrb r0, [r4, #8]
	tst r0, #0x10
	beq _022D7BC8
	mov r0, #0x10
	bl DWCi_AC_GetMemPtr
	ldrb r3, [r4, #8]
	mov r1, r0
	ldr r2, _022D7C9C ; =0x00000D18
	bic r0, r3, #0x10
	strb r0, [r4, #8]
	ldr r3, [r4, #4]
	mov r0, #0x10
	blx r3
_022D7BC8:
	ldrb r0, [r4, #8]
	tst r0, #8
	beq _022D7BFC
	mov r0, #8
	bl DWCi_AC_GetMemPtr
	ldrb r2, [r4, #8]
	mov r1, r0
	mov r0, #8
	bic r2, r2, #8
	strb r2, [r4, #8]
	ldr r3, [r4, #4]
	mov r2, #0xc
	blx r3
_022D7BFC:
	ldrb r0, [r4, #8]
	tst r0, #4
	beq _022D7C30
	mov r0, #4
	bl DWCi_AC_GetMemPtr
	ldrb r2, [r4, #8]
	mov r1, r0
	mov r0, #4
	bic r2, r2, #4
	strb r2, [r4, #8]
	ldr r3, [r4, #4]
	mov r2, #0x58
	blx r3
_022D7C30:
	ldrb r0, [r4, #8]
	tst r0, #2
	beq _022D7C64
	mov r0, #2
	bl DWCi_AC_GetMemPtr
	ldrb r2, [r4, #8]
	mov r1, r0
	mov r0, #2
	bic r2, r2, #2
	strb r2, [r4, #8]
	ldr r3, [r4, #4]
	mov r2, #0x2300
	blx r3
_022D7C64:
	ldrb r0, [r4, #8]
	tst r0, #1
	ldmeqia sp!, {r4, pc}
	bic r0, r0, #1
	strb r0, [r4, #8]
	ldr r3, [r4, #4]
	mov r1, r4
	mov r0, #1
	mov r2, #0x24
	blx r3
	ldr r0, _022D7CA0 ; =ov00_02326C90
	mov r1, #0
	str r1, [r0, #0xc]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D7C9C: .word 0x00000D18
_022D7CA0: .word ov00_02326C90
	arm_func_end DWCi_AC_FreeAll

	arm_func_start DWCi_AC_GetMemPtr
DWCi_AC_GetMemPtr: ; 0x022D7CA4
	tst r0, #1
	ldrne r0, _022D7CF8 ; =ov00_02326C90
	ldrne r0, [r0, #0xc]
	bxne lr
	tst r0, #2
	ldrne r0, _022D7CF8 ; =ov00_02326C90
	ldrne r0, [r0]
	bxne lr
	tst r0, #4
	ldrne r0, _022D7CF8 ; =ov00_02326C90
	ldrne r0, [r0, #4]
	bxne lr
	tst r0, #8
	ldrne r0, _022D7CF8 ; =ov00_02326C90
	ldrne r0, [r0, #8]
	bxne lr
	tst r0, #0x10
	ldrne r0, _022D7CF8 ; =ov00_02326C90
	ldrne r0, [r0, #0x10]
	moveq r0, #0
	bx lr
	.align 2, 0
_022D7CF8: .word ov00_02326C90
	arm_func_end DWCi_AC_GetMemPtr

	arm_func_start DWCi_AC_SetPhase
DWCi_AC_SetPhase: ; 0x022D7CFC
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r0, #1
	bl DWCi_AC_GetMemPtr
	mov r5, r0
	mov r0, #0x10
	bl DWCi_AC_GetMemPtr
	mov r4, r0
	strb r6, [r5, #9]
	cmp r6, #0x10
	ldmhsia sp!, {r4, r5, r6, pc}
	ldrb r0, [r5, #0x16]
	cmp r6, r0
	strhib r6, [r5, #0x16]
	cmphi r6, #7
	ldmlsia sp!, {r4, r5, r6, pc}
	ldrb r0, [r4, #0xd0d]
	bl DWCi_ConvConnectAPType
	strb r0, [r5, #0x15]
	ldrb r0, [r4, #0xd13]
	add r0, r4, r0, lsl #2
	ldrb r0, [r0, #0x444]
	strb r0, [r5, #0x14]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end DWCi_AC_SetPhase

	arm_func_start DWCi_AC_GetPhase
DWCi_AC_GetPhase: ; 0x022D7D5C
	ldr r0, _022D7D74 ; =ov00_02326C90
	ldr r0, [r0, #0xc]
	cmp r0, #0
	ldrneb r0, [r0, #9]
	moveq r0, #0
	bx lr
	.align 2, 0
_022D7D74: .word ov00_02326C90
	arm_func_end DWCi_AC_GetPhase

	arm_func_start DWCi_AC_SetError
DWCi_AC_SetError: ; 0x022D7D78
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #1
	bl DWCi_AC_GetMemPtr
	mov r4, r0
	str r5, [r4, #0xc]
	bl DWCi_AC_GetPhase
	strb r0, [r4, #0xa]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCi_AC_SetError

	arm_func_start DWCi_AC_GetError
DWCi_AC_GetError: ; 0x022D7D9C
	ldr r0, _022D7DAC ; =ov00_02326C90
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0xc]
	bx lr
	.align 2, 0
_022D7DAC: .word ov00_02326C90
	arm_func_end DWCi_AC_GetError

	arm_func_start DWCi_AC_SetApType
DWCi_AC_SetApType: ; 0x022D7DB0
	stmdb sp!, {r4, lr}
	ldr r1, _022D7E54 ; =ov00_02326C90
	ldr r1, [r1, #0xc]
	ldrb r2, [r1, #0x22]
	cmp r2, #0
	bne _022D7DD0
	bl DWCi_ConvConnectAPType
	mov r2, r0
_022D7DD0:
	ldr r1, _022D7E54 ; =ov00_02326C90
	mov r0, #0
	ldr r1, [r1, #0xc]
	strb r2, [r1, #0x17]
	bl WCM_GetApEssid
	movs r4, r0
	beq _022D7E08
	mov r1, #0x20
	bl DC_InvalidateRange
	ldr r1, _022D7E54 ; =ov00_02326C90
	mov r0, r4
	ldr r1, [r1, #0xc]
	add r1, r1, #0x18
	bl DWCi_AC_GetPostalCode
_022D7E08:
	ldr r0, _022D7E54 ; =ov00_02326C90
	mov r1, #0
	ldr r3, [r0, #0xc]
	mov r2, r3
_022D7E18:
	ldrsb r0, [r2, #0x18]
	cmp r0, #0x20
	blt _022D7E2C
	cmp r0, #0x7e
	ble _022D7E40
_022D7E2C:
	add r0, r3, #0x18
	mov r1, #0
	mov r2, #0xa
	bl MI_CpuFill8
	ldmia sp!, {r4, pc}
_022D7E40:
	add r1, r1, #1
	cmp r1, #0xa
	add r2, r2, #1
	blt _022D7E18
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D7E54: .word ov00_02326C90
	arm_func_end DWCi_AC_SetApType

	arm_func_start DWCi_ConvConnectAPType
DWCi_ConvConnectAPType: ; 0x022D7E58
	cmp r0, #2
	subhi r0, r0, #3
	andhi r0, r0, #0xff
	bx lr
	arm_func_end DWCi_ConvConnectAPType

	arm_func_start Free_Disused
Free_Disused: ; 0x022D7E68
	stmdb sp!, {r3, lr}
	ldr r1, _022D7E98 ; =ov00_02326C90
	mov r0, #8
	ldr r1, [r1, #8]
	mov r2, #0xc
	bl DWCi_AC_Free
	ldr r0, _022D7E98 ; =ov00_02326C90
	ldr r2, _022D7E9C ; =0x00000D18
	ldr r1, [r0, #0x10]
	mov r0, #0x10
	bl DWCi_AC_Free
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D7E98: .word ov00_02326C90
_022D7E9C: .word 0x00000D18
	arm_func_end Free_Disused

	arm_func_start CheckDuplicate
CheckDuplicate: ; 0x022D7EA0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r0, _022D7F3C ; =ov00_02326C90
	mov r1, #0xc0
	ldr r8, [r0, #0x10]
	ldrb r7, [r8, #0xd13]
	ldrb r2, [r8, #0xd0d]
	add r0, r8, #0x74
	smulbb r4, r7, r1
	add r5, r0, #0x400
	cmp r2, #6
	movhs r0, #1
	ldmhsia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldrb sb, [r8, #0xd12]
	mov r6, #0
	cmp sb, #0
	bls _022D7F34
	mov sl, r1
_022D7EE4:
	cmp r6, r7
	beq _022D7F24
	add r0, r8, r6, lsl #2
	ldrb r0, [r0, #0x445]
	cmp r0, #6
	bhs _022D7F24
	mul r1, r6, sl
	add r0, r8, r1
	add r0, r0, #0x400
	ldrh r2, [r0, #0x7a]
	add r0, r5, r4
	add r1, r5, r1
	bl strncmp
	cmp r0, #0
	moveq r0, #2
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022D7F24:
	add r0, r6, #1
	and r6, r0, #0xff
	cmp r6, sb
	blo _022D7EE4
_022D7F34:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022D7F3C: .word ov00_02326C90
	arm_func_end CheckDuplicate

