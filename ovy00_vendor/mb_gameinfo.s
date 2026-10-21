	.include "asm/macros.inc"
	.include "include/mb_gameinfo.inc"

	.text

	arm_func_start MBi_MakeGameInfo
MBi_MakeGameInfo: ; 0x022C5400
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	mov r1, r6
	mov r0, #0
	mov r2, #0x4c0
	bl MIi_CpuClear16
	mov r0, #0
	strb r0, [r6, #0x4b2]
	ldr r0, [r5, #0xc]
	mov r1, r6
	mov r2, #1
	bl MBi_ReadIconInfo
	cmp r0, #0
	moveq r7, #1
	ldr r0, [r5, #0x10]
	mov r1, r6
	mov r2, #0
	movne r7, #0
	bl MBi_ReadIconInfo
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	orrs r0, r7, r0
	beq _022C5480
	mov r3, #1
	mov r1, r6
	mov r0, #0
	mov r2, #0x220
	strb r3, [r6, #0x4b2]
	bl MIi_CpuClearFast
_022C5480:
	ldr r0, [r5, #0x14]
	cmp r4, #0
	str r0, [r6, #0x4b8]
	beq _022C54A0
	mov r0, r4
	add r1, r6, #0x220
	mov r2, #0x16
	bl MIi_CpuCopy16
_022C54A0:
	ldrb r0, [r5, #0x18]
	strb r0, [r6, #0x236]
	ldr r0, [r5, #4]
	bl mystrlen
	mov r2, r0, lsl #0x11
	ldr r0, [r5, #4]
	add r1, r6, #0x238
	mov r2, r2, lsr #0x10
	bl MIi_CpuCopy16
	ldr r0, [r5, #8]
	add r1, r6, #0x298
	mov r2, #0xc0
	bl MIi_CpuCopy16
	mov r1, #1
	strb r1, [r6, #0x358]
	add r0, r6, #0x300
	strh r1, [r0, #0x5a]
	add r0, r6, #0x400
	strh r1, [r0, #0xb0]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end MBi_MakeGameInfo

	arm_func_start MBi_ReadIconInfo
MBi_ReadIconInfo: ; 0x022C54F0
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x48
	cmp r2, #0
	movne r4, #0x200
	moveq r4, #0x20
	mov r6, r0
	mov r5, r1
	cmp r2, #0
	addne r5, r5, #0x20
	cmp r6, #0
	addeq sp, sp, #0x48
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	add r0, sp, #0
	bl FS_InitFile
	add r0, sp, #0
	mov r1, r6
	bl FS_OpenFile
	cmp r0, #0
	addeq sp, sp, #0x48
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r1, [sp, #0x28]
	ldr r0, [sp, #0x24]
	sub r0, r1, r0
	cmp r4, r0
	add r0, sp, #0
	beq _022C5570
	bl FS_CloseFile
	add sp, sp, #0x48
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022C5570:
	mov r1, r5
	mov r2, r4
	bl FS_ReadFile
	add r0, sp, #0
	bl FS_CloseFile
	mov r0, #1
	add sp, sp, #0x48
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end MBi_ReadIconInfo

	arm_func_start MB_UpdateGameInfoMember
MB_UpdateGameInfoMember: ; 0x022C5590
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r0
	mov r5, r2
	add r4, r6, #0x5e
	mov r0, r1
	add r1, r4, #0x300
	ldr r2, _022C55FC ; =0x0000014A
	mov r4, r3
	mov r7, #1
	bl MIi_CpuCopy16
	mov r2, #0
	mov r1, #2
_022C55C0:
	tst r5, r1, lsl r2
	addne r0, r7, #1
	add r2, r2, #1
	andne r7, r0, #0xff
	cmp r2, #0xf
	blt _022C55C0
	strb r7, [r6, #0x358]
	orr r1, r5, #1
	add r0, r6, #0x300
	strh r1, [r0, #0x5a]
	strh r4, [r0, #0x5c]
	ldrb r0, [r6, #0x4b4]
	add r0, r0, #1
	strb r0, [r6, #0x4b4]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C55FC: .word 0x0000014A
	arm_func_end MB_UpdateGameInfoMember

	arm_func_start mystrlen
mystrlen: ; 0x022C5600
	ldrh r1, [r0], #2
	mov r2, #0
	cmp r1, #0
	beq _022C5620
_022C5610:
	ldrh r1, [r0], #2
	add r2, r2, #1
	cmp r1, #0
	bne _022C5610
_022C5620:
	mov r0, r2
	bx lr
	arm_func_end mystrlen

	arm_func_start MB_AddGameInfo
MB_AddGameInfo: ; 0x022C5628
	ldr r1, _022C5668 ; =ov00_0231F580
	ldr r2, [r1, #0x18]
	cmp r2, #0
	streq r0, [r1, #0x18]
	beq _022C565C
	ldr r1, [r2, #0x4bc]
	cmp r1, #0
	beq _022C5658
_022C5648:
	mov r2, r1
	ldr r1, [r1, #0x4bc]
	cmp r1, #0
	bne _022C5648
_022C5658:
	str r0, [r2, #0x4bc]
_022C565C:
	mov r1, #0
	str r1, [r0, #0x4bc]
	bx lr
	.align 2, 0
_022C5668: .word ov00_0231F580
	arm_func_end MB_AddGameInfo

	arm_func_start MB_InitSendGameInfoStatus
MB_InitSendGameInfoStatus: ; 0x022C566C
	ldr r0, _022C5690 ; =ov00_0231F580
	mov r2, #0
	str r2, [r0, #0x18]
	str r2, [r0, #0x1c]
	mov r1, #1
	strb r1, [r0, #0x24]
	ldr ip, _022C5694 ; =MBi_ClearSendStatus
	str r2, [r0, #0x14]
	bx ip
	.align 2, 0
_022C5690: .word ov00_0231F580
_022C5694: .word MBi_ClearSendStatus
	arm_func_end MB_InitSendGameInfoStatus

	arm_func_start MBi_ClearSendStatus
MBi_ClearSendStatus: ; 0x022C5698
	ldr r0, _022C56B8 ; =ov00_0231F580
	mov r1, #0
	strb r1, [r0, #0x25]
	strb r1, [r0, #0x26]
	strb r1, [r0, #0x27]
	strb r1, [r0, #0x28]
	strb r1, [r0, #0x29]
	bx lr
	.align 2, 0
_022C56B8: .word ov00_0231F580
	arm_func_end MBi_ClearSendStatus

	arm_func_start MB_SendGameInfoBeacon
MB_SendGameInfoBeacon: ; 0x022C56BC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r4, _022C5744 ; =ov00_0231F580
	mov r7, r0
	mov r6, r1
	mov r5, r2
_022C56D0:
	ldrb r0, [r4, #0x24]
	cmp r0, #6
	addls pc, pc, r0, lsl #2
	b _022C56D0
_022C56E0: ; jump table
	b _022C56FC ; case 0
	b _022C56FC ; case 1
	b _022C570C ; case 2
	b _022C5714 ; case 3
	b _022C5728 ; case 4
	b _022C5730 ; case 5
	b _022C56D0 ; case 6
_022C56FC:
	bl MBi_ReadyBeaconSendStatus
	cmp r0, #0
	bne _022C56D0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022C570C:
	bl MBi_InitSendFixedBeacon
	b _022C56D0
_022C5714:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl MBi_SendFixedBeacon
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022C5728:
	bl MBi_InitSendVolatBeacon
	b _022C56D0
_022C5730:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	bl MBi_SendVolatBeacon
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C5744: .word ov00_0231F580
	arm_func_end MB_SendGameInfoBeacon

	arm_func_start MBi_ReadyBeaconSendStatus
MBi_ReadyBeaconSendStatus: ; 0x022C5748
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r0, _022C57E0 ; =ov00_0231F580
	ldr r1, [r0, #0x18]
	cmp r1, #0
	bne _022C5798
	bl MBi_GetGgid
	mov r4, r0
	bl MBi_GetTgid
	str r0, [sp]
	mov ip, #8
	ldr r1, _022C57E4 ; =ov00_0231F5C0
	mov r3, r4
	mov r0, #0
	mov r2, #0x70
	str ip, [sp, #4]
	bl WM_SetGameInfo
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, pc}
_022C5798:
	ldr r0, [r0, #0x1c]
	cmp r0, #0
	ldrne r1, [r0, #0x4bc]
	cmpne r1, #0
	ldreq r0, _022C57E0 ; =ov00_0231F580
	ldreq r1, [r0, #0x18]
	ldr r0, _022C57E0 ; =ov00_0231F580
	str r1, [r0, #0x1c]
	bl MBi_ClearSendStatus
	ldr r1, _022C57E0 ; =ov00_0231F580
	mov r2, #2
	ldr r3, [r1, #0x1c]
	mov r0, #1
	ldrb r3, [r3, #0x4b4]
	strb r3, [r1, #0x26]
	strb r2, [r1, #0x24]
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_022C57E0: .word ov00_0231F580
_022C57E4: .word ov00_0231F5C0
	arm_func_end MBi_ReadyBeaconSendStatus

	arm_func_start MBi_InitSendFixedBeacon
MBi_InitSendFixedBeacon: ; 0x022C57E8
	ldr r0, _022C5838 ; =ov00_0231F580
	ldrb r1, [r0, #0x24]
	cmp r1, #2
	bxne lr
	ldr r2, [r0, #0x1c]
	ldrb r1, [r2, #0x4b2]
	cmp r1, #0
	bne _022C5818
	mov r1, #9
	strb r1, [r0, #0x28]
	str r2, [r0, #0x20]
	b _022C5828
_022C5818:
	mov r1, #4
	strb r1, [r0, #0x28]
	add r1, r2, #0x220
	str r1, [r0, #0x20]
_022C5828:
	ldr r0, _022C5838 ; =ov00_0231F580
	mov r1, #3
	strb r1, [r0, #0x24]
	bx lr
	.align 2, 0
_022C5838: .word ov00_0231F580
	arm_func_end MBi_InitSendFixedBeacon

	arm_func_start MBi_SendFixedBeacon
MBi_SendFixedBeacon: ; 0x022C583C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r3, _022C5990 ; =ov00_0231F580
	mov r6, r0
	ldr r4, [r3, #0x1c]
	ldr r0, [r3, #0x20]
	add ip, r4, #0x358
	add r7, r0, #0x62
	cmp r7, ip
	movls r0, #0x62
	mov r5, r1
	mov r4, r2
	strlsb r0, [r3, #0x4c]
	bls _022C5894
	sub r7, ip, r0
	and r1, r7, #0xff
	ldr r0, _022C5994 ; =ov00_0231F5CE
	rsb r2, r1, #0x62
	add r1, r0, r1
	mov r0, #0
	strb r7, [r3, #0x4c]
	bl MIi_CpuClear16
_022C5894:
	ldr r0, _022C5990 ; =ov00_0231F580
	ldr r1, _022C5994 ; =ov00_0231F5CE
	ldrb r2, [r0, #0x4c]
	ldr r0, [r0, #0x20]
	bl MIi_CpuCopy16
	ldr r2, _022C5990 ; =ov00_0231F580
	ldr r0, _022C5998 ; =ov00_0231F5C8
	ldrb r7, [r2, #0x27]
	mov r3, #0
	mov r1, #0x68
	strb r7, [r2, #0x4a]
	ldrb r7, [r2, #0x28]
	strb r7, [r2, #0x4b]
	ldr r7, [r2, #0x1c]
	ldrb lr, [r2, #0x44]
	ldrb ip, [r7, #0x4b2]
	bic lr, lr, #3
	and ip, ip, #3
	orr ip, lr, ip
	strb ip, [r2, #0x44]
	ldrb ip, [r7, #0x4b3]
	strb ip, [r2, #0x45]
	ldrb ip, [r2, #0x26]
	strb ip, [r2, #0x46]
	ldr ip, [r7, #0x4b8]
	str ip, [r2, #0x40]
	ldrb lr, [r2, #0x44]
	ldrb ip, [r7, #0x4b5]
	bic lr, lr, #0xfc
	mov ip, ip, lsl #0x1a
	orr ip, lr, ip, lsr #24
	strb ip, [r2, #0x44]
	ldrb lr, [r2, #0x29]
	add ip, lr, #1
	strb ip, [r2, #0x29]
	strb lr, [r2, #0x47]
	strh r3, [r2, #0x48]
	bl MBi_calc_cksum
	ldr r1, _022C5990 ; =ov00_0231F580
	strh r0, [r1, #0x48]
	ldrb r0, [r1, #0x27]
	add r2, r0, #1
	strb r2, [r1, #0x27]
	ldrb r0, [r1, #0x28]
	and r2, r2, #0xff
	cmp r2, r0
	movhs r0, #4
	strhsb r0, [r1, #0x24]
	bhs _022C5964
	ldr r0, [r1, #0x20]
	add r0, r0, #0x62
	str r0, [r1, #0x20]
_022C5964:
	orr r0, r4, #3
	ldr r1, _022C599C ; =ov00_0231F5C0
	mov r3, r6
	str r5, [sp]
	and r4, r0, #0xff
	mov r0, #0
	mov r2, #0x70
	str r4, [sp, #4]
	bl WM_SetGameInfo
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C5990: .word ov00_0231F580
_022C5994: .word ov00_0231F5CE
_022C5998: .word ov00_0231F5C8
_022C599C: .word ov00_0231F5C0
	arm_func_end MBi_SendFixedBeacon

	arm_func_start MBi_InitSendVolatBeacon
MBi_InitSendVolatBeacon: ; 0x022C59A0
	ldr r1, _022C59CC ; =ov00_0231F580
	mov r3, #1
	ldr r0, [r1, #0x1c]
	mov r2, #5
	add r0, r0, #0x400
	strh r3, [r0, #0xb0]
	ldr r0, [r1, #0x1c]
	ldrb r0, [r0, #0x4b4]
	strb r0, [r1, #0x26]
	strb r2, [r1, #0x24]
	bx lr
	.align 2, 0
_022C59CC: .word ov00_0231F580
	arm_func_end MBi_InitSendVolatBeacon

	arm_func_start MBi_SendVolatBeacon
MBi_SendVolatBeacon: ; 0x022C59D0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	ldr r3, _022C5C28 ; =ov00_0231F580
	str r0, [sp, #8]
	ldr r0, [r3, #0x1c]
	ldrb r3, [r3, #0x26]
	ldrb r0, [r0, #0x4b4]
	str r1, [sp, #0xc]
	str r2, [sp, #0x10]
	cmp r3, r0
	beq _022C5A00
	bl MBi_InitSendVolatBeacon
_022C5A00:
	ldr r2, _022C5C28 ; =ov00_0231F580
	ldrb r0, [r2, #0x44]
	bic r0, r0, #3
	orr r0, r0, #2
	strb r0, [r2, #0x44]
	ldr r0, [r2, #0x1c]
	ldrb r3, [r0, #0x4b3]
	add r1, r0, #0x300
	strb r3, [r2, #0x45]
	ldrb r3, [r2, #0x26]
	strb r3, [r2, #0x46]
	ldr r3, [r0, #0x4b8]
	str r3, [r2, #0x40]
	ldrb r4, [r2, #0x44]
	ldrb r3, [r0, #0x4b5]
	bic r4, r4, #0xfc
	mov r3, r3, lsl #0x1a
	orr r3, r4, r3, lsr #24
	strb r3, [r2, #0x44]
	ldrb r4, [r2, #0x29]
	add r3, r4, #1
	strb r3, [r2, #0x29]
	strb r4, [r2, #0x47]
	ldrb r3, [r0, #0x358]
	strb r3, [r2, #0x4a]
	ldrh r3, [r1, #0x5a]
	strh r3, [r2, #0x4c]
	ldrh r1, [r1, #0x5c]
	strh r1, [r2, #0x4e]
	ldr r1, [r2, #0x10]
	cmp r1, #0
	bne _022C5A94
	ldr r1, [r2, #0x14]
	cmp r1, #0
	beq _022C5A94
	ldr r0, [r0, #0x4b8]
	blx r1
_022C5A94:
	ldr r0, _022C5C28 ; =ov00_0231F580
	mov sb, #0
	ldr r1, _022C5C2C ; =ov00_0231F628
	ldr r2, [r0, #0x1c]
	b _022C5AB8
_022C5AA8:
	add r0, r2, sb
	ldrb r0, [r0, #0x4a8]
	strb r0, [r1, sb]
	add sb, sb, #1
_022C5AB8:
	cmp sb, #8
	blt _022C5AA8
	ldr r1, _022C5C30 ; =ov00_0231F5D0
	mov r0, #0
	mov r2, #0x58
	bl MIi_CpuClear16
	ldr r5, _022C5C28 ; =ov00_0231F580
	mov sl, #0
	ldr r1, [r5, #0x1c]
	mov r6, #2
	add r0, r1, #0x400
	add r1, r1, #0x300
	ldrh r2, [r0, #0xb0]
	ldrh r0, [r1, #0x5a]
	mov sb, sl
	ldr r7, _022C5C30 ; =ov00_0231F5D0
	eor r0, r2, r0
	mov r4, r0, lsl #0x10
	mov r8, r6
	mov fp, #0x16
	b _022C5B5C
_022C5B0C:
	mov r0, r8, lsl sb
	tst r0, r4, lsr #16
	beq _022C5B58
	ldr r0, [r5, #0x1c]
	mla r1, sl, fp, r7
	add r0, r0, #0x5e
	add r2, r0, #0x300
	mov r0, #0x16
	mla r0, sb, r0, r2
	mov r2, #0x16
	bl MIi_CpuCopy16
	ldr r0, [r5, #0x1c]
	add sl, sl, #1
	add r0, r0, #0x400
	ldrh r1, [r0, #0xb0]
	cmp sl, #4
	orr r1, r1, r6, lsl sb
	strh r1, [r0, #0xb0]
	beq _022C5B64
_022C5B58:
	add sb, sb, #1
_022C5B5C:
	cmp sb, #0xf
	blt _022C5B0C
_022C5B64:
	cmp sl, #4
	bhs _022C5B84
	mov r0, #0x16
	mul r1, sl, r0
	ldr r2, _022C5C30 ; =ov00_0231F5D0
	ldrb r0, [r2, r1]
	bic r0, r0, #0xf0
	strb r0, [r2, r1]
_022C5B84:
	ldr r2, _022C5C28 ; =ov00_0231F580
	mov r3, #0
	ldr r0, _022C5C34 ; =ov00_0231F5C8
	mov r1, #0x68
	strh r3, [r2, #0x48]
	bl MBi_calc_cksum
	ldr r2, _022C5C28 ; =ov00_0231F580
	strh r0, [r2, #0x48]
	ldr r1, [r2, #0x1c]
	add r0, r1, #0x400
	add r1, r1, #0x300
	ldrh r3, [r0, #0xb0]
	ldrh r0, [r1, #0x5a]
	ldr r1, _022C5C38 ; =ov00_0231F5C0
	cmp r3, r0
	moveq r0, #1
	streqb r0, [r2, #0x24]
	ldr r0, [sp, #0x10]
	ldr r3, [sp, #8]
	orr r2, r0, #3
	ldr r0, [sp, #0xc]
	and r4, r2, #0xff
	str r0, [sp]
	mov r0, #0
	mov r2, #0x70
	str r4, [sp, #4]
	bl WM_SetGameInfo
	ldr r0, _022C5C28 ; =ov00_0231F580
	ldr r1, [r0, #0x10]
	cmp r1, #1
	addne sp, sp, #0x14
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r0, #0x14]
	cmp r1, #0
	addeq sp, sp, #0x14
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r0, #0x1c]
	ldr r0, [r0, #0x4b8]
	blx r1
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022C5C28: .word ov00_0231F580
_022C5C2C: .word ov00_0231F628
_022C5C30: .word ov00_0231F5D0
_022C5C34: .word ov00_0231F5C8
_022C5C38: .word ov00_0231F5C0
	arm_func_end MBi_SendVolatBeacon

