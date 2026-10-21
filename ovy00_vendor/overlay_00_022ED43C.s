	.include "asm/macros.inc"
	.include "include/overlay_00_022ED43C.inc"

	.text

	arm_func_start DWCi_BM_GetApInfo
DWCi_BM_GetApInfo: ; 0x022ED43C
	stmdb sp!, {r3, lr}
	ldr r1, _022ED464 ; =ov00_023276D4
	mov r2, r0
	ldr r0, [r1, #8]
	mov r1, #0x300
	bl ReadNvram_Dwc
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022ED464: .word ov00_023276D4
	arm_func_end DWCi_BM_GetApInfo

	arm_func_start DWCi_BM_GetWiFiInfo
DWCi_BM_GetWiFiInfo: ; 0x022ED468
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, _022ED528 ; =ov00_023276E0
	mov r1, r4
	mov r2, #6
	bl MI_CpuCopy8
	ldr r1, _022ED52C ; =0x000007FF
	ldr r3, [r4]
	sub r0, r1, #0x800
	ldr r2, [r4, #4]
	and r0, r3, r0
	str r0, [r4]
	and r1, r2, r1
	str r1, [r4, #4]
	ldr r0, _022ED530 ; =ov00_023276E5
	add r1, r4, #8
	mov r2, #6
	bl MI_CpuCopy8
	ldr r1, [r4, #8]
	ldr r0, [r4, #0xc]
	mov r1, r1, lsr #3
	orr r1, r1, r0, lsl #29
	str r1, [r4, #8]
	mov r3, r0, lsr #3
	str r3, [r4, #0xc]
	ldr r1, _022ED52C ; =0x000007FF
	ldr r2, [r4, #8]
	sub r0, r1, #0x800
	and r0, r2, r0
	str r0, [r4, #8]
	and r1, r1, r3
	str r1, [r4, #0xc]
	ldr r0, _022ED534 ; =ov00_023276EA
	add r1, r4, #0x10
	mov r2, #2
	bl MI_CpuCopy8
	ldrh r1, [r4, #0x10]
	ldr r3, _022ED538 ; =0x000003FF
	ldr r0, _022ED53C ; =ov00_023276EC
	mov r1, r1, asr #6
	strh r1, [r4, #0x10]
	ldrh ip, [r4, #0x10]
	add r1, r4, #0x12
	mov r2, #2
	and r3, ip, r3
	strh r3, [r4, #0x10]
	bl MI_CpuCopy8
	ldmia sp!, {r4, pc}
	.align 2, 0
_022ED528: .word ov00_023276E0
_022ED52C: .word 0x000007FF
_022ED530: .word ov00_023276E5
_022ED534: .word ov00_023276EA
_022ED538: .word 0x000003FF
_022ED53C: .word ov00_023276EC
	arm_func_end DWCi_BM_GetWiFiInfo

	arm_func_start DWCi_BM_SetWiFiInfo
DWCi_BM_SetWiFiInfo: ; 0x022ED540
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r2, _022ED610 ; =ov00_023276D4
	mov sl, r1
	ldr sb, [r2, #8]
	bl DWCi_BACKUPlConvWifiInfo
	ldr r1, _022ED614 ; =0x0000A001
	add r0, sl, #0x200
	bl MATHi_CRC16InitTableRev
	mov r5, #0x100
	ldr r6, _022ED618 ; =ov00_023276E0
	mov r8, #0
	mov r4, r5
	mov fp, #0xe
	mov r7, r5
_022ED578:
	mov r0, sb
	mov r1, r7
	mov r2, sl
	bl ReadNvram_Dwc
	cmp r0, #0
	bne _022ED59C
	bl OS_Terminate
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022ED59C:
	mov r0, r6
	mov r2, fp
	add r1, sl, #0xf0
	bl MI_CpuCopy8
	mov r1, sl
	mov r2, #0xfe
	add r0, sl, #0x200
	bl MATH_CalcCRC16
	strh r0, [sl, #0xfe]
_022ED5C0:
	mov r0, sb
	mov r1, r5
	mov r2, sl
	bl WriteNvram_Dwc
	mov r0, sl
	mov r1, sb
	mov r2, r4
	add r3, sl, #0x100
	bl Verify_Dwc
	cmp r0, #0
	beq _022ED5C0
	add r8, r8, #1
	cmp r8, #2
	add sb, sb, #0x100
	blt _022ED578
	bl WriteDisable_Dwc
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022ED610: .word ov00_023276D4
_022ED614: .word 0x0000A001
_022ED618: .word ov00_023276E0
	arm_func_end DWCi_BM_SetWiFiInfo

	arm_func_start DWCi_BACKUPlInit
DWCi_BACKUPlInit: ; 0x022ED61C
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x20
	mov r1, r0
	mov r2, r4
	bl ReadNvram_Dwc
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldrh r2, [r4]
	ldr r1, _022ED65C ; =ov00_023276D4
	mov r0, #1
	mov r2, r2, lsl #3
	sub r2, r2, #0x400
	str r2, [r1, #8]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022ED65C: .word ov00_023276D4
	arm_func_end DWCi_BACKUPlInit

	arm_func_start DWCi_BACKUPlRead
DWCi_BACKUPlRead: ; 0x022ED660
	stmdb sp!, {r3, lr}
	ldr r1, _022ED688 ; =ov00_023276D4
	mov r2, r0
	ldr r0, [r1, #8]
	mov r1, #0x400
	bl ReadNvram_Dwc
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022ED688: .word ov00_023276D4
	arm_func_end DWCi_BACKUPlRead

	arm_func_start DWCi_BACKUPlWritePage
DWCi_BACKUPlWritePage: ; 0x022ED68C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r3, _022ED710 ; =ov00_023276D4
	mov sl, #0x100
	ldr r5, [r3, #8]
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r4, #0
	mov sb, sl
_022ED6B0:
	ldr r0, [r7, r4, lsl #2]
	cmp r0, #0
	beq _022ED6E8
_022ED6BC:
	mov r0, r5
	mov r1, sl
	mov r2, r8
	bl WriteNvram_Dwc
	mov r0, r8
	mov r1, r5
	mov r2, sb
	mov r3, r6
	bl Verify_Dwc
	cmp r0, #0
	beq _022ED6BC
_022ED6E8:
	add r4, r4, #1
	cmp r4, #4
	add r8, r8, #0x100
	add r5, r5, #0x100
	blt _022ED6B0
	bl WriteDisable_Dwc
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022ED710: .word ov00_023276D4
	arm_func_end DWCi_BACKUPlWritePage

	arm_func_start DWCi_BACKUPlWriteAll
DWCi_BACKUPlWriteAll: ; 0x022ED714
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r1, _022ED7A4 ; =ov00_023276D4
	mov r8, r0
	mov sl, #0x100
	ldr r6, [r1, #8]
	mov r7, r8
	mov r5, #0
	mov sb, sl
	mov r4, #0xfe
_022ED738:
	mov r1, r7
	mov r2, r4
	add r0, r8, #0x500
	bl MATH_CalcCRC16
	add r1, r8, r5, lsl #8
	strh r0, [r1, #0xfe]
_022ED750:
	mov r0, r6
	mov r1, sl
	mov r2, r7
	bl WriteNvram_Dwc
	mov r0, r7
	mov r1, r6
	mov r2, sb
	add r3, r8, #0x400
	bl Verify_Dwc
	cmp r0, #0
	beq _022ED750
	add r5, r5, #1
	cmp r5, #4
	add r7, r7, #0x100
	add r6, r6, #0x100
	blt _022ED738
	bl WriteDisable_Dwc
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022ED7A4: .word ov00_023276D4
	arm_func_end DWCi_BACKUPlWriteAll

	arm_func_start DWCi_BACKUPlSetWiFi
DWCi_BACKUPlSetWiFi: ; 0x022ED7A8
	ldr ip, _022ED7B8 ; =MI_CpuCopy8
	ldr r1, _022ED7BC ; =ov00_023276E0
	mov r2, #0xe
	bx ip
	.align 2, 0
_022ED7B8: .word MI_CpuCopy8
_022ED7BC: .word ov00_023276E0
	arm_func_end DWCi_BACKUPlSetWiFi

	arm_func_start DWCi_BACKUPlConvMaskCidr
DWCi_BACKUPlConvMaskCidr: ; 0x022ED7C0
	stmdb sp!, {r4, lr}
	mov ip, #0
	mov r3, ip
	mov r2, ip
_022ED7D0:
	ldrb r4, [r0, ip]
	mov lr, r2
_022ED7D8:
	mov r1, r4, asr lr
	tst r1, #1
	add lr, lr, #1
	addne r3, r3, #1
	cmp lr, #8
	blt _022ED7D8
	add ip, ip, #1
	cmp ip, #4
	blt _022ED7D0
	and r0, r3, #0xff
	ldmia sp!, {r4, pc}
	arm_func_end DWCi_BACKUPlConvMaskCidr

	arm_func_start DWCi_BACKUPlConvMaskAddr
DWCi_BACKUPlConvMaskAddr: ; 0x022ED804
	mvn r2, #0
	mov r3, #0
	eor r2, r2, r2, lsr r0
	mov ip, r3
_022ED814:
	rsb r0, ip, #0x18
	mov r0, r2, lsr r0
	strb r0, [r1, r3]
	add r3, r3, #1
	cmp r3, #4
	add ip, ip, #8
	blt _022ED814
	bx lr
	arm_func_end DWCi_BACKUPlConvMaskAddr

	arm_func_start DWC_BACKUPlCheckSsid
DWC_BACKUPlCheckSsid: ; 0x022ED834
	mov r2, #0
_022ED838:
	ldrb r1, [r0, r2]
	cmp r1, #0
	movne r0, #1
	bxne lr
	add r2, r2, #1
	cmp r2, #0x20
	blt _022ED838
	mov r0, #0
	bx lr
	arm_func_end DWC_BACKUPlCheckSsid

	arm_func_start Dwc_BackuplCheckIp
Dwc_BackuplCheckIp: ; 0x022ED85C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r5, r0
	mov r4, r1
	bl DWC_BACKUPlCheckAddress
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	add r1, sp, #4
	mov r0, r5
	mov r2, #4
	bl MI_CpuCopy8
	add r1, sp, #0
	mov r0, r4
	mov r2, #4
	bl MI_CpuCopy8
	ldr r0, [sp]
	ldr r1, [sp, #4]
	mvn r0, r0
	tst r1, r0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Dwc_BackuplCheckIp

	arm_func_start DWC_BACKUPlCheckAddress
DWC_BACKUPlCheckAddress: ; 0x022ED8C0
	ldrb r0, [r0]
	cmp r0, #0x7f
	moveq r0, #0
	bxeq lr
	cmp r0, #1
	movlo r0, #0
	bxlo lr
	cmp r0, #0xdf
	movls r0, #1
	movhi r0, #0
	bx lr
	arm_func_end DWC_BACKUPlCheckAddress

	arm_func_start NVramm_ExecuteCommand
NVramm_ExecuteCommand: ; 0x022ED8EC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x3c
	ldr sl, _022EDD40 ; =ov00_02327700
	mov r8, r1, lsr #0x10
	mov r4, sl, lsl #8
	mov sb, r4
	and r4, r4, #0xff00
	mov r1, r1, lsl #0x10
	orr r4, r4, #0x20000
	mov r5, r3, lsr #0x10
	mov r7, r0
	ldr ip, _022EDD44 ; =0x01020000
	mov r1, r1, lsr #0x10
	str r4, [sp, #0x30]
	orr r4, r1, #0x10000
	mov r3, r3, lsl #0x10
	add r1, ip, #0x30000
	orr r1, r1, r3, lsr #16
	str r1, [sp, #0x10]
	mov r1, r3, lsr #0x10
	orr r1, r1, #0x1040000
	ldr r0, _022EDD48 ; =0x02002200
	str r1, [sp, #0x24]
	orr r1, r0, sl, lsr #24
	str r1, [sp, #0x28]
	ldr r1, [sp, #0x30]
	mov sb, sb, lsr #0x10
	orr r1, r1, #0x1000000
	str r1, [sp, #0x30]
	add r1, r0, #0x300
	and r8, r8, #0xff
	add r0, r0, #0x100
	orr r0, r8, r0
	orr r1, r8, r1
	str r0, [sp]
	orr r0, r2, #0x20000
	str r0, [sp, #0x1c]
	orr r0, r5, #0x30000
	str r0, [sp, #0x20]
	orr r0, r5, #0x40000
	str r0, [sp, #0xc]
	ldr r0, _022EDD4C ; =0x03002100
	mov r6, #0
	sub r0, r0, #0x100
	str r0, [sp, #0x14]
	mov r0, r2, lsr #0x10
	orr r0, r0, #0x20000
	str r0, [sp, #4]
	mov r0, r2, lsl #0x10
	mov r0, r0, lsr #0x10
	orr sb, sb, #0x10000
	orr r0, r0, #0x30000
	str sb, [sp, #0x2c]
	str r1, [sp, #0x18]
	str r0, [sp, #8]
	mov r5, r6
	mov r8, #0xfa0
_022ED9D0:
	cmp r6, #0
	bne _022EDC10
	ldr r0, _022EDD50 ; =ov00_023276D4
	cmp r7, #7
	str r5, [r0, #4]
	addls pc, pc, r7, lsl #2
	b _022ED9D0
_022ED9EC: ; jump table
	b _022ED9D0 ; case 0
	b _022EDA0C ; case 1
	b _022EDAB8 ; case 2
	b _022EDAD8 ; case 3
	b _022EDB74 ; case 4
	b _022EDB74 ; case 5
	b _022EDBCC ; case 6
	b _022EDBF0 ; case 7
_022EDA0C:
	ldr r1, [sp]
	mov r0, #4
	mov r2, r5
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	blt _022ED9D0
	mov r0, #4
	mov r1, r4
	mov r2, #0
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	blt _022ED9D0
	ldr r1, [sp, #4]
	mov r0, #4
	mov r2, #0
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	blt _022ED9D0
	ldr r1, [sp, #8]
	mov r0, #4
	mov r2, #0
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	blt _022ED9D0
	ldr r1, [sp, #0xc]
	mov r0, #4
	mov r2, #0
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	blt _022ED9D0
	ldr r1, [sp, #0x10]
	mov r0, #4
	mov r2, #0
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	movge r6, #1
	b _022ED9D0
_022EDAB8:
	ldr r1, [sp, #0x14]
	mov r0, #4
	mov r2, r5
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	movge r6, #1
	b _022ED9D0
_022EDAD8:
	ldr r1, [sp, #0x18]
	mov r0, #4
	mov r2, r5
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	blt _022EDB64
	mov r0, #4
	mov r1, r4
	mov r2, #0
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	blt _022EDB64
	ldr r1, [sp, #0x1c]
	mov r0, #4
	mov r2, #0
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	blt _022EDB64
	ldr r1, [sp, #0x20]
	mov r0, #4
	mov r2, #0
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	blt _022EDB64
	ldr r1, [sp, #0x24]
	mov r0, #4
	mov r2, #0
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	movge r6, #1
_022EDB64:
	bl OS_GetTick
	str r0, [sp, #0x34]
	mov fp, r1
	b _022ED9D0
_022EDB74:
	ldr r1, [sp, #0x28]
	mov r0, #4
	mov r2, r5
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	blt _022ED9D0
	ldr r1, [sp, #0x2c]
	mov r0, #4
	mov r2, #0
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	blt _022ED9D0
	ldr r1, [sp, #0x30]
	mov r0, #4
	mov r2, #0
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	movge r6, #1
	b _022ED9D0
_022EDBCC:
	ldr r1, _022EDD4C ; =0x03002100
	mov r0, #4
	add r1, r1, #0xc00
	mov r2, r5
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	movge r6, #1
	b _022ED9D0
_022EDBF0:
	ldr r1, _022EDD4C ; =0x03002100
	mov r0, #4
	mov r2, r5
	bl PXI_SendWordByFifo
	cmp r0, #0
	movlt r6, #0
	movge r6, #1
	b _022ED9D0
_022EDC10:
	ldr r0, _022EDD50 ; =ov00_023276D4
	ldr r0, [r0, #4]
	cmp r0, #1
	bne _022ED9D0
	ldr r0, _022EDD50 ; =ov00_023276D4
	mov r6, #0
	ldrh r0, [r0]
	cmp r0, #0
	bne _022EDD34
	cmp r7, #7
	addls pc, pc, r7, lsl #2
	b _022ED9D0
_022EDC40: ; jump table
	b _022ED9D0 ; case 0
	b _022EDC60 ; case 1
	b _022EDC6C ; case 2
	b _022EDC74 ; case 3
	b _022EDC7C ; case 4
	b _022EDC7C ; case 5
	b _022EDD1C ; case 6
	b _022EDD28 ; case 7
_022EDC60:
	add sp, sp, #0x3c
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022EDC6C:
	mov r7, #4
	b _022ED9D0
_022EDC74:
	mov r7, #5
	b _022ED9D0
_022EDC7C:
	mov r0, sl
	mov r1, #1
	bl DC_InvalidateRange
	cmp r7, #4
	ldrb r0, [sl]
	bne _022EDCAC
	tst r0, #2
	movne r7, #3
	bne _022ED9D0
	add sp, sp, #0x3c
	mov r0, r6
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022EDCAC:
	tst r0, #1
	addeq sp, sp, #0x3c
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	tst r0, #0x20
	bne _022EDD08
	bl OS_GetTick
	ldr r2, [sp, #0x34]
	mov ip, r6
	subs sb, r0, r2
	mov r0, #0x40
	sbc lr, r1, fp
	umull r0, r1, sb, r0
	mla r1, sb, ip, r1
	mov sb, #0x40
	mla r1, lr, sb, r1
	ldr r2, _022EDD54 ; =0x000082EA
	mov r3, r6
	bl _ll_udiv
	mov r2, r6
	cmp r1, r2
	cmpeq r0, r8
	bls _022EDD10
_022EDD08:
	mov r7, #6
	b _022ED9D0
_022EDD10:
	mov r0, #0x4000
	blx SVC_WaitByLoop
	b _022ED9D0
_022EDD1C:
	add sp, sp, #0x3c
	mov r0, r6
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022EDD28:
	add sp, sp, #0x3c
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022EDD34:
	mov r0, r6
	add sp, sp, #0x3c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022EDD40: .word ov00_02327700
_022EDD44: .word 0x01020000
_022EDD48: .word 0x02002200
_022EDD4C: .word 0x03002100
_022EDD50: .word ov00_023276D4
_022EDD54: .word 0x000082EA
	arm_func_end NVramm_ExecuteCommand

	arm_func_start ReadNvram_Dwc
ReadNvram_Dwc: ; 0x022EDD58
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r4, r2
	mov r6, r0
	mov r0, r4
	mov r5, r1
	bl DC_InvalidateRange
	mov r8, #4
	mov r7, #1
_022EDD78:
	mov r0, r8
	mov r1, r7
	bl PXI_IsCallbackReady
	cmp r0, #0
	beq _022EDD78
	ldr r1, _022EDDE4 ; =Callback_NVRAM
	mov r0, #4
	bl PXI_SetFifoRecvCallback
	mov r0, r5, lsl #0x10
	mov r8, r0, lsr #0x10
	mov r7, #0x40000
	mov sb, #1
_022EDDA8:
	mov r0, sb
	mov r1, r6
	mov r2, r8
	mov r3, r4
	bl NVramm_ExecuteCommand
	cmp r0, #1
	beq _022EDDD0
	mov r0, r7
	blx SVC_WaitByLoop
	b _022EDDA8
_022EDDD0:
	mov r0, r4
	mov r1, r5
	bl DC_InvalidateRange
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022EDDE4: .word Callback_NVRAM
	arm_func_end ReadNvram_Dwc

	arm_func_start WriteNvram_Dwc
WriteNvram_Dwc: ; 0x022EDDE8
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, #4
	mov r4, #1
_022EDE00:
	mov r0, r5
	mov r1, r4
	bl PXI_IsCallbackReady
	cmp r0, #0
	beq _022EDE00
	ldr r1, _022EDE60 ; =Callback_NVRAM
	mov r0, #4
	bl PXI_SetFifoRecvCallback
	mov r0, r6
	mov r1, r7
	bl DC_StoreRange
	mov r4, #0x40000
	mov r5, #2
_022EDE34:
	mov r0, r5
	mov r1, r8
	mov r2, r7
	mov r3, r6
	bl NVramm_ExecuteCommand
	cmp r0, #1
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	mov r0, r4
	blx SVC_WaitByLoop
	b _022EDE34
_022EDE5C:
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022EDE60: .word Callback_NVRAM
	arm_func_end WriteNvram_Dwc

	arm_func_start Verify_Dwc
Verify_Dwc: ; 0x022EDE64
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r2
	mov r4, r3
	mov r6, r0
	mov r0, r1
	mov r1, r5
	mov r2, r4
	bl ReadNvram_Dwc
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r0, r6
	mov r1, r4
	mov r2, r5
	bl memcmp
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end Verify_Dwc

	arm_func_start WriteDisable_Dwc
WriteDisable_Dwc: ; 0x022EDEB0
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, #4
	mov r4, #1
_022EDEBC:
	mov r0, r5
	mov r1, r4
	bl PXI_IsCallbackReady
	cmp r0, #0
	beq _022EDEBC
	ldr r1, _022EDF18 ; =Callback_NVRAM
	mov r0, #4
	bl PXI_SetFifoRecvCallback
	mov r4, #0x40000
	mov r6, #7
	mov r5, #0
_022EDEE8:
	mov r0, r6
	mov r1, r5
	mov r2, r5
	mov r3, r5
	bl NVramm_ExecuteCommand
	cmp r0, #1
	beq _022EDF10
	mov r0, r4
	blx SVC_WaitByLoop
	b _022EDEE8
_022EDF10:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022EDF18: .word Callback_NVRAM
	arm_func_end WriteDisable_Dwc

	arm_func_start Callback_NVRAM
Callback_NVRAM: ; 0x022EDF1C
	ldr r0, _022EDF48 ; =ov00_023276D4
	and r1, r1, #0xff
	strh r1, [r0]
	mov r1, #1
	str r1, [r0, #4]
	cmp r2, #0
	movne r1, #0xff
	strneh r1, [r0]
	ldr r0, _022EDF48 ; =ov00_023276D4
	ldrh r0, [r0]
	bx lr
	.align 2, 0
_022EDF48: .word ov00_023276D4
	arm_func_end Callback_NVRAM

	arm_func_start DWCi_BACKUPlConvWifiInfo
DWCi_BACKUPlConvWifiInfo: ; 0x022EDF4C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	mov r4, r0
	ldr r3, [r4, #8]
	ldr r2, [r4, #0xc]
	ldr r1, _022EE000 ; =ov00_023276E0
	str r2, [sp, #4]
	str r3, [sp]
	mov r2, #5
	bl MI_CpuCopy8
	ldr r2, [sp]
	ldr r1, [sp, #4]
	mov ip, r2, lsr #5
	ldr lr, [r4, #4]
	mov r3, r1, lsr #5
	orr ip, ip, r1, lsl #27
	mov r0, #7
	and r1, r0, lr, lsr #8
	and r0, r2, #0x1f
	orr lr, r1, r0, lsl #3
	ldr r2, _022EE000 ; =ov00_023276E0
	ldr r1, _022EE004 ; =ov00_023276E6
	strb lr, [r2, #5]
	add r0, sp, #0
	str ip, [sp]
	str r3, [sp, #4]
	mov r2, #4
	bl MI_CpuCopy8
	ldrh r0, [r4, #0x10]
	ldr r1, [sp, #4]
	ldr r3, _022EE000 ; =ov00_023276E0
	and r1, r1, #0x3f
	mov r0, r0, lsl #0x1e
	orr r0, r1, r0, lsr #24
	strb r0, [r3, #0xa]
	ldrh r2, [r4, #0x10]
	add r0, r4, #0x12
	ldr r1, _022EE008 ; =ov00_023276EC
	mov r4, r2, asr #2
	mov r2, #2
	strb r4, [r3, #0xb]
	bl MI_CpuCopy8
	ldr r0, _022EE000 ; =ov00_023276E0
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_022EE000: .word ov00_023276E0
_022EE004: .word ov00_023276E6
_022EE008: .word ov00_023276EC
	arm_func_end DWCi_BACKUPlConvWifiInfo

	arm_func_start DWCi_BACKUPlGetWifi
DWCi_BACKUPlGetWifi: ; 0x022EE00C
	ldr r0, _022EE014 ; =ov00_023276E0
	bx lr
	.align 2, 0
_022EE014: .word ov00_023276E0
	arm_func_end DWCi_BACKUPlGetWifi

