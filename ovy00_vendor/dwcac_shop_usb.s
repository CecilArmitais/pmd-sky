	.include "asm/macros.inc"
	.include "include/dwcac_shop_usb.inc"

	.text

	arm_func_start DWCi_AC_CheckNintendoShopAP
DWCi_AC_CheckNintendoShopAP: ; 0x022D9FC4
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x18
	add r1, sp, #0
	bl decodeSSID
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
	arm_func_end DWCi_AC_CheckNintendoShopAP

	arm_func_start DWCi_AC_GetNintendoShopWepKey
DWCi_AC_GetNintendoShopWepKey: ; 0x022D9FFC
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x18
	mov r4, r1
	add r1, sp, #0
	bl decodeSSID
	add r0, sp, #0
	mov r1, r4
	bl makeShopWepKey
	add sp, sp, #0x18
	ldmia sp!, {r4, pc}
	arm_func_end DWCi_AC_GetNintendoShopWepKey

	arm_func_start DWCi_AC_GetPostalCode
DWCi_AC_GetPostalCode: ; 0x022DA024
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x18
	mov r4, r1
	add r1, sp, #0
	bl decodeSSID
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
	arm_func_end DWCi_AC_GetPostalCode

	arm_func_start DWCi_AC_CheckNintendoUsbAP
DWCi_AC_CheckNintendoUsbAP: ; 0x022DA070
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
	arm_func_end DWCi_AC_CheckNintendoUsbAP

	arm_func_start DWCi_AC_GetNintendoUSBWepKey
DWCi_AC_GetNintendoUSBWepKey: ; 0x022DA094
	ldr ip, _022DA0A0 ; =makeUsbWepKey
	add r0, r0, #0xc
	bx ip
	.align 2, 0
_022DA0A0: .word makeUsbWepKey
	arm_func_end DWCi_AC_GetNintendoUSBWepKey

	arm_func_start decodeSSID
decodeSSID: ; 0x022DA0A4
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
	bl db64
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
	arm_func_end decodeSSID

	arm_func_start makeShopWepKey
makeShopWepKey: ; 0x022DA1A8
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
	arm_func_end makeShopWepKey

	arm_func_start makeUsbWepKey
makeUsbWepKey: ; 0x022DA1F4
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
	arm_func_end makeUsbWepKey

	arm_func_start codetovalue
codetovalue: ; 0x022DA3A0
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
	arm_func_end codetovalue

	arm_func_start db64
db64: ; 0x022DA410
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
	bl codetovalue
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
	bl codetovalue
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
	arm_func_end db64

