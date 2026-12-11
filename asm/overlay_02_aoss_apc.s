	.include "asm/macros.inc"
	.include "overlay_02_aoss_apc.inc"

	.text
	thumb_local_func_start APCi_Notify
APCi_Notify: ; 0x02330598
	push {r3, lr}
	cmp r0, #0
	bne _023305A0
	b _02330848
_023305A0:
	mov r1, #0
	ldrsh r2, [r0, r1]
	cmp r2, #7
	bls _023305AA
	b _0233083A
_023305AA:
	add r2, r2, r2
	add r2, pc
	ldrh r2, [r2, #6]
	lsl r2, r2, #0x10
	asr r2, r2, #0x10
	add pc, r2
_023305B6: ; jump table
	.hword _0233083A - _023305B6 - 2 ; case 0
	.hword _023305C6 - _023305B6 - 2 ; case 1
	.hword _023307EE - _023305B6 - 2 ; case 2
	.hword _02330646 - _023305B6 - 2 ; case 3
	.hword _023306AA - _023305B6 - 2 ; case 4
	.hword _02330678 - _023305B6 - 2 ; case 5
	.hword _0233074A - _023305B6 - 2 ; case 6
	.hword _02330826 - _023305B6 - 2 ; case 7
_023305C6:
	mov r2, #2
	ldrsh r0, [r0, r2]
	cmp r0, #0
	bne _02330632
	ldr r2, _0233084C ; =apci_WCMBuffer
	ldr r0, [r2, #0x18]
	cmp r0, #4
	bne _023305E6
	mov r0, #3
	str r0, [r2, #0x18]
	ldr r2, [r2, #0x1c]
	cmp r2, #0
	beq _0233063E
	mov r0, #6
	blx r2
	pop {r3, pc}
_023305E6:
	cmp r0, #6
	bne _0233060C
	ldr r0, [r2, #0x10]
	ldr r1, [r2, #0x14]
	ldr r2, [r2, #4]
	blx WCM_SearchAsync
	cmp r0, #3
	beq _0233063E
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r1, #3
	str r1, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _0233063E
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_0233060C:
	cmp r0, #8
	bne _0233063E
	ldr r0, [r2, #0x20]
	ldr r1, [r2, #0x24]
	ldr r2, [r2, #0xc]
	blx WCM_ConnectAsync
	cmp r0, #3
	beq _0233063E
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r1, #3
	str r1, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _0233063E
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_02330632:
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r3, #1
	str r3, [r0, #0x18]
	ldr r3, [r0, #0x1c]
	cmp r3, #0
	bne _02330640
_0233063E:
	b _02330848
_02330640:
	add r0, r2, #0
	blx r3
	pop {r3, pc}
_02330646:
	mov r2, #2
	ldrsh r0, [r0, r2]
	cmp r0, #0
	bne _02330666
	ldr r0, _0233084C ; =apci_WCMBuffer
	ldr r2, [r0, #0x18]
	cmp r2, #6
	bne _02330742
	mov r2, #5
	str r2, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _02330742
	mov r0, #8
	blx r2
	pop {r3, pc}
_02330666:
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r2, #3
	str r2, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _02330742
	mov r0, #9
	blx r2
	pop {r3, pc}
_02330678:
	mov r2, #2
	ldrsh r0, [r0, r2]
	cmp r0, #0
	bne _02330698
	ldr r0, _0233084C ; =apci_WCMBuffer
	ldr r2, [r0, #0x18]
	cmp r2, #8
	bne _02330742
	mov r2, #7
	str r2, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _02330742
	mov r0, #0xc
	blx r2
	pop {r3, pc}
_02330698:
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r2, #3
	str r2, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _02330742
	mov r0, #0xd
	blx r2
	pop {r3, pc}
_023306AA:
	mov r2, #2
	ldrsh r0, [r0, r2]
	cmp r0, #0
	bne _02330736
	ldr r2, _0233084C ; =apci_WCMBuffer
	ldr r0, [r2, #0x18]
	cmp r0, #4
	bne _023306CA
	mov r0, #3
	str r0, [r2, #0x18]
	ldr r2, [r2, #0x1c]
	cmp r2, #0
	beq _02330742
	mov r0, #0xa
	blx r2
	pop {r3, pc}
_023306CA:
	cmp r0, #6
	bne _023306F0
	ldr r0, [r2, #0x10]
	ldr r1, [r2, #0x14]
	ldr r2, [r2, #4]
	blx WCM_SearchAsync
	cmp r0, #3
	beq _02330742
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r1, #3
	str r1, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _02330742
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_023306F0:
	cmp r0, #2
	bne _02330710
	blx WCM_CleanupAsync
	cmp r0, #3
	beq _02330742
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r1, #3
	str r1, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _02330742
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_02330710:
	cmp r0, #8
	bne _02330742
	ldr r0, [r2, #0x20]
	ldr r1, [r2, #0x24]
	ldr r2, [r2, #0xc]
	blx WCM_ConnectAsync
	cmp r0, #3
	beq _02330742
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r1, #3
	str r1, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _02330742
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_02330736:
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r2, #3
	str r2, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	bne _02330744
_02330742:
	b _02330848
_02330744:
	mov r0, #0xb
	blx r2
	pop {r3, pc}
_0233074A:
	mov r2, #2
	ldrsh r0, [r0, r2]
	cmp r0, #0
	bne _023307DC
	ldr r2, _0233084C ; =apci_WCMBuffer
	ldr r0, [r2, #0x18]
	cmp r0, #4
	bne _0233076A
	mov r0, #3
	str r0, [r2, #0x18]
	ldr r2, [r2, #0x1c]
	cmp r2, #0
	beq _02330848
	mov r0, #0xe
	blx r2
	pop {r3, pc}
_0233076A:
	cmp r0, #6
	bne _02330790
	ldr r0, [r2, #0x10]
	ldr r1, [r2, #0x14]
	ldr r2, [r2, #4]
	blx WCM_SearchAsync
	cmp r0, #3
	beq _02330848
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r1, #3
	str r1, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _02330848
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_02330790:
	cmp r0, #2
	bne _023307B0
	blx WCM_CleanupAsync
	cmp r0, #3
	beq _02330848
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r1, #3
	str r1, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _02330848
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_023307B0:
	cmp r0, #8
	bne _023307D6
	ldr r0, [r2, #0x20]
	ldr r1, [r2, #0x24]
	ldr r2, [r2, #0xc]
	blx WCM_ConnectAsync
	cmp r0, #3
	beq _02330848
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r1, #3
	str r1, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _02330848
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_023307D6:
	mov r0, #3
	str r0, [r2, #0x18]
	pop {r3, pc}
_023307DC:
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r2, #3
	str r2, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _02330848
	mov r0, #0xf
	blx r2
	pop {r3, pc}
_023307EE:
	mov r2, #2
	ldrsh r0, [r0, r2]
	cmp r0, #0
	bne _02330814
	ldr r0, _0233084C ; =apci_WCMBuffer
	ldr r0, [r0, #0x18]
	cmp r0, #2
	bne _02330848
	blx WCM_Finish
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r1, #0
	str r1, [r0, #0x18]
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _02330848
	mov r0, #0x14
	blx r2
	pop {r3, pc}
_02330814:
	ldr r0, _0233084C ; =apci_WCMBuffer
	mov r3, #3
	str r3, [r0, #0x18]
	ldr r3, [r0, #0x1c]
	cmp r3, #0
	beq _02330848
	add r0, r2, #0
	blx r3
	pop {r3, pc}
_02330826:
	ldr r0, _0233084C ; =apci_WCMBuffer
	ldr r2, [r0, #0x18]
	cmp r2, #5
	bne _02330848
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _02330848
	mov r0, #5
	blx r2
	pop {r3, pc}
_0233083A:
	ldr r0, _0233084C ; =apci_WCMBuffer
	ldr r2, [r0, #0x1c]
	cmp r2, #0
	beq _02330848
	mov r0, #1
	mov r1, #0
	blx r2
_02330848:
	pop {r3, pc}
	nop
_0233084C: .word apci_WCMBuffer
	thumb_func_end APCi_Notify

	thumb_local_func_start APCi_MoveIdleState
APCi_MoveIdleState: ; 0x02330850
	push {r3, lr}
	ldr r1, _023308B0 ; =apci_WCMBuffer
	ldr r0, [r1, #0x18]
	cmp r0, #8
	bhi _023308A6
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_02330866: ; jump table
	.hword _023308A6 - _02330866 - 2 ; case 0
	.hword _02330896 - _02330866 - 2 ; case 1
	.hword _023308A6 - _02330866 - 2 ; case 2
	.hword _023308A6 - _02330866 - 2 ; case 3
	.hword _023308A6 - _02330866 - 2 ; case 4
	.hword _02330878 - _02330866 - 2 ; case 5
	.hword _023308A6 - _02330866 - 2 ; case 6
	.hword _0233088A - _02330866 - 2 ; case 7
	.hword _023308A6 - _02330866 - 2 ; case 8
_02330878:
	mov r0, #0
	add r1, r0, #0
	add r2, r0, #0
	blx WCM_SearchAsync
	cmp r0, #3
	beq _023308AA
	mov r0, #0
	pop {r3, pc}
_0233088A:
	blx WCM_DisconnectAsync
	cmp r0, #3
	beq _023308AA
	mov r0, #0
	pop {r3, pc}
_02330896:
	ldr r0, [r1, #8]
	ldr r1, _023308B4 ; =ov02_02330599
	blx WCM_StartupAsync
	cmp r0, #3
	beq _023308AA
	mov r0, #0
	pop {r3, pc}
_023308A6:
	mov r0, #0
	pop {r3, pc}
_023308AA:
	mov r0, #1
	pop {r3, pc}
	nop
_023308B0: .word apci_WCMBuffer
_023308B4: .word APCi_Notify
	thumb_func_end APCi_MoveIdleState

	thumb_func_start APC_GetAPList
APC_GetAPList: ; 0x023308B8
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	mov r0, #1
	add r7, r1, #0
	blx WCM_LockApList
	blx WCM_CountApList
	add r6, r0, #0
	cmp r6, #0
	ble _023308F0
	mov r4, #0
	cmp r6, #0
	ble _023308F0
_023308D4:
	cmp r4, r7
	bge _023308F0
	lsl r0, r4, #0x10
	lsr r0, r0, #0x10
	blx WCM_PointApList
	add r1, r5, #0
	mov r2, #0xc0
	bl MIi_CpuCopy32
	add r4, r4, #1
	add r5, #0xc0
	cmp r4, r6
	blt _023308D4
_023308F0:
	mov r0, #0
	blx WCM_LockApList
	add r0, r6, #0
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
	thumb_func_end APC_GetAPList

	thumb_func_start APC_SearchStart
APC_SearchStart: ; 0x023308FC
	push {r3, r4, r5, r6, r7, lr}
	str r3, [sp]
	add r5, r0, #0
	add r4, r1, #0
	add r6, r2, #0
	bl OS_DisableInterrupts
	add r7, r0, #0
	ldr r1, _023309D8 ; =apci_WCMBuffer
	ldr r0, [sp]
	cmp r5, #0
	str r0, [r1, #4]
	beq _02330930
	ldr r2, _023309DC ; =apci_bssid_buf
	mov r1, #0
_0233091A:
	ldrb r0, [r5]
	add r1, r1, #1
	add r5, r5, #1
	strb r0, [r2]
	add r2, r2, #1
	cmp r1, #6
	blt _0233091A
	ldr r1, _023309DC ; =apci_bssid_buf
	ldr r0, _023309D8 ; =apci_WCMBuffer
	str r1, [r0, #0x10]
	b _02330940
_02330930:
	ldr r0, _023309DC ; =apci_bssid_buf
	mov r1, #0xff
	mov r2, #6
	bl MI_CpuFill8
	ldr r1, _023309E0 ; =WCM_Bssid_Any
	ldr r0, _023309D8 ; =apci_WCMBuffer
	str r1, [r0, #0x10]
_02330940:
	cmp r4, #0
	beq _0233097E
	cmp r6, #0
	ble _0233097E
	cmp r6, #0x20
	bgt _0233097E
	mov r0, #0
	cmp r6, #0
	ble _02330962
	ldr r2, _023309E4 ; =apci_essid_buf
_02330954:
	ldrb r1, [r4]
	add r0, r0, #1
	add r4, r4, #1
	strb r1, [r2]
	add r2, r2, #1
	cmp r0, r6
	blt _02330954
_02330962:
	cmp r0, #0x20
	bge _02330976
	ldr r1, _023309E4 ; =apci_essid_buf
	add r2, r1, r0
	mov r1, #0
_0233096C:
	add r0, r0, #1
	strb r1, [r2]
	add r2, r2, #1
	cmp r0, #0x20
	blt _0233096C
_02330976:
	ldr r1, _023309E4 ; =apci_essid_buf
	ldr r0, _023309D8 ; =apci_WCMBuffer
	str r1, [r0, #0x14]
	b _0233098E
_0233097E:
	ldr r0, _023309E4 ; =apci_essid_buf
	mov r1, #0xff
	mov r2, #0x20
	bl MI_CpuFill8
	ldr r1, _023309E8 ; =WCM_Essid_Any
	ldr r0, _023309D8 ; =apci_WCMBuffer
	str r1, [r0, #0x14]
_0233098E:
	ldr r2, _023309D8 ; =apci_WCMBuffer
	ldr r0, [r2, #0x18]
	cmp r0, #3
	bne _023309B4
	ldr r0, [r2, #0x10]
	ldr r1, [r2, #0x14]
	ldr r2, [r2, #4]
	blx WCM_SearchAsync
	cmp r0, #3
	bne _023309CC
	ldr r0, _023309D8 ; =apci_WCMBuffer
	mov r1, #6
	str r1, [r0, #0x18]
	add r0, r7, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
_023309B4:
	bl APCi_MoveIdleState
	cmp r0, #1
	bne _023309CC
	ldr r0, _023309D8 ; =apci_WCMBuffer
	mov r1, #6
	str r1, [r0, #0x18]
	add r0, r7, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
_023309CC:
	add r0, r7, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
	nop
_023309D8: .word apci_WCMBuffer
_023309DC: .word apci_bssid_buf
_023309E0: .word WCM_Bssid_Any
_023309E4: .word apci_essid_buf
_023309E8: .word WCM_Essid_Any
	thumb_func_end APC_SearchStart

	thumb_func_start APC_SearchEnd
APC_SearchEnd: ; 0x023309EC
	push {r4, lr}
	bl OS_DisableInterrupts
	add r4, r0, #0
	ldr r0, _02330A24 ; =apci_WCMBuffer
	ldr r0, [r0, #0x18]
	cmp r0, #5
	bne _02330A1A
	mov r0, #0
	add r1, r0, #0
	add r2, r0, #0
	blx WCM_SearchAsync
	cmp r0, #3
	bne _02330A1A
	ldr r0, _02330A24 ; =apci_WCMBuffer
	mov r1, #4
	str r1, [r0, #0x18]
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r4, pc}
_02330A1A:
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r4, pc}
	.align 2, 0
_02330A24: .word apci_WCMBuffer
	thumb_func_end APC_SearchEnd

	thumb_func_start APC_Disconnect
APC_Disconnect: ; 0x02330A28
	push {r4, lr}
	bl OS_DisableInterrupts
	add r4, r0, #0
	ldr r0, _02330A5C ; =apci_WCMBuffer
	ldr r0, [r0, #0x18]
	cmp r0, #7
	bne _02330A50
	blx WCM_DisconnectAsync
	cmp r0, #3
	bne _02330A50
	ldr r0, _02330A5C ; =apci_WCMBuffer
	mov r1, #4
	str r1, [r0, #0x18]
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r4, pc}
_02330A50:
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r4, pc}
	nop
_02330A5C: .word apci_WCMBuffer
	thumb_func_end APC_Disconnect

	thumb_func_start APC_End
APC_End: ; 0x02330A60
	push {r4, lr}
	bl OS_DisableInterrupts
	add r4, r0, #0
	ldr r0, _02330AB4 ; =apci_WCMBuffer
	ldr r0, [r0, #0x18]
	cmp r0, #3
	bne _02330A92
	blx WCM_CleanupAsync
	cmp r0, #3
	beq _02330A82
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r4, pc}
_02330A82:
	ldr r0, _02330AB4 ; =apci_WCMBuffer
	mov r1, #2
	str r1, [r0, #0x18]
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r4, pc}
_02330A92:
	bl APCi_MoveIdleState
	cmp r0, #1
	bne _02330AAA
	ldr r0, _02330AB4 ; =apci_WCMBuffer
	mov r1, #2
	str r1, [r0, #0x18]
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r4, pc}
_02330AAA:
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r4, pc}
	.align 2, 0
_02330AB4: .word apci_WCMBuffer
	thumb_func_end APC_End

	thumb_func_start APC_Connect
APC_Connect: ; 0x02330AB8
	push {r3, r4, r5, r6, r7, lr}
	add r7, r0, #0
	add r5, r1, #0
	add r6, r2, #0
	bl OS_DisableInterrupts
	ldr r1, _02330B38 ; =apci_WCMBuffer
	add r4, r0, #0
	str r6, [r1, #0xc]
	cmp r5, #0
	beq _02330ADA
	ldr r1, [r1, #0x24]
	add r0, r5, #0
	mov r2, #0x50
	bl MI_CpuCopy8
	b _02330AE4
_02330ADA:
	ldr r0, [r1, #0x24]
	mov r1, #0
	mov r2, #0x50
	bl MI_CpuFill8
_02330AE4:
	ldr r1, _02330B38 ; =apci_WCMBuffer
	add r0, r7, #0
	ldr r1, [r1, #0x20]
	mov r2, #0xc0
	bl MIi_CpuCopy32
	bl APCi_MoveIdleState
	cmp r0, #1
	bne _02330B08
	ldr r0, _02330B38 ; =apci_WCMBuffer
	mov r1, #8
	str r1, [r0, #0x18]
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
_02330B08:
	ldr r2, _02330B38 ; =apci_WCMBuffer
	ldr r0, [r2, #0x18]
	cmp r0, #3
	bne _02330B2E
	ldr r0, [r2, #0x20]
	ldr r1, [r2, #0x24]
	ldr r2, [r2, #0xc]
	blx WCM_ConnectAsync
	cmp r0, #3
	bne _02330B2E
	ldr r0, _02330B38 ; =apci_WCMBuffer
	mov r1, #8
	str r1, [r0, #0x18]
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
_02330B2E:
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02330B38: .word apci_WCMBuffer
	thumb_func_end APC_Connect

	thumb_func_start APC_Init
APC_Init: ; 0x02330B3C
	push {r3, r4, r5, r6, r7, lr}
	add r5, r1, #0
	add r7, r0, #0
	str r2, [sp]
	bl OS_DisableInterrupts
	add r4, r0, #0
	add r0, r5, #0
	ldr r2, _02330BE8 ; =apci_WCMBuffer
	add r0, #0x53
	mov r1, #3
	bic r0, r1
	add r6, r0, #0
	str r5, [r2, #0x24]
	add r6, #0x2f
	mov r1, #0x1f
	ldr r3, _02330BEC ; =0x0000231F
	str r0, [r2, #8]
	bic r6, r1
	str r6, [r2]
	add r6, r6, r3
	bic r6, r1
	str r6, [r2, #0x20]
	add r6, #0xdf
	bic r6, r1
	str r6, [r0, #4]
	ldr r1, [sp]
	ldr r0, [r2, #8]
	add r5, r5, r1
	ldr r1, [r0, #4]
	sub r1, r5, r1
	str r1, [r0, #8]
	ldr r0, [r2, #8]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [r2, #8]
	mov r1, #3
	str r1, [r0]
	str r7, [r2, #0x1c]
	ldr r0, [r2, #0x18]
	cmp r0, #0
	bne _02330BAE
	sub r3, #0x1f
	ldr r0, [r2]
	add r1, r3, #0
	blx WCM_Init
	cmp r0, #0
	beq _02330BA8
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_02330BA8:
	ldr r0, _02330BE8 ; =apci_WCMBuffer
	mov r1, #1
	str r1, [r0, #0x18]
_02330BAE:
	ldr r0, _02330BE8 ; =apci_WCMBuffer
	ldr r1, [r0, #0x18]
	cmp r1, #1
	bne _02330BDC
	ldr r0, [r0, #8]
	ldr r1, _02330BF0 ; =ov02_02330599
	blx WCM_StartupAsync
	cmp r0, #3
	beq _02330BCC
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_02330BCC:
	ldr r0, _02330BE8 ; =apci_WCMBuffer
	mov r1, #4
	str r1, [r0, #0x18]
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
_02330BDC:
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02330BE8: .word apci_WCMBuffer
_02330BEC: .word 0x0000231F
_02330BF0: .word APCi_Notify
	thumb_func_end APC_Init


	.bss
apci_WCMBuffer:
	.space 0x4
apci_search_option:
	.space 0x4
apci_WCMConfig:
	.space 0x4
apci_connect_option:
	.space 0x4
apci_bssid_ptr:
	.space 0x4
apci_essid_ptr:
	.space 0x4
apci_state:
	.space 0x4
apci_user_callback:
	.space 0x4
apci_wmbssdesc:
	.space 0x4
apci_Wep:
	.space 0x4
apci_bssid_buf:
	.space 0x6
	.space 0x2
apci_essid_buf:
	.space 0x20
