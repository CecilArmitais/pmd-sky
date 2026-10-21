	.include "asm/macros.inc"
	.include "include/overlay_00_022DCAB8.inc"

	.text

	arm_func_start DWC_Auth_GetCalInfoFromNVRAM
DWC_Auth_GetCalInfoFromNVRAM: ; 0x022DCAB8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x14
	mov r4, r0
	add r0, sp, #0
	bl DWCi_BM_GetWiFiInfo
	add r1, sp, #0
	mov r0, r4
	bl DWC_Auth_GetCalInfoFromWiFiInfo
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, pc}
	arm_func_end DWC_Auth_GetCalInfoFromNVRAM

	arm_func_start DWC_Auth_GetCalInfoFromWiFiInfo
DWC_Auth_GetCalInfoFromWiFiInfo: ; 0x022DCAE0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x8c
	mov r6, r1
	mov r1, #0
	mov r2, #0x94
	mov r4, r0
	bl MI_CpuFill8
	ldmia r6, {r3, r5}
	cmp r5, #0
	cmpeq r3, #0
	mov r1, #0xe
	beq _022DCB24
	ldr r2, _022DCD70 ; =ov00_02318CF8
	mov r0, r4
	str r5, [sp]
	bl OS_SNPrintf
	b _022DCB3C
