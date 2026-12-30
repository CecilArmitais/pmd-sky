	.include "asm/macros.inc"
	.include "overlay_00_022D75EC.inc"

	.text

	arm_func_start Dwc_AC_Create
Dwc_AC_Create: ; 0x022D75EC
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
	bl Dwci_AC_Alloc
	ldr r2, _022D778C ; =ov00_02326C90
	mov r1, #0x2300
	str r0, [r2, #0x10]
	mov r0, #2
	bl Dwci_AC_Alloc
	ldr r2, _022D778C ; =ov00_02326C90
	mov r1, #0x58
	str r0, [r2]
	mov r0, #4
	bl Dwci_AC_Alloc
	ldr r2, _022D778C ; =ov00_02326C90
	mov r1, #0xc
	str r0, [r2, #4]
	mov r0, #8
	bl Dwci_AC_Alloc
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
	bl Dwci_BM_GetApInfo
	ldr r0, _022D778C ; =ov00_02326C90
	mov r1, #0x2300
	ldr r0, [r0]
	bl WCM_Init
	cmp r0, #1
	beq _022D7778
	cmp r0, #4
	ble _022D7784
_022D7778:
	bl Dwci_AC_FreeAll
	mov r0, #0
	ldmia sp!, {r4, pc}
_022D7784:
	mov r0, #1
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D778C: .word ov00_02326C90
_022D7790: .word 0x00000D18
	arm_func_end Dwc_AC_Create

	arm_func_start InitWfc
InitWfc: ; 0x022D7794
	stmdb sp!, {r3, r4, r5, lr}
	bl Dwci_AC_GetPhase
	mov r5, r0
	cmp r5, #1
	bne _022D77B4
	bl Dwci_AC_Start
	mov r5, r0
	b _022D7828
_022D77B4:
	cmp r5, #7
	bhs _022D77DC
	bl OS_DisableInterrupts
	mov r4, r0
	bl Dwci_AC_SearchAP
	mov r5, r0
	bl Dwci_AC_SetPhase
	mov r0, r4
	bl OS_RestoreInterrupts
	b _022D7828
_022D77DC:
	cmp r5, #9
	bhs _022D77F0
	bl Dwci_AC_ConnectAP
	mov r5, r0
	b _022D7828
_022D77F0:
	cmp r5, #0xa
	bhs _022D7804
	bl Dwci_AC_ConnectRetryAP
	mov r5, r0
	b _022D7828
_022D7804:
	cmp r5, #0x10
	bhs _022D7818
	bl Dwci_AC_ConnectTest
	mov r5, r0
	b _022D7828
_022D7818:
	cmp r5, #0x11
	bne _022D7828
	bl Dwci_AC_Error
	mov r5, r0
_022D7828:
	mov r0, r5
	bl Dwci_AC_SetPhase
	cmp r5, #0x10
	bne _022D784C
	bl CheckDuplicate_Dwc
	mov r4, r0
	bl Free_Disused_Dwc
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
_022D784C:
	cmp r5, #0x12
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	bl Free_Disused_Dwc
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end InitWfc

	arm_func_start Dwc_AC_GetStatus
Dwc_AC_GetStatus: ; 0x022D7864
	stmdb sp!, {r3, lr}
	bl Dwci_AC_GetPhase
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
	bl Dwci_AC_GetResult
	ldmia sp!, {r3, pc}
	arm_func_end Dwc_AC_GetStatus

	arm_func_start Dwc_AC_GetApType
Dwc_AC_GetApType: ; 0x022D78D0
	stmdb sp!, {r4, lr}
	mov r4, #0xff
	bl Dwci_AC_GetPhase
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
	arm_func_end Dwc_AC_GetApType

	arm_func_start Dwc_AC_GetApSpotInfo
Dwc_AC_GetApSpotInfo: ; 0x022D7900
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, #0
	bl Dwci_AC_GetPhase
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
	arm_func_end Dwc_AC_GetApSpotInfo

	arm_func_start Dwc_AC_Destroy
Dwc_AC_Destroy: ; 0x022D7958
	stmdb sp!, {r3, lr}
	bl Dwci_AC_GetPhase
	strb r0, [sp]
	ands r0, r0, #0xff
	cmpne r0, #0x12
	bne _022D797C
	bl Dwci_AC_FreeAll
	mov r0, #1
	ldmia sp!, {r3, pc}
_022D797C:
	add r0, sp, #0
	bl Dwci_AC_CloseNetwork
	ldrb r0, [sp]
	bl Dwci_AC_SetPhase
	mov r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end Dwc_AC_Destroy

	arm_func_start DWC_AC_SetSpecifyApEx
DWC_AC_SetSpecifyApEx: ; 0x022D7994
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	mov r5, r3
	mov r0, #1
	mov r7, r1
	mov r6, r2
	bl Dwci_AC_GetMemPtr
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
	bl Dwci_AC_GetMemPtr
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

	arm_func_start Dwci_AC_InsertApInfo
Dwci_AC_InsertApInfo: ; 0x022D7AB0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #0x10
	mov r4, r1
	bl Dwci_AC_GetMemPtr
	mov r1, r0
	mov r0, r4
	add r1, r1, r5, lsl #8
	mov r2, #0xf0
	bl MIi_CpuCopy32
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Dwci_AC_InsertApInfo

	arm_func_start Dwci_AC_Alloc
Dwci_AC_Alloc: ; 0x022D7ADC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #1
	mov r4, r1
	bl Dwci_AC_GetMemPtr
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
	arm_func_end Dwci_AC_Alloc

	arm_func_start Dwci_AC_Free
Dwci_AC_Free: ; 0x022D7B1C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r0, #1
	mov r5, r1
	mov r4, r2
	bl Dwci_AC_GetMemPtr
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
	arm_func_end Dwci_AC_Free

	arm_func_start Dwci_AC_FreeAll
Dwci_AC_FreeAll: ; 0x022D7B80
	stmdb sp!, {r4, lr}
	mov r0, #1
	bl Dwci_AC_GetMemPtr
	movs r4, r0
	ldmeqia sp!, {r4, pc}
	ldrb r0, [r4, #8]
	tst r0, #0x10
	beq _022D7BC8
	mov r0, #0x10
	bl Dwci_AC_GetMemPtr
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
	bl Dwci_AC_GetMemPtr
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
	bl Dwci_AC_GetMemPtr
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
	bl Dwci_AC_GetMemPtr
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
	arm_func_end Dwci_AC_FreeAll

	arm_func_start Dwci_AC_GetMemPtr
Dwci_AC_GetMemPtr: ; 0x022D7CA4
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
	arm_func_end Dwci_AC_GetMemPtr

	arm_func_start Dwci_AC_SetPhase
Dwci_AC_SetPhase: ; 0x022D7CFC
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r0, #1
	bl Dwci_AC_GetMemPtr
	mov r5, r0
	mov r0, #0x10
	bl Dwci_AC_GetMemPtr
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
	bl Dwci_ConvConnectApType
	strb r0, [r5, #0x15]
	ldrb r0, [r4, #0xd13]
	add r0, r4, r0, lsl #2
	ldrb r0, [r0, #0x444]
	strb r0, [r5, #0x14]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end Dwci_AC_SetPhase

	arm_func_start Dwci_AC_GetPhase
Dwci_AC_GetPhase: ; 0x022D7D5C
	ldr r0, _022D7D74 ; =ov00_02326C90
	ldr r0, [r0, #0xc]
	cmp r0, #0
	ldrneb r0, [r0, #9]
	moveq r0, #0
	bx lr
	.align 2, 0
_022D7D74: .word ov00_02326C90
	arm_func_end Dwci_AC_GetPhase

	arm_func_start Dwci_AC_SetError
Dwci_AC_SetError: ; 0x022D7D78
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #1
	bl Dwci_AC_GetMemPtr
	mov r4, r0
	str r5, [r4, #0xc]
	bl Dwci_AC_GetPhase
	strb r0, [r4, #0xa]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Dwci_AC_SetError

	arm_func_start Dwci_AC_GetError
Dwci_AC_GetError: ; 0x022D7D9C
	ldr r0, _022D7DAC ; =ov00_02326C90
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0xc]
	bx lr
	.align 2, 0
_022D7DAC: .word ov00_02326C90
	arm_func_end Dwci_AC_GetError

	arm_func_start Dwci_AC_SetApType
Dwci_AC_SetApType: ; 0x022D7DB0
	stmdb sp!, {r4, lr}
	ldr r1, _022D7E54 ; =ov00_02326C90
	ldr r1, [r1, #0xc]
	ldrb r2, [r1, #0x22]
	cmp r2, #0
	bne _022D7DD0
	bl Dwci_ConvConnectApType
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
	bl Dwci_AC_GetPostalCode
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
	arm_func_end Dwci_AC_SetApType

	arm_func_start Dwci_ConvConnectApType
Dwci_ConvConnectApType: ; 0x022D7E58
	cmp r0, #2
	subhi r0, r0, #3
	andhi r0, r0, #0xff
	bx lr
	arm_func_end Dwci_ConvConnectApType

	arm_func_start Free_Disused_Dwc
Free_Disused_Dwc: ; 0x022D7E68
	stmdb sp!, {r3, lr}
	ldr r1, _022D7E98 ; =ov00_02326C90
	mov r0, #8
	ldr r1, [r1, #8]
	mov r2, #0xc
	bl Dwci_AC_Free
	ldr r0, _022D7E98 ; =ov00_02326C90
	ldr r2, _022D7E9C ; =0x00000D18
	ldr r1, [r0, #0x10]
	mov r0, #0x10
	bl Dwci_AC_Free
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D7E98: .word ov00_02326C90
_022D7E9C: .word 0x00000D18
	arm_func_end Free_Disused_Dwc

	arm_func_start CheckDuplicate_Dwc
CheckDuplicate_Dwc: ; 0x022D7EA0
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
	arm_func_end CheckDuplicate_Dwc

	arm_func_start Dwci_AC_GetBeacon
Dwci_AC_GetBeacon: ; 0x022D7F40
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r0, #0x10
	mvn r4, #0
	bl Dwci_AC_GetMemPtr
	mov r6, r0
	mov r0, #1
	bl Dwci_AC_GetMemPtr
	mov r1, #1
	strb r1, [r0, #0xb]
	bl Dwci_AC_GetPhase
	cmp r0, #3
	beq _022D7F88
	cmp r0, #4
	beq _022D7FF0
	cmp r0, #5
	beq _022D803C
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D7F88:
	ldrh r1, [r7, #0xa]
	ldrb r5, [r6, #0xd11]
	cmp r1, #0
	ldrneb r0, [r7, #0xc]
	cmpne r0, #0
	bne _022D7FAC
	ldrh r0, [r7, #0x36]
	bl Dwci_AC_SetStealthChannel
	b _022D8084
_022D7FAC:
	cmp r1, #1
	cmpeq r0, #0x20
	bne _022D7FD8
	ldrh r0, [r7, #0x36]
	bl Dwci_AC_SetStealthChannel
	ldrb r1, [r6, #0xd10]
	mov r0, r7
	add r2, r6, #0x300
	bl CompareList_Dwc
	mov r4, r0
	b _022D8084
_022D7FD8:
	ldrb r1, [r6, #0xd10]
	mov r0, r7
	add r2, r6, #0x300
	bl CompareList_Dwc
	mov r4, r0
	b _022D8084
_022D7FF0:
	ldrb r2, [r6, #0xd0f]
	mov r1, #0xc0
	mov r0, r7
	mla r1, r2, r1, r6
	add r1, r1, #0x400
	ldrh r2, [r1, #0xa6]
	mov r1, r6
	sub r2, r2, #1
	and r5, r2, #0xff
	bl CompareListDiff_Dwc
	movs r4, r0
	bmi _022D8084
	ldrb r1, [r6, #0xd0f]
	add r0, r6, #0x47
	add r2, r0, #0x400
	ldrb r0, [r2, r1, lsl #2]
	orr r0, r0, #0x80
	strb r0, [r2, r1, lsl #2]
	b _022D8084
_022D803C:
	ldrb r1, [r6, #0xd0f]
	add r2, r6, #0x300
	mov r0, #0x24
	mla r2, r1, r0, r2
	mov r0, r7
	mov r1, #1
	ldrb r5, [r6, #0xd11]
	bl CompareList_Dwc
	movs r4, r0
	bmi _022D8084
	ldrb r1, [r6, #0xd0f]
	mov r0, #0x24
	add r2, r6, #0x300
	smulbb r1, r1, r0
	ldrb r0, [r2, r1]
	bic r0, r0, #0xf
	orr r0, r0, #1
	strb r0, [r2, r1]
_022D8084:
	cmp r4, #0
	ldmltia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, r4
	mov r1, r7
	mov r2, r5
	mov r3, r6
	bl AddList_Dwc
	mov r1, r6
	bl SortList_Dwc
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end Dwci_AC_GetBeacon

	arm_func_start Dwci_AC_CheckNintendoSsid
Dwci_AC_CheckNintendoSsid: ; 0x022D80AC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #0x10
	bl Dwci_AC_GetMemPtr
	mov r4, r0
	ldrb r0, [r4, #0xd0c]
	mov r0, r0, lsl #0x1c
	movs r0, r0, lsr #0x1c
	cmpne r0, #4
	bne _022D80FC
	ldrh r0, [r5, #0x2c]
	mov r0, r0, asr #4
	and r0, r0, #1
	cmp r0, #1
	bne _022D80FC
	add r0, r5, #0xc
	bl Dwci_AC_CheckNintendoUsbAP
	cmp r0, #1
	moveq r0, #6
	ldmeqia sp!, {r3, r4, r5, pc}
_022D80FC:
	ldrb r0, [r4, #0xd0c]
	mov r0, r0, lsl #0x1c
	movs r0, r0, lsr #0x1c
	cmpne r0, #5
	bne _022D8138
	ldrh r0, [r5, #0x2c]
	mov r0, r0, asr #4
	and r0, r0, #1
	cmp r0, #1
	bne _022D8138
	add r0, r5, #0xc
	bl Dwci_AC_CheckNintendoShopAP
	cmp r0, #1
	moveq r0, #7
	ldmeqia sp!, {r3, r4, r5, pc}
_022D8138:
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Dwci_AC_CheckNintendoSsid

	arm_func_start CompareList_Dwc
CompareList_Dwc: ; 0x022D8140
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r6, r0
	ldrh r3, [r6, #0xa]
	mov r5, r1
	mov r4, r2
	cmp r3, #0x20
	bne _022D8168
	bl Dwci_AC_CheckNintendoSsid
	cmp r0, #0
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022D8168:
	cmp r5, #0
	mov r8, #0
	ble _022D81B4
	ldrh sb, [r6, #0xa]
	and r7, sb, #0xff
_022D817C:
	ldrb r0, [r4, #3]
	cmp r7, r0
	bne _022D81A4
	mov r2, sb
	add r0, r6, #0xc
	add r1, r4, #4
	bl strncmp
	cmp r0, #0
	ldreqb r0, [r4, #1]
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022D81A4:
	add r8, r8, #1
	cmp r8, r5
	add r4, r4, #0x24
	blt _022D817C
_022D81B4:
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end CompareList_Dwc

	arm_func_start CompareListDiff_Dwc
CompareListDiff_Dwc: ; 0x022D81BC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov sl, r0
	ldrh r2, [sl, #0xa]
	mov sb, r1
	cmp r2, #0x20
	bne _022D81E0
	bl Dwci_AC_CheckNintendoSsid
	cmp r0, #0
	ldmgtia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022D81E0:
	ldrb r8, [sb, #0xd12]
	mov r4, #0
	cmp r8, #0
	ble _022D8244
	ldrh r7, [sl, #0xa]
	add r0, sb, #0x7c
	mov r5, sb
	add r6, r0, #0x400
_022D8200:
	add r0, r5, #0x400
	ldrh r0, [r0, #0x7a]
	cmp r7, r0
	bne _022D8230
	mov r1, r6
	mov r2, r7
	add r0, sl, #0xc
	bl strncmp
	cmp r0, #0
	addeq r0, sb, r4, lsl #2
	ldreqb r0, [r0, #0x445]
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022D8230:
	add r4, r4, #1
	cmp r4, r8
	add r5, r5, #0xc0
	add r6, r6, #0xc0
	blt _022D8200
_022D8244:
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end CompareListDiff_Dwc

	arm_func_start AddList_Dwc
AddList_Dwc: ; 0x022D824C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r6, r3
	ldrb r5, [r6, #0xd12]
	mvn r4, #0
	mov r3, #0
	cmp r5, #0
	ble _022D82D0
	ldrb lr, [r1, #4]
	add ip, r6, #0x74
	add ip, ip, #0x400
_022D8274:
	ldrb r7, [ip]
	cmp lr, r7
	ldreqb r8, [r1, #5]
	ldreqb r7, [ip, #1]
	cmpeq r8, r7
	ldreqb r8, [r1, #6]
	ldreqb r7, [ip, #2]
	cmpeq r8, r7
	ldreqb r8, [r1, #7]
	ldreqb r7, [ip, #3]
	cmpeq r8, r7
	ldreqb r8, [r1, #8]
	ldreqb r7, [ip, #4]
	cmpeq r8, r7
	ldreqb r8, [r1, #9]
	ldreqb r7, [ip, #5]
	cmpeq r8, r7
	moveq r4, r3
	beq _022D82D0
	add r3, r3, #1
	cmp r3, r5
	add ip, ip, #0xc0
	blt _022D8274
_022D82D0:
	mvn r3, #0
	cmp r4, r3
	bne _022D8300
	mov r3, r6
	and r0, r0, #0xff
	bl SetDataListTail_Dwc
	ldrb r0, [r6, #0xd12]
	mov r4, #0xa
	cmp r0, #0xa
	addlo r0, r0, #1
	strlob r0, [r6, #0xd12]
	b _022D830C
_022D8300:
	mov r0, r4
	mov r3, r6
	bl UpDateList_Dwc
_022D830C:
	mov r0, r4
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end AddList_Dwc

	arm_func_start SetDataListTail_Dwc
SetDataListTail_Dwc: ; 0x022D8314
	stmdb sp!, {r3, lr}
	add ip, r3, #0x6c
	strb r0, [ip, #0x401]
	ldrh r0, [r1, #2]
	and r2, r2, #0x7f
	tst r0, #2
	mov r0, r0, asr #2
	addeq r0, r0, #0x19
	and r0, r0, #0xff
	strb r0, [ip, #0x402]
	ldrb lr, [ip, #0x403]
	mov r0, r1
	bic r1, lr, #0x7f
	orr lr, r1, r2
	add r1, r3, #0xbf0
	mov r2, #0xc0
	strb lr, [ip, #0x403]
	bl MIi_CpuCopy32
	ldmia sp!, {r3, pc}
	arm_func_end SetDataListTail_Dwc

	arm_func_start UpDateList_Dwc
UpDateList_Dwc: ; 0x022D8360
	stmdb sp!, {r3, r4, r5, lr}
	ldrh r4, [r1, #2]
	add ip, r3, #0x44
	mov lr, #0xc0
	add r5, ip, #0x400
	mul ip, r0, lr
	tst r4, #2
	add r0, r5, r0, lsl #2
	mov r4, r4, asr #2
	addeq r4, r4, #0x19
	and r4, r4, #0xff
	ldrb lr, [r0, #2]
	and r4, r4, #0xff
	add r3, r3, #0x470
	cmp r4, lr
	bls _022D83B8
	strb r4, [r0, #2]
	ldrb lr, [r0, #3]
	and r2, r2, #0x7f
	bic lr, lr, #0x7f
	orr r2, lr, r2
	strb r2, [r0, #3]
_022D83B8:
	mov r0, r1
	add r1, r3, ip
	mov r2, #0xc0
	bl MIi_CpuCopy32
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end UpDateList_Dwc

	arm_func_start SortList_Dwc
SortList_Dwc: ; 0x022D83CC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc4
	mov r4, r0
	add r0, r1, #0x44
	add r7, r0, #0x400
	add r8, r1, #0x470
	subs r6, r4, #1
	bmi _022D8494
	mov r0, #0xc0
	mla sl, r6, r0, r8
	add sb, r7, r6, lsl #2
	add fp, sp, #0
_022D83FC:
	add r0, r7, r4, lsl #2
	ldrb r1, [r0, #2]
	add r0, r7, r6, lsl #2
	ldrb r0, [r0, #2]
	cmp r1, r0
	blo _022D8494
	mov r0, sb
	mov r1, fp
	mov r2, #4
	bl MIi_CpuCopy32
	add r5, r7, r4, lsl #2
	mov r0, r5
	mov r1, sb
	mov r2, #4
	bl MIi_CpuCopy32
	mov r1, r5
	mov r0, fp
	mov r2, #4
	bl MIi_CpuCopy32
	mov r0, sl
	add r1, sp, #4
	mov r2, #0xc0
	bl MIi_CpuCopy32
	mov r0, #0xc0
	mul r5, r4, r0
	add r0, r8, r5
	mov r1, sl
	mov r2, #0xc0
	bl MIi_CpuCopy32
	add r1, r8, r5
	add r0, sp, #4
	mov r2, #0xc0
	bl MIi_CpuCopy32
	mov r4, r6
	sub sb, sb, #4
	sub sl, sl, #0xc0
	subs r6, r6, #1
	bpl _022D83FC
_022D8494:
	add r1, r7, #0x28
	mov r0, #0
	mov r2, #4
	bl MIi_CpuClear32
	add r1, r8, #0x780
	mov r0, #0
	mov r2, #0xc0
	bl MIi_CpuClear32
	add sp, sp, #0xc4
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end SortList_Dwc

	arm_func_start Dwci_AC_CallBackWcm
Dwci_AC_CallBackWcm: ; 0x022D84BC
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x10
	bl Dwci_AC_GetMemPtr
	ldrsh r1, [r4]
	cmp r1, #5
	bne _022D8534
	ldrsh r1, [r4, #2]
	cmp r1, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r4, #8]
	cmp r1, #0xd
	beq _022D8504
	cmp r1, #0xf
	beq _022D8510
	cmp r1, #0x11
	beq _022D851C
	b _022D8528
_022D8504:
	mov r1, #1
	strb r1, [r0, #0xd14]
	ldmia sp!, {r4, pc}
_022D8510:
	mov r1, #2
	strb r1, [r0, #0xd14]
	ldmia sp!, {r4, pc}
_022D851C:
	mov r1, #3
	strb r1, [r0, #0xd14]
	ldmia sp!, {r4, pc}
_022D8528:
	mov r1, #4
	strb r1, [r0, #0xd14]
	ldmia sp!, {r4, pc}
_022D8534:
	cmp r1, #7
	ldmneia sp!, {r4, pc}
	ldr r0, [r4, #4]
	bl Dwci_AC_GetBeacon
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_AC_CallBackWcm

	arm_func_start Dwci_AC_ConnectAP
Dwci_AC_ConnectAP: ; 0x022D8548
	stmdb sp!, {r4, lr}
	bl Dwci_AC_GetPhase
	mov r4, r0
	mov r0, #0x10
	bl Dwci_AC_GetMemPtr
	cmp r4, #7
	beq _022D8570
	cmp r4, #8
	beq _022D857C
	b _022D8584
_022D8570:
	bl ConnectStart_Dwc
	mov r4, r0
	b _022D8584
_022D857C:
	bl ConnectAP_Dwc
	mov r4, r0
_022D8584:
	mov r0, r4
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_AC_ConnectAP

	arm_func_start ConnectStart_Dwc
ConnectStart_Dwc: ; 0x022D858C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldrb r2, [r5, #0xd13]
	add r3, r5, #0x470
	mov r1, #0xc0
	mla r4, r2, r1, r3
	bl GetConnectType_Dwc
	add r1, r5, #0xb8
	strb r0, [r5, #0xd0d]
	add r0, r1, #0xc00
	mov r1, #0
	mov r2, #0x52
	bl MI_CpuFill8
	add r2, r5, #0xb8
	ldrb r1, [r5, #0xd0d]
	mov r0, r5
	add r2, r2, #0xc00
	bl GetWepKey_Dwc
	cmp r0, #0
	ldrb r0, [r5, #0xd0b]
	bic r0, r0, #0xc
	beq _022D8640
	orr r0, r0, #4
	strb r0, [r5, #0xd0b]
	ldrh r0, [r4, #0x2c]
	mov r0, r0, asr #4
	tst r0, #1
	bne _022D8614
	ldrb r1, [r5, #0xd13]
	mov r2, #3
	mov r0, #9
	add r1, r5, r1, lsl #2
	strb r2, [r1, #0x444]
	ldmia sp!, {r3, r4, r5, pc}
_022D8614:
	ldrb r0, [r5, #0xd0d]
	cmp r0, #6
	ldreqb r0, [r4, #0x15]
	cmpeq r0, #0
	bne _022D8670
	ldrb r1, [r5, #0xd13]
	mov r2, #3
	mov r0, #9
	add r1, r5, r1, lsl #2
	strb r2, [r1, #0x444]
	ldmia sp!, {r3, r4, r5, pc}
_022D8640:
	strb r0, [r5, #0xd0b]
	ldrh r0, [r4, #0x2c]
	mov r0, r0, asr #4
	and r0, r0, #1
	cmp r0, #1
	bne _022D8670
	ldrb r1, [r5, #0xd13]
	mov r2, #3
	mov r0, #9
	add r1, r5, r1, lsl #2
	strb r2, [r1, #0x444]
	ldmia sp!, {r3, r4, r5, pc}
_022D8670:
	mov r0, #0
	strb r0, [r5, #0xd15]
	strb r0, [r5, #0xd14]
	mov r0, #8
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end ConnectStart_Dwc

	arm_func_start ConnectAP_Dwc
ConnectAP_Dwc: ; 0x022D8684
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	bl WCM_GetPhase
	ldrb r2, [r7, #0xd13]
	mov r1, #0xc0
	cmp r0, #3
	add r5, r7, #0x470
	smulbb r4, r2, r1
	bne _022D8794
	mov r0, r7
	bl GetPowerMode_Dwc
	ldrb r1, [r7, #0xd15]
	mov r6, r0
	add r0, r1, #1
	and r1, r0, #0xff
	strb r0, [r7, #0xd15]
	cmp r1, #3
	bls _022D86EC
	mov r0, #0
	strb r0, [r7, #0xd15]
	ldrb r1, [r7, #0xd13]
	mov r2, #1
	mov r0, #9
	add r1, r7, r1, lsl #2
	strb r2, [r1, #0x444]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D86EC:
	cmp r1, #1
	beq _022D8770
	ldrb r0, [r7, #0xd14]
	cmp r0, #1
	bne _022D8710
	ldrb r0, [r7, #0xd0b]
	bic r0, r0, #0xc
	strb r0, [r7, #0xd0b]
	b _022D8770
_022D8710:
	cmp r0, #2
	bne _022D8738
	mov r0, #0
	strb r0, [r7, #0xd15]
	ldrb r1, [r7, #0xd13]
	mov r2, #3
	mov r0, #9
	add r1, r7, r1, lsl #2
	strb r2, [r1, #0x444]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D8738:
	cmp r0, #3
	bne _022D8760
	mov r0, #0
	strb r0, [r7, #0xd15]
	ldrb r1, [r7, #0xd13]
	mov r2, #4
	mov r0, #9
	add r1, r7, r1, lsl #2
	strb r2, [r1, #0x444]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D8760:
	cmp r1, #3
	ldreqb r0, [r7, #0xd0b]
	biceq r0, r0, #0xc
	streqb r0, [r7, #0xd0b]
_022D8770:
	mov r0, r7
	bl GetAuthMode_Dwc
	mov r2, r0
	add r1, r7, #0xb8
	add r0, r5, r4
	add r1, r1, #0xc00
	orr r2, r6, r2
	bl WCM_ConnectAsync
	b _022D87B8
_022D8794:
	cmp r0, #9
	bne _022D87B8
	mov r0, #0
	strb r0, [r7, #0xd15]
	bl OS_GetTick
	str r0, [r7, #0xcb0]
	str r1, [r7, #0xcb4]
	mov r0, #0xa
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022D87B8:
	mov r0, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end ConnectAP_Dwc

	arm_func_start GetConnectType_Dwc
GetConnectType_Dwc: ; 0x022D87C0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	ldrb r2, [sl, #0xd13]
	ldrb r1, [sl, #0xd0c]
	add r3, sl, #0x470
	mov r0, #0xc0
	mla r4, r2, r0, r3
	mov r0, r1, lsl #0x18
	movs r0, r0, lsr #0x1e
	mov r0, #0
	str r0, [sp]
	bne _022D88DC
	ldrh r0, [r4, #0xa]
	ldr r6, [sp]
	cmp r0, #0x20
	bne _022D8820
	mov r0, r4
	bl Dwci_AC_CheckNintendoSsid
	cmp r0, #0
	str r0, [sp]
	movle r0, #0
	addgt r6, r6, #1
	strle r0, [sp]
	b _022D8844
_022D8820:
	cmp r0, #8
	bne _022D8844
	mov r0, r4
	bl Dwci_AC_CheckFreespot
	cmp r0, #0
	str r0, [sp]
	moveq r0, #0
	addne r6, r6, #1
	streq r0, [sp]
_022D8844:
	ldrb r0, [sl, #0xd10]
	mov r5, #0
	cmp r0, #0
	ble _022D8950
	mov r7, sl
	add r8, sl, #0x304
	add sb, sl, #0x300
	add fp, sl, #0x10c
_022D8864:
	ldrh r2, [r4, #0xa]
	ldrb r0, [r7, #0x303]
	cmp r2, r0
	bne _022D88BC
	mov r1, r8
	add r0, r4, #0xc
	bl strncmp
	cmp r0, #0
	bne _022D88BC
	cmp r6, #0
	ldreqb r0, [r7, #0x301]
	streq r0, [sp]
	beq _022D88B8
	ldrb r0, [sb]
	bic r0, r0, #0xf0
	orr r0, r0, #0x10
	strb r0, [sb]
	ldrb r0, [fp, #0xc00]
	bic r0, r0, #0xc0
	orr r0, r0, #0x40
	strb r0, [fp, #0xc00]
_022D88B8:
	add r6, r6, #1
_022D88BC:
	ldrb r0, [sl, #0xd10]
	add r5, r5, #1
	add r7, r7, #0x24
	cmp r5, r0
	add r8, r8, #0x24
	add sb, sb, #0x24
	blt _022D8864
	b _022D8950
_022D88DC:
	ldrb r0, [sl, #0xd10]
	ldr r5, [sp]
	mov r4, r5
	cmp r0, #0
	ble _022D8940
	mov r3, sl
	add r2, sl, #0x300
_022D88F8:
	ldrb r0, [r2]
	mov r1, r0, lsl #0x18
	mov r1, r1, lsr #0x1c
	cmp r1, #1
	bne _022D8928
	cmp r4, #0
	bne _022D8924
	bic r0, r0, #0xf0
	strb r0, [r2]
	ldrb r0, [r3, #0x301]
	str r0, [sp]
_022D8924:
	add r4, r4, #1
_022D8928:
	ldrb r0, [sl, #0xd10]
	add r5, r5, #1
	add r2, r2, #0x24
	cmp r5, r0
	add r3, r3, #0x24
	blt _022D88F8
_022D8940:
	cmp r4, #1
	ldreqb r0, [sl, #0xd0c]
	biceq r0, r0, #0xc0
	streqb r0, [sl, #0xd0c]
_022D8950:
	ldr r0, [sp]
	and r0, r0, #0xff
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GetConnectType_Dwc

	arm_func_start GetPowerMode_Dwc
GetPowerMode_Dwc: ; 0x022D895C
	ldrb r0, [r0, #0xd0b]
	mov r0, r0, lsl #0x1e
	mov r0, r0, lsr #0x1e
	cmp r0, #1
	moveq r0, #0x30000
	movne r0, #0x20000
	bx lr
	arm_func_end GetPowerMode_Dwc

	arm_func_start GetAuthMode_Dwc
GetAuthMode_Dwc: ; 0x022D8978
	ldrb r0, [r0, #0xd0b]
	mov r0, r0, lsl #0x1c
	mov r0, r0, lsr #0x1e
	cmp r0, #1
	moveq r0, #0xc0000
	movne r0, #0x80000
	bx lr
	arm_func_end GetAuthMode_Dwc

	arm_func_start GetWepKey_Dwc
GetWepKey_Dwc: ; 0x022D8994
	stmdb sp!, {r4, lr}
	mov r4, r2
	cmp r1, #9
	addls pc, pc, r1, lsl #2
	b _022D8A6C
_022D89A8: ; jump table
	b _022D89D8 ; case 0
	b _022D89D4 ; case 1
	b _022D89D0 ; case 2
	b _022D8A04 ; case 3
	b _022D8A00 ; case 4
	b _022D89FC ; case 5
	b _022D8A20 ; case 6
	b _022D8A48 ; case 7
	b _022D8A6C ; case 8
	b _022D8A6C ; case 9
_022D89D0:
	add r0, r0, #0x100
_022D89D4:
	add r0, r0, #0x100
_022D89D8:
	ldrb r2, [r0, #0xe6]
	add r0, r0, #0x80
	add r1, r4, #2
	mov r2, r2, lsl #0x1e
	mov r3, r2, lsr #0x1e
	mov r2, #0x10
	strb r3, [r4]
	bl MI_CpuCopy8
	b _022D8A6C
_022D89FC:
	add r0, r0, #0x100
_022D8A00:
	add r0, r0, #0x100
_022D8A04:
	mov r3, #1
	add r0, r0, #0xd1
	add r1, r4, #2
	mov r2, #5
	strb r3, [r4]
	bl MI_CpuCopy8
	b _022D8A6C
_022D8A20:
	mov r1, #2
	strb r1, [r4]
	ldrb r1, [r0, #0xd13]
	add r0, r0, #0x7c
	add r2, r0, #0x400
	mov r0, #0xc0
	mla r0, r1, r0, r2
	add r1, r4, #2
	bl Dwci_AC_GetNintendoUsbWepKey
	b _022D8A6C
_022D8A48:
	mov r1, #2
	strb r1, [r4]
	ldrb r1, [r0, #0xd13]
	add r0, r0, #0x7c
	add r2, r0, #0x400
	mov r0, #0xc0
	mla r0, r1, r0, r2
	add r1, r4, #2
	bl Dwci_AC_GetNintendoShopWepKey
_022D8A6C:
	ldrb r0, [r4]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r4, pc}
	arm_func_end GetWepKey_Dwc

	arm_func_start Dwci_AC_CloseNetwork
Dwci_AC_CloseNetwork: ; 0x022D8A80
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldrb r0, [r4]
	cmp r0, #0xa
	bhi _022D8ACC
	bl DisConnectAP_Dwc
	cmp r0, #1
	bne _022D8AB0
	mov r0, #0
	strb r0, [r4]
	mov r0, #1
	ldmia sp!, {r4, pc}
_022D8AB0:
	mvn r1, #0
	cmp r0, r1
	bne _022D8B00
	mov r0, #0x12
	strb r0, [r4]
	mov r0, #1
	ldmia sp!, {r4, pc}
_022D8ACC:
	cmp r0, #0xe
	bne _022D8AE8
	bl Dwc_Netcheck_Abort
	bl Dwc_Netcheck_Destroy
	mov r0, #0xc
	strb r0, [r4]
	b _022D8B00
_022D8AE8:
	cmp r0, #0x12
	bhs _022D8B00
	bl CloseSocket_Dwc
	cmp r0, #1
	moveq r0, #0xa
	streqb r0, [r4]
_022D8B00:
	mov r0, #0
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_AC_CloseNetwork

	arm_func_start DisConnectAP_Dwc
DisConnectAP_Dwc: ; 0x022D8B08
	stmdb sp!, {r3, lr}
	bl WCM_GetPhase
	cmp r0, #0xc
	addls pc, pc, r0, lsl #2
	b _022D8B90
_022D8B1C: ; jump table
	b _022D8B50 ; case 0
	b _022D8B58 ; case 1
	b _022D8B90 ; case 2
	b _022D8B60 ; case 3
	b _022D8B90 ; case 4
	b _022D8B90 ; case 5
	b _022D8B68 ; case 6
	b _022D8B90 ; case 7
	b _022D8B90 ; case 8
	b _022D8B70 ; case 9
	b _022D8B90 ; case 10
	b _022D8B80 ; case 11
	b _022D8B78 ; case 12
_022D8B50:
	mov r0, #1
	ldmia sp!, {r3, pc}
_022D8B58:
	bl WCM_Finish
	b _022D8B90
_022D8B60:
	bl WCM_CleanupAsync
	b _022D8B90
_022D8B68:
	bl WCM_EndSearchAsync
	b _022D8B90
_022D8B70:
	bl WCM_DisconnectAsync
	b _022D8B90
_022D8B78:
	bl WCM_TerminateAsync
	b _022D8B90
_022D8B80:
	mov r0, #0
	bl Dwci_AC_SetError
	mvn r0, #0
	ldmia sp!, {r3, pc}
_022D8B90:
	mov r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end DisConnectAP_Dwc

	arm_func_start CloseSocket_Dwc
CloseSocket_Dwc: ; 0x022D8B98
	stmdb sp!, {r3, lr}
	ldr r0, _022D8BDC ; =SOCLiConfigPtr
	ldr r0, [r0]
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl SOCL_CalmDown
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	bl SOC_Cleanup
	cmp r0, #0
	mvnne r1, #0x26
	cmpne r0, r1
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D8BDC: .word SOCLiConfigPtr
	arm_func_end CloseSocket_Dwc

	arm_func_start Dwci_AC_Error
Dwci_AC_Error: ; 0x022D8BE0
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_AC_GetMemPtr
	add r0, r0, #0xa
	bl Dwci_AC_CloseNetwork
	cmp r0, #1
	moveq r0, #0x12
	movne r0, #0x11
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_AC_Error

	arm_func_start Dwci_AC_GetResult
Dwci_AC_GetResult: ; 0x022D8C04
	stmdb sp!, {r4, lr}
	mov r0, #1
	bl Dwci_AC_GetMemPtr
	mov r4, r0
	bl Dwci_AC_GetError
	cmp r0, #4
	bge _022D8C28
	bl GetProgramaError_Dwc
	ldmia sp!, {r4, pc}
_022D8C28:
	cmp r0, #5
	bge _022D8C38
	bl GetIrregularError_Dwc
	ldmia sp!, {r4, pc}
_022D8C38:
	cmp r0, #5
	mov r0, r4
	bne _022D8C4C
	bl GetNotFoundAP_Dwc
	ldmia sp!, {r4, pc}
_022D8C4C:
	bl GetNotFoundInet_Dwc
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_AC_GetResult

	arm_func_start GetProgramaError_Dwc
GetProgramaError_Dwc: ; 0x022D8C54
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _022D8C90
_022D8C60: ; jump table
	b _022D8C78 ; case 0
	b _022D8C70 ; case 1
	b _022D8C80 ; case 2
	b _022D8C88 ; case 3
_022D8C70:
	mvn r0, #8
	bx lr
_022D8C78:
	mvn r0, #9
	bx lr
_022D8C80:
	mvn r0, #7
	bx lr
_022D8C88:
	mvn r0, #6
	bx lr
_022D8C90:
	mov r0, #0
	bx lr
	arm_func_end GetProgramaError_Dwc

	arm_func_start GetIrregularError_Dwc
GetIrregularError_Dwc: ; 0x022D8C98
	mvn r0, #5
	bx lr
	arm_func_end GetIrregularError_Dwc

	arm_func_start GetNotFoundAP_Dwc
GetNotFoundAP_Dwc: ; 0x022D8CA0
	ldrb r0, [r0, #0xb]
	cmp r0, #0
	ldreq r0, _022D8CB4 ; =0xFFFF3C4D
	ldrne r0, _022D8CB8 ; =0xFFFF3865
	bx lr
	.align 2, 0
_022D8CB4: .word 0xFFFF3C4D
_022D8CB8: .word 0xFFFF3865
	arm_func_end GetNotFoundAP_Dwc

	arm_func_start GetNotFoundInet_Dwc
GetNotFoundInet_Dwc: ; 0x022D8CBC
	ldrb r1, [r0, #0x22]
	ldrb r2, [r0, #0x16]
	cmp r1, #0
	ldreqb r1, [r0, #0x15]
	cmp r2, #0xa
	bhs _022D8D08
	ldrb r0, [r0, #0x14]
	cmp r0, #3
	ldreq r0, _022D8DA4 ; =0xFFFF3864
	subeq r0, r0, r1
	bxeq lr
	cmp r0, #4
	ldrne r0, _022D8DA8 ; =0xFFFF379C
	subne r0, r0, r1
	bxne lr
	mov r0, #0xc800
	rsb r0, r0, #0
	sub r0, r0, r1
	bx lr
_022D8D08:
	cmp r2, #0xd
	ldrlo r0, _022D8DAC ; =0xFFFF34E0
	sublo r0, r0, r1
	bxlo lr
	ldr r0, [r0, #0x10]
	cmp r0, #0
	ldreq r0, _022D8DB0 ; =0xFFFF3CB0
	subeq r0, r0, r1
	bxeq lr
	mvn r3, #0
	cmp r0, r3
	ldreq r0, _022D8DB4 ; =0xFFFF347C
	subeq r0, r0, r1
	bxeq lr
	sub r2, r3, #1
	cmp r0, r2
	ldreq r0, _022D8DB8 ; =0xFFFF3418
	subeq r0, r0, r1
	bxeq lr
	sub r2, r3, #2
	cmp r0, r2
	ldreq r0, _022D8DBC ; =0xFFFF33B4
	subeq r0, r0, r1
	bxeq lr
	sub r2, r3, #3
	cmp r0, r2
	ldreq r0, _022D8DC0 ; =0xFFFF30F8
	subeq r0, r0, r1
	bxeq lr
	sub r2, r3, #4
	cmp r0, r2
	ldreq r0, _022D8DC4 ; =0xFFFF3094
	subeq r0, r0, r1
	bxeq lr
	sub r2, r3, #5
	cmp r0, r2
	ldreq r0, _022D8DC8 ; =0xFFFF3030
	subeq r0, r0, r1
	bx lr
	.align 2, 0
_022D8DA4: .word 0xFFFF3864
_022D8DA8: .word 0xFFFF379C
_022D8DAC: .word 0xFFFF34E0
_022D8DB0: .word 0xFFFF3CB0
_022D8DB4: .word 0xFFFF347C
_022D8DB8: .word 0xFFFF3418
_022D8DBC: .word 0xFFFF33B4
_022D8DC0: .word 0xFFFF30F8
_022D8DC4: .word 0xFFFF3094
_022D8DC8: .word 0xFFFF3030
	arm_func_end GetNotFoundInet_Dwc

	arm_func_start Dwci_AC_MakeSearchList
Dwci_AC_MakeSearchList: ; 0x022D8DCC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #0x10
	bl Dwci_AC_GetMemPtr
	mov r4, r0
	cmp r5, #0
	beq _022D8DFC
	cmp r5, #1
	beq _022D8E1C
	cmp r5, #2
	beq _022D8E34
	b _022D8E58
_022D8DFC:
	add r1, r4, #0x300
	mov r0, #0
	mov r2, #0x144
	bl MIi_CpuClear32
	mov r0, r4
	bl MakeAroundList_Dwc
	strb r0, [r4, #0xd10]
	b _022D8E58
_022D8E1C:
	bl MakeDifferChannelList_Dwc
	strb r0, [r4, #0xd10]
	mov r0, r4
	bl CheckDifferChannelStart_Dwc
	strb r0, [r4, #0xd0f]
	b _022D8E58
_022D8E34:
	add r1, r4, #0x300
	mov r0, #0
	mov r2, #0x144
	bl MIi_CpuClear32
	mov r1, #0
	mov r0, r4
	strb r1, [r4, #0xd0f]
	bl MakeStealthList_Dwc
	strb r0, [r4, #0xd10]
_022D8E58:
	ldrb r0, [r4, #0xd10]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Dwci_AC_MakeSearchList

	arm_func_start Dwci_AC_CheckFreespot
Dwci_AC_CheckFreespot: ; 0x022D8E60
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x10
	bl Dwci_AC_GetMemPtr
	ldrb r0, [r0, #0xd0c]
	mov r0, r0, lsl #0x1c
	movs r0, r0, lsr #0x1c
	cmpne r0, #6
	bne _022D8EA0
	ldr r1, _022D8EA8 ; =ov00_02318188
	add r0, r4, #0xc
	mov r2, #8
	bl strncmp
	cmp r0, #0
	moveq r0, #8
	ldmeqia sp!, {r4, pc}
_022D8EA0:
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D8EA8: .word ov00_02318188
	arm_func_end Dwci_AC_CheckFreespot

	arm_func_start MakeAroundList_Dwc
MakeAroundList_Dwc: ; 0x022D8EAC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	add r4, r5, #0x300
	bl MakeUserList_Dwc
	ldrb r1, [r5, #0xd0c]
	mov r5, r0
	mov r0, #0x24
	mla r4, r5, r0, r4
	mov r1, r1, lsl #0x1c
	movs r0, r1, lsr #0x1c
	cmpne r0, #6
	bne _022D8F00
	ldr r0, _022D8F08 ; =ov00_02318188
	add r1, r4, #4
	mov r2, #8
	bl MI_CpuCopy8
	mov r1, #8
	strb r1, [r4, #3]
	add r0, r5, #1
	strb r1, [r4, #1]
	and r5, r0, #0xff
_022D8F00:
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D8F08: .word ov00_02318188
	arm_func_end MakeAroundList_Dwc

	arm_func_start MakeStealthList_Dwc
MakeStealthList_Dwc: ; 0x022D8F0C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	add r5, r6, #0x300
	bl MakeUserList_Dwc
	ldrb r1, [r6, #0xd0c]
	mov r4, r0
	mov r0, #0x24
	mla r5, r4, r0, r5
	mov r1, r1, lsl #0x1c
	movs r0, r1, lsr #0x1c
	cmpne r0, #4
	bne _022D8F68
	ldr r0, _022D8FEC ; =ov00_02318AF4
	add r1, r5, #4
	mov r2, #8
	bl MI_CpuCopy8
	mov r1, #8
	add r0, r4, #1
	strb r1, [r5, #3]
	mov r1, #6
	strb r1, [r5, #1]
	and r4, r0, #0xff
	add r5, r5, #0x24
_022D8F68:
	ldrb r0, [r6, #0xd0c]
	mov r0, r0, lsl #0x1c
	movs r0, r0, lsr #0x1c
	cmpne r0, #7
	bne _022D8FA8
	ldr r0, _022D8FF0 ; =ov00_02318180
	add r1, r5, #4
	mov r2, #8
	bl MI_CpuCopy8
	mov r1, #8
	add r0, r4, #1
	strb r1, [r5, #3]
	mov r1, #9
	strb r1, [r5, #1]
	and r4, r0, #0xff
	add r5, r5, #0x24
_022D8FA8:
	ldrb r0, [r6, #0xd0c]
	mov r0, r0, lsl #0x1c
	movs r0, r0, lsr #0x1c
	cmpne r0, #8
	bne _022D8FE4
	ldr r0, _022D8FF4 ; =ov00_02318190
	add r1, r5, #4
	mov r2, #0xb
	bl MI_CpuCopy8
	mov r1, #0xb
	add r0, r4, #1
	strb r1, [r5, #3]
	mov r1, #0xa
	strb r1, [r5, #1]
	and r4, r0, #0xff
_022D8FE4:
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022D8FEC: .word ov00_02318AF4
_022D8FF0: .word ov00_02318180
_022D8FF4: .word ov00_02318190
	arm_func_end MakeStealthList_Dwc

	arm_func_start MakeUserList_Dwc
MakeUserList_Dwc: ; 0x022D8FF8
	stmdb sp!, {r4, r5, r6, lr}
	mov r2, #0
	mov r3, r0
	mov r1, r2
	add ip, r0, #0x300
_022D900C:
	ldrb r4, [r0, #0xd0c]
	mov r4, r4, lsl #0x1c
	movs r5, r4, lsr #0x1c
	addne r4, r1, #1
	cmpne r5, r4
	bne _022D90E8
	ldrb r4, [r3, #0xe7]
	cmp r4, #0xff
	beq _022D90E8
	mov r6, #0
_022D9034:
	add r4, r3, r6
	ldrb lr, [r4, #0x40]
	cmp lr, #0
	beq _022D905C
	add r4, r6, #1
	add r5, ip, r6
	and r6, r4, #0xff
	strb lr, [r5, #4]
	cmp r6, #0x20
	blo _022D9034
_022D905C:
	cmp r6, #0
	moveq r4, #0
	beq _022D9074
	strb r6, [ip, #3]
	strb r1, [ip, #1]
	mov r4, #1
_022D9074:
	cmp r4, #0
	ldrb r4, [r3, #0xe7]
	addne r2, r2, #1
	andne r2, r2, #0xff
	addne ip, ip, #0x24
	cmp r4, #1
	bne _022D90E8
	mov r6, #0
_022D9094:
	add r4, r3, r6
	ldrb r5, [r4, #0x60]
	cmp r5, #0
	beq _022D90BC
	add lr, r6, #1
	add r4, ip, r6
	and r6, lr, #0xff
	strb r5, [r4, #4]
	cmp r6, #0x20
	blo _022D9094
_022D90BC:
	cmp r6, #0
	moveq r4, #0
	beq _022D90D8
	strb r6, [ip, #3]
	add lr, r1, #3
	strb lr, [ip, #1]
	mov r4, #1
_022D90D8:
	cmp r4, #0
	addne r2, r2, #1
	andne r2, r2, #0xff
	addne ip, ip, #0x24
_022D90E8:
	add r1, r1, #1
	cmp r1, #3
	add r3, r3, #0x100
	blt _022D900C
	mov r0, r2
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end MakeUserList_Dwc

	arm_func_start MakeDifferChannelList_Dwc
MakeDifferChannelList_Dwc: ; 0x022D9100
	stmdb sp!, {r3, r4, r5, lr}
	ldrb r3, [r0, #0xd12]
	mov r2, #0
	mov r1, r2
	cmp r3, #0
	ble _022D9188
	add r3, r0, #0x47
	mov ip, r0
	add r3, r3, #0x400
_022D9124:
	add r4, r0, r1, lsl #2
	ldrb r4, [r4, #0x444]
	cmp r4, #0
	bne _022D9164
	add lr, ip, #0x400
	ldrh r4, [lr, #0xa6]
	ldrb lr, [r3]
	sub r5, r4, #1
	mov r4, lr, lsl #0x19
	cmp r5, r4, lsr #25
	beq _022D9164
	bic lr, lr, #0x80
	add r2, r2, #1
	strb lr, [r3]
	and r2, r2, #0xff
	b _022D9170
_022D9164:
	ldrb lr, [r3]
	orr lr, lr, #0x80
	strb lr, [r3]
_022D9170:
	ldrb lr, [r0, #0xd12]
	add r1, r1, #1
	add r3, r3, #4
	cmp r1, lr
	add ip, ip, #0xc0
	blt _022D9124
_022D9188:
	mov r0, r2
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end MakeDifferChannelList_Dwc

	arm_func_start CheckDifferChannelStart_Dwc
CheckDifferChannelStart_Dwc: ; 0x022D9190
	ldrb ip, [r0, #0xd12]
	mov r3, #0
	mov r2, r3
	cmp ip, #0
	bls _022D91CC
_022D91A4:
	add r1, r0, r2, lsl #2
	ldrb r1, [r1, #0x447]
	mov r1, r1, lsl #0x18
	movs r1, r1, lsr #0x1f
	moveq r3, r2
	beq _022D91CC
	add r1, r2, #1
	and r2, r1, #0xff
	cmp r2, ip
	blo _022D91A4
_022D91CC:
	mov r0, r3
	bx lr
	arm_func_end CheckDifferChannelStart_Dwc

	arm_func_start Dwci_AC_ConnectRetryAP
Dwci_AC_ConnectRetryAP: ; 0x022D91D4
	stmdb sp!, {r3, r4, r5, lr}
	mov r0, #0x10
	bl Dwci_AC_GetMemPtr
	mov r4, r0
	mov r5, #9
	bl WCM_GetPhase
	cmp r0, #0xc
	addls pc, pc, r0, lsl #2
	b _022D92A8
_022D91F8: ; jump table
	b _022D92A8 ; case 0
	b _022D92A8 ; case 1
	b _022D92A8 ; case 2
	b _022D922C ; case 3
	b _022D92A8 ; case 4
	b _022D92A8 ; case 5
	b _022D9278 ; case 6
	b _022D92A8 ; case 7
	b _022D92A8 ; case 8
	b _022D9280 ; case 9
	b _022D92A8 ; case 10
	b _022D929C ; case 11
	b _022D9288 ; case 12
_022D922C:
	ldrb r0, [r4, #0xd0c]
	ldrb r5, [r4, #0xd0e]
	mov r0, r0, lsl #0x18
	mov r0, r0, lsr #0x1e
	cmp r0, #1
	bne _022D925C
	ldrb r0, [r4, #0xd13]
	mov r1, #0
	mov r5, #7
	add r0, r4, r0, lsl #2
	strb r1, [r0, #0x444]
	b _022D92A8
_022D925C:
	cmp r5, #3
	blo _022D92A8
	cmp r5, #5
	bhi _022D92A8
	mov r0, r5
	bl Dwci_AC_SearchReStart
	b _022D92A8
_022D9278:
	bl WCM_EndSearchAsync
	b _022D92A8
_022D9280:
	bl WCM_DisconnectAsync
	b _022D92A8
_022D9288:
	bl WCM_TerminateAsync
	mov r0, #4
	bl Dwci_AC_SetError
	mov r5, #0x11
	b _022D92A8
_022D929C:
	mov r0, #0
	bl Dwci_AC_SetError
	mov r5, #0x11
_022D92A8:
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Dwci_AC_ConnectRetryAP

	arm_func_start Dwci_AC_SearchAP
Dwci_AC_SearchAP: ; 0x022D92B0
	stmdb sp!, {r3, r4, r5, lr}
	mov r0, #0x10
	bl Dwci_AC_GetMemPtr
	mov r4, r0
	bl Dwci_AC_GetPhase
	mov r5, r0
	bl WCM_GetPhase
	cmp r5, #2
	cmpeq r0, #3
	bne _022D92E8
	mov r0, r4
	bl SearchStart_Dwc
	mov r5, r0
	b _022D936C
_022D92E8:
	cmp r5, #6
	bne _022D9304
	mov r0, r4
	mov r1, r5
	bl SearchEndCheck_Dwc
	mov r5, r0
	b _022D936C
_022D9304:
	cmp r0, #3
	cmpne r0, #6
	bne _022D936C
	mov r0, r4
	mov r1, r5
	bl SearchEndCheck_Dwc
	mov r5, r0
	cmp r5, #7
	beq _022D936C
	cmp r5, #3
	bne _022D9340
	mov r0, r4
	bl SearchAround_Dwc
	mov r5, r0
	b _022D936C
_022D9340:
	cmp r5, #4
	bne _022D9358
	mov r0, r4
	bl SearchDifferChannel_Dwc
	mov r5, r0
	b _022D936C
_022D9358:
	cmp r5, #5
	bne _022D936C
	mov r0, r4
	bl SearchStealth_Dwc
	mov r5, r0
_022D936C:
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Dwci_AC_SearchAP

	arm_func_start Dwci_AC_SetStealthChannel
Dwci_AC_SetStealthChannel: ; 0x022D9374
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x10
	bl Dwci_AC_GetMemPtr
	add r0, r0, #0xd00
	cmp r4, #0xd
	movhi r4, #0xd
	ldrh r3, [r0, #0x16]
	sub r1, r4, #1
	mov r2, #1
	orr r1, r3, r2, lsl r1
	strh r1, [r0, #0x16]
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_AC_SetStealthChannel

	arm_func_start Dwci_AC_GetStealthChannel
Dwci_AC_GetStealthChannel: ; 0x022D93A8
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x10
	bl Dwci_AC_GetMemPtr
	add r0, r0, #0xd00
	ldrh ip, [r0, #0x16]
	cmp ip, #0
	mvneq r0, #0
	ldmeqia sp!, {r4, pc}
	mov r2, #0
	mov r3, r2
	mov r1, #1
_022D93D8:
	tst ip, r1, lsl r2
	beq _022D93F8
	cmp r3, r4
	moveq r0, r2, lsl #0x18
	moveq r0, r0, asr #0x18
	ldmeqia sp!, {r4, pc}
	add r0, r3, #1
	and r3, r0, #0xff
_022D93F8:
	add r0, r2, #1
	and r2, r0, #0xff
	cmp r2, #0xd
	blo _022D93D8
	mvn r0, #0
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_AC_GetStealthChannel

	arm_func_start Dwci_AC_SearchReStart
Dwci_AC_SearchReStart: ; 0x022D9410
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #0x10
	bl Dwci_AC_GetMemPtr
	mov r4, r0
	cmp r5, #3
	beq _022D9440
	cmp r5, #4
	beq _022D9468
	cmp r5, #5
	beq _022D94B4
	ldmia sp!, {r3, r4, r5, pc}
_022D9440:
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	add r0, r4, #0xd00
	ldrsb r2, [r0, #0x11]
	ldr r0, _022D94E8 ; =WCM_Bssid_Any
	ldr r1, _022D94EC ; =WCM_Essid_Any
	mov r3, #0x200000
	bl ScanStart_Dwc
	ldmia sp!, {r3, r4, r5, pc}
_022D9468:
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	ldrb r2, [r4, #0xd0f]
	mov r0, #0xc0
	add r1, r4, #0x74
	smulbb ip, r2, r0
	add r0, r4, ip
	add r0, r0, #0x400
	ldrh r2, [r0, #0xa6]
	add r0, r4, #0x7c
	add r3, r1, #0x400
	add r1, r0, #0x400
	add r0, r3, ip
	add r1, r1, ip
	sub r2, r2, #1
	mov r3, #0x300000
	bl ScanStart_Dwc
	ldmia sp!, {r3, r4, r5, pc}
_022D94B4:
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	ldrb r3, [r4, #0xd0f]
	add r1, r4, #0x304
	mov r0, #0x24
	add r2, r4, #0xd00
	mla r1, r3, r0, r1
	ldrsb r2, [r2, #0x11]
	ldr r0, _022D94E8 ; =WCM_Bssid_Any
	mov r3, #0x300000
	bl ScanStart_Dwc
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D94E8: .word WCM_Bssid_Any
_022D94EC: .word WCM_Essid_Any
	arm_func_end Dwci_AC_SearchReStart

	arm_func_start SearchStart_Dwc
SearchStart_Dwc: ; 0x022D94F0
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	mov r0, #0
	strb r0, [r4, #0xd11]
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	add r0, r4, #0xd00
	ldrsb r2, [r0, #0x11]
	ldr r0, _022D9538 ; =WCM_Bssid_Any
	ldr r1, _022D953C ; =WCM_Essid_Any
	mov r3, #0x200000
	bl ScanStart_Dwc
	mov r0, #3
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D9538: .word WCM_Bssid_Any
_022D953C: .word WCM_Essid_Any
	arm_func_end SearchStart_Dwc

	arm_func_start SearchAround_Dwc
SearchAround_Dwc: ; 0x022D9540
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_GetTick
	ldr r3, [r4, #0xcb0]
	ldr r2, [r4, #0xcb4]
	subs r3, r0, r3
	sbc r0, r1, r2
	mov r1, r0, lsl #6
	ldr r2, _022D95D8 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	cmp r1, #0
	cmpeq r0, #0x12c
	blo _022D95D0
	add r0, r4, #0xd00
	ldrsb r1, [r0, #0x11]
	add r1, r1, #2
	strb r1, [r4, #0xd11]
	ldrsb r0, [r0, #0x11]
	cmp r0, #0xd
	blt _022D95AC
	mov r0, r4
	mov r1, #3
	bl NextSearchCheck_Dwc
	ldmia sp!, {r4, pc}
_022D95AC:
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	add r0, r4, #0xd00
	ldrsb r2, [r0, #0x11]
	ldr r0, _022D95DC ; =WCM_Bssid_Any
	ldr r1, _022D95E0 ; =WCM_Essid_Any
	mov r3, #0x200000
	bl ScanStart_Dwc
_022D95D0:
	mov r0, #3
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D95D8: .word 0x000082EA
_022D95DC: .word WCM_Bssid_Any
_022D95E0: .word WCM_Essid_Any
	arm_func_end SearchAround_Dwc

	arm_func_start SearchAround2ndLap_Dwc
SearchAround2ndLap_Dwc: ; 0x022D95E4
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0
	strb r0, [r4, #0xd15]
	ldrb r2, [r4, #0xd0b]
	mov r1, r2, lsl #0x18
	mov r1, r1, lsr #0x1c
	add r1, r1, #1
	and r1, r1, #0xff
	bic r2, r2, #0xf0
	mov r1, r1, lsl #0x1c
	orr r1, r2, r1, lsr #24
	strb r1, [r4, #0xd0b]
	bl Dwci_AC_MakeSearchList
	mov r0, #1
	strb r0, [r4, #0xd11]
	mov r0, #3
	ldmia sp!, {r4, pc}
	arm_func_end SearchAround2ndLap_Dwc

	arm_func_start SearchDifferChannel_Dwc
SearchDifferChannel_Dwc: ; 0x022D962C
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_GetTick
	ldr r3, [r4, #0xcb0]
	ldr r2, [r4, #0xcb4]
	subs r3, r0, r3
	sbc r0, r1, r2
	mov r1, r0, lsl #6
	ldr r2, _022D9750 ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	cmp r1, #0
	cmpeq r0, #0x96
	bhs _022D9688
	ldrb r0, [r4, #0xd0f]
	add r0, r4, r0, lsl #2
	ldrb r0, [r0, #0x447]
	mov r0, r0, lsl #0x18
	mov r0, r0, lsr #0x1f
	cmp r0, #1
	bne _022D9748
_022D9688:
	ldrb r1, [r4, #0xd0f]
	add r0, r4, #0x47
	add r2, r0, #0x400
	ldrb r0, [r2, r1, lsl #2]
	orr r0, r0, #0x80
	strb r0, [r2, r1, lsl #2]
	ldrb r2, [r4, #0xd12]
	ldrb r1, [r4, #0xd0f]
	cmp r1, r2
	bhs _022D96E0
_022D96B0:
	add r0, r4, r1, lsl #2
	ldrb r0, [r0, #0x447]
	mov r0, r0, lsl #0x18
	movs r0, r0, lsr #0x1f
	beq _022D96E0
	ldrb r0, [r4, #0xd0f]
	add r0, r0, #1
	strb r0, [r4, #0xd0f]
	ldrb r2, [r4, #0xd12]
	and r1, r0, #0xff
	cmp r1, r2
	blo _022D96B0
_022D96E0:
	cmp r2, r1
	bhi _022D9700
	mov r2, #0
	mov r0, r4
	mov r1, #4
	strb r2, [r4, #0xd0f]
	bl NextSearchCheck_Dwc
	ldmia sp!, {r4, pc}
_022D9700:
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	ldrb r2, [r4, #0xd0f]
	mov r0, #0xc0
	add r1, r4, #0x74
	smulbb ip, r2, r0
	add r0, r4, ip
	add r0, r0, #0x400
	ldrh r2, [r0, #0xa6]
	add r0, r4, #0x7c
	add r3, r1, #0x400
	add r1, r0, #0x400
	add r0, r3, ip
	add r1, r1, ip
	sub r2, r2, #1
	mov r3, #0x300000
	bl ScanStart_Dwc
_022D9748:
	mov r0, #4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D9750: .word 0x000082EA
	arm_func_end SearchDifferChannel_Dwc

	arm_func_start SearchStealth_Dwc
SearchStealth_Dwc: ; 0x022D9754
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_GetTick
	ldr r3, [r4, #0xcb0]
	ldr r2, [r4, #0xcb4]
	subs r3, r0, r3
	sbc r0, r1, r2
	mov r1, r0, lsl #6
	ldr r2, _022D986C ; =0x000082EA
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	cmp r1, #0
	cmpeq r0, #0x96
	bhs _022D97B4
	ldrb r1, [r4, #0xd0f]
	mov r0, #0x24
	mla r0, r1, r0, r4
	ldrb r0, [r0, #0x300]
	mov r0, r0, lsl #0x1c
	mov r0, r0, lsr #0x1c
	cmp r0, #1
	bne _022D9864
_022D97B4:
	ldrb r1, [r4, #0xd0f]
	mov r0, #0x24
	add r2, r4, #0x300
	smulbb r1, r1, r0
	ldrb r0, [r2, r1]
	bic r0, r0, #0xf
	strb r0, [r2, r1]
	ldrb r0, [r4, #0xd0f]
	add r0, r0, #1
	strb r0, [r4, #0xd0f]
	ldrb r1, [r4, #0xd10]
	and r0, r0, #0xff
	cmp r1, r0
	bhi _022D980C
	ldrb r1, [r4, #0xd15]
	mov r0, #0
	add r1, r1, #1
	strb r1, [r4, #0xd15]
	strb r0, [r4, #0xd0f]
	ldrb r0, [r4, #0xd15]
	bl Dwci_AC_GetStealthChannel
	strb r0, [r4, #0xd11]
_022D980C:
	add r0, r4, #0xd00
	ldrsb r0, [r0, #0x11]
	cmp r0, #0
	bge _022D9834
	mov r2, #0
	mov r0, r4
	mov r1, #5
	strb r2, [r4, #0xd15]
	bl NextSearchCheck_Dwc
	ldmia sp!, {r4, pc}
_022D9834:
	bl OS_GetTick
	str r0, [r4, #0xcb0]
	str r1, [r4, #0xcb4]
	ldrb r3, [r4, #0xd0f]
	add r1, r4, #0x304
	mov r0, #0x24
	add r2, r4, #0xd00
	mla r1, r3, r0, r1
	ldrsb r2, [r2, #0x11]
	ldr r0, _022D9870 ; =WCM_Bssid_Any
	mov r3, #0x300000
	bl ScanStart_Dwc
_022D9864:
	mov r0, #5
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D986C: .word 0x000082EA
_022D9870: .word WCM_Bssid_Any
	arm_func_end SearchStealth_Dwc

	arm_func_start NextSearchCheck_Dwc
NextSearchCheck_Dwc: ; 0x022D9874
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	cmp r4, #3
	beq _022D989C
	cmp r4, #4
	beq _022D98FC
	cmp r4, #5
	beq _022D9908
	b _022D9928
_022D989C:
	ldrb r1, [r5, #0xd12]
	cmp r1, #0
	addeq r1, r5, #0xd00
	ldreqh r1, [r1, #0x16]
	cmpeq r1, #0
	beq _022D98D8
	mov r0, #1
	bl Dwci_AC_MakeSearchList
	cmp r0, #0
	movne r4, #4
	bne _022D9928
	mov r0, r5
	bl CheckStartStealthSearch_Dwc
	mov r4, r0
	b _022D9928
_022D98D8:
	ldrb r1, [r5, #0xd0b]
	mov r1, r1, lsl #0x18
	mov r1, r1, lsr #0x1c
	cmp r1, #1
	movhs r4, #6
	bhs _022D9928
	bl SearchAround2ndLap_Dwc
	mov r4, r0
	b _022D9928
_022D98FC:
	bl CheckStartStealthSearch_Dwc
	mov r4, r0
	b _022D9928
_022D9908:
	ldrb r1, [r5, #0xd0b]
	mov r1, r1, lsl #0x18
	mov r1, r1, lsr #0x1c
	cmp r1, #1
	movhs r4, #6
	bhs _022D9928
	bl SearchAround2ndLap_Dwc
	mov r4, r0
_022D9928:
	mov r0, r4
	bl Dwci_AC_SearchReStart
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end NextSearchCheck_Dwc

	arm_func_start SearchEndCheck_Dwc
SearchEndCheck_Dwc: ; 0x022D9938
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	cmp r4, #0x11
	moveq r0, r4
	ldmeqia sp!, {r3, r4, r5, pc}
	ldrb r2, [r5, #0xd12]
	mov r1, #0
	cmp r2, #0
	bls _022D9980
_022D9960:
	add r0, r5, r1, lsl #2
	ldrb r0, [r0, #0x444]
	cmp r0, #0
	beq _022D9980
	add r0, r1, #1
	and r1, r0, #0xff
	cmp r1, r2
	blo _022D9960
_022D9980:
	cmp r4, #6
	bne _022D99B4
	cmp r2, r1
	bne _022D99E0
	cmp r1, #0
	bne _022D99A4
	mov r0, #5
	bl Dwci_AC_SetError
	b _022D99AC
_022D99A4:
	mov r0, #6
	bl Dwci_AC_SetError
_022D99AC:
	mov r0, #0x11
	ldmia sp!, {r3, r4, r5, pc}
_022D99B4:
	cmp r2, #0
	moveq r0, r4
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r2, r1
	moveq r0, r4
	ldmeqia sp!, {r3, r4, r5, pc}
	add r0, r5, r1, lsl #2
	ldrb r0, [r0, #0x446]
	cmp r0, #0x14
	movlo r0, r4
	ldmloia sp!, {r3, r4, r5, pc}
_022D99E0:
	strb r1, [r5, #0xd13]
	bl WCM_EndSearchAsync
	cmp r0, #1
	strneb r4, [r5, #0xd0e]
	movne r4, #7
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SearchEndCheck_Dwc

	arm_func_start CheckStartStealthSearch_Dwc
CheckStartStealthSearch_Dwc: ; 0x022D99FC
	stmdb sp!, {r4, lr}
	mov r4, r0
	add r0, r4, #0xd00
	ldrh r0, [r0, #0x16]
	cmp r0, #0
	beq _022D9A38
	mov r0, #2
	bl Dwci_AC_MakeSearchList
	cmp r0, #0
	beq _022D9A38
	mov r0, #0
	bl Dwci_AC_GetStealthChannel
	strb r0, [r4, #0xd11]
	mov r0, #5
	ldmia sp!, {r4, pc}
_022D9A38:
	ldrb r0, [r4, #0xd0b]
	mov r0, r0, lsl #0x18
	mov r0, r0, lsr #0x1c
	cmp r0, #1
	movhs r0, #6
	ldmhsia sp!, {r4, pc}
	mov r0, r4
	bl SearchAround2ndLap_Dwc
	ldmia sp!, {r4, pc}
	arm_func_end CheckStartStealthSearch_Dwc

	arm_func_start ScanStart_Dwc
ScanStart_Dwc: ; 0x022D9A5C
	stmdb sp!, {r3, lr}
	ldr ip, _022D9A7C ; =ov00_0231819C
	cmp r2, #0xc
	movgt r2, #0xc
	ldr r2, [ip, r2, lsl #2]
	orr r2, r3, r2
	bl WCM_SearchAsync
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D9A7C: .word ov00_0231819C
	arm_func_end ScanStart_Dwc

	arm_func_start Dwci_AC_Start
Dwci_AC_Start: ; 0x022D9A80
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	bl WCM_GetPhase
	mov r4, r0
	mov r0, #0x10
	bl Dwci_AC_GetMemPtr
	cmp r4, #1
	bne _022D9AEC
	ldrb r1, [r0, #0xd0a]
	mov r0, #0
	str r1, [sp]
	str r0, [sp, #4]
	str r0, [sp, #8]
	str r0, [sp, #0xc]
	bl Dwci_AC_MakeSearchList
	ldr r1, _022D9B04 ; =Dwci_AC_CallBackWcm
	add r0, sp, #0
	bl WCM_StartupAsync
	cmp r0, #1
	beq _022D9AD8
	cmp r0, #4
	blt _022D9AF8
_022D9AD8:
	mov r0, #1
	bl Dwci_AC_SetError
	add sp, sp, #0x10
	mov r0, #0x11
	ldmia sp!, {r4, pc}
_022D9AEC:
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r4, pc}
_022D9AF8:
	mov r0, #2
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D9B04: .word Dwci_AC_CallBackWcm
	arm_func_end Dwci_AC_Start

	arm_func_start Dwci_AC_ConnectTest
Dwci_AC_ConnectTest: ; 0x022D9B08
	stmdb sp!, {r3, r4, r5, lr}
	bl Dwci_AC_GetPhase
	mov r4, r0
	mov r0, #0x10
	bl Dwci_AC_GetMemPtr
	mov r5, r0
	bl WCM_GetPhase
	cmp r0, #9
	bne _022D9BAC
	sub r0, r4, #0xa
	cmp r0, #5
	addls pc, pc, r0, lsl #2
	b _022D9BFC
_022D9B3C: ; jump table
	b _022D9B54 ; case 0
	b _022D9BA0 ; case 1
	b _022D9B64 ; case 2
	b _022D9B74 ; case 3
	b _022D9B80 ; case 4
	b _022D9B90 ; case 5
_022D9B54:
	mov r0, r5
	bl ConnectTestStart_Dwc
	mov r4, r0
	b _022D9BFC
_022D9B64:
	mov r0, r5
	bl GetIpAddress_Dwc
	mov r4, r0
	b _022D9BFC
_022D9B74:
	bl ConnectTestCreate_Dwc
	mov r4, r0
	b _022D9BFC
_022D9B80:
	mov r0, r5
	bl ConnectTestProcess_Dwc
	mov r4, r0
	b _022D9BFC
_022D9B90:
	mov r0, r5
	bl ConnectTestEnd_Dwc
	mov r4, r0
	b _022D9BFC
_022D9BA0:
	bl ConnectTestRetry_Dwc
	mov r4, r0
	b _022D9BFC
_022D9BAC:
	cmp r4, #0xb
	beq _022D9BD4
	cmp r4, #0xe
	beq _022D9BE0
	cmp r4, #0xf
	bne _022D9BE8
	mov r0, r5
	bl ConnectTestEnd_Dwc
	mov r4, r0
	b _022D9BFC
_022D9BD4:
	bl ConnectTestRetry_Dwc
	mov r4, r0
	b _022D9BFC
_022D9BE0:
	bl Dwc_Netcheck_Abort
	bl Dwc_Netcheck_Destroy
_022D9BE8:
	ldrb r0, [r5, #0xd13]
	mov r1, #2
	mov r4, #0xb
	add r0, r5, r0, lsl #2
	strb r1, [r0, #0x444]
_022D9BFC:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Dwci_AC_ConnectTest

	arm_func_start ConnectTestStart_Dwc
ConnectTestStart_Dwc: ; 0x022D9C04
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r0, #1
	bl Dwci_AC_GetMemPtr
	mov r5, r0
	mov r0, #4
	bl Dwci_AC_GetMemPtr
	mov r4, r0
	mov r0, r5
	mov r1, r6
	mov r2, r4
	bl MakeSocConfig_Dwc
	ldr r1, _022D9C64 ; =SOCLiYieldWait
	mov r2, #4
	mov r0, r4
	str r2, [r1]
	bl SOC_Startup
	cmp r0, #0
	moveq r0, #0xc
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r0, #2
	bl Dwci_AC_SetError
	mov r0, #0x11
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022D9C64: .word SOCLiYieldWait
	arm_func_end ConnectTestStart_Dwc

	arm_func_start GetIpAddress_Dwc
GetIpAddress_Dwc: ; 0x022D9C68
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl SOC_GetHostID
	cmp r0, #0
	beq _022D9CA0
	mov r0, r4
	bl CheckSetDns_Dwc
	ldrb r0, [r4, #0xd0c]
	mov r0, r0, lsl #0x1a
	mov r0, r0, lsr #0x1e
	cmp r0, #1
	moveq r0, #0xf
	movne r0, #0xd
	ldmia sp!, {r4, pc}
_022D9CA0:
	bl OS_GetTick
	ldr r3, [r4, #0xcb0]
	ldr r2, [r4, #0xcb4]
	subs r3, r0, r3
	sbc r0, r1, r2
	mov r1, r0, lsl #6
	ldr r2, _022D9CF4 ; =0x01FF6210
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	cmp r1, #0
	cmpeq r0, #0xa
	movlo r0, #0xc
	ldmloia sp!, {r4, pc}
	ldrb r1, [r4, #0xd13]
	mov r2, #1
	mov r0, #0xb
	add r1, r4, r1, lsl #2
	strb r2, [r1, #0x444]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D9CF4: .word 0x01FF6210
	arm_func_end GetIpAddress_Dwc

	arm_func_start ConnectTestCreate_Dwc
ConnectTestCreate_Dwc: ; 0x022D9CF8
	stmdb sp!, {r3, lr}
	mov r0, #8
	bl Dwci_AC_GetMemPtr
	bl Dwc_Netcheck_Create
	cmp r0, #0
	moveq r0, #0xe
	ldmeqia sp!, {r3, pc}
	mov r0, #3
	bl Dwci_AC_SetError
	mov r0, #0x11
	ldmia sp!, {r3, pc}
	arm_func_end ConnectTestCreate_Dwc

	arm_func_start ConnectTestProcess_Dwc
ConnectTestProcess_Dwc: ; 0x022D9D24
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r0, #1
	bl Dwci_AC_GetMemPtr
	mov r4, r0
	bl Dwc_Netcheck_GetError
	movs r5, r0
	beq _022D9D88
	ldrb r0, [r6, #0xd0d]
	bl Dwci_ConvConnectApType
	ldrb r1, [r4, #0x15]
	cmp r1, r0
	bne _022D9D60
	bl Dwc_Netcheck_GetReturnCode
	str r0, [r4, #0x10]
_022D9D60:
	bl Dwc_Netcheck_Destroy
	cmp r5, #0xb
	moveq r0, #0xf
	ldmeqia sp!, {r4, r5, r6, pc}
	ldrb r1, [r6, #0xd13]
	mov r2, #1
	mov r0, #0xb
	add r1, r6, r1, lsl #2
	strb r2, [r1, #0x444]
	ldmia sp!, {r4, r5, r6, pc}
_022D9D88:
	mov r0, #0xe
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end ConnectTestProcess_Dwc

	arm_func_start ConnectTestEnd_Dwc
ConnectTestEnd_Dwc: ; 0x022D9D90
	stmdb sp!, {r3, lr}
	ldrb r0, [r0, #0xd0d]
	bl Dwci_AC_SetApType
	mov r0, #0x10
	ldmia sp!, {r3, pc}
	arm_func_end ConnectTestEnd_Dwc

	arm_func_start ConnectTestRetry_Dwc
ConnectTestRetry_Dwc: ; 0x022D9DA4
	stmdb sp!, {r3, lr}
	bl SOCL_CalmDown
	cmp r0, #0
	movne r0, #0xb
	ldmneia sp!, {r3, pc}
	bl SOC_Cleanup
	cmp r0, #0
	mvnne r1, #0x26
	cmpne r0, r1
	moveq r0, #9
	movne r0, #0xb
	ldmia sp!, {r3, pc}
	arm_func_end ConnectTestRetry_Dwc

	arm_func_start MakeSocConfig_Dwc
MakeSocConfig_Dwc: ; 0x022D9DD4
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r4, r2
	mov r5, r1
	ldr r0, _022D9E90 ; =ov00_023181D0
	mov r1, r4
	mov r2, #0x58
	bl MI_CpuCopy8
	ldr r0, [r6]
	str r0, [r4, #4]
	ldr r0, [r6, #4]
	str r0, [r4, #8]
	ldrb r0, [r5, #0xd0d]
	cmp r0, #6
	ldmhsia sp!, {r4, r5, r6, pc}
	bl Dwci_ConvConnectApType
	add r5, r5, r0, lsl #8
	ldrb r0, [r5, #0xc0]
	cmp r0, #0
	beq _022D9E6C
	mov r0, #0
	str r0, [r4, #0xc]
	add r0, r5, #0xc0
	bl ConvAddress_Dwc
	str r0, [r4, #0x10]
	ldrb r0, [r5, #0xd0]
	bl ConvNetMask_Dwc
	str r0, [r4, #0x14]
	add r0, r5, #0xc4
	bl ConvAddress_Dwc
	str r0, [r4, #0x18]
	add r0, r5, #0xc8
	bl ConvAddress_Dwc
	str r0, [r4, #0x1c]
	add r0, r5, #0xcc
	bl ConvAddress_Dwc
	str r0, [r4, #0x20]
	ldmia sp!, {r4, r5, r6, pc}
_022D9E6C:
	mov r0, #1
	str r0, [r4, #0xc]
	mov r0, #0
	str r0, [r4, #0x10]
	str r0, [r4, #0x14]
	str r0, [r4, #0x18]
	str r0, [r4, #0x1c]
	str r0, [r4, #0x20]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022D9E90: .word ov00_023181D0
	arm_func_end MakeSocConfig_Dwc

	arm_func_start ConvAddress_Dwc
ConvAddress_Dwc: ; 0x022D9E94
	ldrb r1, [r0]
	ldrb r2, [r0, #1]
	mov r3, #0
	orr r3, r3, r1, lsl #24
	ldrb r1, [r0, #2]
	orr r2, r3, r2, lsl #16
	ldrb r0, [r0, #3]
	orr r1, r2, r1, lsl #8
	orr r3, r1, r0
	mov r1, r3, lsr #0x18
	mov r0, r3, lsr #8
	mov r2, r3, lsl #8
	mov r3, r3, lsl #0x18
	and r1, r1, #0xff
	and r0, r0, #0xff00
	and r2, r2, #0xff0000
	orr r0, r1, r0
	and r1, r3, #0xff000000
	orr r0, r2, r0
	orr r0, r1, r0
	bx lr
	arm_func_end ConvAddress_Dwc

	arm_func_start ConvNetMask_Dwc
ConvNetMask_Dwc: ; 0x022D9EE8
	rsb r1, r0, #0x20
	cmp r1, #0
	mvn r3, #0
	mov r0, #0
	ble _022D9F0C
_022D9EFC:
	add r0, r0, #1
	cmp r0, r1
	mov r3, r3, lsl #1
	blt _022D9EFC
_022D9F0C:
	mov r1, r3, lsr #0x18
	mov r0, r3, lsr #8
	mov r2, r3, lsl #8
	mov r3, r3, lsl #0x18
	and r1, r1, #0xff
	and r0, r0, #0xff00
	and r2, r2, #0xff0000
	orr r0, r1, r0
	and r1, r3, #0xff000000
	orr r0, r2, r0
	orr r0, r1, r0
	bx lr
	arm_func_end ConvNetMask_Dwc

	arm_func_start CheckSetDns_Dwc
CheckSetDns_Dwc: ; 0x022D9F3C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	mov r4, r0
	ldrb r0, [r4, #0xd0d]
	cmp r0, #6
	addhs sp, sp, #8
	ldmhsia sp!, {r4, pc}
	bl Dwci_ConvConnectApType
	add r4, r4, r0, lsl #8
	ldrb r0, [r4, #0xc0]
	ldrb r2, [r4, #0xc8]
	ldrb r1, [r4, #0xc9]
	cmp r0, #0
	ldrb r3, [r4, #0xca]
	add r1, r2, r1
	ldrb r2, [r4, #0xcb]
	add r1, r3, r1
	addne sp, sp, #8
	add r0, r2, r1
	ldmneia sp!, {r4, pc}
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, pc}
	add r0, r4, #0xc8
	bl ConvAddress_Dwc
	str r0, [sp, #4]
	add r0, r4, #0xcc
	bl ConvAddress_Dwc
	str r0, [sp]
	add r0, sp, #4
	add r1, sp, #0
	bl SOC_SetResolver
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	arm_func_end CheckSetDns_Dwc

	arm_func_start Dwci_AC_CheckNintendoShopAP
Dwci_AC_CheckNintendoShopAP: ; 0x022D9FC4
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x18
	add r1, sp, #0
	bl DecodeSsid_Dwc
	ldr r1, _022D9FF8 ; =ov00_02318B74
	add r0, sp, #0
	mov r2, #8
	bl memcmp
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	add sp, sp, #0x18
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D9FF8: .word ov00_02318B74
	arm_func_end Dwci_AC_CheckNintendoShopAP

	arm_func_start Dwci_AC_GetNintendoShopWepKey
Dwci_AC_GetNintendoShopWepKey: ; 0x022D9FFC
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x18
	mov r4, r1
	add r1, sp, #0
	bl DecodeSsid_Dwc
	add r0, sp, #0
	mov r1, r4
	bl MakeShopWepKey_Dwc
	add sp, sp, #0x18
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_AC_GetNintendoShopWepKey

	arm_func_start Dwci_AC_GetPostalCode
Dwci_AC_GetPostalCode: ; 0x022DA024
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x18
	mov r4, r1
	add r1, sp, #0
	bl DecodeSsid_Dwc
	ldr r1, _022DA06C ; =ov00_02318B74
	add r0, sp, #0
	mov r2, #8
	bl memcmp
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, pc}
	add r0, sp, #8
	mov r1, r4
	mov r2, #0xa
	bl MI_CpuCopy8
	add sp, sp, #0x18
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DA06C: .word ov00_02318B74
	arm_func_end Dwci_AC_GetPostalCode

	arm_func_start Dwci_AC_CheckNintendoUsbAP
Dwci_AC_CheckNintendoUsbAP: ; 0x022DA070
	stmdb sp!, {r3, lr}
	ldr r1, _022DA090 ; =ov00_02318B80
	mov r2, #8
	bl memcmp
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DA090: .word ov00_02318B80
	arm_func_end Dwci_AC_CheckNintendoUsbAP

	arm_func_start Dwci_AC_GetNintendoUsbWepKey
Dwci_AC_GetNintendoUsbWepKey: ; 0x022DA094
	ldr ip, _022DA0A0 ; =MakeUsbWepKey_Dwc
	add r0, r0, #0xc
	bx ip
	.align 2, 0
_022DA0A0: .word MakeUsbWepKey_Dwc
	arm_func_end Dwci_AC_GetNintendoUsbWepKey

	arm_func_start DecodeSsid_Dwc
DecodeSsid_Dwc: ; 0x022DA0A4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x18
	ldr lr, _022DA1A0 ; =ov00_0231822B
	add ip, sp, #0
	mov r4, r1
	mov r3, #0xc
_022DA0BC:
	ldrb r2, [lr]
	ldrb r1, [lr, #1]
	add lr, lr, #2
	strb r2, [ip]
	strb r1, [ip, #1]
	add ip, ip, #2
	subs r3, r3, #1
	bne _022DA0BC
	mov r1, r4
	mov r2, #0x20
	mov r3, #0x18
	bl Db64_Dwc
	ldr r0, _022DA1A4 ; =ov00_02318B0C
	mov r3, #0
_022DA0F4:
	ldr r1, [r0, #8]
	ldrb r2, [r4, r3]
	ldrsb r1, [r1, r3]
	eor r1, r2, r1
	strb r1, [r4, r3]
	add r3, r3, #1
	cmp r3, #0x18
	blt _022DA0F4
	mov r7, #0
	add ip, sp, #0
	mov r1, #0xff
_022DA120:
	and lr, r7, #0xff
	ldrb r0, [ip, lr]
	mov r5, lr
	ldrb r6, [r4, r7]
	cmp r0, #0xff
	beq _022DA164
_022DA138:
	add r3, ip, r5
	ldrb r5, [ip, r5]
	ldrb r0, [ip, lr]
	ldrb r2, [r4, r5]
	mov lr, r5
	strb r6, [r4, r0]
	strb r1, [r3]
	ldrb r0, [ip, r5]
	mov r6, r2
	cmp r0, #0xff
	bne _022DA138
_022DA164:
	add r7, r7, #1
	cmp r7, #0x18
	blt _022DA120
	ldr r0, _022DA1A4 ; =ov00_02318B0C
	mov r3, #0
_022DA178:
	ldr r1, [r0]
	ldrb r2, [r4, r3]
	ldrsb r1, [r1, r3]
	eor r1, r2, r1
	strb r1, [r4, r3]
	add r3, r3, #1
	cmp r3, #0x18
	blt _022DA178
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022DA1A0: .word ov00_0231822B
_022DA1A4: .word ov00_02318B0C
	arm_func_end DecodeSsid_Dwc

	arm_func_start MakeShopWepKey_Dwc
MakeShopWepKey_Dwc: ; 0x022DA1A8
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x6c
	mov r5, r0
	add r0, sp, #0x14
	mov r4, r1
	bl DGT_Hash1Reset
	add r0, sp, #0x14
	mov r1, r5
	mov r2, #0x18
	bl DGT_Hash1SetSource
	add r0, sp, #0
	add r1, sp, #0x14
	bl DGT_Hash1GetDigest_R
	add r0, sp, #3
	mov r1, r4
	mov r2, #0xd
	bl MI_CpuCopy8
	add sp, sp, #0x6c
	ldmia sp!, {r4, r5, pc}
	arm_func_end MakeShopWepKey_Dwc

	arm_func_start MakeUsbWepKey_Dwc
MakeUsbWepKey_Dwc: ; 0x022DA1F4
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	ldr lr, _022DA390 ; =0x92492493
	mov r4, r1
	mov r1, #0
	mov ip, #7
_022DA20C:
	smull r2, r3, lr, r1
	add r3, r1, r3
	mov r2, r1, lsr #0x1f
	add r3, r2, r3, asr #2
	smull r2, r3, ip, r3
	sub r3, r1, r2
	add r2, r0, r3
	ldrb r3, [r0, r1]
	ldrb r2, [r2, #0xd]
	eor r2, r3, r2
	strb r2, [r4, r1]
	add r1, r1, #1
	cmp r1, #0xd
	blt _022DA20C
	mov ip, #0
_022DA248:
	add r3, r4, ip
	add r1, r0, ip
	ldrb r2, [r3, #3]
	ldrb r1, [r1, #0xd]
	add ip, ip, #1
	cmp ip, #7
	eor r1, r2, r1
	strb r1, [r3, #3]
	blt _022DA248
	ldr r0, _022DA394 ; =ov00_02318B0C
	mov r3, #0
_022DA274:
	ldr r1, [r0, #4]
	ldrb r2, [r4, r3]
	ldrsb r1, [r1, r3]
	eor r1, r2, r1
	strb r1, [r4, r3]
	add r3, r3, #1
	cmp r3, #0xd
	blt _022DA274
	add r1, sp, #0
	mov r0, r4
	mov r2, #0xd
	bl MI_CpuCopy8
	ldr r3, _022DA398 ; =ov00_02318244
	add r2, sp, #0
	mov ip, #0
_022DA2B0:
	ldrb r1, [r2], #1
	ldrb r0, [r3], #1
	add ip, ip, #1
	cmp ip, #0xd
	strb r1, [r4, r0]
	blt _022DA2B0
	ldr r0, _022DA394 ; =ov00_02318B0C
	mov r3, #0
_022DA2D0:
	ldr r1, [r0, #0xc]
	ldrb r2, [r4, r3]
	ldrsb r1, [r1, r3]
	eor r1, r2, r1
	strb r1, [r4, r3]
	add r3, r3, #1
	cmp r3, #0xd
	blt _022DA2D0
	ldr r2, _022DA39C ; =ov00_02318254
	mov ip, #0
_022DA2F8:
	ldrb r3, [r4, ip]
	mov r0, r3, asr #4
	and r1, r0, #0xf
	and r0, r3, #0xf
	ldrb r1, [r2, r1]
	ldrb r0, [r2, r0]
	orr r0, r0, r1, lsl #4
	strb r0, [r4, ip]
	add ip, ip, #1
	cmp ip, #0xd
	blt _022DA2F8
	mov r1, #0
_022DA328:
	add r0, r4, r1
	ldrb r3, [r4, r1]
	ldrb r2, [r0, #6]
	eor r2, r3, r2
	strb r2, [r4, r1]
	ldrb r3, [r0, #3]
	ldrb r2, [r0, #9]
	eor r2, r3, r2
	strb r2, [r0, #3]
	ldrb r3, [r0, #6]
	and r2, r2, #0xff
	eor r2, r3, r2
	strb r2, [r0, #6]
	ldrb r3, [r0, #9]
	ldrb r2, [r4, r1]
	eor r2, r3, r2
	strb r2, [r0, #9]
	ldrb r0, [r4, r1]
	ldrb r2, [r4, #0xc]
	add r1, r1, #1
	cmp r1, #3
	eor r0, r2, r0
	strb r0, [r4, #0xc]
	blt _022DA328
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DA390: .word 0x92492493
_022DA394: .word ov00_02318B0C
_022DA398: .word ov00_02318244
_022DA39C: .word ov00_02318254
	arm_func_end MakeUsbWepKey_Dwc

	arm_func_start CodeToValue_Dwc
CodeToValue_Dwc: ; 0x022DA3A0
	cmp r0, #0x41
	blo _022DA3B4
	cmp r0, #0x5a
	subls r0, r0, #0x41
	bxls lr
_022DA3B4:
	cmp r0, #0x61
	blo _022DA3CC
	cmp r0, #0x7a
	subls r0, r0, #0x61
	addls r0, r0, #0x1a
	bxls lr
_022DA3CC:
	cmp r0, #0x30
	blo _022DA3E4
	cmp r0, #0x39
	subls r0, r0, #0x30
	addls r0, r0, #0x34
	bxls lr
_022DA3E4:
	cmp r0, #0x2b
	moveq r0, #0x3e
	bxeq lr
	cmp r0, #0x2f
	moveq r0, #0x3f
	bxeq lr
	cmp r0, #0x3d
	movne r0, #1
	moveq r0, #0
	rsb r0, r0, #0
	bx lr
	arm_func_end CodeToValue_Dwc

	arm_func_start Db64_Dwc
Db64_Dwc: ; 0x022DA410
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	add r4, r2, r2, lsl #1
	str r0, [sp]
	mov r0, r4, lsr #2
	str r1, [sp, #4]
	cmp r3, r4, lsr #2
	str r0, [sp, #8]
	blo _022DA444
	and fp, r2, #3
	sub r0, r2, fp
	str r0, [sp, #0xc]
	b _022DA450
_022DA444:
	add sp, sp, #0x18
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DA450:
	cmp r0, #0
	mov r7, #0
	ble _022DA4D8
	mov sb, r7
	add r5, sp, #0x14
	mov r4, #6
_022DA468:
	ldr r0, [sp]
	mov r6, #0
	mov r8, r6
	add sl, r0, r7
_022DA478:
	ldrb r0, [sl], #1
	bl CodeToValue_Dwc
	rsb r1, r8, #3
	mul r2, r1, r4
	orr r6, r6, r0, lsl r2
	add r8, r8, #1
	cmp r8, #4
	blt _022DA478
	ldr r0, [sp, #4]
	add r1, sb, sb, lsl #1
	mov r2, #0
	str r6, [sp, #0x14]
	add r1, r0, r1
_022DA4AC:
	rsb r0, r2, #2
	ldrb r0, [r5, r0]
	add r2, r2, #1
	cmp r2, #3
	strb r0, [r1], #1
	blt _022DA4AC
	ldr r0, [sp, #0xc]
	add r7, r7, #4
	cmp r7, r0
	add sb, sb, #1
	blt _022DA468
_022DA4D8:
	cmp fp, #0
	beq _022DA56C
	mov r5, #0
	mov r6, r5
	str r5, [sp, #0x10]
	ble _022DA52C
	ldr r1, [sp]
	ldr r0, [sp, #0xc]
	mov r8, r5
	add r4, r1, r0
	mov r7, #6
_022DA504:
	ldrb r0, [r4], #1
	bl CodeToValue_Dwc
	rsb r1, r6, #3
	mul r2, r1, r7
	orr r5, r5, r0, lsl r2
	add r6, r6, #1
	cmp r6, fp
	orr r8, r8, r5
	blt _022DA504
	str r8, [sp, #0x10]
_022DA52C:
	cmp fp, #0
	mov r3, #0
	ble _022DA56C
	ldr r0, [sp, #0xc]
	add r1, r0, r0, lsl #1
	mov r0, r1, asr #1
	add r1, r1, r0, lsr #30
	ldr r0, [sp, #4]
	add r2, r0, r1, asr #2
	add r1, sp, #0x10
_022DA554:
	rsb r0, r3, #2
	ldrb r0, [r1, r0]
	add r3, r3, #1
	cmp r3, fp
	strb r0, [r2], #1
	blt _022DA554
_022DA56C:
	ldr r0, [sp, #8]
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end Db64_Dwc

	arm_func_start WdsGetRssi8
WdsGetRssi8: ; 0x022DA578
	tst r0, #2
	mov r0, r0, asr #2
	addeq r0, r0, #0x19
	and r0, r0, #0xff
	bx lr
	arm_func_end WdsGetRssi8

	arm_func_start WdsScanCallback
WdsScanCallback: ; 0x022DA58C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r1, _022DA86C ; =ov00_02326CA4
	mov r6, r0
	ldr r0, [r1]
	mov r1, #0x400
	add r0, r0, #0xf00
	bl DC_InvalidateRange
	ldrh r0, [r6, #2]
	cmp r0, #0
	ldreqh r0, [r6, #8]
	cmpeq r0, #5
	bne _022DA830
	ldrh r0, [r6, #0xe]
	mov r5, #0
	cmp r0, #0
	bls _022DA830
_022DA5D0:
	add r0, r6, r5, lsl #2
	ldr r0, [r0, #0x10]
	ldrh r1, [r0, #0x40]
	cmp r1, #1
	ldreq r2, [r0, #0x44]
	ldreq r1, _022DA870 ; =0x00000857
	cmpeq r2, r1
	bne _022DA820
	ldr r1, _022DA86C ; =ov00_02326CA4
	mov r4, #0
	ldr ip, [r1]
	mov r3, r4
	add r2, ip, #0x1000
	ldr r1, [r2, #0xa88]
	cmp r1, #0
	bls _022DA63C
	ldrh r7, [r0, #0x48]
_022DA614:
	add r1, ip, r3, lsl #1
	add r1, r1, #0x1a00
	ldrh r1, [r1, #0x68]
	cmp r1, r7
	moveq r4, #1
	beq _022DA63C
	ldr r1, [r2, #0xa88]
	add r3, r3, #1
	cmp r3, r1
	blo _022DA614
_022DA63C:
	cmp r4, #1
	beq _022DA820
	ldr r1, _022DA86C ; =ov00_02326CA4
	mov r2, #0x70
	ldr r1, [r1]
	add r0, r0, #0x50
	add r3, r1, #0x1000
	add r1, r1, #0x348
	ldr r3, [r3, #0xa8c]
	add r1, r1, #0x1000
	mla r1, r3, r2, r1
	bl MI_CpuCopy8
	ldr r0, _022DA874 ; =ov00_02318264
	add r1, sp, #0
	mov r2, #4
	bl MI_CpuCopy8
	add r0, r6, r5, lsl #2
	ldr r0, [r0, #0x10]
	add r1, sp, #4
	add r0, r0, #6
	mov r2, #4
	bl MI_CpuCopy8
	ldr r0, _022DA86C ; =ov00_02326CA4
	add r1, sp, #0
	ldr r0, [r0]
	mov r2, #8
	add r0, r0, #0x96
	add r0, r0, #0x1c00
	bl CRYPTO_RC4Init
	ldr r0, _022DA86C ; =ov00_02326CA4
	mov r2, #0x70
	ldr r3, [r0]
	add r0, r3, #0x348
	add r4, r0, #0x1000
	add r0, r3, #0x1000
	ldr r1, [r0, #0xa8c]
	add r0, r3, #0x96
	mul r3, r1, r2
	add r1, r4, r3
	add r0, r0, #0x1c00
	add r3, r4, r3
	bl CRYPTO_RC4Encrypt
	ldr r0, _022DA86C ; =ov00_02326CA4
	mov r1, #0x70
	ldr ip, [r0]
	mov r3, #0x6e
	add r0, ip, #0x348
	add r4, r0, #0x1000
	add r0, ip, #0x1000
	ldr r2, [r0, #0xa8c]
	add r0, ip, #0x96
	mul r7, r2, r1
	add r1, ip, #0x294
	add r0, r0, #0x1a00
	add r1, r1, #0x1800
	add r2, r4, r7
	bl MATHi_CRC16UpdateRev
	ldr r0, _022DA86C ; =ov00_02326CA4
	add r1, r4, r7
	ldr r0, [r0]
	mov r2, #0x6e
	add r0, r0, #0x96
	add r0, r0, #0x1a00
	bl MATH_CalcCRC16
	ldr r1, _022DA86C ; =ov00_02326CA4
	mov r2, #0x70
	ldr r4, [r1]
	add r1, r4, #0x1000
	ldr r1, [r1, #0xa8c]
	mul r3, r1, r2
	add r1, r4, r3
	add r1, r1, #0x1300
	ldrh r1, [r1, #0xb6]
	cmp r0, r1
	cmpne r1, #0
	beq _022DA784
	add r0, r4, #0x348
	add r0, r0, #0x1000
	add r0, r0, r3
	mov r1, #0
	bl MI_CpuFill8
	b _022DA820
_022DA784:
	add r0, r6, r5, lsl #2
	ldr r0, [r0, #0x10]
	ldrh r0, [r0, #2]
	and r0, r0, #0xff
	bl WdsGetRssi8
	add r1, r4, #0x1000
	ldr r1, [r1, #0xa8c]
	ldr r3, _022DA86C ; =ov00_02326CA4
	add r1, r4, r1, lsl #1
	add r1, r1, #0x1a00
	strh r0, [r1, #0x48]
	ldr r2, [r3]
	add r1, r6, r5, lsl #2
	add r0, r2, #0x1000
	ldr r1, [r1, #0x10]
	ldr r0, [r0, #0xa8c]
	ldrh r1, [r1, #0x48]
	add r0, r2, r0, lsl #1
	add r0, r0, #0x1a00
	strh r1, [r0, #0x68]
	ldr r0, [r3]
	add r2, r0, #0x1000
	ldr r0, [r2, #0xa8c]
	add r0, r0, #1
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #28
	add r0, r1, r0, ror #28
	str r0, [r2, #0xa8c]
	ldr r0, [r3]
	add r0, r0, #0x1000
	ldr r1, [r0, #0xa88]
	add r1, r1, #1
	str r1, [r0, #0xa88]
	ldr r0, [r3]
	add r0, r0, #0x1000
	ldr r1, [r0, #0xa88]
	cmp r1, #0x10
	movgt r1, #0x10
	strgt r1, [r0, #0xa88]
_022DA820:
	ldrh r0, [r6, #0xe]
	add r5, r5, #1
	cmp r5, r0
	blo _022DA5D0
_022DA830:
	ldr r1, _022DA86C ; =ov00_02326CA4
	mov r2, #2
	ldr r0, [r1]
	add r0, r0, #0x1000
	str r2, [r0, #0xa90]
	ldr r0, [r1]
	add r0, r0, #0x1000
	ldr r1, [r0, #0x344]
	cmp r1, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, r6
	blx r1
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022DA86C: .word ov00_02326CA4
_022DA870: .word 0x00000857
_022DA874: .word ov00_02318264
	arm_func_end WdsScanCallback

	arm_func_start Wds_GetWorkAreaSize
Wds_GetWorkAreaSize: ; 0x022DA878
	ldr r0, _022DA880 ; =0x00001DA0
	bx lr
	.align 2, 0
_022DA880: .word 0x00001DA0
	arm_func_end Wds_GetWorkAreaSize

	arm_func_start Wds_Initialize
Wds_Initialize: ; 0x022DA884
	stmdb sp!, {r4, r5, r6, lr}
	movs r6, r1
	mov r5, r2
	mov r4, r3
	mvneq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r1, _022DA914 ; =ov00_02326CA4
	str r0, [r1]
	bl Wds_GetWorkAreaSize
	ldr r1, _022DA914 ; =ov00_02326CA4
	mov r2, r0
	ldr r0, [r1]
	mov r1, #0
	bl MI_CpuFill8
	ldr r2, _022DA914 ; =ov00_02326CA4
	mov r3, #0
	ldr r0, [r2]
	ldr r1, _022DA918 ; =0x0000A001
	add r0, r0, #0x1000
	str r3, [r0, #0xa90]
	ldr r0, [r2]
	add r0, r0, #0x1a00
	strh r3, [r0, #0x94]
	ldr r0, [r2]
	add r0, r0, #0x96
	add r0, r0, #0x1a00
	bl MATHi_CRC16InitTableRev
	ldr r0, _022DA914 ; =ov00_02326CA4
	mov r1, r6
	ldr r0, [r0]
	mov r2, r5
	mov r3, r4
	bl WM_InitializeForListening
	cmp r0, #2
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022DA914: .word ov00_02326CA4
_022DA918: .word 0x0000A001
	arm_func_end Wds_Initialize

	arm_func_start Wds_End
Wds_End: ; 0x022DA91C
	stmdb sp!, {r3, lr}
	cmp r0, #0
	mvneq r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r2, _022DA958 ; =ov00_02326CA4
	mov ip, #3
	ldr r1, [r2]
	mov r3, #0
	add r1, r1, #0x1000
	str ip, [r1, #0xa90]
	str r3, [r2]
	bl WM_End
	cmp r0, #2
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DA958: .word ov00_02326CA4
	arm_func_end Wds_End

	arm_func_start Wds_StartScan
Wds_StartScan: ; 0x022DA95C
	stmdb sp!, {r4, lr}
	movs r4, r0
	mvneq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, _022DAA1C ; =ov00_02326CA4
	mov r2, #0x400
	ldr r0, [r1]
	add r3, r0, #0xf00
	add r0, r0, #0x1000
	str r3, [r0, #0x300]
	ldr r0, [r1]
	add r0, r0, #0x1300
	strh r2, [r0, #4]
	bl WM_GetAllowedChannel
	ldr r1, _022DAA1C ; =ov00_02326CA4
	ldr r1, [r1]
	add r1, r1, #0x1300
	strh r0, [r1, #6]
	bl WM_GetDispersionScanPeriod
	ldr r3, _022DAA1C ; =ov00_02326CA4
	mov ip, #1
	ldr r2, [r3]
	mov r1, #0xff
	add r2, r2, #0x1300
	strh r0, [r2, #8]
	ldr r0, [r3]
	mov r2, #6
	add r0, r0, #0x1300
	strh ip, [r0, #0x10]
	ldr r0, [r3]
	add r0, r0, #0xa
	add r0, r0, #0x1300
	bl MI_CpuFill8
	ldr r2, _022DAA1C ; =ov00_02326CA4
	mov r3, #1
	ldr r1, [r2]
	ldr r0, _022DAA20 ; =WdsScanCallback
	add r1, r1, #0x1000
	str r4, [r1, #0x344]
	ldr r1, [r2]
	add r1, r1, #0x1000
	str r3, [r1, #0xa90]
	ldr r1, [r2]
	add r1, r1, #0x1300
	bl WM_StartScanEx
	cmp r0, #2
	moveq r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DAA1C: .word ov00_02326CA4
_022DAA20: .word WdsScanCallback
	arm_func_end Wds_StartScan

	arm_func_start Wds_EndScan
Wds_EndScan: ; 0x022DAA24
	stmdb sp!, {r3, lr}
	cmp r0, #0
	mvneq r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r1, _022DAA58 ; =ov00_02326CA4
	mov r2, #2
	ldr r1, [r1]
	add r1, r1, #0x1000
	str r2, [r1, #0xa90]
	bl WM_EndScan
	cmp r0, #2
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DAA58: .word ov00_02326CA4
	arm_func_end Wds_EndScan

	arm_func_start Wds_GetApInfoByIndex
Wds_GetApInfoByIndex: ; 0x022DAA5C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _022DAAF4 ; =ov00_02326CA4
	mov r5, r0
	ldr r0, [r2]
	mov r4, r1
	add r0, r0, #0x1000
	ldr r1, [r0, #0xa90]
	cmp r1, #2
	mvnne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	cmp r5, #0
	blt _022DAA98
	ldr r0, [r0, #0xa88]
	cmp r5, r0
	blt _022DAAA0
_022DAA98:
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022DAAA0:
	mov r0, r4
	mov r1, #0
	mov r2, #0x78
	bl MI_CpuFill8
	mov r0, #1
	ldr r3, _022DAAF4 ; =ov00_02326CA4
	str r0, [r4]
	ldr r0, [r3]
	mov r2, #0x70
	add r0, r0, r5, lsl #1
	add r0, r0, #0x1a00
	ldrh r0, [r0, #0x48]
	add r1, r4, #6
	strh r0, [r4, #4]
	ldr r0, [r3]
	add r0, r0, #0x348
	add r0, r0, #0x1000
	mla r0, r5, r2, r0
	bl MI_CpuCopy8
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DAAF4: .word ov00_02326CA4
	arm_func_end Wds_GetApInfoByIndex

	arm_func_start Wds_GetApInfoAll
Wds_GetApInfoAll: ; 0x022DAAF8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _022DAB98 ; =ov00_02326CA4
	mov r5, r0
	ldr r1, [r1]
	add r1, r1, #0x1000
	ldr r1, [r1, #0xa90]
	cmp r1, #2
	mvnne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r1, #0
	mov r2, #0x780
	bl MI_CpuFill8
	mov r0, #0
	mov r1, r5
	mov r4, r0
_022DAB34:
	add r0, r0, #1
	cmp r0, #0x10
	str r4, [r1], #0x78
	blt _022DAB34
	ldr r7, _022DAB98 ; =ov00_02326CA4
	ldr r0, [r7]
	add r0, r0, #0x1000
	ldr r0, [r0, #0xa88]
	cmp r0, #0
	ble _022DAB90
	mvn r6, #0
_022DAB60:
	mov r0, r4
	mov r1, r5
	bl Wds_GetApInfoByIndex
	cmp r0, r6
	beq _022DAB90
	ldr r0, [r7]
	add r4, r4, #1
	add r0, r0, #0x1000
	ldr r0, [r0, #0xa88]
	add r5, r5, #0x78
	cmp r4, r0
	blt _022DAB60
_022DAB90:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022DAB98: .word ov00_02326CA4
	arm_func_end Wds_GetApInfoAll

	arm_func_start Dwc_AC_StartupGetWdsInfo
Dwc_AC_StartupGetWdsInfo: ; 0x022DAB9C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl Wds_GetWorkAreaSize
	mov r1, r0
	mov r0, #1
	bl Dwc_Alloc
	ldr r2, _022DAC04 ; =ov00_02326CA8
	ldr r1, _022DAC08 ; =0x00000794
	str r0, [r2, #4]
	mov r0, #1
	bl Dwc_Alloc
	ldr r2, _022DAC04 ; =ov00_02326CA8
	mov r1, #0
	str r0, [r2]
	ldr r2, _022DAC08 ; =0x00000794
	bl MI_CpuFill8
	ldr r1, _022DAC04 ; =ov00_02326CA8
	mov r2, #0
	ldr r3, [r1]
	mov r0, #1
	str r5, [r3]
	ldr r3, [r1]
	str r4, [r3, #0x790]
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DAC04: .word ov00_02326CA8
_022DAC08: .word 0x00000794
	arm_func_end Dwc_AC_StartupGetWdsInfo

	arm_func_start Dwc_AC_ProcessGetWdsInfo
Dwc_AC_ProcessGetWdsInfo: ; 0x022DAC0C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r1, _022DAF24 ; =ov00_02326CA8
	ldr r0, [r1, #4]
	cmp r0, #0
	ldrne r3, [r1]
	cmpne r3, #0
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r2, [r1, #8]
	mov r6, #1
	cmp r2, #0xb
	addls pc, pc, r2, lsl #2
	b _022DAF1C
_022DAC40: ; jump table
	b _022DAC70 ; case 0
	b _022DAF1C ; case 1
	b _022DAC9C ; case 2
	b _022DAF1C ; case 3
	b _022DACF4 ; case 4
	b _022DAD58 ; case 5
	b _022DAF1C ; case 6
	b _022DAD80 ; case 7
	b _022DAF1C ; case 8
	b _022DAE54 ; case 9
	b _022DAEF0 ; case 10
	b _022DAF18 ; case 11
_022DAC70:
	str r6, [r1, #8]
	ldr r3, [r3, #0x790]
	ldr r1, _022DAF28 ; =Wds_Initialize_CB
	mov r2, #0
	bl Wds_Initialize
	cmp r0, #0
	beq _022DAF1C
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xb
	str r1, [r0, #8]
	b _022DAF1C
_022DAC9C:
	ldr r0, _022DAF2C ; =Wds_StartScan_CB
	mov r2, #3
	str r2, [r1, #8]
	bl Wds_StartScan
	cmp r0, #0
	bne _022DACE4
	ldr r0, _022DAF24 ; =ov00_02326CA8
	ldr r1, [r0]
	ldr r0, [r1, #8]
	ldr r1, [r1, #4]
	cmp r0, #0
	cmpeq r1, #0
	bne _022DAF1C
	bl OS_GetTick
	ldr r2, _022DAF24 ; =ov00_02326CA8
	ldr r2, [r2]
	stmib r2, {r0, r1}
	b _022DAF1C
_022DACE4:
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xa
	str r1, [r0, #8]
	b _022DAF1C
_022DACF4:
	bl OS_GetTick
	ldr r3, _022DAF24 ; =ov00_02326CA8
	ldr r2, _022DAF30 ; =0x000082EA
	ldr r4, [r3]
	mov r3, #0
	ldr r5, [r4, #4]
	ldr r4, [r4, #8]
	subs r5, r0, r5
	sbc r0, r1, r4
	mov r1, r0, lsl #6
	orr r1, r1, r5, lsr #26
	mov r0, r5, lsl #6
	bl _ll_udiv
	ldr r2, _022DAF34 ; =0x00000BB8
	cmp r1, #0
	cmpeq r0, r2
	bhs _022DAD48
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #2
	str r1, [r0, #8]
	b _022DAF1C
_022DAD48:
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #5
	str r1, [r0, #8]
	b _022DAF1C
_022DAD58:
	ldr r0, _022DAF38 ; =Wds_EndScan_CB
	mov r2, #6
	str r2, [r1, #8]
	bl Wds_EndScan
	cmp r0, #0
	beq _022DAF1C
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xa
	str r1, [r0, #8]
	b _022DAF1C
_022DAD80:
	add r0, r3, #0xc
	bl Wds_GetApInfoAll
	cmp r0, #0
	mov r4, #0
	ldrne r0, _022DAF24 ; =ov00_02326CA8
	movne r1, #0xa
	strne r1, [r0, #8]
	ldr r8, _022DAF24 ; =ov00_02326CA8
	sub r1, r4, #1
	ldr r0, [r8]
	mov r5, r4
	mov r7, r4
	str r1, [r0, #0x78c]
_022DADB4:
	ldr r2, [r8]
	add r1, r2, r7
	ldr r0, [r1, #0xc]
	cmp r0, #0
	beq _022DAE18
	ldrb r0, [r1, #0x78]
	tst r0, #2
	beq _022DAE18
	ldrb r0, [r1, #0x77]
	cmp r0, #3
	bhi _022DAE18
	add r0, r2, #0x32
	add r0, r0, r7
	bl IsValidApnum
	cmp r0, #0
	beq _022DAE18
	ldr r1, [r8]
	add r0, r1, r7
	ldrh r0, [r0, #0x10]
	cmp r0, r5
	blo _022DAE18
	str r4, [r1, #0x78c]
	ldr r0, [r8]
	add r0, r0, r7
	ldrh r5, [r0, #0x10]
_022DAE18:
	add r4, r4, #1
	cmp r4, #0x10
	add r7, r7, #0x78
	blt _022DADB4
	ldr r1, _022DAF24 ; =ov00_02326CA8
	mov r2, #8
	ldr r0, _022DAF3C ; =Wds_End_CB
	str r2, [r1, #8]
	bl Wds_End
	cmp r0, #0
	beq _022DAF1C
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xb
	str r1, [r0, #8]
	b _022DAF1C
_022DAE54:
	ldr r2, [r3, #0x78c]
	cmp r2, #0
	movlt r0, #0xb
	strlt r0, [r1, #8]
	blt _022DAF1C
	add r1, r3, #0x12
	mov r0, #0x78
	mla r0, r2, r0, r1
	ldr r1, [r3]
	mov r2, #0x20
	bl MI_CpuCopy8
	ldr r1, _022DAF24 ; =ov00_02326CA8
	mov r0, #0x78
	ldr r4, [r1]
	mov r2, #0x20
	ldr r1, [r4]
	ldr r3, [r4, #0x78c]
	add r4, r4, #0x56
	mla r0, r3, r0, r4
	add r1, r1, #0x20
	bl MI_CpuCopy8
	ldr r1, _022DAF24 ; =ov00_02326CA8
	mov r0, #0x78
	ldr r4, [r1]
	mov r2, #0xa
	ldr r5, [r4, #0x78c]
	ldr r3, [r4]
	mla r4, r5, r0, r4
	ldrb r4, [r4, #0x77]
	str r4, [r3, #0x40]
	ldr r4, [r1]
	ldr r1, [r4]
	ldr r3, [r4, #0x78c]
	add r4, r4, #0x32
	mla r0, r3, r0, r4
	add r1, r1, #0x44
	bl MI_CpuCopy8
	mov r6, #2
	b _022DAF1C
_022DAEF0:
	ldr r0, _022DAF40 ; =Wds_Error_End_CB
	mov r2, #8
	str r2, [r1, #8]
	bl Wds_End
	cmp r0, #0
	beq _022DAF1C
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xb
	str r1, [r0, #8]
	b _022DAF1C
_022DAF18:
	mov r6, #3
_022DAF1C:
	mov r0, r6
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022DAF24: .word ov00_02326CA8
_022DAF28: .word Wds_Initialize_CB
_022DAF2C: .word Wds_StartScan_CB
_022DAF30: .word 0x000082EA
_022DAF34: .word 0x00000BB8
_022DAF38: .word Wds_EndScan_CB
_022DAF3C: .word Wds_End_CB
_022DAF40: .word Wds_Error_End_CB
	arm_func_end Dwc_AC_ProcessGetWdsInfo

	arm_func_start Dwc_AC_CancelGetWdsInfo
Dwc_AC_CancelGetWdsInfo: ; 0x022DAF44
	ldr r0, _022DAF5C ; =ov00_02326CA8
	ldr r1, [r0, #8]
	cmp r1, #4
	moveq r1, #5
	streq r1, [r0, #8]
	bx lr
	.align 2, 0
_022DAF5C: .word ov00_02326CA8
	arm_func_end Dwc_AC_CancelGetWdsInfo

	arm_func_start Dwc_AC_CleanupGetWdsInfo
Dwc_AC_CleanupGetWdsInfo: ; 0x022DAF60
	stmdb sp!, {r3, lr}
	ldr r0, _022DAFB8 ; =ov00_02326CA8
	ldr r1, [r0, #4]
	cmp r1, #0
	beq _022DAF8C
	mov r0, #1
	mov r2, #0
	bl Dwc_Free
	ldr r0, _022DAFB8 ; =ov00_02326CA8
	mov r1, #0
	str r1, [r0, #4]
_022DAF8C:
	ldr r0, _022DAFB8 ; =ov00_02326CA8
	ldr r1, [r0]
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #1
	mov r2, #0
	bl Dwc_Free
	ldr r0, _022DAFB8 ; =ov00_02326CA8
	mov r1, #0
	str r1, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DAFB8: .word ov00_02326CA8
	arm_func_end Dwc_AC_CleanupGetWdsInfo

	arm_func_start IsValidApnum
IsValidApnum: ; 0x022DAFBC
	mov r2, #0
_022DAFC0:
	ldrb r1, [r0, r2]
	cmp r1, #0x20
	blo _022DAFD4
	cmp r1, #0x7e
	bls _022DAFDC
_022DAFD4:
	mov r0, #0
	bx lr
_022DAFDC:
	add r2, r2, #1
	cmp r2, #0xa
	blt _022DAFC0
	mov r0, #1
	bx lr
	arm_func_end IsValidApnum

	arm_func_start Wds_Initialize_CB
Wds_Initialize_CB: ; 0x022DAFF0
	ldr r0, _022DB000 ; =ov00_02326CA8
	mov r1, #2
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB000: .word ov00_02326CA8
	arm_func_end Wds_Initialize_CB

	arm_func_start Wds_StartScan_CB
Wds_StartScan_CB: ; 0x022DB004
	ldr r0, _022DB014 ; =ov00_02326CA8
	mov r1, #4
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB014: .word ov00_02326CA8
	arm_func_end Wds_StartScan_CB

	arm_func_start Wds_EndScan_CB
Wds_EndScan_CB: ; 0x022DB018
	ldr r0, _022DB028 ; =ov00_02326CA8
	mov r1, #7
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB028: .word ov00_02326CA8
	arm_func_end Wds_EndScan_CB

	arm_func_start Wds_End_CB
Wds_End_CB: ; 0x022DB02C
	ldr r0, _022DB03C ; =ov00_02326CA8
	mov r1, #9
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB03C: .word ov00_02326CA8
	arm_func_end Wds_End_CB

	arm_func_start Wds_Error_End_CB
Wds_Error_End_CB: ; 0x022DB040
	ldr r0, _022DB050 ; =ov00_02326CA8
	mov r1, #0xb
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB050: .word ov00_02326CA8
	arm_func_end Wds_Error_End_CB

	arm_func_start Dwc_Init
Dwc_Init: ; 0x022DB054
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r0, _022DB0CC ; =_02000C34
	mov r5, #0
	bl OSi_ReferSymbol
	mov r0, r6
	bl Dwc_BM_Init
	mov r4, r0
	bl Dwc_Auth_CheckWiFiIdNeedCreate
	cmp r0, #0
	beq _022DB08C
	mov r0, r6
	bl Dwci_Auth_MakeWiFiID
	mov r5, #1
_022DB08C:
	cmp r4, #0
	bge _022DB0A4
	cmp r5, #0
	movne r4, #2
	moveq r4, #3
	b _022DB0B0
_022DB0A4:
	cmp r5, #0
	movne r4, #1
	moveq r4, #0
_022DB0B0:
	ldr r0, _022DB0D0 ; =Dwci_GsMalloc
	ldr r1, _022DB0D4 ; =Dwci_GsFree
	ldr r2, _022DB0D8 ; =Dwci_GsRealloc
	ldr r3, _022DB0DC ; =Dwci_GsMemalign
	bl GsiMemoryCallbacksSet
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022DB0CC: .word _02000C34
_022DB0D0: .word Dwci_GsMalloc
_022DB0D4: .word Dwci_GsFree
_022DB0D8: .word Dwci_GsRealloc
_022DB0DC: .word Dwci_GsMemalign
	arm_func_end Dwc_Init
