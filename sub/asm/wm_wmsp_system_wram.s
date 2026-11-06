	.include "asm/macros.inc"
	.include "asm/include/wm_wmsp_system_wram.inc"

	.text

	arm_func_start WMSP_ReturnResult2Wm9
WMSP_ReturnResult2Wm9: ; 0x03807334
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, #0x100
	mov r5, #0xa
	mov r4, #0
	b _03807354
_0380734C:
	mov r0, r6
	bl sub_037FBA0C
_03807354:
	mov r0, r5
	mov r1, r7
	mov r2, r4
	bl PXI_SendWordByFifo
	cmp r0, #0
	blt _0380734C
	ldr r0, _0380737C ; =_027F8DA0
	bl OS_UnlockMutex
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_0380737C: .word _027F8DA0
	arm_func_end WMSP_ReturnResult2Wm9

	arm_func_start WMSP_GetBuffer4Callback2Wm9
WMSP_GetBuffer4Callback2Wm9: ; 0x03807380
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _038073C8 ; =_027F8DA0
	bl OS_LockMutex
	ldr r4, _038073CC ; =0x027FFF96
	mov r5, #0x100
	b _038073A0
_03807398:
	mov r0, r5
	bl sub_037FBA0C
_038073A0:
	ldrh r1, [r4]
	tst r1, #1
	bne _03807398
	ldr r0, _038073D0 ; =_027F8878
	orr r1, r1, #1
	strh r1, [r4]
	ldr r0, [r0, #0x54c]
	ldr r0, [r0, #8]
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_038073C8: .word _027F8DA0
_038073CC: .word 0x027FFF96
_038073D0: .word _027F8878
	arm_func_end WMSP_GetBuffer4Callback2Wm9

	arm_func_start WMSP_GetAllowedChannel
WMSP_GetAllowedChannel: ; 0x038073D4
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _038074DC ; =0x00001FFF
	and r0, r0, r1
	mov r0, r0, lsl #0x10
	movs r2, r0, lsr #0x10
	moveq r0, #0
	beq _038074D4
	mov r1, #0
	mov r0, #1
	b _03807408
_038073FC:
	tst r2, r0, lsl r1
	bne _03807410
	add r1, r1, #1
_03807408:
	cmp r1, #0x10
	blt _038073FC
_03807410:
	mov r0, #0xf
	mov r3, #1
	b _03807428
_0380741C:
	tst r2, r3, lsl r0
	bne _03807430
	sub r0, r0, #1
_03807428:
	cmp r0, #0
	bne _0380741C
_03807430:
	sub r6, r0, r1
	cmp r6, #5
	movlt r0, #1
	movlt r0, r0, lsl r1
	movlt r0, r0, lsl #0x10
	movlt r0, r0, lsr #0x10
	blt _038074D4
	add r3, r0, r1
	add r3, r3, r3, lsr #31
	mov r4, r3, asr #1
	mov r5, #0
	mov lr, #1
	b _03807488
_03807464:
	mov ip, r5, lsr #0x1f
	rsb r3, ip, r5, lsl #31
	add r3, ip, r3, ror #31
	mov r3, r3, lsl #1
	sub r3, r3, #1
	mla r4, r5, r3, r4
	tst r2, lr, lsl r4
	bne _03807490
	add r5, r5, #1
_03807488:
	cmp r5, r6
	blt _03807464
_03807490:
	sub r2, r0, r4
	cmp r2, #5
	subge r2, r4, r1
	cmpge r2, #5
	bge _038074BC
	mov r2, #1
	mov r0, r2, lsl r0
	orr r0, r0, r2, lsl r1
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	b _038074D4
_038074BC:
	mov r3, #1
	mov r2, r3, lsl r4
	orr r0, r2, r3, lsl r0
	orr r0, r0, r3, lsl r1
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
_038074D4:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_038074DC: .word 0x00001FFF
	arm_func_end WMSP_GetAllowedChannel
	.global _038074E0
_038074E0:
	.byte 0x08, 0x00, 0x09, 0x00, 0x0A, 0x00, 0x0B, 0x00
	.byte 0x03, 0x00, 0x04, 0x00, 0x05, 0x00, 0x06, 0x00, 0x00, 0x00, 0x00, 0x00
	.global _038074F4
_038074F4:
	.word OSi_IrqVBlank
	.word OS_IrqDummy
	.word OS_IrqDummy
	.word OSi_IrqTimer0
	.word OSi_IrqTimer1
	.word OSi_IrqTimer2
	.word OSi_IrqTimer3
	.word OS_IrqDummy
	.word OSi_IrqDma0
	.word OSi_IrqDma1
	.word OSi_IrqDma2
	.word OSi_IrqDma3
	.word OS_IrqDummy
	.word OS_IrqDummy
	.word OS_IrqDummy
	.word OS_IrqDummy
	.word OS_IrqDummy
	.word OS_IrqDummy
	.word OS_IrqDummy
	.word OS_IrqDummy
	.word OS_IrqDummy
	.word OS_IrqDummy
	.word OS_IrqDummy
	.word OS_IrqDummy
	.word OS_IrqDummy
	.global _03807558
_03807558:
	.byte 0xFF, 0xFF, 0xFF, 0xFF
	.global _0380755C
_0380755C:
	.byte 0x78, 0x56, 0x34, 0x12
	.global _03807560
_03807560:
	.byte 0x00, 0xFE, 0x7F, 0x02
	.global _03807564
_03807564:
	.byte 0xFF, 0xFF, 0xFF, 0xFF
	.byte 0x01, 0x00, 0x00, 0x00
	.global _0380756C
_0380756C:
	.byte 0x01, 0x00, 0x00, 0x00
	.global _03807570
_03807570:
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xAA
	.byte 0x08, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xCC, 0x08, 0x00, 0x01, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0xE3, 0x0C, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0xF0, 0xF0, 0x10, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3E, 0xF8
	.byte 0x14, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xFC, 0x0C, 0x00, 0x01, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xFF, 0x10, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0xC0, 0xFF, 0x14, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xFF
	.byte 0x20, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xFF, 0x00, 0xFF, 0x20, 0x00, 0x01, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0x20, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0xC3, 0x28, 0x00, 0x02, 0x00
	.global _03807600
_03807600:
	.byte 0x01, 0x00, 0x00, 0x00, 0xFF, 0xFF, 0xFF, 0xFF

	.bss
	.global _03807608
_03807608:
	.space 0x8
	.global _03807610
_03807610:
	.space 0x4
	.global _03807614
_03807614:
	.space 0x4
	.global _03807618
_03807618:
	.space 0x28
	.global _03807640
_03807640:
	.space 0x4
	.global _03807644
_03807644:
	.space 0x4
	.global _03807648
_03807648:
	.space 0x28
	.global _03807670
_03807670:
	.space 0xC
	.global _0380767C
_0380767C:
	.space 0x4
	.global _03807680
_03807680:
	.space 0x24
	.global OSi_ThreadInfo
OSi_ThreadInfo:
	.space 0x4
	.global _038076A8
_038076A8:
	.space 0xC
	.global _038076B4
_038076B4:
	.space 0xA4
	.global _03807758
_03807758:
	.space 0xA4
	.global _038077FC
_038077FC:
	.space 0x4
	.global _03807800
_03807800:
	.space 0x24
	.global _03807824
_03807824:
	.space 0x4
	.global _03807828
_03807828:
	.space 0x10
	.global _03807838
_03807838:
	.space 0xC
	.global _03807844
_03807844:
	.space 0x14
	.global _03807858
_03807858:
	.space 0x4
	.global _0380785C
_0380785C:
	.space 0x4
	.global _03807860
_03807860:
	.space 0x80
	.global _038078E0
_038078E0:
	.space 0x4
	.global _038078E4
_038078E4:
	.space 0x2C
	.global _03807910
_03807910:
	.space 0x4
	.global _03807914
_03807914:
	.space 0x10
	.global _03807924
_03807924:
	.space 0x10
	.global _03807934
_03807934:
	.space 0x4
	.global _03807938
_03807938:
	.space 0x20
	.global _03807958
_03807958:
	.space 0x20
	.global _03807978
_03807978:
	.space 0x2C
	.global _038079A4
_038079A4:
	.space 0x4A4
	.global _03807E48
_03807E48:
	.space 0x8
	.global _03807E50
_03807E50:
	.space 0xC
	.global _03807E5C
_03807E5C:
	.space 0x10
	.global _03807E6C
_03807E6C:
	.space 0x4
	.global SNDi_Work
SNDi_Work:
	.space 0x540
	.global _038083B0
_038083B0:
	.space 0x240
	.global _038085F0
_038085F0:
	.space 0x800
	.global _03808DF0
_03808DF0:
	.space 0x200
	.global _03808FF0
_03808FF0:
	.space 0x20
	.global _03809010
_03809010:
	.space 0x30
	.global _03809040
_03809040:
	.space 0x20
	.global _03809060
_03809060:
	.space 0x600
	.global _03809660
_03809660:
	.space 0x4
	.global _03809664
_03809664:
	.space 0x1C
	.global _03809680
_03809680:
	.space 0x240
	.global _038098C0
_038098C0:
	.space 0x10
	.global _038098D0
_038098D0:
	.space 0x4
	.global _038098D4
_038098D4:
	.space 0x8
	.global _038098DC
_038098DC:
	.space 0x2A4
	.global _03809B80
_03809B80:
	.space 0x20
	.global _03809BA0
_03809BA0:
	.space 0x40
	.global _03809BE0
_03809BE0:
	.space 0x4
	.global _03809BE4
_03809BE4:
	.space 0x180
	.global _03809D64
_03809D64:
	.space 0xC
	.global _03809D70
_03809D70:
	.space 0x4
	.global _03809D74
_03809D74:
	.space 0x2C
	.global _03809DA0
_03809DA0:
	.space 0xA8
	.global _03809E48
_03809E48:
	.space 0x4
	.global _03809E4C
_03809E4C:
	.space 0x2
	.global _03809E4E
_03809E4E:
	.space 0x2
	.global _03809E50
_03809E50:
	.space 0x4
	.global _03809E54
_03809E54:
	.space 0x2C
	.global _03809E80
_03809E80:
	.space 0x8
	.global _03809E88
_03809E88:
	.space 0x10
	.global _03809E98
_03809E98:
	.space 0xA4
	.global _03809F3C
_03809F3C:
	.space 0xBC0
	.global _0380AAFC
_0380AAFC:
	.space 0x700
	.global _0380B1FC
_0380B1FC:
	.space 0x3C
	.global _0380B238
_0380B238:
	.space 0x14
	.global _0380B24C
_0380B24C:
	.space 0x10
	.global _0380B25C
_0380B25C:
	.space 0x4
	.global _0380B260
_0380B260:
	.space 0x4
	.global _0380B264
_0380B264:
	.space 0x30
	.global _0380B294
_0380B294:
	.space 0x2C
	.global _0380B2C0
_0380B2C0:
	.space 0xA4
	.global _0380B364
_0380B364:
	.space 0xA4
	.global _0380B408
_0380B408:
	.space 0x2C
	.global _0380B434
_0380B434:
	.space 0x2C
	.global _0380B460
_0380B460:
	.space 0x28
