	.include "asm/macros.inc"
	.include "overlay_02_aoss_aosslink.inc"

	.text
	thumb_local_func_start Set_WLLA_BSS_INFO
Set_WLLA_BSS_INFO: ; 0x0232FFB8
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	ldrh r0, [r5, #0xa]
	add r4, r1, #0
	add r1, r4, #4
	str r0, [r4]
	add r0, r5, #0
	add r0, #0xc
	mov r2, #0x20
	bl MIi_CpuCopy16
	ldrh r0, [r5, #0x36]
	add r1, r4, #0
	add r1, #0x30
	str r0, [r4, #0x24]
	add r0, r5, #4
	mov r2, #6
	bl MIi_CpuCopy16
	mov r1, #0
	ldr r2, _02330040 ; =rateset_table
	add r0, r1, #0
	mov r6, #0x80
_0232FFE6:
	ldrh r7, [r5, #0x30]
	ldrh r3, [r2]
	tst r3, r7
	beq _02330010
	ldrb r7, [r2, #2]
	add r3, r4, r1
	add r3, #0x3c
	strb r7, [r3]
	ldrh r7, [r5, #0x2e]
	ldrh r3, [r2]
	tst r3, r7
	beq _0233000E
	add r3, r4, r1
	add r3, #0x3c
	ldrb r3, [r3]
	add r7, r3, #0
	add r3, r4, r1
	orr r7, r6
	add r3, #0x3c
	strb r7, [r3]
_0233000E:
	add r1, r1, #1
_02330010:
	add r0, r0, #1
	add r2, r2, #4
	cmp r0, #0xc
	blt _0232FFE6
	str r1, [r4, #0x38]
	ldrh r0, [r5, #0x32]
	str r0, [r4, #0x4c]
	ldrh r1, [r5, #0x2c]
	mov r0, #3
	and r0, r1
	cmp r0, #1
	bne _0233002E
	mov r0, #1
	str r0, [r4, #0x50]
	pop {r3, r4, r5, r6, r7, pc}
_0233002E:
	cmp r0, #2
	bne _02330038
	mov r0, #2
	str r0, [r4, #0x50]
	pop {r3, r4, r5, r6, r7, pc}
_02330038:
	mov r0, #0
	str r0, [r4, #0x50]
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02330040: .word rateset_table
	thumb_func_end Set_WLLA_BSS_INFO

	thumb_local_func_start Get_WLLA_SSID_PARAM
Get_WLLA_SSID_PARAM: ; 0x02330044
	push {r3, r4, r5, lr}
	add r5, r0, #0
	add r4, r1, #0
	mov r0, #0
	add r1, #0xc
	mov r2, #0x20
	bl MIi_CpuClear16
	ldr r0, [r5]
	add r1, r4, #0
	strh r0, [r4, #0xa]
	ldrh r2, [r4, #0xa]
	add r0, r5, #4
	add r1, #0xc
	bl MI_CpuCopy8
	pop {r3, r4, r5, pc}
	.align 2, 0
	thumb_func_end Get_WLLA_SSID_PARAM

	thumb_local_func_start Set_WLLA_LINK_STAT
Set_WLLA_LINK_STAT: ; 0x02330068
	add r3, r0, #0
	add r0, r1, #0
	str r2, [r3]
	add r1, r3, #4
	ldr r3, _02330074 ; =Set_WLLA_BSS_INFO
	bx r3
	.align 2, 0
_02330074: .word Set_WLLA_BSS_INFO
	thumb_func_end Set_WLLA_LINK_STAT

	thumb_local_func_start aoss_apc_callback
aoss_apc_callback: ; 0x02330078
	ldr r3, _02330084 ; =OS_SendMessage
	add r1, r0, #0
	ldr r0, _02330088 ; =aoss_mq
	mov r2, #0
	bx r3
	nop
_02330084: .word OS_SendMessage
_02330088: .word aoss_mq
	thumb_func_end aoss_apc_callback

	thumb_local_func_start alarmCallback
alarmCallback: ; 0x0233008C
	ldr r3, _02330098 ; =OS_SendMessage
	add r1, r0, #0
	ldr r0, _0233009C ; =aoss_mq
	mov r2, #0
	bx r3
	nop
_02330098: .word OS_SendMessage
_0233009C: .word aoss_mq
	thumb_func_end alarmCallback

	thumb_func_start AOSSi_InitLocal
AOSSi_InitLocal: ; 0x023300A0
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	add r6, r1, #0
	ldr r0, _02330150 ; =aoss_mq
	ldr r1, _02330154 ; =aoss_msgArray
	mov r2, #4
	mov r4, #1
	bl OS_InitMessageQueue
	cmp r5, #0
	beq _023300BA
	cmp r6, #0
	bne _023300C0
_023300BA:
	mov r0, #0
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_023300C0:
	bl OS_DisableInterrupts
	ldr r1, _02330158 ; =AOSSi_Alloc
	str r5, [r1]
	str r6, [r1, #0xc]
	bl OS_RestoreInterrupts
	ldr r1, _02330158 ; =AOSSi_Alloc
	ldr r0, _0233015C ; =0x00005890
	ldr r1, [r1]
	blx r1
	add r1, r0, #0
	ldr r0, _02330158 ; =AOSSi_Alloc
	str r1, [r0, #8]
	bne _023300E2
	sub r0, r4, #2
	pop {r3, r4, r5, r6, r7, pc}
_023300E2:
	ldr r0, _02330160 ; =ov02_02330079
	ldr r2, _0233015C ; =0x00005890
	bl APC_Init
	cmp r0, #0
	bne _023300F0
	mov r4, #0
_023300F0:
	cmp r4, #0
	beq _02330140
	ldr r5, _02330150 ; =aoss_mq
	add r6, sp, #0
	mov r7, #1
_023300FA:
	add r0, r5, #0
	add r1, r6, #0
	add r2, r7, #0
	bl OS_ReceiveMessage
	ldr r0, [sp]
	cmp r0, #0xf
	bhi _0233013A
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_02330116: ; jump table
	.hword _0233013A - _02330116 - 2 ; case 0
	.hword _0233013A - _02330116 - 2 ; case 1
	.hword _0233013A - _02330116 - 2 ; case 2
	.hword _0233013A - _02330116 - 2 ; case 3
	.hword _0233013C - _02330116 - 2 ; case 4
	.hword _0233013C - _02330116 - 2 ; case 5
	.hword _02330136 - _02330116 - 2 ; case 6
	.hword _0233013A - _02330116 - 2 ; case 7
	.hword _0233013A - _02330116 - 2 ; case 8
	.hword _0233013A - _02330116 - 2 ; case 9
	.hword _0233013A - _02330116 - 2 ; case 10
	.hword _0233013A - _02330116 - 2 ; case 11
	.hword _0233013A - _02330116 - 2 ; case 12
	.hword _0233013A - _02330116 - 2 ; case 13
	.hword _0233013A - _02330116 - 2 ; case 14
	.hword _0233013A - _02330116 - 2 ; case 15
_02330136:
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_0233013A:
	mov r4, #0
_0233013C:
	cmp r4, #0
	bne _023300FA
_02330140:
	ldr r1, _02330158 ; =AOSSi_Alloc
	ldr r0, [r1, #8]
	ldr r1, [r1, #0xc]
	blx r1
	mov r0, #0
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02330150: .word aoss_mq
_02330154: .word aoss_msgArray
_02330158: .word AOSSi_Alloc
_0233015C: .word 0x00005890
_02330160: .word aoss_apc_callback
	thumb_func_end AOSSi_InitLocal

	thumb_func_start AOSSi_EndLocal
AOSSi_EndLocal: ; 0x02330164
	push {r3, r4, r5, r6, r7, lr}
	ldr r0, _023301F4 ; =AOSSi_Alloc
	mov r4, #1
	ldr r0, [r0, #0xc]
	sub r5, r4, #2
	cmp r0, #0
	bne _02330176
	add r0, r5, #0
	pop {r3, r4, r5, r6, r7, pc}
_02330176:
	bl APC_End
	cmp r0, #0
	bne _02330182
	sub r0, r4, #2
	pop {r3, r4, r5, r6, r7, pc}
_02330182:
	ldr r7, _023301F8 ; =aoss_mq
	ldr r6, _023301F4 ; =AOSSi_Alloc
_02330186:
	add r0, r7, #0
	add r1, sp, #0
	mov r2, #1
	bl OS_ReceiveMessage
	ldr r0, [sp]
	cmp r0, #0x14
	bhi _023301D8
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_023301A2: ; jump table
	.hword _023301D8 - _023301A2 - 2 ; case 0
	.hword _023301D8 - _023301A2 - 2 ; case 1
	.hword _023301D8 - _023301A2 - 2 ; case 2
	.hword _023301D8 - _023301A2 - 2 ; case 3
	.hword _023301DA - _023301A2 - 2 ; case 4
	.hword _023301DA - _023301A2 - 2 ; case 5
	.hword _023301D8 - _023301A2 - 2 ; case 6
	.hword _023301D8 - _023301A2 - 2 ; case 7
	.hword _023301D8 - _023301A2 - 2 ; case 8
	.hword _023301D8 - _023301A2 - 2 ; case 9
	.hword _023301D8 - _023301A2 - 2 ; case 10
	.hword _023301D8 - _023301A2 - 2 ; case 11
	.hword _023301D8 - _023301A2 - 2 ; case 12
	.hword _023301D8 - _023301A2 - 2 ; case 13
	.hword _023301D8 - _023301A2 - 2 ; case 14
	.hword _023301D8 - _023301A2 - 2 ; case 15
	.hword _023301D8 - _023301A2 - 2 ; case 16
	.hword _023301D8 - _023301A2 - 2 ; case 17
	.hword _023301D8 - _023301A2 - 2 ; case 18
	.hword _023301D8 - _023301A2 - 2 ; case 19
	.hword _023301CC - _023301A2 - 2 ; case 20
_023301CC:
	ldr r0, [r6, #8]
	mov r4, #0
	ldr r1, [r6, #0xc]
	add r5, r4, #0
	blx r1
	b _023301DA
_023301D8:
	mov r4, #0
_023301DA:
	cmp r4, #0
	bne _02330186
	bl OS_DisableInterrupts
	ldr r1, _023301F4 ; =AOSSi_Alloc
	mov r2, #0
	str r2, [r1]
	str r2, [r1, #0xc]
	bl OS_RestoreInterrupts
	add r0, r5, #0
	pop {r3, r4, r5, r6, r7, pc}
	nop
_023301F4: .word AOSSi_Alloc
_023301F8: .word aoss_mq
	thumb_func_end AOSSi_EndLocal

	thumb_func_start AOSSi_Disconnect
AOSSi_Disconnect: ; 0x023301FC
	push {r3, r4, r5, r6, r7, lr}
	mov r5, #0
	mvn r5, r5
	bl APC_Disconnect
	cmp r0, #0
	beq _0233022C
	ldr r4, _02330230 ; =aoss_mq
	add r6, sp, #0
	mov r7, #1
_02330210:
	add r0, r4, #0
	add r1, r6, #0
	add r2, r7, #0
	bl OS_ReceiveMessage
	ldr r0, [sp]
	cmp r0, #0xe
	bne _02330226
	mov r0, #0
	add r5, r0, #0
	b _02330228
_02330226:
	mov r0, #0
_02330228:
	cmp r0, #0
	bne _02330210
_0233022C:
	add r0, r5, #0
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02330230: .word aoss_mq
	thumb_func_end AOSSi_Disconnect

	thumb_func_start AOSSi_WLANGetBSSList
AOSSi_WLANGetBSSList: ; 0x02330234
	push {r4, r5, r6, r7, lr}
	sub sp, #0x44
	str r0, [sp, #4]
	mov r0, #0
	mvn r0, r0
	str r0, [sp, #0x10]
	mov r0, #1
	str r0, [sp, #0xc]
	mov r6, #0
	ldr r0, _02330398 ; =AOSSi_Alloc
	add r7, r6, #0
	ldr r1, [r0]
	add r5, r6, #0
	cmp r1, #0
	beq _02330258
	ldr r0, [r0, #0xc]
	cmp r0, #0
	bne _02330260
_02330258:
	mov r0, #0
	add sp, #0x44
	mvn r0, r0
	pop {r4, r5, r6, r7, pc}
_02330260:
	mov r0, #3
	lsl r0, r0, #0xc
	blx r1
	add r4, r0, #0
	bne _02330270
	add sp, #0x44
	sub r0, r6, #1
	pop {r4, r5, r6, r7, pc}
_02330270:
	add r0, r6, #0
	ldr r3, _0233039C ; =0x0030BFFE
	add r1, r0, #0
	add r2, r0, #0
	str r4, [sp, #8]
	bl APC_SearchStart
	cmp r0, #0
	bne _02330284
	b _02330388
_02330284:
	add r0, sp, #0x18
	bl OS_CreateAlarm
	mov r0, #0x13
	str r0, [sp]
	ldr r1, _023303A0 ; =0x003FEC42
	ldr r3, _023303A4 ; =ov02_0233008D
	add r0, sp, #0x18
	add r2, r6, #0
	bl OS_SetAlarm
_0233029A:
	ldr r0, _023303A8 ; =aoss_mq
	add r1, sp, #0x14
	mov r2, #1
	bl OS_ReceiveMessage
	ldr r0, [sp, #0x14]
	cmp r0, #0x13
	bhi _0233036E
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_023302B6: ; jump table
	.hword _0233036E - _023302B6 - 2 ; case 0
	.hword _0233036E - _023302B6 - 2 ; case 1
	.hword _0233036E - _023302B6 - 2 ; case 2
	.hword _0233036E - _023302B6 - 2 ; case 3
	.hword _02330324 - _023302B6 - 2 ; case 4
	.hword _023302FC - _023302B6 - 2 ; case 5
	.hword _0233036E - _023302B6 - 2 ; case 6
	.hword _0233036E - _023302B6 - 2 ; case 7
	.hword _02330324 - _023302B6 - 2 ; case 8
	.hword _0233036E - _023302B6 - 2 ; case 9
	.hword _0233031E - _023302B6 - 2 ; case 10
	.hword _0233036E - _023302B6 - 2 ; case 11
	.hword _0233036E - _023302B6 - 2 ; case 12
	.hword _0233036E - _023302B6 - 2 ; case 13
	.hword _0233036E - _023302B6 - 2 ; case 14
	.hword _0233036E - _023302B6 - 2 ; case 15
	.hword _0233036E - _023302B6 - 2 ; case 16
	.hword _0233036E - _023302B6 - 2 ; case 17
	.hword _02330324 - _023302B6 - 2 ; case 18
	.hword _023302DE - _023302B6 - 2 ; case 19
_023302DE:
	cmp r6, #0
	bne _02330324
	cmp r5, #0
	beq _023302F0
	add r0, r4, #0
	mov r1, #0x40
	bl APC_GetAPList
	add r7, r0, #0
_023302F0:
	bl APC_SearchEnd
	cmp r0, #0
	beq _0233036E
	mov r6, #1
	b _02330324
_023302FC:
	cmp r6, #0
	bne _02330324
	cmp r5, #8
	bge _02330308
	add r5, r5, #1
	b _02330324
_02330308:
	add r0, r4, #0
	mov r1, #0x40
	bl APC_GetAPList
	add r7, r0, #0
	bl APC_SearchEnd
	cmp r0, #0
	beq _0233036E
	mov r6, #1
	b _02330324
_0233031E:
	mov r0, #0
	str r0, [sp, #0xc]
	str r0, [sp, #0x10]
_02330324:
	ldr r0, [sp, #0xc]
	cmp r0, #0
	bne _0233029A
	cmp r7, #0
	beq _02330342
	sub r1, r7, #1
	mov r0, #0x54
	mul r0, r1
	ldr r1, _02330398 ; =AOSSi_Alloc
	add r0, #0x58
	ldr r1, [r1]
	blx r1
	cmp r0, #0
	bne _0233034E
	b _0233036E
_02330342:
	ldr r1, _02330398 ; =AOSSi_Alloc
	mov r0, #0x58
	ldr r1, [r1]
	blx r1
	cmp r0, #0
	beq _0233036E
_0233034E:
	ldr r1, [sp, #4]
	mov r6, #0
	str r0, [r1]
	str r7, [r0]
	cmp r7, #0
	ble _0233036E
	add r5, r0, #4
_0233035C:
	add r0, r4, #0
	add r1, r5, #0
	bl Set_WLLA_BSS_INFO
	add r6, r6, #1
	add r4, #0xc0
	add r5, #0x54
	cmp r6, r7
	blt _0233035C
_0233036E:
	add r0, sp, #0x18
	bl OS_CancelAlarm
	ldr r5, _023303A8 ; =aoss_mq
	add r4, sp, #0x14
	mov r6, #0
_0233037A:
	add r0, r5, #0
	add r1, r4, #0
	add r2, r6, #0
	bl OS_ReceiveMessage
	cmp r0, #1
	beq _0233037A
_02330388:
	ldr r1, _02330398 ; =AOSSi_Alloc
	ldr r0, [sp, #8]
	ldr r1, [r1, #0xc]
	blx r1
	ldr r0, [sp, #0x10]
	add sp, #0x44
	pop {r4, r5, r6, r7, pc}
	nop
_02330398: .word AOSSi_Alloc
_0233039C: .word 0x0030BFFE
_023303A0: .word 0x003FEC42
_023303A4: .word alarmCallback
_023303A8: .word aoss_mq
	thumb_func_end AOSSi_WLANGetBSSList

	thumb_func_start AOSSi_WLANConnect
AOSSi_WLANConnect: ; 0x023303AC
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x40
	mov r4, #1
	add r7, r0, #0
	sub r0, r4, #2
	str r0, [sp, #0xc]
	ldr r0, [r7, #0x24]
	mov r6, #0
	str r1, [sp, #4]
	cmp r0, #0
	bne _023303C6
	lsl r5, r4, #0x13
	b _023303CE
_023303C6:
	cmp r0, #1
	bne _023303CE
	mov r5, #3
	lsl r5, r5, #0x12
_023303CE:
	mov r0, #3
	lsl r0, r0, #0x10
	orr r5, r0
	ldr r0, _02330560 ; =wep_buf
	mov r1, #0
	mov r2, #0x60
	bl MI_CpuFill8
	ldr r0, [r7, #0x28]
	cmp r0, #5
	bne _023303EC
	ldr r0, _02330560 ; =wep_buf
	mov r1, #1
	strb r1, [r0]
	b _0233040C
_023303EC:
	cmp r0, #0xd
	bne _023303F8
	ldr r0, _02330560 ; =wep_buf
	mov r1, #2
	strb r1, [r0]
	b _0233040C
_023303F8:
	cmp r0, #0x10
	bne _02330404
	ldr r0, _02330560 ; =wep_buf
	mov r1, #3
	strb r1, [r0]
	b _0233040C
_02330404:
	mov r0, #0
	add sp, #0x40
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0233040C:
	mov r1, #0x14
	ldr r2, _02330560 ; =wep_buf
	mul r1, r6
	add r1, r1, #2
	add r0, r7, #0
	strb r6, [r2, #1]
	add r1, r2, r1
	ldr r2, [r7, #0x28]
	add r0, #0x2c
	bl MI_CpuCopy8
	blx WCM_ClearApList
	ldr r2, [r7]
	ldr r3, _02330564 ; =0x0030BFFE
	mov r0, #0
	add r1, r7, #4
	bl APC_SearchStart
	cmp r0, #0
	bne _02330438
	b _02330546
_02330438:
	mov r0, #0
	str r0, [sp, #8]
	add r0, sp, #0x14
	bl OS_CreateAlarm
	mov r0, #0x12
	str r0, [sp]
	ldr r1, _02330568 ; =0x003FEC42
	ldr r3, _0233056C ; =ov02_0233008D
	add r0, sp, #0x14
	mov r2, #0
	bl OS_SetAlarm
	b _02330528
_02330454:
	ldr r0, _02330570 ; =aoss_mq
	add r1, sp, #0x10
	mov r2, #1
	bl OS_ReceiveMessage
	ldr r0, [sp, #0x10]
	cmp r0, #0x13
	bhi _02330526
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_02330470: ; jump table
	.hword _02330526 - _02330470 - 2 ; case 0
	.hword _02330526 - _02330470 - 2 ; case 1
	.hword _02330526 - _02330470 - 2 ; case 2
	.hword _02330526 - _02330470 - 2 ; case 3
	.hword _02330528 - _02330470 - 2 ; case 4
	.hword _023304A0 - _02330470 - 2 ; case 5
	.hword _02330526 - _02330470 - 2 ; case 6
	.hword _02330526 - _02330470 - 2 ; case 7
	.hword _02330528 - _02330470 - 2 ; case 8
	.hword _02330526 - _02330470 - 2 ; case 9
	.hword _023304E6 - _02330470 - 2 ; case 10
	.hword _02330526 - _02330470 - 2 ; case 11
	.hword _02330500 - _02330470 - 2 ; case 12
	.hword _02330506 - _02330470 - 2 ; case 13
	.hword _02330526 - _02330470 - 2 ; case 14
	.hword _02330526 - _02330470 - 2 ; case 15
	.hword _02330526 - _02330470 - 2 ; case 16
	.hword _02330526 - _02330470 - 2 ; case 17
	.hword _02330498 - _02330470 - 2 ; case 18
	.hword _0233049E - _02330470 - 2 ; case 19
_02330498:
	cmp r6, #0
	bne _02330528
	mov r4, #0
_0233049E:
	b _02330528
_023304A0:
	cmp r6, #0
	bne _02330528
	add r0, sp, #0x14
	bl OS_CancelAlarm
	ldr r0, _02330574 ; =connect_bssdesc
	mov r1, #1
	bl APC_GetAPList
	cmp r0, #1
	beq _023304BA
	mov r4, #0
	b _02330528
_023304BA:
	ldr r1, _02330574 ; =connect_bssdesc
	add r0, r7, #0
	bl Get_WLLA_SSID_PARAM
	ldr r1, _02330578 ; =connect_bssdesc
	mov r0, #0
	ldrh r1, [r1, #0xa]
	b _023304CC
_023304CA:
	add r0, r0, #1
_023304CC:
	cmp r0, r1
	blt _023304CA
	ldr r0, _02330574 ; =connect_bssdesc
	ldr r1, _02330560 ; =wep_buf
	add r2, r5, #0
	bl APC_Connect
	cmp r0, #0
	bne _023304E2
	mov r4, #0
	b _02330528
_023304E2:
	mov r6, #1
	b _02330528
_023304E6:
	ldr r1, _02330574 ; =connect_bssdesc
	add r0, r7, #0
	bl Get_WLLA_SSID_PARAM
	ldr r0, _02330574 ; =connect_bssdesc
	ldr r1, _02330560 ; =wep_buf
	add r2, r5, #0
	bl APC_Connect
	cmp r0, #0
	bne _02330528
	mov r4, #0
	b _02330528
_02330500:
	mov r4, #0
	str r4, [sp, #0xc]
	b _02330528
_02330506:
	ldr r0, [sp, #8]
	add r0, r0, #1
	str r0, [sp, #8]
	cmp r0, #3
	bge _02330522
	ldr r0, _02330574 ; =connect_bssdesc
	ldr r1, _02330560 ; =wep_buf
	add r2, r5, #0
	bl APC_Connect
	cmp r0, #0
	bne _02330528
	mov r4, #0
	b _02330528
_02330522:
	mov r4, #0
	b _02330528
_02330526:
	mov r4, #0
_02330528:
	cmp r4, #0
	bne _02330454
	add r0, sp, #0x14
	bl OS_CancelAlarm
	ldr r5, _02330570 ; =aoss_mq
	add r4, sp, #0x10
	mov r6, #0
_02330538:
	add r0, r5, #0
	add r1, r4, #0
	add r2, r6, #0
	bl OS_ReceiveMessage
	cmp r0, #1
	beq _02330538
_02330546:
	ldr r0, [sp, #0xc]
	cmp r0, #0
	bne _02330550
	mov r2, #1
	b _02330552
_02330550:
	mov r2, #0
_02330552:
	ldr r0, [sp, #4]
	ldr r1, _02330574 ; =connect_bssdesc
	bl Set_WLLA_LINK_STAT
	ldr r0, [sp, #0xc]
	add sp, #0x40
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02330560: .word wep_buf
_02330564: .word 0x0030BFFE
_02330568: .word 0x003FEC42
_0233056C: .word alarmCallback
_02330570: .word aoss_mq
_02330574: .word connect_bssdesc
_02330578: .word connect_bssdesc
	thumb_func_end AOSSi_WLANConnect

	thumb_func_start AOSSi_Sleep
AOSSi_Sleep: ; 0x0233057C
	ldr r3, _02330580 ; =OS_Sleep
	bx r3
	.align 2, 0
_02330580: .word OS_Sleep
	thumb_func_end AOSSi_Sleep

	thumb_func_start AOSSi_Status
AOSSi_Status: ; 0x02330584
	push {r3, lr}
	ldr r1, _02330594 ; =AOSSi_Alloc
	ldr r1, [r1, #4]
	cmp r1, #0
	beq _02330590
	blx r1
_02330590:
	mov r0, #0
	pop {r3, pc}
	.align 2, 0
_02330594: .word AOSSi_Alloc
	thumb_func_end AOSSi_Status


	.data
rateset_table:
	.byte 0x01, 0x00, 0x02, 0x00, 0x02, 0x00, 0x04, 0x00, 0x04, 0x00, 0x0B, 0x00, 0x08, 0x00, 0x0C, 0x00
	.byte 0x10, 0x00, 0x12, 0x00, 0x20, 0x00, 0x16, 0x00, 0x40, 0x00, 0x18, 0x00, 0x80, 0x00, 0x24, 0x00
	.byte 0x00, 0x01, 0x30, 0x00, 0x00, 0x02, 0x48, 0x00, 0x00, 0x04, 0x60, 0x00, 0x00, 0x08, 0x6C, 0x00

	.bss
	.global AOSSi_Alloc
AOSSi_Alloc:
	.space 0x4
aoss_callback:
	.space 0x4
aoss_workbuffer:
	.space 0x4
	.global AOSSi_Free
AOSSi_Free:
	.space 0x4
aoss_msgArray:
	.space 0x10
aoss_mq:
	.space 0x20
connect_bssdesc:
	.space 0xC0
wep_buf:
	.space 0x60