_022DCB24:
	ldr r3, [r6, #8]
	ldr r5, [r6, #0xc]
	ldr r2, _022DCD70 ; =ov00_02318CF8
	mov r0, r4
	str r5, [sp]
	bl OS_SNPrintf
_022DCB3C:
	ldrh r3, [r6, #0x10]
	ldr r2, _022DCD74 ; =ov00_02318D00
	add r0, r4, #0xe
	mov r1, #7
	bl OS_SNPrintf
	ldr r0, _022DCD78 ; =0x027FFE0C
	ldrb r0, [r0]
	cmp r0, #0
	bne _022DCB64
	bl OS_Terminate
_022DCB64:
	ldr r0, _022DCD78 ; =0x027FFE0C
	add r1, r4, #0x15
	mov r2, #4
	bl MI_CpuCopy8
	ldr r0, _022DCD7C ; =0x027FFE10
	ldrb r0, [r0]
	cmp r0, #0
	bne _022DCB88
	bl OS_Terminate
_022DCB88:
	ldr r0, _022DCD7C ; =0x027FFE10
	add r1, r4, #0x1a
	mov r2, #2
	bl MI_CpuCopy8
	mov r1, #0x30
	add r0, sp, #0x16
	strb r1, [r4, #0x1d]
	bl OS_GetMacAddress
	ldr r5, _022DCD80 ; =ov00_02318D08
	add r7, sp, #0x16
	add r8, r4, #0x1f
	mov r6, #0
_022DCBB8:
	ldrb r2, [r7], #1
	mov r0, r8
	mov r1, r5
	bl OS_SPrintf
	add r6, r6, #1
	cmp r6, #6
	add r8, r8, #2
	blt _022DCBB8
	add r0, sp, #0x38
	bl OS_GetOwnerInfo
	ldrb r0, [sp, #0x38]
	ldr r2, _022DCD80 ; =ov00_02318D08
	mov r1, #3
	cmp r0, #8
	movhs r0, #1
	strhsb r0, [sp, #0x38]
	ldrb r3, [sp, #0x38]
	add r0, r4, #0x2c
	bl OS_SNPrintf
	add r0, sp, #0x3c
	add r1, r4, #0x7e
	mov r2, #0x14
	bl MI_CpuCopy8
	ldrb r1, [sp, #0x3b]
	ldr r2, _022DCD84 ; =ov00_02318D10
	add r0, r4, #0x2f
	str r1, [sp]
	ldrb r3, [sp, #0x3a]
	mov r1, #5
	bl OS_SNPrintf
	add r0, sp, #0x28
	add r1, sp, #0x1c
	bl RTC_GetDateTime
	cmp r0, #0
	addne sp, sp, #0x8c
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r0, [sp, #0x2c]
	ldr r2, _022DCD88 ; =ov00_02318D1C
	str r0, [sp]
	ldr r1, [sp, #0x30]
	add r0, r4, #0x34
	str r1, [sp, #4]
	ldr r3, [sp, #0x1c]
	mov r1, #0xd
	str r3, [sp, #8]
	ldr r3, [sp, #0x20]
	str r3, [sp, #0xc]
	ldr r3, [sp, #0x24]
	str r3, [sp, #0x10]
	ldr r3, [sp, #0x28]
	bl OS_SNPrintf
	bl OS_DisableInterrupts
	mov r6, r0
	bl WCM_GetApMacAddress
	mov r7, r0
	mov r1, #6
	bl DC_InvalidateRange
	cmp r7, #0
	bne _022DCCBC
	mov r0, r6
	bl OS_RestoreInterrupts
	add sp, sp, #0x8c
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_022DCCBC:
	ldr r5, _022DCD80 ; =ov00_02318D08
	add r8, r4, #0x41
	mov sb, #0
_022DCCC8:
	ldrb r2, [r7, sb]
	mov r0, r8
	mov r1, r5
	bl OS_SPrintf
	add sb, sb, #1
	cmp sb, #6
	add r8, r8, #2
	blt _022DCCC8
	bl DWC_AC_GetApType
	mov r3, r0
	cmp r3, #0xff
	beq _022DCD00
	cmp r3, #0x63
	bls _022DCD04
_022DCD00:
	mov r3, #0x63
_022DCD04:
	ldr r2, _022DCD8C ; =ov00_02318D38
	add r0, r4, #0x6f
	mov r1, #0xe
	bl OS_SNPrintf
	add r0, sp, #0x14
	bl WCM_GetApEssid
	mov r5, r0
	mov r1, #0x20
	bl DC_InvalidateRange
	cmp r5, #0
	bne _022DCD44
	mov r0, r6
	bl OS_RestoreInterrupts
	add sp, sp, #0x8c
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_022DCD44:
	mov r0, r5
	add r1, r4, #0x4e
	mov r2, #0x20
	bl MI_CpuCopy8
	add r0, r4, #0x72
	bl DWC_AC_GetApSpotInfo
	mov r0, r6
	bl OS_RestoreInterrupts
	mov r0, #1
	add sp, sp, #0x8c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022DCD70: .word ov00_02318CF8
_022DCD74: .word ov00_02318D00
_022DCD78: .word 0x027FFE0C
_022DCD7C: .word 0x027FFE10
_022DCD80: .word ov00_02318D08
_022DCD84: .word ov00_02318D10
_022DCD88: .word ov00_02318D1C
_022DCD8C: .word ov00_02318D38
	arm_func_end DWC_Auth_GetCalInfoFromWiFiInfo

	arm_func_start DWC_Auth_SetCalInfoToHttp
DWC_Auth_SetCalInfoToHttp: ; 0x022DCD90
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x28
	mov r4, r2
	mov r6, r0
	mov r5, r1
	mov ip, #1
	ldr r2, _022DD094 ; =ov00_02318D48
	add r0, sp, #4
	mov r1, #0x21
	mov r3, #3
	str ip, [sp]
	bl OS_SNPrintf
	add r0, sp, #4
	bl strlen
	mov r3, r0
	ldr r1, _022DD098 ; =ov00_02318D54
	mov r0, r6
	add r2, sp, #4
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, r5
	bl strlen
	mov r3, r0
	ldr r1, _022DD09C ; =ov00_02318D5C
	mov r0, r6
	mov r2, r5
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0xe
	bl strlen
	mov r3, r0
	ldr r1, _022DD0A0 ; =ov00_02318D64
	mov r0, r6
	add r2, r5, #0xe
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x41
	bl strlen
	mov r3, r0
	ldr r1, _022DD0A4 ; =ov00_02318D6C
	mov r0, r6
	add r2, r5, #0x41
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x6f
	bl strlen
	mov r3, r0
	ldr r1, _022DD0A8 ; =ov00_02318D74
	mov r0, r6
	add r2, r5, #0x6f
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x15
	bl strlen
	mov r3, r0
	ldr r1, _022DD0AC ; =ov00_02318D7C
	mov r0, r6
	add r2, r5, #0x15
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x1a
	bl strlen
	mov r3, r0
	ldr r1, _022DD0B0 ; =ov00_02318D84
	mov r0, r6
	add r2, r5, #0x1a
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x1d
	bl strlen
	mov r3, r0
	ldr r1, _022DD0B4 ; =ov00_02318D8C
	mov r0, r6
	add r2, r5, #0x1d
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x1f
	bl strlen
	mov r3, r0
	ldr r1, _022DD0B8 ; =ov00_02318D94
	mov r0, r6
	add r2, r5, #0x1f
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x2c
	bl strlen
	mov r3, r0
	ldr r1, _022DD0BC ; =ov00_02318D9C
	mov r0, r6
	add r2, r5, #0x2c
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x2f
	bl strlen
	mov r3, r0
	ldr r1, _022DD0C0 ; =ov00_02318DA4
	mov r0, r6
	add r2, r5, #0x2f
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x34
	bl strlen
	mov r3, r0
	ldr r1, _022DD0C4 ; =ov00_02318DAC
	mov r0, r6
	add r2, r5, #0x34
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x7e
	bl wcslen
	mov r3, r0
	ldr r1, _022DD0C8 ; =ov00_02318DB4
	mov r0, r6
	add r2, r5, #0x7e
	mov r3, r3, lsl #1
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	cmp r4, #1
	bne _022DD034
	add r0, r5, #0x4e
	bl strlen
	mov r3, r0
	ldr r1, _022DD0CC ; =ov00_02318DBC
	mov r0, r6
	add r2, r5, #0x4e
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
_022DD034:
	ldr r2, _022DD0D0 ; =ov00_02318DC4
	mov ip, #1
	add r0, sp, #4
	mov r1, #0x21
	mov r3, #3
	str ip, [sp]
	bl OS_SNPrintf
	ldr r1, _022DD0D4 ; =ov00_02318DDC
	add r2, sp, #4
	mov r0, r6
	bl DWC_Http_Add_HeaderItem
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r1, _022DD0D8 ; =ov00_02318DE8
	mov r0, r6
	add r2, r5, #0x15
	bl DWC_Http_Add_HeaderItem
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	add sp, sp, #0x28
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022DD094: .word ov00_02318D48
_022DD098: .word ov00_02318D54
_022DD09C: .word ov00_02318D5C
_022DD0A0: .word ov00_02318D64
_022DD0A4: .word ov00_02318D6C
_022DD0A8: .word ov00_02318D74
_022DD0AC: .word ov00_02318D7C
_022DD0B0: .word ov00_02318D84
_022DD0B4: .word ov00_02318D8C
_022DD0B8: .word ov00_02318D94
_022DD0BC: .word ov00_02318D9C
_022DD0C0: .word ov00_02318DA4
_022DD0C4: .word ov00_02318DAC
_022DD0C8: .word ov00_02318DB4
_022DD0CC: .word ov00_02318DBC
_022DD0D0: .word ov00_02318DC4
_022DD0D4: .word ov00_02318DDC
_022DD0D8: .word ov00_02318DE8
	arm_func_end DWC_Auth_SetCalInfoToHttp

