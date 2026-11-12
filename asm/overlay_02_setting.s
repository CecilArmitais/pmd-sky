	.include "asm/macros.inc"
	.include "overlay_02_setting.inc"

	.text

	arm_func_start Dwci_SettignlInit
Dwci_SettignlInit: ; 0x023474C0
	stmdb sp!, {r3, lr}
	ldr r0, _023474F8 ; =0x000006F8
	mov r1, #0x20
	bl DWCi_HEAPlAllocEx
	ldr r1, _023474FC ; =ov02_0235AB48
	add r2, r0, #0xf8
	str r0, [r1]
	ldr r1, _02347500 ; =0x0000A001
	add r0, r2, #0x400
	bl MATHi_CRC16InitTableRev
	ldr r0, _023474FC ; =ov02_0235AB48
	ldr r0, [r0]
	bl DWCi_BACKUPlRead
	ldmia sp!, {r3, pc}
	.align 2, 0
_023474F8: .word 0x000006F8
_023474FC: .word ov02_0235AB48
_02347500: .word 0x0000A001
	arm_func_end Dwci_SettignlInit

	arm_func_start Dwci_SettignlEnd
Dwci_SettignlEnd: ; 0x02347504
	ldr ip, _02347510 ; =DWCi_HEAPlFree_
	ldr r0, _02347514 ; =ov02_0235AB48
	bx ip
	.align 2, 0
_02347510: .word DWCi_HEAPlFree_
_02347514: .word ov02_0235AB48
	arm_func_end Dwci_SettignlEnd

	arm_func_start Dwci_SettignlGet
Dwci_SettignlGet: ; 0x02347518
	ldr r0, _02347528 ; =ov02_0235AB48
	ldr r0, [r0]
	add r0, r0, #0x400
	bx lr
	.align 2, 0
_02347528: .word ov02_0235AB48
	arm_func_end Dwci_SettignlGet

	arm_func_start Dwci_SettinglSetIpAuto
Dwci_SettinglSetIpAuto: ; 0x0234752C
	ldr r1, _0234753C ; =ov02_0235AB48
	ldr r1, [r1]
	strb r0, [r1, #0x4f5]
	bx lr
	.align 2, 0
_0234753C: .word ov02_0235AB48
	arm_func_end Dwci_SettinglSetIpAuto

	arm_func_start Dwci_SettinglSetDnsAuto
Dwci_SettinglSetDnsAuto: ; 0x02347540
	ldr r1, _02347550 ; =ov02_0235AB48
	ldr r1, [r1]
	strb r0, [r1, #0x4f6]
	bx lr
	.align 2, 0
_02347550: .word ov02_0235AB48
	arm_func_end Dwci_SettinglSetDnsAuto

	arm_func_start Dwci_SettinglSetSsid
Dwci_SettinglSetSsid: ; 0x02347554
	stmdb sp!, {r3, lr}
	ldr r1, _02347580 ; =ov02_0235AB48
	mov r2, #0x20
	ldr r1, [r1]
	add r1, r1, #0x440
	bl MI_CpuCopy8
	ldr r0, _02347580 ; =ov02_0235AB48
	mov r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x4e7]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02347580: .word ov02_0235AB48
	arm_func_end Dwci_SettinglSetSsid

	arm_func_start Dwci_SettinglSetWep
Dwci_SettinglSetWep: ; 0x02347584
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r1, _02347718 ; =ov02_0235AB48
	mov r6, r0
	ldr r0, [r1]
	mov r1, #0
	add r0, r0, #0x480
	mov r2, #0x10
	bl MI_CpuFill8
	mov r0, r6
	mov r1, #0x20
	bl Dwci_StrlNLen
	mov r5, r0
	cmp r5, #0xa
	bgt _023475CC
	bge _023475E4
	cmp r5, #0
	beq _023475E4
	b _0234763C
_023475CC:
	cmp r5, #0x1a
	bgt _023475DC
	beq _023475E4
	b _0234763C
_023475DC:
	cmp r5, #0x20
	bne _0234763C
_023475E4:
	ldr r0, _02347718 ; =ov02_0235AB48
	cmp r5, #0
	ldr r2, [r0]
	mov r4, #0
	ldrb r1, [r2, #0x4e6]
	bic r1, r1, #0xfc
	strb r1, [r2, #0x4e6]
	ldr r0, [r0]
	add r8, r0, #0x480
	ble _02347668
_0234760C:
	ldrb r0, [r6, r4]
	add sb, r6, r4
	bl Setting_Ascii2Hex
	mov r7, r0
	ldrb r0, [sb, #1]
	bl Setting_Ascii2Hex
	add r0, r0, r7, lsl #4
	add r4, r4, #2
	cmp r4, r5
	strb r0, [r8], #1
	blt _0234760C
	b _02347668
_0234763C:
	ldr r1, _02347718 ; =ov02_0235AB48
	mov r0, r6
	ldr r4, [r1]
	mov r2, #0x10
	ldrb r3, [r4, #0x4e6]
	bic r3, r3, #0xfc
	orr r3, r3, #4
	strb r3, [r4, #0x4e6]
	ldr r1, [r1]
	add r1, r1, #0x480
	bl MI_CpuCopy8
_02347668:
	cmp r5, #5
	bgt _02347680
	bge _023476C4
	cmp r5, #0
	beq _023476AC
	b _023476FC
_02347680:
	cmp r5, #0xd
	bgt _023476A0
	cmp r5, #0xa
	blt _023476FC
	beq _023476C4
	cmp r5, #0xd
	beq _023476E0
	b _023476FC
_023476A0:
	cmp r5, #0x1a
	beq _023476E0
	b _023476FC
_023476AC:
	ldr r0, _02347718 ; =ov02_0235AB48
	ldr r1, [r0]
	ldrb r0, [r1, #0x4e6]
	bic r0, r0, #3
	strb r0, [r1, #0x4e6]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_023476C4:
	ldr r0, _02347718 ; =ov02_0235AB48
	ldr r1, [r0]
	ldrb r0, [r1, #0x4e6]
	bic r0, r0, #3
	orr r0, r0, #1
	strb r0, [r1, #0x4e6]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_023476E0:
	ldr r0, _02347718 ; =ov02_0235AB48
	ldr r1, [r0]
	ldrb r0, [r1, #0x4e6]
	bic r0, r0, #3
	orr r0, r0, #2
	strb r0, [r1, #0x4e6]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_023476FC:
	ldr r0, _02347718 ; =ov02_0235AB48
	ldr r1, [r0]
	ldrb r0, [r1, #0x4e6]
	bic r0, r0, #3
	orr r0, r0, #3
	strb r0, [r1, #0x4e6]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_02347718: .word ov02_0235AB48
	arm_func_end Dwci_SettinglSetWep

	arm_func_start DWCi_SETTINGlSetIp
DWCi_SETTINGlSetIp: ; 0x0234771C
	ldr r1, _02347730 ; =ov02_0235AB48
	ldr ip, _02347734 ; =Dwci_SettinglConvAddress
	ldr r1, [r1]
	add r1, r1, #0x4c0
	bx ip
	.align 2, 0
_02347730: .word ov02_0235AB48
_02347734: .word Dwci_SettinglConvAddress
	arm_func_end DWCi_SETTINGlSetIp

	arm_func_start DWCi_SETTINGlSetNetMask
DWCi_SETTINGlSetNetMask: ; 0x02347738
	ldr r1, _0234774C ; =ov02_0235AB48
	ldr ip, _02347750 ; =Dwci_SettinglConvAddress
	ldr r1, [r1]
	add r1, r1, #0x4f0
	bx ip
	.align 2, 0
_0234774C: .word ov02_0235AB48
_02347750: .word Dwci_SettinglConvAddress
	arm_func_end DWCi_SETTINGlSetNetMask

	arm_func_start DWCi_SETTINGlSetGateway
DWCi_SETTINGlSetGateway: ; 0x02347754
	ldr r1, _0234776C ; =ov02_0235AB48
	ldr ip, _02347770 ; =Dwci_SettinglConvAddress
	ldr r1, [r1]
	add r1, r1, #0xc4
	add r1, r1, #0x400
	bx ip
	.align 2, 0
_0234776C: .word ov02_0235AB48
_02347770: .word Dwci_SettinglConvAddress
	arm_func_end DWCi_SETTINGlSetGateway

	arm_func_start DWCi_SETTINGlSetDnsP
DWCi_SETTINGlSetDnsP: ; 0x02347774
	ldr r1, _0234778C ; =ov02_0235AB48
	ldr ip, _02347790 ; =Dwci_SettinglConvAddress
	ldr r1, [r1]
	add r1, r1, #0xc8
	add r1, r1, #0x400
	bx ip
	.align 2, 0
_0234778C: .word ov02_0235AB48
_02347790: .word Dwci_SettinglConvAddress
	arm_func_end DWCi_SETTINGlSetDnsP

	arm_func_start DWCi_SETTINGlSetDnsS
DWCi_SETTINGlSetDnsS: ; 0x02347794
	ldr r1, _023477AC ; =ov02_0235AB48
	ldr ip, _023477B0 ; =Dwci_SettinglConvAddress
	ldr r1, [r1]
	add r1, r1, #0xcc
	add r1, r1, #0x400
	bx ip
	.align 2, 0
_023477AC: .word ov02_0235AB48
_023477B0: .word Dwci_SettinglConvAddress
	arm_func_end DWCi_SETTINGlSetDnsS

	arm_func_start Dwci_SettinglGetSsid
Dwci_SettinglGetSsid: ; 0x023477B4
	ldr r2, _023477D0 ; =ov02_0235AB48
	mov r1, r0
	ldr r0, [r2]
	ldr ip, _023477D4 ; =MI_CpuCopy8
	mov r2, #0x20
	add r0, r0, #0x440
	bx ip
	.align 2, 0
_023477D0: .word ov02_0235AB48
_023477D4: .word MI_CpuCopy8
	arm_func_end Dwci_SettinglGetSsid

	arm_func_start Dwci_SettinglGetIp
Dwci_SettinglGetIp: ; 0x023477D8
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r2, _02347810 ; =ov02_0235AB48
	ldr r1, _02347814 ; =ov02_02353D44
	ldr r3, [r2]
	ldrb r2, [r3, #0x4c2]
	str r2, [sp]
	ldrb r2, [r3, #0x4c3]
	str r2, [sp, #4]
	ldrb r2, [r3, #0x4c0]
	ldrb r3, [r3, #0x4c1]
	bl OS_SPrintf
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_02347810: .word ov02_0235AB48
_02347814: .word ov02_02353D44
	arm_func_end Dwci_SettinglGetIp

	arm_func_start Dwci_SettinglGetNetMask
Dwci_SettinglGetNetMask: ; 0x02347818
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r2, _02347850 ; =ov02_0235AB48
	ldr r1, _02347854 ; =ov02_02353D44
	ldr r3, [r2]
	ldrb r2, [r3, #0x4f2]
	str r2, [sp]
	ldrb r2, [r3, #0x4f3]
	str r2, [sp, #4]
	ldrb r2, [r3, #0x4f0]
	ldrb r3, [r3, #0x4f1]
	bl OS_SPrintf
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_02347850: .word ov02_0235AB48
_02347854: .word ov02_02353D44
	arm_func_end Dwci_SettinglGetNetMask

	arm_func_start Dwci_SettinglGetGateway
Dwci_SettinglGetGateway: ; 0x02347858
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r2, _02347894 ; =ov02_0235AB48
	ldr r1, _02347898 ; =ov02_02353D44
	ldr ip, [r2]
	add r3, ip, #0xc4
	ldrb r2, [r3, #0x402]
	str r2, [sp]
	ldrb r2, [r3, #0x403]
	str r2, [sp, #4]
	ldrb r2, [ip, #0x4c4]
	ldrb r3, [r3, #0x401]
	bl OS_SPrintf
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_02347894: .word ov02_0235AB48
_02347898: .word ov02_02353D44
	arm_func_end Dwci_SettinglGetGateway

	arm_func_start Dwci_SettinglGetDnsP
Dwci_SettinglGetDnsP: ; 0x0234789C
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r2, _023478D8 ; =ov02_0235AB48
	ldr r1, _023478DC ; =ov02_02353D44
	ldr ip, [r2]
	add r3, ip, #0xc8
	ldrb r2, [r3, #0x402]
	str r2, [sp]
	ldrb r2, [r3, #0x403]
	str r2, [sp, #4]
	ldrb r2, [ip, #0x4c8]
	ldrb r3, [r3, #0x401]
	bl OS_SPrintf
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_023478D8: .word ov02_0235AB48
_023478DC: .word ov02_02353D44
	arm_func_end Dwci_SettinglGetDnsP

	arm_func_start Dwci_SettinglGetDnsS
Dwci_SettinglGetDnsS: ; 0x023478E0
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r2, _0234791C ; =ov02_0235AB48
	ldr r1, _02347920 ; =ov02_02353D44
	ldr ip, [r2]
	add r3, ip, #0xcc
	ldrb r2, [r3, #0x402]
	str r2, [sp]
	ldrb r2, [r3, #0x403]
	str r2, [sp, #4]
	ldrb r2, [ip, #0x4cc]
	ldrb r3, [r3, #0x401]
	bl OS_SPrintf
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234791C: .word ov02_0235AB48
_02347920: .word ov02_02353D44
	arm_func_end Dwci_SettinglGetDnsS

	arm_func_start Dwci_SettinglGetSetType
Dwci_SettinglGetSetType: ; 0x02347924
	ldr r1, _02347938 ; =ov02_0235AB48
	ldr r1, [r1]
	add r0, r1, r0, lsl #8
	ldrb r0, [r0, #0xe7]
	bx lr
	.align 2, 0
_02347938: .word ov02_0235AB48
	arm_func_end Dwci_SettinglGetSetType

	arm_func_start Dwci_SettinglSetSetting
Dwci_SettinglSetSetting: ; 0x0234793C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _02347A14 ; =ov02_0235AB48
	mov r3, #0x78
	ldr r5, [r1]
	add r4, r5, r0, lsl #8
	mov lr, r4
	add ip, r5, #0x400
_02347958:
	ldrb r2, [lr]
	ldrb r1, [lr, #1]
	add lr, lr, #2
	subs r3, r3, #1
	strb r2, [ip]
	strb r1, [ip, #1]
	add ip, ip, #2
	bne _02347958
	ldr r1, _02347A18 ; =ov02_02352DC4
	strb r0, [r5, #0x4f4]
	add r0, r4, #0xc0
	mov r2, #4
	bl memcmp
	cmp r0, #0
	ldrne r0, _02347A14 ; =ov02_0235AB48
	movne r1, #0
	ldreq r0, _02347A14 ; =ov02_0235AB48
	moveq r1, #1
	ldr r0, [r0]
	mov r2, #4
	strb r1, [r0, #0x4f5]
	ldr r1, _02347A18 ; =ov02_02352DC4
	add r0, r4, #0xc8
	bl memcmp
	cmp r0, #0
	bne _023479D8
	ldr r1, _02347A18 ; =ov02_02352DC4
	add r0, r4, #0xcc
	mov r2, #4
	bl memcmp
	cmp r0, #0
	beq _023479EC
_023479D8:
	ldr r0, _02347A14 ; =ov02_0235AB48
	mov r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0x4f6]
	b _023479FC
_023479EC:
	ldr r0, _02347A14 ; =ov02_0235AB48
	mov r1, #1
	ldr r0, [r0]
	strb r1, [r0, #0x4f6]
_023479FC:
	ldr r1, _02347A14 ; =ov02_0235AB48
	ldrb r0, [r4, #0xd0]
	ldr r1, [r1]
	add r1, r1, #0x4f0
	bl DWCi_BACKUPlConvMaskAddr
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02347A14: .word ov02_0235AB48
_02347A18: .word ov02_02352DC4
	arm_func_end Dwci_SettinglSetSetting

	arm_func_start Dwci_SettinglSet
Dwci_SettinglSet: ; 0x02347A1C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _02347AF4 ; =ov02_0235AB48
	mov r2, #0x78
	ldr r1, [r0]
	add r4, r1, #0x400
	ldrb r0, [r4, #0xf4]
	mov ip, r4
	add r5, r1, r0, lsl #8
	mov r3, r5
_02347A40:
	ldrb r1, [ip]
	ldrb r0, [ip, #1]
	add ip, ip, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _02347A40
	ldrb r0, [r4, #0xf5]
	mov r2, #4
	cmp r0, #0
	beq _02347A94
	add r0, r5, #0xc0
	mov r1, #0
	bl MI_CpuFill8
	add r0, r5, #0xc4
	mov r1, #0
	mov r2, #4
	bl MI_CpuFill8
	mov r0, #0
	b _02347AB8
_02347A94:
	add r0, r4, #0xc0
	add r1, r5, #0xc0
	bl MI_CpuCopy8
	add r0, r4, #0xc4
	add r1, r5, #0xc4
	mov r2, #4
	bl MI_CpuCopy8
	add r0, r4, #0xf0
	bl DWCi_BACKUPlConvMaskCidr
_02347AB8:
	strb r0, [r5, #0xd0]
	ldrb r0, [r4, #0xf6]
	mov r2, #8
	cmp r0, #0
	beq _02347ADC
	add r0, r5, #0xc8
	mov r1, #0
	bl MI_CpuFill8
	b _02347AE8
_02347ADC:
	add r0, r4, #0xc8
	add r1, r5, #0xc8
	bl MI_CpuCopy8
_02347AE8:
	ldrb r0, [r4, #0xf4]
	bl Setting_Write
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02347AF4: .word ov02_0235AB48
	arm_func_end Dwci_SettinglSet

	arm_func_start Dwci_SettinglSetRaku
Dwci_SettinglSetRaku: ; 0x02347AF8
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r1, _02347C08 ; =ov02_0235AB48
	mov r6, r0
	ldr r4, [r1]
	mov r1, #0
	add r0, r4, #0x400
	mov r2, #0xef
	bl MI_CpuFill8
	mov r0, r6
	add r1, r4, #0x440
	mov r2, #0x20
	bl MI_CpuCopy8
	ldr r0, [r6, #0x20]
	cmp r0, #1
	beq _02347B48
	cmp r0, #2
	beq _02347B60
	cmp r0, #3
	beq _02347B78
	b _02347B90
_02347B48:
	ldrb r0, [r4, #0x4e6]
	mov r5, #5
	bic r0, r0, #3
	orr r0, r0, #1
	strb r0, [r4, #0x4e6]
	b _02347BA0
_02347B60:
	ldrb r0, [r4, #0x4e6]
	mov r5, #0xd
	bic r0, r0, #3
	orr r0, r0, #2
	strb r0, [r4, #0x4e6]
	b _02347BA0
_02347B78:
	ldrb r0, [r4, #0x4e6]
	mov r5, #0x10
	bic r0, r0, #3
	orr r0, r0, #3
	strb r0, [r4, #0x4e6]
	b _02347BA0
_02347B90:
	ldrb r0, [r4, #0x4e6]
	mov r5, #0
	bic r0, r0, #3
	strb r0, [r4, #0x4e6]
_02347BA0:
	ldrb r0, [r4, #0x4e6]
	add r8, r6, #0x28
	add r7, r4, #0x480
	bic r0, r0, #0xfc
	strb r0, [r4, #0x4e6]
	mov r6, #0
_02347BB8:
	mov r0, r8
	mov r1, r7
	mov r2, r5
	bl MI_CpuCopy8
	add r6, r6, #1
	cmp r6, #4
	add r7, r7, #0x10
	add r8, r8, #0x20
	blt _02347BB8
	mov r3, #2
	add r0, r4, #0x4f0
	mov r1, #0
	mov r2, #4
	strb r3, [r4, #0x4e7]
	bl MI_CpuFill8
	mov r0, #1
	strb r0, [r4, #0x4f5]
	strb r0, [r4, #0x4f6]
	bl Dwci_SettinglSet
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02347C08: .word ov02_0235AB48
	arm_func_end Dwci_SettinglSetRaku

	arm_func_start Dwci_SettinglSetAoss
Dwci_SettinglSetAoss: ; 0x02347C0C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _02347D18 ; =ov02_0235AB48
	mov r5, r0
	ldr r0, [r1]
	mov r1, #0
	add r4, r0, #0x400
	mov r0, r4
	mov r2, #0xef
	bl MI_CpuFill8
	mov r0, r5
	add r1, r4, #0xd1
	mov r2, #5
	bl MI_CpuCopy8
	add r0, r5, #6
	add r1, r4, #0xd6
	mov r2, #5
	bl MI_CpuCopy8
	add r0, r5, #0xc
	add r1, r4, #0xdb
	mov r2, #5
	bl MI_CpuCopy8
	add r0, r5, #0x12
	add r1, r4, #0xe0
	mov r2, #5
	bl MI_CpuCopy8
	add r0, r5, #0x18
	add r1, r4, #0x60
	mov r2, #0x20
	bl MI_CpuCopy8
	add r0, r5, #0x39
	add r1, r4, #0x80
	mov r2, #0xd
	bl MI_CpuCopy8
	add r0, r5, #0x47
	add r1, r4, #0x90
	mov r2, #0xd
	bl MI_CpuCopy8
	add r0, r5, #0x55
	add r1, r4, #0xa0
	mov r2, #0xd
	bl MI_CpuCopy8
	add r0, r5, #0x63
	add r1, r4, #0xb0
	mov r2, #0xd
	bl MI_CpuCopy8
	add r0, r5, #0x71
	add r1, r4, #0x40
	mov r2, #0x20
	bl MI_CpuCopy8
	ldrb r2, [r4, #0xe6]
	mov r1, #1
	add r0, r4, #0xf0
	bic r2, r2, #3
	orr r2, r2, #2
	strb r2, [r4, #0xe6]
	and r2, r2, #0xff
	bic r2, r2, #0xfc
	strb r2, [r4, #0xe6]
	strb r1, [r4, #0xe7]
	mov r1, #0
	mov r2, #4
	bl MI_CpuFill8
	mov r0, #1
	strb r0, [r4, #0xf5]
	strb r0, [r4, #0xf6]
	bl Dwci_SettinglSet
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02347D18: .word ov02_0235AB48
	arm_func_end Dwci_SettinglSetAoss

	arm_func_start Dwci_SettinglGetMemMap
Dwci_SettinglGetMemMap: ; 0x02347D1C
	ldr r0, _02347D28 ; =ov02_0235AB48
	ldr r0, [r0]
	bx lr
	.align 2, 0
_02347D28: .word ov02_0235AB48
	arm_func_end Dwci_SettinglGetMemMap

	arm_func_start Dwci_SettinglErasePage
Dwci_SettinglErasePage: ; 0x02347D2C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _02347D64 ; =ov02_0235AB48
	mov r5, r0
	ldr r0, [r1]
	mov r1, #0
	add r4, r0, r5, lsl #8
	mov r0, r4
	mov r2, #0xef
	bl MI_CpuFill8
	mov r1, #0xff
	mov r0, r5
	strb r1, [r4, #0xe7]
	bl Setting_Write
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02347D64: .word ov02_0235AB48
	arm_func_end Dwci_SettinglErasePage

	arm_func_start Dwci_SettinglEraseAll
Dwci_SettinglEraseAll: ; 0x02347D68
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x14
	ldr r1, _02347E14 ; =ov02_0235AB48
	mov r0, #0
	ldr r1, [r1]
	mov r2, #0x400
	bl MIi_CpuClear16
	ldr r0, _02347E14 ; =ov02_0235AB48
	mov r3, #0
	mov r2, #0xff
_02347D90:
	ldr r1, [r0]
	add r1, r1, r3, lsl #8
	add r3, r3, #1
	strb r2, [r1, #0xe7]
	cmp r3, #3
	blt _02347D90
	add r0, sp, #0
	bl DWCi_AUTH_GetNewWiFiInfo
	add r0, sp, #0
	bl DWCi_BACKUPlConvWifiInfo
	mov r8, #0
	ldr r4, _02347E14 ; =ov02_0235AB48
	mov r6, r0
	mov r7, r8
	mov r5, #0xe
_02347DCC:
	ldr r1, [r4]
	mov r0, r6
	add r1, r1, r7
	mov r2, r5
	add r1, r1, #0xf0
	bl MI_CpuCopy8
	add r8, r8, #1
	cmp r8, #2
	add r7, r7, #0x100
	blt _02347DCC
	mov r4, #0
_02347DF8:
	mov r0, r4
	bl Setting_Write
	add r4, r4, #1
	cmp r4, #4
	blt _02347DF8
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02347E14: .word ov02_0235AB48
	arm_func_end Dwci_SettinglEraseAll

	arm_func_start Setting_Write
Setting_Write: ; 0x02347E18
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x14
	ldr r1, _02347F7C ; =ov02_0235AB48
	mov r7, r0
	ldr r0, [r1]
	mov r6, #0
	add r2, r0, r7, lsl #8
	ldrb r5, [r2, #0xe7]
	add r0, sp, #4
	mov r1, r6
	mov r2, #0x10
	mov r4, #1
	bl MI_CpuFill8
	add r0, sp, #4
	mov r2, r4
	str r2, [r0, r7, lsl #2]
	cmp r7, #2
	bgt _02347EF4
	ldr r0, _02347F7C ; =ov02_0235AB48
	ldr r0, [r0]
	ldrb r1, [r0, #0xef]
	tst r1, r4, lsl r7
	movne r6, r2
	cmp r5, #0xff
	bne _02347EB8
	cmp r6, #0
	beq _02347EB8
	ldrb r1, [r0, #0xef]
	mvn r3, r4, lsl r7
	and r2, r1, r3
	ldr r1, _02347F7C ; =ov02_0235AB48
	strb r2, [r0, #0xef]
	ldr r2, [r1]
	mov r0, #1
	ldrb r1, [r2, #0x1ef]
	and r1, r1, r3
	strb r1, [r2, #0x1ef]
	str r0, [sp, #8]
	str r0, [sp, #4]
	b _02347EF4
_02347EB8:
	cmp r5, #0xff
	beq _02347EF4
	cmp r6, #0
	bne _02347EF4
	ldrb r3, [r0, #0xef]
	ldr r1, _02347F7C ; =ov02_0235AB48
	mov r2, #1
	orr r3, r3, r4, lsl r7
	strb r3, [r0, #0xef]
	ldr r1, [r1]
	ldrb r0, [r1, #0x1ef]
	orr r0, r0, r4, lsl r7
	strb r0, [r1, #0x1ef]
	str r2, [sp, #8]
	str r2, [sp, #4]
_02347EF4:
	mov r6, #0
	ldr r8, _02347F7C ; =ov02_0235AB48
	mov r7, r6
	mov r4, #0xfe
	add r5, sp, #4
_02347F08:
	ldr r0, [r5, r6, lsl #2]
	cmp r0, #0
	beq _02347F38
	ldr r1, [r8]
	mov r2, r4
	add r0, r1, #0xf8
	add r0, r0, #0x400
	add r1, r1, r7
	bl MATH_CalcCRC16
	ldr r1, [r8]
	add r1, r1, r6, lsl #8
	strh r0, [r1, #0xfe]
_02347F38:
	add r6, r6, #1
	cmp r6, #4
	add r7, r7, #0x100
	blt _02347F08
	mov r0, #0x100
	mov r1, #0x20
	bl DWCi_HEAPlAllocEx
	mov r2, r0
	ldr r0, _02347F7C ; =ov02_0235AB48
	add r1, sp, #4
	ldr r0, [r0]
	str r2, [sp]
	bl DWCi_BACKUPlWritePage
	add r0, sp, #0
	bl DWCi_HEAPlFree_
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02347F7C: .word ov02_0235AB48
	arm_func_end Setting_Write

	arm_func_start Dwci_SettinglConvAddress
Dwci_SettinglConvAddress: ; 0x02347F80
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	mov sb, r1
	add r0, sp, #0
	mov r1, #0
	mov r2, #4
	bl MI_CpuFill8
	mov r7, #0
	mov r8, r7
	mov r4, #0x20
	add r6, sp, #0
	mov r5, #3
	mov fp, r7
_02347FB4:
	mov r1, r6
	mov r2, r5
	add r0, sl, r8
	bl MI_CpuCopy8
	mov r1, fp
	mov r2, r6
_02347FCC:
	ldrb r0, [r2]
	cmp r0, #0
	bne _02347FE8
	add r1, r1, #1
	cmp r1, #3
	strb r4, [r2], #1
	blt _02347FCC
_02347FE8:
	mov r0, r6
	bl atoi
	strb r0, [sb, r7]
	add r7, r7, #1
	cmp r7, #4
	add r8, r8, #3
	blt _02347FB4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end Dwci_SettinglConvAddress

	arm_func_start Setting_Ascii2Hex
Setting_Ascii2Hex: ; 0x02348008
	cmp r0, #0x39
	subls r0, r0, #0x30
	bxls lr
	cmp r0, #0x46
	subls r0, r0, #0x37
	subhi r0, r0, #0x57
	bx lr
	arm_func_end Setting_Ascii2Hex
