	.include "asm/macros.inc"
	.include "overlay_02_aoss_aoss.inc"

	.text

	thumb_local_func_start AOSS_MALLOC
AOSS_MALLOC: ; 0x0232DD6C
	push {r3, lr}
	ldr r1, _0232DD78 ; =AOSSi_Alloc
	ldr r1, [r1]
	blx r1
	pop {r3, pc}
	nop
_0232DD78: .word AOSSi_Alloc
	thumb_func_end AOSS_MALLOC

	thumb_local_func_start AOSS_FREE
AOSS_FREE: ; 0x0232DD7C
	push {r3, lr}
	ldr r1, _0232DD88 ; =AOSSi_Free
	ldr r1, [r1]
	blx r1
	pop {r3, pc}
	nop
_0232DD88: .word AOSSi_Free
	thumb_func_end AOSS_FREE

	thumb_func_start AOSSi_Init
AOSSi_Init: ; 0x0232DD8C
	push {r4, lr}
	ldr r2, _0232DE60 ; =0x00000106
	add r4, r0, #0
	ldrsh r0, [r4, r2]
	cmp r0, #0
	beq _0232DDDC
	mov r1, #0
	mvn r1, r1
	cmp r0, r1
	blt _0232DDDC
	add r0, r2, #2
	ldrsh r0, [r4, r0]
	cmp r0, r1
	blt _0232DDDC
	add r0, r2, #4
	ldrsh r0, [r4, r0]
	cmp r0, #0
	beq _0232DDDC
	cmp r0, r1
	blt _0232DDDC
	add r0, r2, #6
	ldrsh r0, [r4, r0]
	cmp r0, r1
	blt _0232DDDC
	add r0, r2, #0
	add r0, #8
	ldrsh r0, [r4, r0]
	cmp r0, r1
	blt _0232DDDC
	ldrh r1, [r4, #4]
	cmp r1, #0
	beq _0232DDDC
	sub r0, r2, #6
	cmp r1, r0
	bhi _0232DDDC
	sub r0, r1, #1
	add r0, r4, r0
	ldrb r0, [r0, #6]
	cmp r0, #0
	beq _0232DDE2
_0232DDDC:
	mov r1, #0
	mvn r1, r1
	b _0232DDE4
_0232DDE2:
	mov r1, #0
_0232DDE4:
	ldr r0, _0232DE64 ; =AOSSi_Alloc
	ldr r0, [r0]
	cmp r0, #0
	beq _0232DDF4
	ldr r0, _0232DE68 ; =AOSSi_Free
	ldr r0, [r0]
	cmp r0, #0
	bne _0232DDF8
_0232DDF4:
	mov r1, #0
	mvn r1, r1
_0232DDF8:
	mov r0, #0
	mvn r0, r0
	cmp r1, r0
	bne _0232DE10
	ldr r0, _0232DE6C ; =0x00000116
	mov r1, #0xf
	strb r1, [r4, r0]
	bl aoss_release
	mov r0, #0
	mvn r0, r0
	pop {r4, pc}
_0232DE10:
	ldr r0, _0232DE70 ; =0x000005F8
	bl AOSS_MALLOC
	ldr r1, _0232DE74 ; =SecurityType
	cmp r0, #0
	str r0, [r1, #0x14]
	bne _0232DE2E
	ldr r0, _0232DE6C ; =0x00000116
	mov r1, #0xf
	strb r1, [r4, r0]
	bl aoss_release
	mov r0, #0
	mvn r0, r0
	pop {r4, pc}
_0232DE2E:
	mov r0, #0
	mvn r0, r0
	bl AOSS_StatusExclusion
	add r0, r4, #0
	bl AOSS_Init_old
	add r4, r0, #0
	ldr r0, _0232DE74 ; =SecurityType
	ldr r0, [r0, #0x14]
	bl AOSS_FREE
	bl aoss_release
	ldr r0, _0232DE78 ; =s_sFd
	mov r1, #0
	ldr r0, [r0]
	mvn r1, r1
	cmp r0, r1
	beq _0232DE5A
	bl AOSS_Close
_0232DE5A:
	add r0, r4, #0
	pop {r4, pc}
	nop
_0232DE60: .word 0x00000106
_0232DE64: .word AOSSi_Alloc
_0232DE68: .word AOSSi_Free
_0232DE6C: .word 0x00000116
_0232DE70: .word 0x000005F8
_0232DE74: .word SecurityType
_0232DE78: .word s_sFd
	thumb_func_end AOSSi_Init

	thumb_local_func_start AOSS_Init_old
AOSS_Init_old: ; 0x0232DE7C
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0xc8
	ldr r1, _0232E1D0 ; =ov02_0234FC58
	str r0, [sp, #8]
	ldrh r2, [r1]
	ldrh r1, [r1, #2]
	add r0, sp, #0x2c
	strh r2, [r0, #0x30]
	strh r1, [r0, #0x32]
	mov r0, #0
	add r1, sp, #0x58
	strh r0, [r1]
	str r0, [sp, #0x24]
	strh r0, [r1, #2]
	mov r0, #1
	str r0, [sp, #0x54]
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x24]
	str r0, [sp, #0x50]
	str r0, [sp, #0x1c]
	add r0, sp, #0xb0
	mov r2, #0x18
	bl AOSS_Memset
	ldr r1, _0232E1D4 ; =0x00000106
	ldr r0, [sp, #8]
	ldrsh r0, [r0, r1]
	add r1, sp, #0x2c
	strh r0, [r1, #0x30]
	mov r0, #0x30
	ldrsh r2, [r1, r0]
	sub r0, #0x31
	cmp r2, r0
	bne _0232DEC4
	mov r0, #0xa
	strh r0, [r1, #0x30]
_0232DEC4:
	ldr r1, _0232E1D8 ; =0x0000010A
	ldr r0, [sp, #8]
	ldrsh r0, [r0, r1]
	add r1, sp, #0x2c
	strh r0, [r1, #0x2c]
	mov r0, #0x2c
	ldrsh r2, [r1, r0]
	sub r0, #0x2d
	cmp r2, r0
	bne _0232DEDC
	mov r0, #0xa
	strh r0, [r1, #0x2c]
_0232DEDC:
	mov r1, #0x42
	ldr r0, [sp, #8]
	lsl r1, r1, #2
	ldrsh r0, [r0, r1]
	add r1, sp, #0x2c
	strh r0, [r1, #0x32]
	mov r0, #0x32
	ldrsh r2, [r1, r0]
	sub r0, #0x33
	cmp r2, r0
	bne _0232DEF6
	mov r0, #0x64
	strh r0, [r1, #0x32]
_0232DEF6:
	mov r1, #0x43
	ldr r0, [sp, #8]
	lsl r1, r1, #2
	ldrsh r0, [r0, r1]
	add r1, sp, #0x2c
	strh r0, [r1, #0x2e]
	mov r0, #0x2e
	ldrsh r2, [r1, r0]
	sub r0, #0x2f
	cmp r2, r0
	bne _0232DF10
	mov r0, #0x64
	strh r0, [r1, #0x2e]
_0232DF10:
	ldr r1, _0232E1DC ; =0x0000010E
	ldr r0, [sp, #8]
	ldrsh r0, [r0, r1]
	mov r1, #0
	mvn r1, r1
	str r0, [sp, #0xc]
	cmp r0, r1
	bne _0232DF26
	mov r0, #0x7d
	lsl r0, r0, #4
	str r0, [sp, #0xc]
_0232DF26:
	ldr r0, [sp, #8]
	bl aoss_data_init
	ldr r0, _0232E1E0 ; =SecurityType
	ldr r1, [r0, #0x2c]
	mov r0, #1
	and r0, r1
	cmp r0, #1
	beq _0232DF52
	mov r0, #0x13
	bl aoss_set_error
	ldr r1, _0232E1E4 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232DF52:
	mov r4, #0
	add r0, r4, #0
	bl AOSS_StatusExclusion
	add r1, sp, #0x2c
	mov r0, #0x32
	ldrsh r6, [r1, r0]
	mov r0, #0x30
	ldrsh r7, [r1, r0]
	ldr r5, _0232E1E0 ; =SecurityType
_0232DF66:
	ldr r0, [r5, #4]
	cmp r0, #0
	beq _0232DF74
	bl AOSS_FREE
	mov r0, #0
	str r0, [r5, #4]
_0232DF74:
	ldr r0, _0232E1E8 ; =bssList
	bl AOSSi_WLANGetBSSList
	mov r1, #0
	mvn r1, r1
	cmp r0, r1
	bne _0232DF96
	ldr r1, _0232E1E4 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232DF96:
	ldr r0, [r5, #4]
	bl checkAP
	cmp r0, #4
	bne _0232DFB4
	ldr r1, _0232E1E4 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #2
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232DFB4:
	cmp r0, #0
	beq _0232DFDE
	cmp r4, r7
	blt _0232DFD0
	ldr r1, _0232E1E4 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #1
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232DFD0:
	add r0, r6, #0
	bl AOSSi_Sleep
	add r0, r4, #1
	lsl r0, r0, #0x10
	asr r4, r0, #0x10
	b _0232DF66
_0232DFDE:
	mov r0, #1
	bl AOSS_StatusExclusion
	add r0, sp, #0x74
	mov r1, #0
	mov r2, #0x3c
	bl AOSS_Memset
	add r0, sp, #0x74
	bl AOSS_set_APInfo
	cmp r0, #0
	beq _0232E00C
	ldr r1, _0232E1E4 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E00C:
	mov r0, #0x58
	bl AOSS_MALLOC
	ldr r1, _0232E1E0 ; =SecurityType
	cmp r0, #0
	str r0, [r1, #0xc]
	bne _0232E02E
	ldr r1, _0232E1E4 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E02E:
	mov r1, #0
	mov r2, #0x58
	bl AOSS_Memset
	add r1, sp, #0x2c
	mov r0, #0x30
	ldrsh r5, [r1, r0]
	mov r4, #0
	cmp r5, #0
	ble _0232E086
	ldr r7, _0232E1E0 ; =SecurityType
_0232E044:
	ldr r1, [r7, #0xc]
	add r0, sp, #0x74
	bl AOSSi_WLANConnect
	mov r1, #0
	mvn r1, r1
	cmp r0, r1
	bne _0232E068
	ldr r1, _0232E1E4 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E068:
	cmp r0, #0
	bne _0232E076
	bne _0232E086
	ldr r0, [r7, #0xc]
	ldr r0, [r0]
	cmp r0, #1
	beq _0232E086
_0232E076:
	add r0, r6, #0
	bl AOSSi_Sleep
	add r0, r4, #1
	lsl r0, r0, #0x10
	asr r4, r0, #0x10
	cmp r4, r5
	blt _0232E044
_0232E086:
	add r0, sp, #0x2c
	mov r1, #0x30
	ldrsh r0, [r0, r1]
	cmp r4, r0
	bne _0232E0A4
	ldr r0, [sp, #8]
	mov r2, #0xf
	add r1, #0xe6
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E0A4:
	ldr r0, _0232E1EC ; =0xC0A80B65
	mov r1, #0xff
	mvn r1, r1
	add r2, r0, #0
	bl AOSS_SetIPAddr
	cmp r0, #0
	beq _0232E0CE
	mov r0, #0xc
	bl aoss_set_error
	ldr r1, _0232E1E4 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E0CE:
	bl aoss_release
	mov r3, #0x11
	ldr r2, [sp, #8]
	lsl r3, r3, #4
	mov r0, #3
	add r1, sp, #0xb0
	add r2, r2, r3
	bl MakeSendSeqID
	mov r0, #2
	add r1, r0, #0
	mov r2, #0
	bl AOSS_Socket
	ldr r1, _0232E1F0 ; =s_sFd
	cmp r0, #0
	str r0, [r1]
	bge _0232E108
	ldr r1, _0232E1E4 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E108:
	mov r1, #4
	str r1, [sp]
	ldr r1, _0232E1F4 ; =0x0000FFFF
	mov r2, #1
	add r3, sp, #0x54
	bl AOSS_Setsockopt
	cmp r0, #0
	bge _0232E134
	mov r0, #0xb
	bl aoss_set_error
	ldr r1, _0232E1E4 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E134:
	add r0, sp, #0x2c
	mov r1, #0
	mov r2, #8
	bl AOSS_Memset
	mov r1, #2
	add r0, sp, #0x2c
	strb r1, [r0, #1]
	ldr r0, _0232E1EC ; =0xC0A80B65
	bl AOSS_Htonl
	str r0, [sp, #0x30]
	ldr r0, _0232E1F8 ; =0x00005790
	bl AOSS_Htons
	add r1, sp, #0x2c
	strh r0, [r1, #2]
	ldr r0, _0232E1F0 ; =s_sFd
	add r1, sp, #0x2c
	ldr r0, [r0]
	mov r2, #8
	bl AOSS_Bind
	cmp r0, #0
	bge _0232E17A
	ldr r1, _0232E1E4 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E17A:
	ldr r0, _0232E1E0 ; =SecurityType
	mov r1, #0
	ldr r0, [r0, #0x14]
	mov r2, #0x14
	str r0, [sp, #0x18]
	add r0, sp, #0x60
	bl AOSS_Memset
	ldr r0, _0232E1EC ; =0xC0A80B65
	mov r1, #0xfa
	str r0, [sp, #0x70]
	sub r0, #0x64
	str r0, [sp, #0x60]
	ldr r0, [sp, #0xc]
	lsl r1, r1, #2
	bl _s32_div_f
	str r0, [sp, #0x14]
	mov r1, #0xfa
	ldr r0, [sp, #0xc]
	lsl r1, r1, #2
	bl _s32_div_f
	mov r0, #0xfa
	lsl r0, r0, #2
	mul r0, r1
	str r0, [sp, #0x10]
	mov r1, #0x30
	add r0, sp, #0x2c
	ldrsh r7, [r0, r1]
	ldr r5, _0232E1E0 ; =SecurityType
_0232E1B8:
	ldr r0, [sp, #0x24]
	cmp r0, #1
	bne _0232E1C8
	ldr r1, _0232E1FC ; =randContext + 0x8
	mov r0, #0x1c
	ldrsb r0, [r1, r0]
	cmp r0, #1
	bne _0232E1CA
_0232E1C8:
	b _0232E444
_0232E1CA:
	ldr r0, _0232E1F0 ; =s_sFd
	b _0232E200
	nop
_0232E1D0: .word ov02_0234FC58
_0232E1D4: .word 0x00000106
_0232E1D8: .word 0x0000010A
_0232E1DC: .word 0x0000010E
_0232E1E0: .word SecurityType
_0232E1E4: .word 0x00000116
_0232E1E8: .word bssList
_0232E1EC: .word 0xC0A80B65
_0232E1F0: .word s_sFd
_0232E1F4: .word 0x0000FFFF
_0232E1F8: .word 0x00005790
_0232E1FC: .word randContext + 0x8
_0232E200:
	mov r1, #0
	ldr r0, [r0]
	mvn r1, r1
	cmp r0, r1
	beq _0232E20E
	bl AOSS_Close
_0232E20E:
	mov r1, #0
	ldr r0, _0232E540 ; =s_sFd
	mvn r1, r1
	str r1, [r0]
	bl AOSS_Disconnect
	cmp r0, #0
	beq _0232E232
	ldr r1, _0232E544 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E232:
	mov r0, #0x58
	bl AOSS_MALLOC
	str r0, [r5, #4]
	cmp r0, #0
	bne _0232E252
	ldr r1, _0232E544 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E252:
	ldr r0, [r5, #4]
	cmp r0, #0
	beq _0232E260
	bl AOSS_FREE
	mov r0, #0
	str r0, [r5, #4]
_0232E260:
	ldr r0, _0232E548 ; =bssList
	bl AOSSi_WLANGetBSSList
	mov r1, #0
	mvn r1, r1
	str r0, [sp, #0x28]
	cmp r0, r1
	bne _0232E284
	ldr r1, _0232E544 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E284:
	ldr r0, [r5, #4]
	bl checkAP
	cmp r0, #4
	bne _0232E2A2
	ldr r1, _0232E544 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #2
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E2A2:
	cmp r0, #0
	beq _0232E2CC
	cmp r4, r7
	blt _0232E2BE
	ldr r1, _0232E544 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #1
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E2BE:
	add r0, r6, #0
	bl AOSSi_Sleep
	add r0, r4, #1
	lsl r0, r0, #0x10
	asr r4, r0, #0x10
	b _0232E252
_0232E2CC:
	mov r0, #0
	ldr r1, [sp, #0x28]
	mvn r0, r0
	cmp r1, r0
	bne _0232E2EA
	ldr r1, _0232E544 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E2EA:
	mov r0, #0x58
	bl AOSS_MALLOC
	str r0, [r5, #0xc]
	cmp r0, #0
	bne _0232E30A
	ldr r1, _0232E544 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E30A:
	mov r1, #0
	mov r2, #0x58
	bl AOSS_Memset
	mov r4, #0
	cmp r7, #0
	ble _0232E35A
_0232E318:
	ldr r1, [r5, #0xc]
	add r0, sp, #0x74
	bl AOSSi_WLANConnect
	mov r1, #0
	mvn r1, r1
	cmp r0, r1
	bne _0232E33C
	ldr r1, _0232E544 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E33C:
	cmp r0, #0
	bne _0232E34A
	bne _0232E35A
	ldr r0, [r5, #0xc]
	ldr r0, [r0]
	cmp r0, #1
	beq _0232E35A
_0232E34A:
	add r0, r6, #0
	bl AOSSi_Sleep
	add r0, r4, #1
	lsl r0, r0, #0x10
	asr r4, r0, #0x10
	cmp r4, r7
	blt _0232E318
_0232E35A:
	cmp r4, r7
	bne _0232E372
	ldr r1, _0232E544 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E372:
	ldr r0, [r5, #0x34]
	ldr r1, [r5, #0x38]
	bl aoss_IP_sta
	ldr r1, [r5, #0x38]
	add r2, r0, #0
	str r0, [sp, #0x1c]
	bl AOSS_SetIPAddr
	cmp r0, #0
	beq _0232E3A2
	mov r0, #0xc
	bl aoss_set_error
	ldr r1, _0232E544 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E3A2:
	ldr r0, _0232E54C ; =randContext + 0x8
	mov r1, #1
	strb r1, [r0, #0x1c]
	bl aoss_release
	mov r0, #2
	add r1, r0, #0
	mov r2, #0
	bl AOSS_Socket
	ldr r1, _0232E540 ; =s_sFd
	cmp r0, #0
	str r0, [r1]
	bge _0232E3D2
	ldr r1, _0232E544 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E3D2:
	mov r1, #4
	str r1, [sp]
	ldr r1, _0232E550 ; =0x0000FFFF
	mov r2, #1
	add r3, sp, #0x54
	bl AOSS_Setsockopt
	cmp r0, #0
	bge _0232E3FE
	mov r0, #0xb
	bl aoss_set_error
	ldr r1, _0232E544 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E3FE:
	add r0, sp, #0x2c
	mov r1, #0
	mov r2, #8
	bl AOSS_Memset
	mov r1, #2
	add r0, sp, #0x2c
	strb r1, [r0, #1]
	ldr r0, [sp, #0x1c]
	bl AOSS_Htonl
	str r0, [sp, #0x30]
	ldr r0, _0232E554 ; =0x00005790
	bl AOSS_Htons
	add r1, sp, #0x2c
	strh r0, [r1, #2]
	ldr r0, _0232E540 ; =s_sFd
	add r1, sp, #0x2c
	ldr r0, [r0]
	mov r2, #8
	bl AOSS_Bind
	cmp r0, #0
	bge _0232E444
	ldr r1, _0232E544 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E444:
	ldr r3, _0232E540 ; =s_sFd
	ldr r0, [sp, #0x24]
	ldr r3, [r3]
	add r1, sp, #0x60
	add r2, sp, #0xb0
	bl SendMessage
	mov r1, #0
	mvn r1, r1
	cmp r0, r1
	bne _0232E47A
	mov r1, #1
	ldr r0, [sp, #0x24]
	lsl r1, r1, #0xc
	add r0, r0, r1
	bl aoss_set_error
	ldr r1, _0232E544 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E47A:
	ldr r0, [sp, #0x18]
	ldr r2, _0232E558 ; =0x000005F8
	mov r1, #0
	bl AOSS_Memset
	add r0, sp, #0x3c
	bl AOSS_FD_ZERO
	ldr r0, _0232E540 ; =s_sFd
	add r1, sp, #0x3c
	ldr r0, [r0]
	bl AOSS_FD_SET
	ldr r0, [sp, #0x14]
	mov r2, #0
	str r0, [sp, #0x34]
	ldr r0, [sp, #0x10]
	add r1, sp, #0x3c
	str r0, [sp, #0x38]
	add r0, sp, #0x34
	str r0, [sp]
	ldr r0, _0232E540 ; =s_sFd
	add r3, r2, #0
	ldr r0, [r0]
	add r0, r0, #1
	bl AOSS_Select
	cmp r0, #0
	bgt _0232E4F4
	ldr r0, [sp, #0x50]
	add r1, sp, #0x2c
	add r2, r0, #1
	str r2, [sp, #0x50]
	mov r0, #0x2c
	ldrsh r0, [r1, r0]
	cmp r2, r0
	ble _0232E4EA
	ldr r0, [sp, #0x24]
	cmp r0, #0
	bne _0232E4D2
	mov r0, #0xf
	bl aoss_set_error
	b _0232E4E4
_0232E4D2:
	cmp r0, #1
	bne _0232E4DE
	mov r0, #0x10
	bl aoss_set_error
	b _0232E4E4
_0232E4DE:
	mov r0, #0x11
	bl aoss_set_error
_0232E4E4:
	mov r5, #0
	mvn r5, r5
	b _0232E7D2
_0232E4EA:
	mov r0, #0x2e
	ldrsh r0, [r1, r0]
	bl AOSSi_Sleep
	b _0232E1B8
_0232E4F4:
	mov r0, #8
	str r0, [sp, #0x44]
	add r0, sp, #0x48
	str r0, [sp]
	add r0, sp, #0x44
	str r0, [sp, #4]
	ldr r0, _0232E540 ; =s_sFd
	ldr r1, [sp, #0x18]
	ldr r0, [r0]
	ldr r2, _0232E55C ; =0x000005DC
	add r1, #0xc
	mov r3, #0
	bl AOSS_Recvfrom
	ldr r1, _0232E540 ; =s_sFd
	lsl r0, r0, #0x10
	ldr r2, [r1]
	ldr r1, [sp, #0x18]
	lsr r0, r0, #0x10
	str r2, [r1]
	bl AOSS_Ntohs
	ldr r1, [sp, #0x18]
	add r2, sp, #0x50
	str r0, [r1, #4]
	ldr r0, _0232E540 ; =s_sFd
	add r3, sp, #0xb0
	ldr r0, [r0]
	str r0, [sp]
	ldr r0, [sp, #0x24]
	bl RecvMessage
	str r0, [sp, #0x20]
	cmp r0, #0x64
	bne _0232E560
	mov r5, #0
	b _0232E7D2
	nop
_0232E540: .word s_sFd
_0232E544: .word 0x00000116
_0232E548: .word bssList
_0232E54C: .word randContext + 0x8
_0232E550: .word 0x0000FFFF
_0232E554: .word 0x00005790
_0232E558: .word 0x000005F8
_0232E55C: .word 0x000005DC
_0232E560:
	mov r5, #0
	mvn r5, r5
	cmp r0, r5
	bne _0232E56A
	b _0232E7D2
_0232E56A:
	ldr r1, [sp, #0x24]
	cmp r1, r0
	bne _0232E572
	b _0232E794
_0232E572:
	cmp r0, #2
	beq _0232E578
	b _0232E78E
_0232E578:
	ldr r0, _0232E87C ; =s_sFd
	ldr r0, [r0]
	cmp r0, r5
	beq _0232E584
	bl AOSS_Close
_0232E584:
	mov r1, #0
	ldr r0, _0232E87C ; =s_sFd
	mvn r1, r1
	str r1, [r0]
	bl AOSS_Disconnect
	cmp r0, #0
	beq _0232E5A8
	ldr r1, _0232E880 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E5A8:
	mov r0, #4
	mov r4, #0
	bl AOSS_StatusExclusion
	add r1, sp, #0x2c
	mov r0, #0x30
	ldrsh r7, [r1, r0]
	ldr r5, _0232E884 ; =SecurityType
_0232E5B8:
	ldr r0, [r5, #4]
	cmp r0, #0
	beq _0232E5C6
	bl AOSS_FREE
	mov r0, #0
	str r0, [r5, #4]
_0232E5C6:
	ldr r0, _0232E888 ; =bssList
	bl AOSSi_WLANGetBSSList
	mov r1, #0
	mvn r1, r1
	cmp r0, r1
	bne _0232E5E8
	ldr r1, _0232E880 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E5E8:
	ldr r0, [r5, #4]
	bl checkAP
	cmp r0, #4
	bne _0232E606
	ldr r1, _0232E880 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #2
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E606:
	cmp r0, #0
	beq _0232E630
	cmp r4, r7
	blt _0232E622
	ldr r1, _0232E880 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #1
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E622:
	add r0, r6, #0
	bl AOSSi_Sleep
	add r0, r4, #1
	lsl r0, r0, #0x10
	asr r4, r0, #0x10
	b _0232E5B8
_0232E630:
	mov r0, #0x58
	bl AOSS_MALLOC
	ldr r1, _0232E884 ; =SecurityType
	cmp r0, #0
	str r0, [r1, #0xc]
	bne _0232E652
	ldr r1, _0232E880 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E652:
	mov r1, #0
	mov r2, #0x58
	bl AOSS_Memset
	add r1, sp, #0x2c
	mov r0, #0x30
	ldrsh r5, [r1, r0]
	mov r4, #0
	cmp r5, #0
	ble _0232E6AA
	ldr r7, _0232E884 ; =SecurityType
_0232E668:
	ldr r1, [r7, #0xc]
	add r0, sp, #0x74
	bl AOSSi_WLANConnect
	mov r1, #0
	mvn r1, r1
	cmp r0, r1
	bne _0232E68C
	ldr r1, _0232E880 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E68C:
	cmp r0, #0
	bne _0232E69A
	bne _0232E6AA
	ldr r0, [r7, #0xc]
	ldr r0, [r0]
	cmp r0, #1
	beq _0232E6AA
_0232E69A:
	add r0, r6, #0
	bl AOSSi_Sleep
	add r0, r4, #1
	lsl r0, r0, #0x10
	asr r4, r0, #0x10
	cmp r4, r5
	blt _0232E668
_0232E6AA:
	add r0, sp, #0x2c
	mov r1, #0x30
	ldrsh r0, [r0, r1]
	cmp r4, r0
	bne _0232E6C8
	ldr r0, [sp, #8]
	mov r2, #0xf
	add r1, #0xe6
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E6C8:
	ldr r1, _0232E884 ; =SecurityType
	ldr r0, [sp, #0x1c]
	ldr r1, [r1, #0x38]
	add r2, r0, #0
	bl AOSS_SetIPAddr
	cmp r0, #0
	beq _0232E6F2
	mov r0, #0xc
	bl aoss_set_error
	ldr r1, _0232E880 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E6F2:
	bl aoss_release
	mov r0, #2
	add r1, r0, #0
	mov r2, #0
	bl AOSS_Socket
	ldr r1, _0232E87C ; =s_sFd
	cmp r0, #0
	str r0, [r1]
	bge _0232E71C
	ldr r1, _0232E880 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E71C:
	mov r1, #4
	str r1, [sp]
	ldr r1, _0232E88C ; =0x0000FFFF
	mov r2, #1
	add r3, sp, #0x54
	bl AOSS_Setsockopt
	cmp r0, #0
	bge _0232E748
	mov r0, #0xb
	bl aoss_set_error
	ldr r1, _0232E880 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E748:
	add r0, sp, #0x2c
	mov r1, #0
	mov r2, #8
	bl AOSS_Memset
	mov r1, #2
	add r0, sp, #0x2c
	strb r1, [r0, #1]
	ldr r0, [sp, #0x1c]
	bl AOSS_Htonl
	str r0, [sp, #0x30]
	ldr r0, _0232E890 ; =0x00005790
	bl AOSS_Htons
	add r1, sp, #0x2c
	strh r0, [r1, #2]
	ldr r0, _0232E87C ; =s_sFd
	add r1, sp, #0x2c
	ldr r0, [r0]
	mov r2, #8
	bl AOSS_Bind
	cmp r0, #0
	bge _0232E78E
	ldr r1, _0232E880 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E78E:
	ldr r0, [sp, #0x20]
	str r0, [sp, #0x24]
	b _0232E17A
_0232E794:
	str r0, [sp, #0x24]
	add r1, sp, #0x2c
	mov r0, #0x2c
	ldrsh r0, [r1, r0]
	ldr r2, [sp, #0x50]
	cmp r2, r0
	ble _0232E7C8
	ldr r0, [sp, #0x20]
	cmp r0, #0
	bne _0232E7B0
	mov r0, #0xf
	bl aoss_set_error
	b _0232E7C2
_0232E7B0:
	cmp r0, #1
	bne _0232E7BC
	mov r0, #0x10
	bl aoss_set_error
	b _0232E7C2
_0232E7BC:
	mov r0, #0x11
	bl aoss_set_error
_0232E7C2:
	mov r5, #0
	mvn r5, r5
	b _0232E7D2
_0232E7C8:
	mov r0, #0x2e
	ldrsh r0, [r1, r0]
	bl AOSSi_Sleep
	b _0232E17A
_0232E7D2:
	ldr r0, _0232E87C ; =s_sFd
	mov r1, #0
	ldr r0, [r0]
	mvn r1, r1
	cmp r0, r1
	beq _0232E7E2
	bl AOSS_Close
_0232E7E2:
	mov r1, #0
	ldr r0, _0232E87C ; =s_sFd
	mvn r1, r1
	str r1, [r0]
	bl AOSS_Disconnect
	cmp r0, #0
	beq _0232E806
	ldr r1, _0232E880 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #0xf
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E806:
	cmp r5, #0
	beq _0232E856
	bl aoss_get_error
	sub r0, #0xf
	cmp r0, #6
	bhi _0232E842
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_0232E820: ; jump table
	.hword _0232E82E - _0232E820 - 2 ; case 0
	.hword _0232E832 - _0232E820 - 2 ; case 1
	.hword _0232E836 - _0232E820 - 2 ; case 2
	.hword _0232E842 - _0232E820 - 2 ; case 3
	.hword _0232E842 - _0232E820 - 2 ; case 4
	.hword _0232E83A - _0232E820 - 2 ; case 5
	.hword _0232E83E - _0232E820 - 2 ; case 6
_0232E82E:
	mov r2, #3
	b _0232E844
_0232E832:
	mov r2, #4
	b _0232E844
_0232E836:
	mov r2, #5
	b _0232E844
_0232E83A:
	mov r2, #7
	b _0232E844
_0232E83E:
	mov r2, #8
	b _0232E844
_0232E842:
	mov r2, #0xf
_0232E844:
	ldr r1, _0232E880 ; =0x00000116
	ldr r0, [sp, #8]
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E856:
	ldr r0, [sp, #8]
	bl AOSS_seq_data_copy
	cmp r0, #0
	beq _0232E874
	ldr r1, _0232E880 ; =0x00000116
	ldr r0, [sp, #8]
	mov r2, #6
	strb r2, [r0, r1]
	bl aoss_release
	mov r0, #0
	add sp, #0xc8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E874:
	mov r0, #0
	add sp, #0xc8
	pop {r3, r4, r5, r6, r7, pc}
	nop
_0232E87C: .word s_sFd
_0232E880: .word 0x00000116
_0232E884: .word SecurityType
_0232E888: .word bssList
_0232E88C: .word 0x0000FFFF
_0232E890: .word 0x00005790
	thumb_func_end AOSS_Init_old

	thumb_local_func_start aoss_IP_sta
aoss_IP_sta: ; 0x0232E894
	add r2, r0, #0
	and r2, r1
	mvn r1, r1
	and r0, r1
	add r0, r0, #1
	orr r0, r2
	orr r1, r2
	cmp r0, r1
	blo _0232E8AA
	mov r0, #1
	orr r0, r2
_0232E8AA:
	bx lr
	thumb_func_end aoss_IP_sta

	thumb_local_func_start aoss_release
aoss_release: ; 0x0232E8AC
	push {r3, lr}
	ldr r0, _0232E8D4 ; =SecurityType
	ldr r0, [r0, #0xc]
	cmp r0, #0
	beq _0232E8C0
	bl AOSS_FREE
	ldr r0, _0232E8D4 ; =SecurityType
	mov r1, #0
	str r1, [r0, #0xc]
_0232E8C0:
	ldr r0, _0232E8D4 ; =SecurityType
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _0232E8D2
	bl AOSS_FREE
	ldr r0, _0232E8D4 ; =SecurityType
	mov r1, #0
	str r1, [r0, #4]
_0232E8D2:
	pop {r3, pc}
	.align 2, 0
_0232E8D4: .word SecurityType
	thumb_func_end aoss_release

	thumb_local_func_start aoss_data_init
aoss_data_init: ; 0x0232E8D8
	push {r4, lr}
	add r4, r0, #0
	ldr r0, _0232E91C ; =gSeqID
	mov r1, #0
	mov r2, #8
	bl AOSS_Memset
	ldr r0, _0232E920 ; =SecurityType
	mov r1, #1
	str r1, [r0, #0x10]
	ldr r0, _0232E924 ; =gData
	mov r1, #0
	mov r2, #0x1c
	bl AOSS_Memset
	ldr r1, _0232E920 ; =SecurityType
	add r0, r4, #6
	str r0, [r1, #0x24]
	ldrh r0, [r4, #4]
	mov r3, #0
	str r0, [r1, #0x28]
	ldrh r2, [r4]
	mov r0, #0xf
	and r0, r2
	str r0, [r1, #0x2c]
	ldrb r2, [r4, #2]
	ldr r0, _0232E928 ; =randContext + 0x8
	strb r2, [r0, #0x1d]
	ldr r2, _0232E92C ; =0xC0A80B01
	str r3, [r1, #0x30]
	str r2, [r1, #0x34]
	strb r3, [r0, #0x1c]
	pop {r4, pc}
	nop
_0232E91C: .word gSeqID
_0232E920: .word SecurityType
_0232E924: .word gData
_0232E928: .word randContext + 0x8
_0232E92C: .word 0xC0A80B01
	thumb_func_end aoss_data_init

	thumb_local_func_start aoss_set_error
aoss_set_error: ; 0x0232E930
	ldr r1, _0232E938 ; =SecurityType
	str r0, [r1, #0x10]
	bx lr
	nop
_0232E938: .word SecurityType
	thumb_func_end aoss_set_error

	thumb_local_func_start aoss_get_error
aoss_get_error: ; 0x0232E93C
	ldr r0, _0232E944 ; =SecurityType
	ldr r0, [r0, #0x10]
	bx lr
	nop
_0232E944: .word SecurityType
	thumb_func_end aoss_get_error

	thumb_local_func_start AOSS_seq_data_copy
AOSS_seq_data_copy: ; 0x0232E948
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #8
	add r7, r0, #0
	ldr r0, _0232EB20 ; =SecurityInfo + 0x268
	ldr r2, _0232EB24 ; =0x00000117
	str r0, [sp, #4]
	ldr r0, _0232EB28 ; =SecurityInfo + 0x2D8
	add r4, r7, r2
	ldr r6, _0232EB2C ; =SecurityInfo + 0x8
	ldr r5, _0232EB30 ; =SecurityInfo + 0x138
	str r0, [sp]
	bne _0232E968
	mov r0, #0
	add sp, #8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232E968:
	ldr r1, _0232EB34 ; =SecurityType
	add r2, #0x3d
	ldr r0, [r1, #0x2c]
	ldr r1, [r1, #0x30]
	and r0, r1
	strh r0, [r7]
	add r0, r4, #0
	mov r1, #0
	bl AOSS_Memset
	ldrh r1, [r7]
	mov r0, #1
	tst r0, r1
	beq _0232E9E6
	add r1, r6, #0
	ldr r2, [r6, #4]
	add r0, r4, #0
	add r1, #0x30
	bl AOSS_Memcpy
	add r1, r6, #0
	ldr r2, [r6, #4]
	add r0, r4, #6
	add r1, #0x70
	bl AOSS_Memcpy
	add r0, r4, #0
	add r1, r6, #0
	ldr r2, [r6, #4]
	add r0, #0xc
	add r1, #0xb0
	bl AOSS_Memcpy
	add r0, r4, #0
	add r1, r6, #0
	ldr r2, [r6, #4]
	add r0, #0x12
	add r1, #0xf0
	bl AOSS_Memcpy
	add r0, r6, #0
	add r0, #8
	bl AOSS_Strlen
	add r1, r0, #0
	add r0, r6, #0
	add r0, #8
	bl aoss_check_str
	cmp r0, #0
	beq _0232E9D0
	b _0232EB0C
_0232E9D0:
	add r0, r6, #0
	add r0, #8
	bl AOSS_Strlen
	add r2, r0, #0
	add r0, r4, #0
	add r6, #8
	add r0, #0x18
	add r1, r6, #0
	bl AOSS_Memcpy
_0232E9E6:
	ldrh r1, [r7]
	mov r0, #2
	tst r0, r1
	beq _0232EA52
	add r0, r4, #0
	add r1, r5, #0
	ldr r2, [r5, #4]
	add r0, #0x39
	add r1, #0x30
	bl AOSS_Memcpy
	add r0, r4, #0
	add r1, r5, #0
	ldr r2, [r5, #4]
	add r0, #0x47
	add r1, #0x70
	bl AOSS_Memcpy
	add r0, r4, #0
	add r1, r5, #0
	ldr r2, [r5, #4]
	add r0, #0x55
	add r1, #0xb0
	bl AOSS_Memcpy
	add r0, r4, #0
	add r1, r5, #0
	ldr r2, [r5, #4]
	add r0, #0x63
	add r1, #0xf0
	bl AOSS_Memcpy
	add r0, r5, #0
	add r0, #8
	bl AOSS_Strlen
	add r1, r0, #0
	add r0, r5, #0
	add r0, #8
	bl aoss_check_str
	cmp r0, #0
	bne _0232EB0C
	add r0, r5, #0
	add r0, #8
	bl AOSS_Strlen
	add r2, r0, #0
	add r0, r4, #0
	add r5, #8
	add r0, #0x71
	add r1, r5, #0
	bl AOSS_Memcpy
_0232EA52:
	ldrh r1, [r7]
	mov r0, #4
	tst r0, r1
	beq _0232EAAA
	ldr r1, [sp, #4]
	ldr r0, [sp, #4]
	ldr r1, [r1, #4]
	add r0, #0x30
	sub r1, r1, #1
	bl aoss_check_str
	cmp r0, #0
	bne _0232EB0C
	ldr r2, [sp, #4]
	ldr r1, [sp, #4]
	add r0, r4, #0
	ldr r2, [r2, #4]
	add r0, #0x92
	add r1, #0x30
	bl AOSS_Memcpy
	ldr r0, [sp, #4]
	add r0, #8
	bl AOSS_Strlen
	add r1, r0, #0
	ldr r0, [sp, #4]
	add r0, #8
	bl aoss_check_str
	cmp r0, #0
	bne _0232EB0C
	ldr r0, [sp, #4]
	add r0, #8
	bl AOSS_Strlen
	ldr r1, [sp, #4]
	add r2, r0, #0
	add r0, r4, #0
	add r1, #8
	add r0, #0xd2
	str r1, [sp, #4]
	bl AOSS_Memcpy
_0232EAAA:
	ldrh r1, [r7]
	mov r0, #8
	tst r0, r1
	beq _0232EB02
	ldr r1, [sp]
	ldr r0, [sp]
	ldr r1, [r1, #4]
	add r0, #0x30
	sub r1, r1, #1
	bl aoss_check_str
	cmp r0, #0
	bne _0232EB0C
	ldr r2, [sp]
	ldr r1, [sp]
	add r0, r4, #0
	ldr r2, [r2, #4]
	add r0, #0xf3
	add r1, #0x30
	bl AOSS_Memcpy
	ldr r0, [sp]
	add r0, #8
	bl AOSS_Strlen
	add r1, r0, #0
	ldr r0, [sp]
	add r0, #8
	bl aoss_check_str
	cmp r0, #0
	bne _0232EB0C
	ldr r0, [sp]
	add r0, #8
	bl AOSS_Strlen
	add r2, r0, #0
	ldr r0, _0232EB38 ; =0x00000133
	ldr r1, [sp]
	add r0, r4, r0
	add r1, #8
	str r1, [sp]
	bl AOSS_Memcpy
_0232EB02:
	ldr r1, _0232EB3C ; =0x00000116
	mov r0, #0
	add sp, #8
	strb r0, [r7, r1]
	pop {r3, r4, r5, r6, r7, pc}
_0232EB0C:
	mov r2, #0x55
	add r0, r4, #0
	mov r1, #0
	lsl r2, r2, #2
	bl AOSS_Memset
	mov r0, #0
	mvn r0, r0
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0232EB20: .word SecurityInfo + 0x268
_0232EB24: .word 0x00000117
_0232EB28: .word SecurityInfo + 0x2D8
_0232EB2C: .word SecurityInfo + 0x8
_0232EB30: .word SecurityInfo + 0x138
_0232EB34: .word SecurityType
_0232EB38: .word 0x00000133
_0232EB3C: .word 0x00000116
	thumb_func_end AOSS_seq_data_copy

	thumb_local_func_start aoss_check_str
aoss_check_str: ; 0x0232EB40
	mov r3, #0
	cmp r1, #0
	ble _0232EB5E
_0232EB46:
	ldrb r2, [r0]
	add r0, r0, #1
	cmp r2, #0x20
	blo _0232EB52
	cmp r2, #0x7f
	bls _0232EB58
_0232EB52:
	mov r0, #0
	mvn r0, r0
	bx lr
_0232EB58:
	add r3, r3, #1
	cmp r3, r1
	blt _0232EB46
_0232EB5E:
	mov r0, #0
	bx lr
	.align 2, 0
	thumb_func_end aoss_check_str

	thumb_local_func_start checkAP
checkAP: ; 0x0232EB64
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #8
	add r5, r0, #0
	ldr r0, [r5]
	mov r4, #0
	str r4, [sp, #4]
	str r0, [sp]
	cmp r0, #0
	bne _0232EB7C
	add sp, #8
	mov r0, #5
	pop {r3, r4, r5, r6, r7, pc}
_0232EB7C:
	cmp r0, #0x40
	bls _0232EB84
	mov r0, #0x40
	str r0, [sp]
_0232EB84:
	ldr r0, [sp]
	mov r7, #0
	cmp r0, #0
	ble _0232EBC6
	add r6, r5, #0
	add r6, #8
_0232EB90:
	ldr r1, [r5, #0x54]
	mov r0, #1
	tst r0, r1
	beq _0232EBBA
	ldr r0, _0232EBDC ; =ov02_02352FC4
	bl AOSS_Strlen
	ldr r1, [r5, #4]
	cmp r1, r0
	bne _0232EBBA
	ldr r0, _0232EBDC ; =ov02_02352FC4
	bl AOSS_Strlen
	add r2, r0, #0
	ldr r1, _0232EBDC ; =ov02_02352FC4
	add r0, r6, #0
	bl AOSS_Memcmp
	cmp r0, #0
	bne _0232EBBA
	add r4, r4, #1
_0232EBBA:
	ldr r0, [sp]
	add r7, r7, #1
	add r5, #0x54
	add r6, #0x54
	cmp r7, r0
	blt _0232EB90
_0232EBC6:
	cmp r4, #1
	ble _0232EBCE
	mov r0, #4
	str r0, [sp, #4]
_0232EBCE:
	cmp r4, #0
	bne _0232EBD6
	mov r0, #5
	str r0, [sp, #4]
_0232EBD6:
	ldr r0, [sp, #4]
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0232EBDC: .word ov02_02352FC4
	thumb_func_end checkAP

	thumb_local_func_start AOSS_set_APInfo
AOSS_set_APInfo: ; 0x0232EBE0
	push {r4, lr}
	add r4, r0, #0
	ldr r0, _0232EC1C ; =ov02_02352FC4
	bl AOSS_Strlen
	str r0, [r4]
	ldr r1, _0232EC1C ; =ov02_02352FC4
	ldr r2, [r4]
	add r0, r4, #4
	bl AOSS_Memcpy
	mov r0, #1
	str r0, [r4, #0x24]
	ldr r0, _0232EC20 ; =ov02_02352FD0
	bl AOSS_Strlen
	add r2, r0, #0
	str r0, [r4, #0x28]
	cmp r2, #0xd
	bls _0232EC0E
	mov r0, #0
	mvn r0, r0
	pop {r4, pc}
_0232EC0E:
	add r4, #0x2c
	ldr r1, _0232EC20 ; =ov02_02352FD0
	add r0, r4, #0
	bl AOSS_Memcpy
	mov r0, #0
	pop {r4, pc}
	.align 2, 0
_0232EC1C: .word ov02_02352FC4
_0232EC20: .word ov02_02352FD0
	thumb_func_end AOSS_set_APInfo

	thumb_local_func_start MakeSendSeqID
MakeSendSeqID: ; 0x0232EC24
	push {r3, r4, r5, r6, r7, lr}
	add r6, r0, #0
	add r5, r1, #0
	add r7, r2, #0
	mov r4, #0
	cmp r6, #0
	ble _0232EC52
_0232EC32:
	add r0, r5, #0
	add r1, r7, #0
	mov r2, #6
	bl AOSS_Memcpy
	bl AOSS_Rand
	strh r0, [r5, #6]
	ldrh r0, [r5, #6]
	bl AOSS_Htons
	strh r0, [r5, #6]
	add r4, r4, #1
	add r5, #8
	cmp r4, r6
	blt _0232EC32
_0232EC52:
	pop {r3, r4, r5, r6, r7, pc}
	thumb_func_end MakeSendSeqID

	thumb_local_func_start AOSS_StatusExclusion
AOSS_StatusExclusion: ; 0x0232EC54
	push {r3, lr}
	mov r1, #0
	mvn r1, r1
	cmp r0, r1
	bne _0232EC66
	ldr r1, _0232EC7C ; =s_sFd
	str r0, [r1, #4]
	mov r0, #0
	pop {r3, pc}
_0232EC66:
	ldr r1, _0232EC7C ; =s_sFd
	ldr r2, [r1, #4]
	cmp r2, r0
	beq _0232EC76
	str r0, [r1, #4]
	bl AOSSi_Status
	pop {r3, pc}
_0232EC76:
	mov r0, #0
	pop {r3, pc}
	nop
_0232EC7C: .word s_sFd
	thumb_func_end AOSS_StatusExclusion

	thumb_local_func_start RecvMessage
RecvMessage: ; 0x0232EC80
	push {r3, r4, r5, r6, r7, lr}
	add r6, r1, #0
	add r5, r0, #0
	ldrh r0, [r6, #0xc]
	add r7, r6, #0
	add r4, r2, #0
	str r3, [sp]
	add r7, #0xc
	bl AOSS_Ntohs
	cmp r0, #1
	bhs _0232ECA2
	ldr r0, [r4]
	add r0, r0, #1
	str r0, [r4]
	add r0, r5, #0
	pop {r3, r4, r5, r6, r7, pc}
_0232ECA2:
	ldrb r0, [r7, #0xf]
	cmp r0, #0x11
	beq _0232ECB2
	ldr r0, [r4]
	add r0, r0, #1
	str r0, [r4]
	add r0, r5, #0
	pop {r3, r4, r5, r6, r7, pc}
_0232ECB2:
	add r0, r6, #0
	add r0, #0xc
	bl DecodePacket
	cmp r0, #0
	ble _0232ECC8
	ldr r0, [r4]
	add r0, r0, #1
	str r0, [r4]
	add r0, r5, #0
	pop {r3, r4, r5, r6, r7, pc}
_0232ECC8:
	ldrh r0, [r7, #6]
	bl AOSS_Ntohs
	ldr r1, _0232ED14 ; =0x00001010
	cmp r0, r1
	beq _0232ECE2
	ldr r1, _0232ED18 ; =0x00002010
	cmp r0, r1
	beq _0232ECF2
	ldr r1, _0232ED1C ; =0x00003010
	cmp r0, r1
	beq _0232ED02
	b _0232ED10
_0232ECE2:
	ldr r3, [sp]
	add r0, r5, #0
	add r1, r6, #0
	add r2, r4, #0
	bl AstsSetInitRes
	add r5, r0, #0
	b _0232ED10
_0232ECF2:
	ldr r3, [sp]
	add r0, r5, #0
	add r1, r6, #0
	add r2, r4, #0
	bl AstsSetSecureRes
	add r5, r0, #0
	b _0232ED10
_0232ED02:
	ldr r3, [sp]
	add r0, r5, #0
	add r1, r6, #0
	add r2, r4, #0
	bl AstsRestartRes
	add r5, r0, #0
_0232ED10:
	add r0, r5, #0
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0232ED14: .word 0x00001010
_0232ED18: .word 0x00002010
_0232ED1C: .word 0x00003010
	thumb_func_end RecvMessage

	thumb_local_func_start AstsSetInitRes
AstsSetInitRes: ; 0x0232ED20
	push {r3, r4, r5, r6, r7, lr}
	add r6, r0, #0
	add r5, r2, #0
	cmp r6, #0
	beq _0232ED32
	ldr r1, [r5]
	add r1, r1, #1
	str r1, [r5]
	pop {r3, r4, r5, r6, r7, pc}
_0232ED32:
	add r7, r1, #0
	add r7, #0xc
	add r4, r1, #0
	add r1, r7, #0
	add r0, r3, #0
	add r1, #0x10
	add r4, #0x24
	bl CheckRecvSeqID
	cmp r0, #0
	bge _0232ED52
	ldr r0, [r5]
	add r0, r0, #1
	str r0, [r5]
	add r0, r6, #0
	pop {r3, r4, r5, r6, r7, pc}
_0232ED52:
	ldrh r0, [r4, #2]
	bl AOSS_Ntohs
	cmp r0, #0
	bne _0232ED66
	ldr r0, [r5]
	add r0, r0, #1
	str r0, [r5]
	add r0, r6, #0
	pop {r3, r4, r5, r6, r7, pc}
_0232ED66:
	ldrb r0, [r4]
	cmp r0, #7
	bne _0232EDA4
	ldr r0, [r4, #4]
	bl AOSS_Ntohl
	mov r1, #1
	mvn r1, r1
	cmp r0, r1
	bne _0232ED82
	mov r0, #0x14
	bl aoss_set_error
	b _0232ED9E
_0232ED82:
	ldr r0, [r4, #4]
	bl AOSS_Ntohl
	mov r1, #2
	mvn r1, r1
	cmp r0, r1
	bne _0232ED98
	mov r0, #0x15
	bl aoss_set_error
	b _0232ED9E
_0232ED98:
	mov r0, #0x18
	bl aoss_set_error
_0232ED9E:
	mov r0, #0
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232EDA4:
	cmp r0, #1
	beq _0232EDB2
	ldr r0, [r5]
	add r0, r0, #1
	str r0, [r5]
	add r0, r6, #0
	pop {r3, r4, r5, r6, r7, pc}
_0232EDB2:
	ldr r1, _0232EDF4 ; =ProductInfo
	add r0, r4, #4
	bl GetProductInfo
	cmp r0, #0
	bge _0232EDDC
	mov r1, #1
	mvn r1, r1
	cmp r0, r1
	bne _0232EDD2
	mov r0, #0x16
	bl aoss_set_error
	mov r0, #0
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232EDD2:
	ldr r0, [r5]
	add r0, r0, #1
	str r0, [r5]
	add r0, r6, #0
	pop {r3, r4, r5, r6, r7, pc}
_0232EDDC:
	ldrh r0, [r7, #0xc]
	bl AOSS_Ntohs
	bl GetSecurityType
	ldr r1, _0232EDF8 ; =SecurityType
	str r0, [r1]
	mov r0, #0
	str r0, [r5]
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
	nop
_0232EDF4: .word ProductInfo
_0232EDF8: .word SecurityType
	thumb_func_end AstsSetInitRes

	thumb_local_func_start AstsSetSecureRes
AstsSetSecureRes: ; 0x0232EDFC
	push {r3, r4, r5, r6, r7, lr}
	add r6, r0, #0
	add r5, r2, #0
	cmp r6, #1
	beq _0232EE0E
	ldr r1, [r5]
	add r1, r1, #1
	str r1, [r5]
	pop {r3, r4, r5, r6, r7, pc}
_0232EE0E:
	add r7, r1, #0
	add r7, #0xc
	add r4, r1, #0
	add r3, #8
	add r1, r7, #0
	add r0, r3, #0
	add r1, #0x10
	add r4, #0x24
	bl CheckRecvSeqID
	cmp r0, #0
	bge _0232EE30
	ldr r0, [r5]
	add r0, r0, #1
	str r0, [r5]
	add r0, r6, #0
	pop {r3, r4, r5, r6, r7, pc}
_0232EE30:
	ldrh r0, [r4, #2]
	bl AOSS_Ntohs
	cmp r0, #0
	bne _0232EE44
	ldr r0, [r5]
	add r0, r0, #1
	str r0, [r5]
	add r0, r6, #0
	pop {r3, r4, r5, r6, r7, pc}
_0232EE44:
	ldrb r0, [r4]
	cmp r0, #7
	bne _0232EE82
	ldr r0, [r4, #4]
	bl AOSS_Ntohl
	mov r1, #1
	mvn r1, r1
	cmp r0, r1
	bne _0232EE60
	mov r0, #0x14
	bl aoss_set_error
	b _0232EE7C
_0232EE60:
	ldr r0, [r4, #4]
	bl AOSS_Ntohl
	mov r1, #2
	mvn r1, r1
	cmp r0, r1
	bne _0232EE76
	mov r0, #0x15
	bl aoss_set_error
	b _0232EE7C
_0232EE76:
	mov r0, #0x18
	bl aoss_set_error
_0232EE7C:
	mov r0, #0
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232EE82:
	mov r2, #0x6a
	ldr r0, _0232EEC8 ; =SecurityInfo
	mov r1, #0
	lsl r2, r2, #4
	bl AOSS_Memset
	ldrh r0, [r7, #0xa]
	bl AOSS_Ntohs
	add r2, r0, #0
	ldr r0, _0232EECC ; =ProductInfo
	ldr r3, _0232EEC8 ; =SecurityInfo
	str r0, [sp]
	mov r0, #0
	add r1, r4, #0
	bl GetSecurityData
	cmp r0, #0
	bge _0232EEB2
	ldr r0, [r5]
	add r0, r0, #1
	str r0, [r5]
	add r0, r6, #0
	pop {r3, r4, r5, r6, r7, pc}
_0232EEB2:
	ldr r0, _0232EED0 ; =SecurityType
	ldr r1, [r0, #0x30]
	ldr r0, [r0, #0x2c]
	tst r0, r1
	bne _0232EEC0
	add r0, r6, #0
	pop {r3, r4, r5, r6, r7, pc}
_0232EEC0:
	mov r0, #0
	str r0, [r5]
	mov r0, #2
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0232EEC8: .word SecurityInfo
_0232EECC: .word ProductInfo
_0232EED0: .word SecurityType
	thumb_func_end AstsSetSecureRes

	thumb_local_func_start AstsRestartRes
AstsRestartRes: ; 0x0232EED4
	push {r4, r5, r6, lr}
	add r6, r0, #0
	add r5, r2, #0
	cmp r6, #2
	beq _0232EEE6
	ldr r1, [r5]
	add r1, r1, #1
	str r1, [r5]
	pop {r4, r5, r6, pc}
_0232EEE6:
	add r4, r1, #0
	add r3, #0x10
	add r1, #0xc
	add r0, r3, #0
	add r1, #0x10
	add r4, #0x24
	bl CheckRecvSeqID
	cmp r0, #0
	bge _0232EF04
	ldr r0, [r5]
	add r0, r0, #1
	str r0, [r5]
	add r0, r6, #0
	pop {r4, r5, r6, pc}
_0232EF04:
	ldrb r0, [r4]
	cmp r0, #7
	beq _0232EF14
	ldr r0, [r5]
	add r0, r0, #1
	str r0, [r5]
	add r0, r6, #0
	pop {r4, r5, r6, pc}
_0232EF14:
	ldrh r0, [r4, #2]
	bl AOSS_Ntohs
	cmp r0, #0
	bne _0232EF28
	ldr r0, [r5]
	add r0, r0, #1
	str r0, [r5]
	add r0, r6, #0
	pop {r4, r5, r6, pc}
_0232EF28:
	ldr r0, [r4, #4]
	bl AOSS_Ntohl
	cmp r0, #0
	bne _0232EF36
	mov r0, #0x64
	pop {r4, r5, r6, pc}
_0232EF36:
	ldr r0, [r4, #4]
	bl AOSS_Ntohl
	mov r1, #1
	mvn r1, r1
	cmp r0, r1
	bne _0232EF50
	mov r0, #0x14
	bl aoss_set_error
	mov r0, #0
	mvn r0, r0
	pop {r4, r5, r6, pc}
_0232EF50:
	ldr r0, [r4, #4]
	bl AOSS_Ntohl
	mov r1, #2
	mvn r1, r1
	cmp r0, r1
	bne _0232EF6A
	mov r0, #0x15
	bl aoss_set_error
	mov r0, #0
	mvn r0, r0
	pop {r4, r5, r6, pc}
_0232EF6A:
	mov r0, #0x18
	bl aoss_set_error
	mov r0, #0
	mvn r0, r0
	pop {r4, r5, r6, pc}
	.align 2, 0
	thumb_func_end AstsRestartRes

	thumb_local_func_start DecodePacket
DecodePacket: ; 0x0232EF78
	push {r4, r5, r6, r7, lr}
	sub sp, #0x14
	add r5, r0, #0
	add r1, r5, #0
	add r4, r5, #0
	add r0, sp, #0xc
	add r1, #0x10
	mov r2, #8
	add r4, #0x18
	bl AOSS_Memcpy
	ldr r0, _0232F064 ; =ov02_02352FD0
	bl AOSS_Strlen
	add r3, r0, #0
	ldr r2, _0232F064 ; =ov02_02352FD0
	add r0, sp, #0xc
	mov r1, #8
	bl CryptSeqNo
	mov r1, #0
	mvn r1, r1
	cmp r0, r1
	bne _0232EFB6
	mov r0, #2
	bl aoss_set_error
	mov r0, #0x63
	add sp, #0x14
	mvn r0, r0
	pop {r4, r5, r6, r7, pc}
_0232EFB6:
	ldrh r0, [r5, #6]
	bl AOSS_Ntohs
	add r1, sp, #0xc
	bl CheckSeqID
	cmp r0, #0
	bne _0232F05E
	ldrh r0, [r5, #6]
	bl AOSS_Ntohs
	mov r1, #1
	lsl r1, r1, #0xc
	cmp r0, r1
	bne _0232EFDE
	ldr r0, _0232F068 ; =gSeqID
	add r1, sp, #0xc
	mov r2, #8
	bl AOSS_Memcpy
_0232EFDE:
	ldrh r0, [r5, #0xc]
	bl AOSS_Ntohs
	mov r1, #0xf
	tst r0, r1
	bne _0232EFF0
	add sp, #0x14
	mov r0, #0
	pop {r4, r5, r6, r7, pc}
_0232EFF0:
	ldrh r0, [r4]
	bl AOSS_Ntohs
	add r6, r0, #0
	bl AOSS_MALLOC
	add r7, r0, #0
	bne _0232F00C
	mov r0, #2
	bl aoss_set_error
	add sp, #0x14
	mov r0, #0x64
	pop {r4, r5, r6, r7, pc}
_0232F00C:
	add r0, r4, #2
	str r0, [sp]
	ldr r0, _0232F068 ; =gSeqID
	add r1, r7, #0
	str r0, [sp, #4]
	mov r0, #8
	str r0, [sp, #8]
	ldrb r3, [r5, #0xe]
	add r0, r4, #4
	add r2, r6, #0
	bl DecodeRC4
	cmp r0, #0
	bge _0232F042
	add r0, r7, #0
	bl AOSS_FREE
	bl aoss_get_error
	cmp r0, #2
	bne _0232F03C
	add sp, #0x14
	mov r0, #0x64
	pop {r4, r5, r6, r7, pc}
_0232F03C:
	add sp, #0x14
	mov r0, #0xc8
	pop {r4, r5, r6, r7, pc}
_0232F042:
	add r0, r4, #0
	add r1, r7, #0
	add r2, r6, #0
	bl AOSS_Memcpy
	lsl r0, r6, #0x10
	lsr r0, r0, #0x10
	bl AOSS_Htons
	strh r0, [r5, #0xa]
	add r0, r7, #0
	bl AOSS_FREE
	mov r0, #0
_0232F05E:
	add sp, #0x14
	pop {r4, r5, r6, r7, pc}
	nop
_0232F064: .word ov02_02352FD0
_0232F068: .word gSeqID
	thumb_func_end DecodePacket

	thumb_local_func_start CheckSeqID
CheckSeqID: ; 0x0232F06C
	push {r4, r5, r6, lr}
	mov r4, #0
	ldr r6, _0232F0AC ; =gSeqID
	add r5, r4, #0
	add r3, r4, #0
_0232F076:
	ldrb r2, [r6]
	cmp r2, #0
	beq _0232F080
	mov r5, #1
	b _0232F088
_0232F080:
	add r3, r3, #1
	add r6, r6, #1
	cmp r3, #6
	blt _0232F076
_0232F088:
	cmp r5, #0
	beq _0232F09C
	ldr r0, _0232F0AC ; =gSeqID
	mov r2, #6
	bl AOSS_Memcmp
	cmp r0, #0
	beq _0232F0A6
	mov r4, #1
	b _0232F0A6
_0232F09C:
	mov r1, #1
	lsl r1, r1, #0xc
	cmp r0, r1
	beq _0232F0A6
	mov r4, #2
_0232F0A6:
	add r0, r4, #0
	pop {r4, r5, r6, pc}
	nop
_0232F0AC: .word gSeqID
	thumb_func_end CheckSeqID

	thumb_local_func_start CheckRecvSeqID
CheckRecvSeqID: ; 0x0232F0B0
	push {r4, r5, r6, lr}
	add r6, r0, #0
	ldr r0, _0232F0F8 ; =ov02_02352FD0
	add r5, r1, #0
	mov r4, #0
	bl AOSS_Strlen
	add r3, r0, #0
	ldr r2, _0232F0F8 ; =ov02_02352FD0
	add r0, r5, #0
	mov r1, #8
	bl CryptSeqNo
	add r0, r6, #0
	add r1, r5, #0
	mov r2, #6
	bl AOSS_Memcmp
	cmp r0, #0
	beq _0232F0DC
	sub r4, r4, #1
	b _0232F0F2
_0232F0DC:
	ldrh r0, [r6, #6]
	bl AOSS_Ntohs
	add r6, r0, #0
	ldrh r0, [r5, #6]
	bl AOSS_Ntohs
	add r1, r6, #1
	cmp r1, r0
	beq _0232F0F2
	sub r4, r4, #2
_0232F0F2:
	add r0, r4, #0
	pop {r4, r5, r6, pc}
	nop
_0232F0F8: .word ov02_02352FD0
	thumb_func_end CheckRecvSeqID

	thumb_local_func_start GetProductInfo
GetProductInfo: ; 0x0232F0FC
	push {r3, r4, r5, r6, r7, lr}
	add r5, r1, #0
	mov r2, #0x41
	add r6, r0, #0
	add r0, r5, #0
	mov r1, #0
	lsl r2, r2, #2
	bl AOSS_Memset
	add r7, r5, #0
	add r4, r6, #0
	add r7, #0x80
_0232F114:
	ldrh r0, [r4, #2]
	bl AOSS_Ntohs
	add r2, r0, #0
	cmp r2, #0
	bgt _0232F126
	mov r0, #0
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232F126:
	ldrb r0, [r4]
	cmp r0, #6
	bhi _0232F19C
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_0232F138: ; jump table
	.hword _0232F146 - _0232F138 - 2 ; case 0
	.hword _0232F150 - _0232F138 - 2 ; case 1
	.hword _0232F15A - _0232F138 - 2 ; case 2
	.hword _0232F168 - _0232F138 - 2 ; case 3
	.hword _0232F168 - _0232F138 - 2 ; case 4
	.hword _0232F178 - _0232F138 - 2 ; case 5
	.hword _0232F18A - _0232F138 - 2 ; case 6
_0232F146:
	add r0, r5, #0
	add r1, r4, #6
	bl AOSS_Memcpy
	b _0232F1A2
_0232F150:
	add r0, r7, #0
	add r1, r4, #6
	bl AOSS_Memcpy
	b _0232F1A2
_0232F15A:
	mov r0, #1
	lsl r0, r0, #8
	add r0, r5, r0
	add r1, r4, #6
	bl AOSS_Memcpy
	b _0232F1A2
_0232F168:
	ldrb r0, [r4, #6]
	bl AOSS_Ntohs
	cmp r0, #0
	bgt _0232F1A2
	mov r0, #1
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232F178:
	add r0, r4, #6
	add r1, r2, #0
	bl aoss_get_bin
	bl AOSS_Ntohl
	ldr r1, _0232F1B4 ; =SecurityType
	str r0, [r1, #0x34]
	b _0232F1A2
_0232F18A:
	add r0, r4, #6
	add r1, r2, #0
	bl aoss_get_bin
	bl AOSS_Ntohl
	ldr r1, _0232F1B4 ; =SecurityType
	str r0, [r1, #0x38]
	b _0232F1A2
_0232F19C:
	mov r0, #0
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232F1A2:
	ldrh r0, [r4, #4]
	cmp r0, #0
	beq _0232F1B0
	bl AOSS_Ntohs
	add r4, r6, r0
	b _0232F114
_0232F1B0:
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0232F1B4: .word SecurityType
	thumb_func_end GetProductInfo

	thumb_local_func_start aoss_get_bin
aoss_get_bin: ; 0x0232F1B8
	push {r4, r5}
	mov r3, #0
	sub r2, r1, #1
	add r5, r0, r2
	add r4, r3, #0
	cmp r1, #0
	ble _0232F1D4
_0232F1C6:
	ldrb r0, [r5]
	lsl r2, r3, #8
	add r4, r4, #1
	sub r5, r5, #1
	add r3, r2, r0
	cmp r4, r1
	blt _0232F1C6
_0232F1D4:
	add r0, r3, #0
	pop {r4, r5}
	bx lr
	.align 2, 0
	thumb_func_end aoss_get_bin

	thumb_local_func_start GetWEPData
GetWEPData: ; 0x0232F1DC
	push {r4, r5, r6, r7, lr}
	sub sp, #0x14
	add r6, r1, #0
	add r5, r0, #6
	add r0, r6, #0
	str r0, [sp, #0xc]
	add r0, #8
	str r0, [sp, #0xc]
	add r0, r6, #0
	str r0, [sp, #8]
	add r0, #0xf0
	str r0, [sp, #8]
	add r0, r6, #0
	str r0, [sp, #4]
	add r0, #0xb0
	str r0, [sp, #4]
	add r0, r6, #0
	str r0, [sp]
	add r0, #0x70
	add r7, r6, #0
	str r0, [sp]
	add r7, #0x30
	str r5, [sp, #0x10]
_0232F20A:
	ldrh r0, [r5, #2]
	bl AOSS_Ntohs
	add r4, r0, #0
	ldrb r0, [r5]
	cmp r0, #0x21
	bgt _0232F242
	bge _0232F260
	cmp r0, #0x15
	bgt _0232F23C
	add r1, r0, #0
	sub r1, #0x10
	bmi _0232F278
	add r1, r1, r1
	add r1, pc
	ldrh r1, [r1, #6]
	lsl r1, r1, #0x10
	asr r1, r1, #0x10
	add pc, r1
_0232F230: ; jump table
	.hword _0232F254 - _0232F230 - 2 ; case 0
	.hword _0232F254 - _0232F230 - 2 ; case 1
	.hword _0232F254 - _0232F230 - 2 ; case 2
	.hword _0232F254 - _0232F230 - 2 ; case 3
	.hword _0232F278 - _0232F230 - 2 ; case 4
	.hword _0232F26C - _0232F230 - 2 ; case 5
_0232F23C:
	cmp r0, #0x20
	beq _0232F260
	b _0232F278
_0232F242:
	cmp r0, #0x23
	bgt _0232F24E
	bge _0232F260
	cmp r0, #0x22
	beq _0232F260
	b _0232F278
_0232F24E:
	cmp r0, #0x25
	beq _0232F26C
	b _0232F278
_0232F254:
	cmp r4, #5
	bls _0232F278
	mov r0, #0
	add sp, #0x14
	mvn r0, r0
	pop {r4, r5, r6, r7, pc}
_0232F260:
	cmp r4, #0xd
	bls _0232F278
	mov r0, #0
	add sp, #0x14
	mvn r0, r0
	pop {r4, r5, r6, r7, pc}
_0232F26C:
	cmp r4, #0x21
	bls _0232F278
	mov r0, #0
	add sp, #0x14
	mvn r0, r0
	pop {r4, r5, r6, r7, pc}
_0232F278:
	cmp r0, #0x21
	bgt _0232F2A6
	bge _0232F2C6
	cmp r0, #0x15
	bgt _0232F2A0
	add r1, r0, #0
	sub r1, #0x10
	bmi _0232F310
	add r1, r1, r1
	add r1, pc
	ldrh r1, [r1, #6]
	lsl r1, r1, #0x10
	asr r1, r1, #0x10
	add pc, r1
_0232F294: ; jump table
	.hword _0232F2B8 - _0232F294 - 2 ; case 0
	.hword _0232F2C6 - _0232F294 - 2 ; case 1
	.hword _0232F2D4 - _0232F294 - 2 ; case 2
	.hword _0232F2E2 - _0232F294 - 2 ; case 3
	.hword _0232F310 - _0232F294 - 2 ; case 4
	.hword _0232F2F0 - _0232F294 - 2 ; case 5
_0232F2A0:
	cmp r0, #0x20
	beq _0232F2B8
	b _0232F310
_0232F2A6:
	cmp r0, #0x23
	bgt _0232F2B2
	bge _0232F2E2
	cmp r0, #0x22
	beq _0232F2D4
	b _0232F310
_0232F2B2:
	cmp r0, #0x25
	beq _0232F2F0
	b _0232F310
_0232F2B8:
	add r0, r7, #0
	add r1, r5, #6
	add r2, r4, #0
	bl AOSS_Memcpy
	str r4, [r6, #4]
	b _0232F318
_0232F2C6:
	ldr r0, [sp]
	add r1, r5, #6
	add r2, r4, #0
	bl AOSS_Memcpy
	str r4, [r6, #4]
	b _0232F318
_0232F2D4:
	ldr r0, [sp, #4]
	add r1, r5, #6
	add r2, r4, #0
	bl AOSS_Memcpy
	str r4, [r6, #4]
	b _0232F318
_0232F2E2:
	ldr r0, [sp, #8]
	add r1, r5, #6
	add r2, r4, #0
	bl AOSS_Memcpy
	str r4, [r6, #4]
	b _0232F318
_0232F2F0:
	cmp r4, #0
	beq _0232F304
	add r0, r5, r4
	ldrb r0, [r0, #5]
	cmp r0, #0
	beq _0232F304
	mov r0, #0
	add sp, #0x14
	mvn r0, r0
	pop {r4, r5, r6, r7, pc}
_0232F304:
	ldr r0, [sp, #0xc]
	add r1, r5, #6
	add r2, r4, #0
	bl AOSS_Memcpy
	b _0232F318
_0232F310:
	mov r0, #0
	add sp, #0x14
	mvn r0, r0
	pop {r4, r5, r6, r7, pc}
_0232F318:
	ldrh r0, [r5, #4]
	cmp r0, #0
	beq _0232F328
	bl AOSS_Ntohs
	ldr r1, [sp, #0x10]
	add r5, r1, r0
	b _0232F20A
_0232F328:
	mov r0, #0
	add sp, #0x14
	pop {r4, r5, r6, r7, pc}
	.align 2, 0
	thumb_func_end GetWEPData

	thumb_local_func_start GetWPAData
GetWPAData: ; 0x0232F330
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #8
	add r6, r1, #0
	add r4, r0, #6
	add r0, r6, #0
	str r0, [sp]
	add r0, #8
	add r7, r6, #0
	str r0, [sp]
	add r7, #0x30
	str r4, [sp, #4]
_0232F346:
	ldrh r0, [r4, #2]
	bl AOSS_Ntohs
	add r5, r0, #0
	ldrb r0, [r4]
	cmp r0, #0x35
	bgt _0232F35C
	bge _0232F376
	cmp r0, #0x30
	beq _0232F36A
	b _0232F382
_0232F35C:
	cmp r0, #0x40
	bgt _0232F364
	beq _0232F36A
	b _0232F382
_0232F364:
	cmp r0, #0x45
	beq _0232F376
	b _0232F382
_0232F36A:
	cmp r5, #0x40
	bls _0232F382
	mov r0, #0
	add sp, #8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232F376:
	cmp r5, #0x21
	bls _0232F382
	mov r0, #0
	add sp, #8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232F382:
	cmp r0, #0x35
	bgt _0232F38E
	bge _0232F3AA
	cmp r0, #0x30
	beq _0232F39C
	b _0232F3CA
_0232F38E:
	cmp r0, #0x40
	bgt _0232F396
	beq _0232F39C
	b _0232F3CA
_0232F396:
	cmp r0, #0x45
	beq _0232F3AA
	b _0232F3CA
_0232F39C:
	add r0, r7, #0
	add r1, r4, #6
	add r2, r5, #0
	bl AOSS_Memcpy
	str r5, [r6, #4]
	b _0232F3D2
_0232F3AA:
	cmp r5, #0
	beq _0232F3BE
	add r0, r4, r5
	ldrb r0, [r0, #5]
	cmp r0, #0
	beq _0232F3BE
	mov r0, #0
	add sp, #8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232F3BE:
	ldr r0, [sp]
	add r1, r4, #6
	add r2, r5, #0
	bl AOSS_Memcpy
	b _0232F3D2
_0232F3CA:
	mov r0, #0
	add sp, #8
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232F3D2:
	ldrh r0, [r4, #4]
	cmp r0, #0
	beq _0232F3E2
	bl AOSS_Ntohs
	ldr r1, [sp, #4]
	add r4, r1, r0
	b _0232F346
_0232F3E2:
	mov r0, #0
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
	thumb_func_end GetWPAData

	thumb_local_func_start GetBssidData
GetBssidData: ; 0x0232F3E8
	push {r3, r4, r5, lr}
	add r4, r0, #6
	ldrh r0, [r4, #2]
	add r5, r1, #0
	bl AOSS_Ntohs
	add r2, r0, #0
	cmp r2, #0
	bgt _0232F400
	mov r0, #0
	mvn r0, r0
	pop {r3, r4, r5, pc}
_0232F400:
	ldrb r0, [r4]
	cmp r0, #0x70
	beq _0232F40C
	mov r0, #0
	mvn r0, r0
	pop {r3, r4, r5, pc}
_0232F40C:
	add r0, r5, #0
	add r1, r4, #6
	bl AOSS_Memcpy
	mov r0, #0
	pop {r3, r4, r5, pc}
	thumb_func_end GetBssidData

	thumb_local_func_start GetSecurityData
GetSecurityData: ; 0x0232F418
	push {r4, r5, r6, r7, lr}
	sub sp, #0x14
	add r6, r2, #0
	str r0, [sp]
	add r4, r1, #0
	mov r5, #0
	str r3, [sp, #4]
	cmp r6, #0
	bgt _0232F430
	add sp, #0x14
	sub r0, r5, #2
	pop {r4, r5, r6, r7, pc}
_0232F430:
	ldr r7, _0232F520 ; =AttrNo
_0232F432:
	ldr r2, [sp]
	ldrb r0, [r4]
	ldrb r2, [r7, r2]
	add r1, r4, #0
	cmp r0, r2
	beq _0232F456
	ldrh r0, [r4, #2]
	bl AOSS_Ntohs
	add r0, r0, #4
	sub r6, r6, r0
	add r4, r4, r0
	cmp r6, #0
	bgt _0232F432
	mov r0, #3
	add sp, #0x14
	mvn r0, r0
	pop {r4, r5, r6, r7, pc}
_0232F456:
	ldrh r0, [r1, #2]
	add r4, r4, #4
	bl AOSS_Ntohs
	add r7, r0, #0
	mov r1, #0x35
	ldr r0, [sp]
	lsl r1, r1, #4
	mul r1, r0
	ldr r0, [sp, #4]
	add r6, r0, r1
	ldr r0, [sp, #0x28]
	str r0, [sp, #8]
	ldr r0, [sp]
	add r0, r0, #3
	lsl r0, r0, #7
	str r0, [sp, #0xc]
	add r0, r6, #0
	str r0, [sp, #0x10]
	add r0, #8
	str r0, [sp, #0x10]
_0232F480:
	ldrb r0, [r4]
	cmp r0, #0xa
	bhi _0232F4FA
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_0232F492: ; jump table
	.hword _0232F4FA - _0232F492 - 2 ; case 0
	.hword _0232F4FA - _0232F492 - 2 ; case 1
	.hword _0232F4FA - _0232F492 - 2 ; case 2
	.hword _0232F4A8 - _0232F492 - 2 ; case 3
	.hword _0232F4B6 - _0232F492 - 2 ; case 4
	.hword _0232F4C8 - _0232F492 - 2 ; case 5
	.hword _0232F4DA - _0232F492 - 2 ; case 6
	.hword _0232F4FA - _0232F492 - 2 ; case 7
	.hword _0232F4FA - _0232F492 - 2 ; case 8
	.hword _0232F4FA - _0232F492 - 2 ; case 9
	.hword _0232F4EC - _0232F492 - 2 ; case 10
_0232F4A8:
	ldr r1, [sp, #0x10]
	add r0, r4, #0
	bl GetWEPData
	mov r1, #1
	orr r5, r1
	b _0232F4FE
_0232F4B6:
	mov r1, #0x4e
	lsl r1, r1, #2
	add r0, r4, #0
	add r1, r6, r1
	bl GetWEPData
	mov r1, #2
	orr r5, r1
	b _0232F4FE
_0232F4C8:
	mov r1, #0x9a
	lsl r1, r1, #2
	add r0, r4, #0
	add r1, r6, r1
	bl GetWPAData
	mov r1, #4
	orr r5, r1
	b _0232F4FE
_0232F4DA:
	mov r1, #0xb6
	lsl r1, r1, #2
	add r0, r4, #0
	add r1, r6, r1
	bl GetWPAData
	mov r1, #8
	orr r5, r1
	b _0232F4FE
_0232F4EC:
	ldr r2, [sp, #8]
	ldr r1, [sp, #0xc]
	add r0, r4, #0
	add r1, r2, r1
	bl GetBssidData
	b _0232F4FE
_0232F4FA:
	mov r0, #2
	mvn r0, r0
_0232F4FE:
	cmp r0, #0
	bne _0232F51C
	ldrh r0, [r4, #2]
	bl AOSS_Ntohs
	add r0, r0, #4
	sub r7, r7, r0
	add r4, r4, r0
	cmp r7, #0
	bgt _0232F480
	ldr r0, _0232F524 ; =SecurityType
	ldr r1, [r0, #0x30]
	orr r1, r5
	str r1, [r0, #0x30]
	mov r0, #0
_0232F51C:
	add sp, #0x14
	pop {r4, r5, r6, r7, pc}
	.align 2, 0
_0232F520: .word AttrNo
_0232F524: .word SecurityType
	thumb_func_end GetSecurityData

	thumb_local_func_start GetSecurityType
GetSecurityType: ; 0x0232F528
	mov r1, #0x10
	mov r2, #0
	tst r0, r1
	beq _0232F532
	mov r2, #1
_0232F532:
	add r0, r2, #0
	bx lr
	.align 2, 0
	thumb_func_end GetSecurityType

	thumb_local_func_start SendMessage
SendMessage: ; 0x0232F538
	push {r4, r5, r6, lr}
	add r5, r1, #0
	add r4, r2, #0
	add r6, r3, #0
	cmp r0, #0
	beq _0232F54E
	cmp r0, #1
	beq _0232F560
	cmp r0, #2
	beq _0232F572
	b _0232F584
_0232F54E:
	mov r0, #2
	bl AOSS_StatusExclusion
	add r0, r5, #0
	add r1, r4, #0
	add r2, r6, #0
	bl AstsSetInitReq
	pop {r4, r5, r6, pc}
_0232F560:
	mov r0, #3
	bl AOSS_StatusExclusion
	add r0, r5, #0
	add r1, r4, #0
	add r2, r6, #0
	bl AstsSetSecureReq
	pop {r4, r5, r6, pc}
_0232F572:
	mov r0, #5
	bl AOSS_StatusExclusion
	add r0, r5, #0
	add r1, r4, #0
	add r2, r6, #0
	bl AstsRestartReq
	pop {r4, r5, r6, pc}
_0232F584:
	mov r0, #0
	mvn r0, r0
	pop {r4, r5, r6, pc}
	.align 2, 0
	thumb_func_end SendMessage

	thumb_local_func_start AstsSetInitReq
AstsSetInitReq: ; 0x0232F58C
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x20
	add r7, r1, #0
	mov r1, #0
	add r0, sp, #0x10
	strb r1, [r0]
	strh r1, [r0, #4]
	strh r1, [r0, #2]
	ldr r0, _0232F6C0 ; =SecurityType
	str r2, [sp, #0xc]
	ldr r5, [r0, #0x14]
	ldr r2, _0232F6C4 ; =0x000005DC
	add r0, r5, #0
	bl AOSS_Memset
	mov r0, #0x21
	lsl r0, r0, #4
	bl AOSS_MALLOC
	add r4, r0, #0
	bne _0232F5C4
	mov r0, #2
	bl aoss_set_error
	mov r0, #0
	add sp, #0x20
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232F5C4:
	mov r2, #0x21
	mov r1, #0
	lsl r2, r2, #4
	bl AOSS_Memset
	add r6, r5, #0
	ldr r0, _0232F6C8 ; =gSeqID
	add r1, r7, #0
	mov r2, #8
	add r6, #0x18
	bl AOSS_Memcpy
	add r0, sp, #0x14
	ldr r1, _0232F6C8 ; =gSeqID
	add r0, #2
	mov r2, #8
	bl AOSS_Memcpy
	add r0, r4, #4
	bl SetStaData
	add r1, sp, #0x10
	strh r0, [r1, #4]
	mov r0, #4
	ldrsh r0, [r1, r0]
	cmp r0, #0
	bge _0232F612
	mov r0, #3
	bl aoss_set_error
	cmp r4, #0
	beq _0232F60A
	add r0, r4, #0
	bl AOSS_FREE
_0232F60A:
	mov r0, #0
	add sp, #0x20
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232F612:
	mov r0, #0
	strb r0, [r4]
	ldrh r0, [r1, #4]
	bl AOSS_Htons
	strh r0, [r4, #2]
	add r1, sp, #0x10
	mov r0, #4
	ldrsh r0, [r1, r0]
	add r2, r4, #0
	add r3, sp, #0x14
	add r0, r0, #4
	strh r0, [r1, #4]
	add r0, sp, #0x10
	add r0, #2
	str r0, [sp]
	add r0, sp, #0x10
	str r0, [sp, #4]
	mov r0, #0
	add r1, r6, #0
	bl PacketDataSet
	add r1, sp, #0x10
	mov r0, #2
	ldrsh r2, [r1, r0]
	mov r0, #0x10
	mov r3, #6
	orr r0, r2
	strh r0, [r1, #2]
	add r0, sp, #0x14
	ldr r2, _0232F6CC ; =ov02_02352FD0
	add r0, #2
	mov r1, #8
	bl CryptSeqNo
	cmp r0, #0
	beq _0232F674
	mov r0, #2
	bl aoss_set_error
	cmp r4, #0
	beq _0232F66C
	add r0, r4, #0
	bl AOSS_FREE
_0232F66C:
	mov r0, #0
	add sp, #0x20
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232F674:
	add r3, sp, #0x10
	mov r0, #0
	ldrsb r0, [r3, r0]
	mov r1, #1
	mov r2, #4
	str r0, [sp]
	mov r0, #0x11
	str r0, [sp, #4]
	add r0, sp, #0x14
	add r0, #2
	str r0, [sp, #8]
	mov r6, #2
	ldrsh r2, [r3, r2]
	ldrsh r3, [r3, r6]
	add r0, r5, #0
	lsl r1, r1, #0xc
	bl SetPacketHeader
	add r2, sp, #0x10
	mov r1, #4
	ldrsh r0, [r2, r1]
	ldr r3, [sp, #0xc]
	add r0, #0x18
	strh r0, [r2, #4]
	ldrsh r1, [r2, r1]
	add r0, r5, #0
	mov r2, #0xff
	bl SendPacketUDP
	cmp r4, #0
	beq _0232F6B8
	add r0, r4, #0
	bl AOSS_FREE
_0232F6B8:
	mov r0, #0
	add sp, #0x20
	pop {r3, r4, r5, r6, r7, pc}
	nop
_0232F6C0: .word SecurityType
_0232F6C4: .word 0x000005DC
_0232F6C8: .word gSeqID
_0232F6CC: .word ov02_02352FD0
	thumb_func_end AstsSetInitReq

	thumb_local_func_start AstsSetSecureReq
AstsSetSecureReq: ; 0x0232F6D0
	push {r3, r4, r5, r6, lr}
	sub sp, #0x24
	add r5, r1, #0
	mov r1, #0
	add r0, sp, #0xc
	strb r1, [r0]
	strh r1, [r0, #4]
	strh r1, [r0, #2]
	ldr r0, _0232F7A0 ; =SecurityType
	add r6, r2, #0
	ldr r4, [r0, #0x14]
	add r0, sp, #0x14
	mov r2, #8
	bl AOSS_Memset
	ldr r2, _0232F7A4 ; =0x000005DC
	add r0, r4, #0
	mov r1, #0
	bl AOSS_Memset
	mov r1, #2
	add r0, sp, #0xc
	strb r1, [r0, #8]
	mov r1, #0
	strb r1, [r0, #9]
	mov r0, #4
	bl AOSS_Htons
	add r1, sp, #0xc
	strh r0, [r1, #0xa]
	ldr r0, _0232F7A0 ; =SecurityType
	ldr r0, [r0, #0x2c]
	str r0, [sp, #0x18]
	bl AOSS_Htonl
	str r0, [sp, #0x18]
	mov r1, #8
	add r0, sp, #0xc
	strh r1, [r0, #4]
	add r0, sp, #0xc
	add r0, #2
	str r0, [sp]
	add r0, sp, #0xc
	str r0, [sp, #4]
	ldr r0, _0232F7A0 ; =SecurityType
	add r1, r4, #0
	ldr r0, [r0]
	add r1, #0x18
	add r2, sp, #0x14
	add r3, sp, #0x10
	bl PacketDataSet
	add r5, #8
	add r0, sp, #0x1c
	add r1, r5, #0
	mov r2, #8
	bl AOSS_Memcpy
	ldr r2, _0232F7A8 ; =ov02_02352FD0
	add r0, sp, #0x1c
	mov r1, #8
	mov r3, #6
	bl CryptSeqNo
	cmp r0, #0
	beq _0232F762
	mov r0, #2
	bl aoss_set_error
	mov r0, #0
	add sp, #0x24
	mvn r0, r0
	pop {r3, r4, r5, r6, pc}
_0232F762:
	add r3, sp, #0xc
	mov r0, #0
	ldrsb r0, [r3, r0]
	mov r1, #2
	mov r2, #4
	str r0, [sp]
	mov r0, #0x11
	str r0, [sp, #4]
	add r0, sp, #0x1c
	str r0, [sp, #8]
	mov r5, #2
	ldrsh r2, [r3, r2]
	ldrsh r3, [r3, r5]
	add r0, r4, #0
	lsl r1, r1, #0xc
	bl SetPacketHeader
	add r2, sp, #0xc
	mov r1, #4
	ldrsh r0, [r2, r1]
	add r3, r6, #0
	add r0, #0x18
	strh r0, [r2, #4]
	ldrsh r1, [r2, r1]
	add r0, r4, #0
	mov r2, #0
	bl SendPacketUDP
	mov r0, #0
	add sp, #0x24
	pop {r3, r4, r5, r6, pc}
	.align 2, 0
_0232F7A0: .word SecurityType
_0232F7A4: .word 0x000005DC
_0232F7A8: .word ov02_02352FD0
	thumb_func_end AstsSetSecureReq

	thumb_local_func_start AstsRestartReq
AstsRestartReq: ; 0x0232F7AC
	push {r3, r4, r5, r6, lr}
	sub sp, #0x14
	ldr r0, _0232F80C ; =SecurityType
	add r6, r2, #0
	ldr r4, [r0, #0x14]
	ldr r2, _0232F810 ; =0x000005DC
	add r5, r1, #0
	add r0, r4, #0
	mov r1, #0
	bl AOSS_Memset
	add r5, #0x10
	add r0, sp, #0xc
	add r1, r5, #0
	mov r2, #8
	bl AOSS_Memcpy
	ldr r0, _0232F814 ; =ov02_02352FD0
	bl AOSS_Strlen
	add r3, r0, #0
	ldr r2, _0232F814 ; =ov02_02352FD0
	add r0, sp, #0xc
	mov r1, #8
	bl CryptSeqNo
	mov r2, #0
	mov r1, #3
	str r2, [sp]
	mov r0, #0x11
	str r0, [sp, #4]
	add r0, sp, #0xc
	str r0, [sp, #8]
	add r0, r4, #0
	lsl r1, r1, #0xc
	add r3, r2, #0
	bl SetPacketHeader
	add r0, r4, #0
	mov r1, #0x18
	mov r2, #0
	add r3, r6, #0
	bl SendPacketUDP
	mov r0, #0
	add sp, #0x14
	pop {r3, r4, r5, r6, pc}
	nop
_0232F80C: .word SecurityType
_0232F810: .word 0x000005DC
_0232F814: .word ov02_02352FD0
	thumb_func_end AstsRestartReq

	thumb_local_func_start SetStaData
SetStaData: ; 0x0232F818
	push {r3, r4, r5, r6, r7, lr}
	ldr r1, _0232F89C ; =randContext + 0x8
	add r5, r0, #0
	mov r0, #0x1d
	ldrsb r0, [r1, r0]
	ldr r1, _0232F8A0 ; =SecurityType
	mov r6, #0
	strb r0, [r5]
	mov r0, #1
	strb r0, [r5, #1]
	ldr r0, [r1, #0x28]
	ldr r1, [r1, #0x24]
	lsl r0, r0, #0x10
	asr r4, r0, #0x10
	add r0, r5, #6
	add r2, r4, #0
	bl AOSS_Memcpy
	lsl r0, r4, #0x10
	lsr r0, r0, #0x10
	bl AOSS_Htons
	strh r0, [r5, #2]
	add r0, r4, #6
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add r1, r0, #1
	lsr r0, r1, #0x1f
	add r0, r1, r0
	asr r0, r0, #1
	lsl r0, r0, #0x11
	asr r7, r0, #0x10
	lsl r0, r7, #0x10
	lsr r0, r0, #0x10
	bl AOSS_Htons
	strh r0, [r5, #4]
	add r0, r6, r7
	lsl r0, r0, #0x10
	asr r6, r0, #0x10
	mov r0, #0x60
	strb r0, [r5, r7]
	add r4, r5, r7
	mov r0, #0
	strb r0, [r4, #1]
	bl AOSS_Htons
	strh r0, [r4, #4]
	mov r0, #0xe
	bl AOSS_Htonl
	str r0, [sp]
	add r0, r4, #6
	add r1, sp, #0
	mov r2, #4
	bl AOSS_Memcpy
	mov r0, #4
	bl AOSS_Htons
	add r6, #0xa
	strh r0, [r4, #2]
	lsl r0, r6, #0x10
	asr r0, r0, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	nop
_0232F89C: .word randContext + 0x8
_0232F8A0: .word SecurityType
	thumb_func_end SetStaData

	thumb_local_func_start PacketDataSet
PacketDataSet: ; 0x0232F8A4
	push {r4, r5, lr}
	sub sp, #0xc
	add r5, r1, #0
	add r4, r3, #0
	cmp r0, #1
	bne _0232F8E4
	ldr r0, [sp, #0x18]
	mov r1, #1
	strh r1, [r0]
	add r0, r5, #2
	str r0, [sp]
	ldr r0, _0232F8F4 ; =gSeqID
	ldr r3, [sp, #0x1c]
	str r0, [sp, #4]
	mov r0, #8
	str r0, [sp, #8]
	add r0, r2, #0
	mov r2, #0
	ldrsh r2, [r4, r2]
	add r1, r5, #4
	bl EncodeRC4
	ldrh r0, [r4]
	bl AOSS_Htons
	strh r0, [r5]
	mov r0, #0
	ldrsh r0, [r4, r0]
	add sp, #0xc
	add r0, r0, #4
	strh r0, [r4]
	pop {r4, r5, pc}
_0232F8E4:
	add r1, r2, #0
	mov r2, #0
	ldrsh r2, [r4, r2]
	add r0, r5, #0
	bl AOSS_Memcpy
	add sp, #0xc
	pop {r4, r5, pc}
	.align 2, 0
_0232F8F4: .word gSeqID
	thumb_func_end PacketDataSet

	thumb_local_func_start SetPacketHeader
SetPacketHeader: ; 0x0232F8F8
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	mov r0, #1
	add r4, r1, #0
	add r6, r2, #0
	add r7, r3, #0
	bl AOSS_Htons
	strh r0, [r5]
	mov r0, #0
	strh r0, [r5, #2]
	strh r0, [r5, #4]
	lsl r0, r4, #0x10
	lsr r0, r0, #0x10
	bl AOSS_Htons
	strh r0, [r5, #6]
	mov r0, #0
	strh r0, [r5, #8]
	lsl r0, r6, #0x10
	lsr r0, r0, #0x10
	bl AOSS_Htons
	strh r0, [r5, #0xa]
	lsl r0, r7, #0x10
	lsr r0, r0, #0x10
	bl AOSS_Htons
	strh r0, [r5, #0xc]
	add r1, sp, #8
	mov r0, #0x10
	ldrsb r0, [r1, r0]
	mov r2, #8
	strb r0, [r5, #0xe]
	mov r0, #0x14
	ldrsb r0, [r1, r0]
	ldr r1, [sp, #0x20]
	strb r0, [r5, #0xf]
	add r5, #0x10
	add r0, r5, #0
	bl AOSS_Memcpy
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
	thumb_func_end SetPacketHeader

	thumb_local_func_start SendPacketUDP
SendPacketUDP: ; 0x0232F950
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	add r5, r0, #0
	add r6, r1, #0
	add r4, r2, #0
	add r0, sp, #8
	mov r1, #0
	mov r2, #8
	add r7, r3, #0
	bl AOSS_Memset
	mov r1, #2
	add r0, sp, #8
	strb r1, [r0, #1]
	ldr r0, _0232F9AC ; =0x00005790
	bl AOSS_Htons
	add r1, sp, #8
	strh r0, [r1, #2]
	ldr r0, _0232F9B0 ; =SecurityType
	ldr r0, [r0, #0x34]
	bl AOSS_Htonl
	str r0, [sp, #0xc]
	cmp r4, #0xff
	beq _0232F98E
	ldr r1, _0232F9B4 ; =randContext + 0x8
	mov r0, #0x1c
	ldrsb r0, [r1, r0]
	cmp r0, #0
	bne _0232F994
_0232F98E:
	mov r0, #0
	mvn r0, r0
	str r0, [sp, #0xc]
_0232F994:
	add r0, sp, #8
	str r0, [sp]
	mov r0, #8
	str r0, [sp, #4]
	add r0, r7, #0
	add r1, r5, #0
	add r2, r6, #0
	mov r3, #0
	bl AOSS_Sendto
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0232F9AC: .word 0x00005790
_0232F9B0: .word SecurityType
_0232F9B4: .word randContext + 0x8
	thumb_func_end SendPacketUDP

	thumb_local_func_start EncodeRC4
EncodeRC4: ; 0x0232F9B8
	push {r4, r5, r6, r7, lr}
	sub sp, #0x14
	add r5, r2, #0
	add r7, r1, #0
	add r4, r3, #0
	add r1, r5, #0
	add r6, r0, #0
	bl crc
	strb r0, [r4]
	add r0, r5, #0
	bl AOSS_MALLOC
	str r0, [sp, #0xc]
	cmp r0, #0
	bne _0232F9E0
	mov r0, #0
	add sp, #0x14
	mvn r0, r0
	pop {r4, r5, r6, r7, pc}
_0232F9E0:
	bl AOSS_Rand
	add r1, sp, #0
	strh r0, [r1]
	ldr r0, [sp, #0x28]
	add r1, sp, #0
	mov r2, #2
	bl AOSS_Memcpy
	ldr r0, _0232FA2C ; =TANE
	ldr r1, [sp, #0x28]
	mov r2, #2
	bl AOSS_Memcpy
	ldr r0, _0232FA30 ; =TANE + 0x2
	ldr r1, [sp, #0x2c]
	ldr r2, [sp, #0x30]
	bl AOSS_Memcpy
	ldr r2, [sp, #0x30]
	ldr r1, _0232FA2C ; =TANE
	add r0, sp, #4
	add r2, r2, #2
	add r3, r5, #0
	bl RC4init
	add r0, sp, #4
	add r1, r7, #0
	add r2, r6, #0
	add r3, r5, #0
	bl RC4encrypt
	ldr r0, [sp, #0xc]
	bl AOSS_FREE
	mov r0, #0
	add sp, #0x14
	pop {r4, r5, r6, r7, pc}
	.align 2, 0
_0232FA2C: .word TANE
_0232FA30: .word TANE + 0x2
	thumb_func_end EncodeRC4

	thumb_local_func_start DecodeRC4
DecodeRC4: ; 0x0232FA34
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	add r4, r2, #0
	add r7, r0, #0
	add r0, r4, #0
	add r5, r1, #0
	add r6, r3, #0
	bl AOSS_MALLOC
	str r0, [sp, #8]
	cmp r0, #0
	bne _0232FA5A
	mov r0, #2
	bl aoss_set_error
	mov r0, #0
	add sp, #0x10
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232FA5A:
	ldr r0, _0232FAB4 ; =TANE
	ldr r1, [sp, #0x28]
	mov r2, #2
	bl AOSS_Memcpy
	ldr r0, _0232FAB8 ; =TANE + 0x2
	ldr r1, [sp, #0x2c]
	ldr r2, [sp, #0x30]
	bl AOSS_Memcpy
	ldr r2, [sp, #0x30]
	ldr r1, _0232FAB4 ; =TANE
	add r0, sp, #0
	add r2, r2, #2
	add r3, r4, #0
	bl RC4init
	add r0, sp, #0
	add r1, r5, #0
	add r2, r7, #0
	add r3, r4, #0
	bl RC4encrypt
	add r0, r5, #0
	add r1, r4, #0
	bl crc
	cmp r0, r6
	beq _0232FAA8
	mov r0, #0x12
	bl aoss_set_error
	ldr r0, [sp, #8]
	bl AOSS_FREE
	mov r0, #0
	add sp, #0x10
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232FAA8:
	ldr r0, [sp, #8]
	bl AOSS_FREE
	mov r0, #0
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0232FAB4: .word TANE
_0232FAB8: .word TANE + 0x2
	thumb_func_end DecodeRC4

	thumb_local_func_start RC4init
RC4init: ; 0x0232FABC
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	str r0, [sp]
	str r1, [sp, #4]
	ldr r4, [r0, #8]
	ldr r1, [sp]
	mov r0, #0
	str r0, [r1, #4]
	str r2, [sp, #8]
	str r0, [r1]
	add r2, r3, #0
	str r2, [r1, #0xc]
	str r3, [sp, #0xc]
	add r1, r3, #0
	beq _0232FAE4
_0232FADA:
	ldr r1, [sp, #0xc]
	strb r0, [r4, r0]
	add r0, r0, #1
	cmp r0, r1
	blo _0232FADA
_0232FAE4:
	ldr r0, [sp, #0xc]
	mov r1, #0
	add r6, r1, #0
	add r5, r1, #0
	cmp r0, #0
	bls _0232FB1A
_0232FAF0:
	ldr r0, [sp, #4]
	ldrb r7, [r4, r5]
	ldrb r0, [r0, r6]
	add r0, r1, r0
	ldr r1, [sp]
	add r0, r7, r0
	ldr r1, [r1, #0xc]
	bl _u32_div_f
	ldrb r0, [r4, r1]
	add r6, r6, #1
	strb r7, [r4, r1]
	strb r0, [r4, r5]
	ldr r0, [sp, #8]
	cmp r6, r0
	blo _0232FB12
	mov r6, #0
_0232FB12:
	ldr r0, [sp, #0xc]
	add r5, r5, #1
	cmp r5, r0
	blo _0232FAF0
_0232FB1A:
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
	thumb_func_end RC4init

	thumb_local_func_start RC4encrypt
RC4encrypt: ; 0x0232FB20
	push {r3, r4, r5, r6, r7, lr}
	str r0, [sp]
	add r5, r1, #0
	add r6, r2, #0
	add r7, r3, #0
	ldr r4, _0232FB48 ; =0x00000000
	beq _0232FB44
_0232FB2E:
	ldr r0, [sp]
	bl arcfour_byte
	lsl r0, r0, #0x18
	lsr r1, r0, #0x18
	ldrb r0, [r6, r4]
	eor r0, r1
	strb r0, [r5, r4]
	add r4, r4, #1
	cmp r4, r7
	blo _0232FB2E
_0232FB44:
	pop {r3, r4, r5, r6, r7, pc}
	nop
_0232FB48: .word 0x00000000
	thumb_func_end RC4encrypt

	thumb_local_func_start arcfour_byte
arcfour_byte: ; 0x0232FB4C
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	ldr r0, [r5, #0xc]
	ldr r4, [r5, #8]
	str r0, [sp]
	ldr r0, [r5]
	ldr r1, [sp]
	add r0, r0, #1
	bl _u32_div_f
	lsl r0, r1, #0x18
	lsr r7, r0, #0x18
	ldrb r6, [r4, r7]
	ldr r0, [r5, #4]
	ldr r1, [sp]
	add r0, r6, r0
	bl _u32_div_f
	lsl r0, r1, #0x18
	lsr r1, r0, #0x18
	ldrb r0, [r4, r1]
	str r7, [r5]
	str r1, [r5, #4]
	strb r6, [r4, r1]
	strb r0, [r4, r7]
	ldr r1, [r5, #0xc]
	add r0, r6, r0
	bl _u32_div_f
	ldrb r0, [r4, r1]
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
	thumb_func_end arcfour_byte

	thumb_local_func_start crc
crc: ; 0x0232FB8C
	push {r3, lr}
	add r3, r0, #0
	ldr r0, _0232FBB0 ; =crc_table
	add r2, r1, #0
	str r0, [sp]
	mov r0, #0
	add r1, r3, #0
	mvn r0, r0
	mov r3, #0
	bl update_crc
	mov r1, #0
	mvn r1, r1
	eor r0, r1
	lsl r0, r0, #0x18
	lsr r0, r0, #0x18
	pop {r3, pc}
	nop
_0232FBB0: .word crc_table
	thumb_func_end crc

	thumb_local_func_start update_crc
update_crc: ; 0x0232FBB4
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	add r7, r1, #0
	add r4, r2, #0
	ldr r6, [sp, #0x18]
	cmp r3, #0
	bne _0232FBCA
	add r0, r3, #0
	add r1, r6, #0
	bl make_crc_table
_0232FBCA:
	mov r1, #0
	cmp r4, #0
	ble _0232FBE6
_0232FBD0:
	ldrb r2, [r7, r1]
	lsr r0, r5, #8
	add r1, r1, #1
	eor r2, r5
	lsl r2, r2, #0x18
	lsr r2, r2, #0x16
	ldr r2, [r6, r2]
	add r5, r0, #0
	eor r5, r2
	cmp r1, r4
	blt _0232FBD0
_0232FBE6:
	add r0, r5, #0
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
	thumb_func_end update_crc

	thumb_local_func_start make_crc_table
make_crc_table: ; 0x0232FBEC
	push {r4, r5, r6, r7}
	mov r5, #1
	add r3, r5, #0
	ldr r4, _0232FC20 ; =0xEDB88320
	mov r0, #0
	add r3, #0xff
_0232FBF8:
	add r7, r0, #0
	mov r2, #0
_0232FBFC:
	add r6, r7, #0
	tst r6, r5
	beq _0232FC0A
	lsr r6, r7, #1
	add r7, r6, #0
	eor r7, r4
	b _0232FC0C
_0232FC0A:
	lsr r7, r7, #1
_0232FC0C:
	add r2, r2, #1
	cmp r2, #8
	blt _0232FBFC
	add r0, r0, #1
	stmia r1!, {r7}
	cmp r0, r3
	blt _0232FBF8
	pop {r4, r5, r6, r7}
	bx lr
	nop
_0232FC20: .word 0xEDB88320
	thumb_func_end make_crc_table

	thumb_local_func_start CryptSeqNo
CryptSeqNo: ; 0x0232FC24
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x10
	add r5, r1, #0
	add r7, r0, #0
	lsr r0, r5, #0x1f
	add r0, r5, r0
	asr r0, r0, #1
	str r2, [sp, #4]
	str r3, [sp, #8]
	bl AOSS_MALLOC
	add r6, r0, #0
	bne _0232FC46
	mov r0, #0
	add sp, #0x10
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232FC46:
	add r0, r5, #0
	bl AOSS_MALLOC
	str r0, [sp, #0xc]
	cmp r0, #0
	bne _0232FC60
	add r0, r6, #0
	bl AOSS_FREE
	mov r0, #0
	add sp, #0x10
	mvn r0, r0
	pop {r3, r4, r5, r6, r7, pc}
_0232FC60:
	mov r4, #0
_0232FC62:
	ldr r0, [sp, #8]
	ldr r3, [sp, #4]
	str r0, [sp]
	add r0, r4, #0
	add r1, r6, #0
	add r2, r5, #0
	bl MakeKey
	add r0, r6, #0
	add r1, r7, #0
	add r2, r5, #0
	bl AddKey
	ldr r2, [sp, #0xc]
	add r0, r7, #0
	add r1, r5, #0
	bl Rotate
	add r4, r4, #1
	cmp r4, #2
	blt _0232FC62
	add r0, r6, #0
	bl AOSS_FREE
	ldr r0, [sp, #0xc]
	bl AOSS_FREE
	mov r0, #0
	add sp, #0x10
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
	thumb_func_end CryptSeqNo

	thumb_local_func_start MakeKey
MakeKey: ; 0x0232FCA0
	push {r3, r4, r5, r6, r7, lr}
	add r5, r1, #0
	lsr r1, r2, #0x1f
	add r1, r2, r1
	ldr r6, [sp, #0x18]
	asr r4, r1, #1
	add r1, r6, #0
	add r7, r3, #0
	bl _s32_div_f
	mov r0, #0
	cmp r4, #0
	ble _0232FCD2
_0232FCBA:
	strb r0, [r5, r0]
	ldrsb r2, [r7, r1]
	ldrsb r3, [r5, r0]
	add r1, r1, #1
	eor r2, r3
	strb r2, [r5, r0]
	cmp r1, r6
	blt _0232FCCC
	mov r1, #0
_0232FCCC:
	add r0, r0, #1
	cmp r0, r4
	blt _0232FCBA
_0232FCD2:
	pop {r3, r4, r5, r6, r7, pc}
	thumb_func_end MakeKey

	thumb_local_func_start AddKey
AddKey: ; 0x0232FCD4
	push {r4, r5}
	lsr r3, r2, #0x1f
	add r3, r2, r3
	asr r4, r3, #1
	mov r3, #0
	cmp r4, #0
	ble _0232FCF4
	add r5, r1, r4
_0232FCE4:
	ldrsb r1, [r0, r3]
	ldrb r2, [r5]
	add r3, r3, #1
	eor r1, r2
	strb r1, [r5]
	add r5, r5, #1
	cmp r3, r4
	blt _0232FCE4
_0232FCF4:
	pop {r4, r5}
	bx lr
	thumb_func_end AddKey

	thumb_local_func_start Rotate
Rotate: ; 0x0232FCF8
	push {r3, r4, r5, r6, r7, lr}
	add r6, r1, #0
	add r5, r0, #0
	lsr r0, r6, #0x1f
	add r0, r6, r0
	asr r7, r0, #1
	add r4, r2, #0
	add r0, r4, #0
	add r1, r5, r7
	add r2, r7, #0
	bl AOSS_Memcpy
	add r0, r4, r7
	add r1, r5, #0
	add r2, r7, #0
	bl AOSS_Memcpy
	add r0, r5, #0
	add r1, r4, #0
	add r2, r6, #0
	bl AOSS_Memcpy
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
	thumb_func_end Rotate

	thumb_local_func_start Alloc
Alloc: ; 0x0232FD28
	push {r3, lr}
	cmp r1, #0
	ble _0232FD38
	add r0, r1, #0
	ldr r1, _0232FD3C ; =AOSSi_Alloc
	ldr r1, [r1]
	blx r1
	pop {r3, pc}
_0232FD38:
	mov r0, #0
	pop {r3, pc}
	.align 2, 0
_0232FD3C: .word AOSSi_Alloc
	thumb_func_end Alloc

	thumb_local_func_start Free
Free: ; 0x0232FD40
	push {r3, lr}
	add r0, r1, #0
	ldr r1, _0232FD4C ; =AOSSi_Free
	ldr r1, [r1]
	blx r1
	pop {r3, pc}
	.align 2, 0
_0232FD4C: .word AOSSi_Free
	thumb_func_end Free

	thumb_local_func_start AOSS_SetIPAddr
AOSS_SetIPAddr: ; 0x0232FD50
	push {r3, r4, r5, lr}
	add r5, r1, #0
	add r4, r2, #0
	bl AOSS_Htonl
	ldr r1, _0232FD9C ; =s_sFd
	str r0, [r1, #0x18]
	add r0, r5, #0
	bl AOSS_Htonl
	ldr r1, _0232FD9C ; =s_sFd
	str r0, [r1, #0x1c]
	add r0, r4, #0
	bl AOSS_Htonl
	ldr r1, _0232FD9C ; =s_sFd
	str r0, [r1, #0x20]
	ldr r0, _0232FDA0 ; =soconfig
	blx SOC_Startup
	cmp r0, #0
	bge _0232FD82
	mov r0, #0
	mvn r0, r0
	pop {r3, r4, r5, pc}
_0232FD82:
	ldr r5, _0232FDA4 ; =ov00_023250c8
	ldr r0, [r5]
	cmp r0, #0
	bne _0232FD98
	mov r4, #0x64
_0232FD8C:
	add r0, r4, #0
	bl OS_Sleep
	ldr r0, [r5]
	cmp r0, #0
	beq _0232FD8C
_0232FD98:
	mov r0, #0
	pop {r3, r4, r5, pc}
	.align 2, 0
_0232FD9C: .word s_sFd
_0232FDA0: .word soconfig
_0232FDA4: .word CPSMyIp
	thumb_func_end AOSS_SetIPAddr

	thumb_local_func_start AOSS_Disconnect
AOSS_Disconnect: ; 0x0232FDA8
	push {r3, lr}
	blx SOC_Cleanup
	cmp r0, #0
	bge _0232FDB8
	mov r0, #0
	mvn r0, r0
	pop {r3, pc}
_0232FDB8:
	bl AOSSi_Disconnect
	cmp r0, #0
	beq _0232FDC4
	mov r0, #1
	b _0232FDC6
_0232FDC4:
	mov r0, #0
_0232FDC6:
	neg r0, r0
	pop {r3, pc}
	.align 2, 0
	thumb_func_end AOSS_Disconnect

	thumb_local_func_start AOSS_Memcmp
AOSS_Memcmp: ; 0x0232FDCC
	push {r3, r4}
	mov r3, #0
	b _0232FDD6
_0232FDD2:
	add r0, r0, #1
	add r1, r1, #1
_0232FDD6:
	add r4, r2, #0
	sub r2, r2, #1
	cmp r4, #0
	ble _0232FDE6
	ldrb r4, [r0]
	ldrb r3, [r1]
	sub r3, r4, r3
	beq _0232FDD2
_0232FDE6:
	add r0, r3, #0
	pop {r3, r4}
	bx lr
	thumb_func_end AOSS_Memcmp

	thumb_local_func_start AOSS_Memcpy
AOSS_Memcpy: ; 0x0232FDEC
	add r3, r0, #0
	add r0, r1, #0
	add r1, r3, #0
	ldr r3, _0232FDF8 ; =MI_CpuCopy8
	bx r3
	nop
_0232FDF8: .word MI_CpuCopy8
	thumb_func_end AOSS_Memcpy

	thumb_local_func_start AOSS_Memset
AOSS_Memset: ; 0x0232FDFC
	ldr r3, _0232FE04 ; =MI_CpuFill8
	lsl r1, r1, #0x18
	lsr r1, r1, #0x18
	bx r3
	.align 2, 0
_0232FE04: .word MI_CpuFill8
	thumb_func_end AOSS_Memset

	thumb_local_func_start AOSS_Recvfrom
AOSS_Recvfrom: ; 0x0232FE08
	push {r3, r4, r5, lr}
	ldr r4, [sp, #0x14]
	ldr r5, [r4]
	ldr r4, [sp, #0x10]
	strb r5, [r4]
	str r4, [sp]
	blx SOC_RecvFrom
	pop {r3, r4, r5, pc}
	.align 2, 0
	thumb_func_end AOSS_Recvfrom

	thumb_local_func_start AOSS_Select
AOSS_Select: ; 0x0232FE1C
	push {r4, r5, r6, lr}
	sub sp, #8
	ldr r2, [r1]
	ldr r0, [r1, #4]
	ldr r5, [sp, #0x18]
	str r2, [sp]
	str r0, [sp, #4]
	ldr r0, [r5]
	mov r4, #0
	ldr r2, _0232FE6C ; =0x01FF6210
	asr r1, r0, #0x1f
	add r3, r4, #0
	bl _ull_mul
	lsr r3, r0, #6
	lsl r2, r1, #0x1a
	orr r3, r2
	lsr r0, r1, #6
	add r6, r4, r3
	adc r4, r0
	ldr r0, [r5, #4]
	ldr r2, _0232FE6C ; =0x01FF6210
	asr r1, r0, #0x1f
	mov r3, #0
	bl _ull_mul
	lsr r3, r0, #6
	lsl r2, r1, #0x1a
	orr r3, r2
	lsr r0, r1, #6
	add r2, r6, r3
	adc r4, r0
	add r0, sp, #0
	mov r1, #1
	add r3, r4, #0
	blx SOC_Poll
	add sp, #8
	pop {r4, r5, r6, pc}
	nop
_0232FE6C: .word 0x01FF6210
	thumb_func_end AOSS_Select

	thumb_local_func_start AOSS_Sendto
AOSS_Sendto: ; 0x0232FE70
	push {r3, r4, r5, lr}
	ldr r5, [sp, #0x14]
	ldr r4, [sp, #0x10]
	strb r5, [r4]
	str r4, [sp]
	blx SOC_SendTo
	pop {r3, r4, r5, pc}
	thumb_func_end AOSS_Sendto

	thumb_local_func_start AOSS_Setsockopt
AOSS_Setsockopt: ; 0x0232FE80
	bx lr
	.align 2, 0
	thumb_func_end AOSS_Setsockopt

	thumb_local_func_start AOSS_Socket
AOSS_Socket: ; 0x0232FE84
	ldr r3, _0232FE88 ; =SOC_Socket
	bx r3
	.align 2, 0
_0232FE88: .word SOC_Socket
	thumb_func_end AOSS_Socket

	thumb_local_func_start AOSS_Bind
AOSS_Bind: ; 0x0232FE8C
	ldr r3, _0232FE94 ; =SOC_Bind
	strb r2, [r1]
	bx r3
	nop
_0232FE94: .word SOC_Bind
	thumb_func_end AOSS_Bind

	thumb_local_func_start AOSS_Close
AOSS_Close: ; 0x0232FE98
	ldr r3, _0232FE9C ; =SOC_Close
	bx r3
	.align 2, 0
_0232FE9C: .word SOC_Close
	thumb_func_end AOSS_Close

	thumb_local_func_start AOSS_Htonl
AOSS_Htonl: ; 0x0232FEA0
	push {r4, r5}
	mov r3, #0xff
	lsl r1, r0, #0x18
	lsl r3, r3, #0x18
	add r2, r1, #0
	lsl r4, r0, #8
	lsr r1, r3, #8
	and r1, r4
	lsr r4, r0, #0x18
	lsl r4, r4, #0x18
	lsr r5, r4, #0x18
	lsr r4, r0, #8
	lsr r0, r3, #0x10
	and r0, r4
	orr r0, r5
	and r2, r3
	orr r0, r1
	orr r0, r2
	pop {r4, r5}
	bx lr
	thumb_func_end AOSS_Htonl

	thumb_local_func_start AOSS_Htons
AOSS_Htons: ; 0x0232FEC8
	asr r1, r0, #8
	lsl r1, r1, #0x18
	lsr r2, r1, #0x18
	lsl r1, r0, #8
	mov r0, #0xff
	lsl r0, r0, #8
	and r0, r1
	orr r0, r2
	lsl r0, r0, #0x10
	lsr r0, r0, #0x10
	bx lr
	.align 2, 0
	thumb_func_end AOSS_Htons

	thumb_local_func_start AOSS_Ntohl
AOSS_Ntohl: ; 0x0232FEE0
	push {r4, r5}
	mov r3, #0xff
	lsl r1, r0, #0x18
	lsl r3, r3, #0x18
	add r2, r1, #0
	lsl r4, r0, #8
	lsr r1, r3, #8
	and r1, r4
	lsr r4, r0, #0x18
	lsl r4, r4, #0x18
	lsr r5, r4, #0x18
	lsr r4, r0, #8
	lsr r0, r3, #0x10
	and r0, r4
	orr r0, r5
	and r2, r3
	orr r0, r1
	orr r0, r2
	pop {r4, r5}
	bx lr
	thumb_func_end AOSS_Ntohl

	thumb_local_func_start AOSS_Ntohs
AOSS_Ntohs: ; 0x0232FF08
	asr r1, r0, #8
	lsl r1, r1, #0x18
	lsr r2, r1, #0x18
	lsl r1, r0, #8
	mov r0, #0xff
	lsl r0, r0, #8
	and r0, r1
	orr r0, r2
	lsl r0, r0, #0x10
	lsr r0, r0, #0x10
	bx lr
	.align 2, 0
	thumb_func_end AOSS_Ntohs

	thumb_local_func_start AOSS_Strlen
AOSS_Strlen: ; 0x0232FF20
	mov r2, #0
	ldrsb r1, [r0, r2]
	cmp r1, #0
	beq _0232FF30
_0232FF28:
	add r2, r2, #1
	ldrsb r1, [r0, r2]
	cmp r1, #0
	bne _0232FF28
_0232FF30:
	add r0, r2, #0
	bx lr
	thumb_func_end AOSS_Strlen

	thumb_local_func_start AOSS_Rand
AOSS_Rand: ; 0x0232FF34
	push {r3, r4, lr}
	sub sp, #0xc
	ldr r0, _0232FF94 ; =SecurityType
	ldr r0, [r0, #8]
	cmp r0, #0
	bne _0232FF76
	mov r4, #0
	add r0, sp, #0
	add r1, r4, #0
	mov r2, #0xc
	bl AOSS_Memset
	add r0, sp, #0
	bl RTC_GetTime
	cmp r0, #0
	bne _0232FF66
	ldr r0, [sp]
	lsl r0, r0, #0xa
	add r1, r4, r0
	ldr r0, [sp, #4]
	lsl r0, r0, #3
	add r1, r1, r0
	ldr r0, [sp, #8]
	add r4, r1, r0
_0232FF66:
	ldr r0, _0232FF94 ; =SecurityType
	ldr r1, _0232FF98 ; =0x5D588B65
	str r4, [r0, #0x18]
	str r1, [r0, #0x1c]
	ldr r1, _0232FF9C ; =0x00269EC3
	str r1, [r0, #0x20]
	mov r1, #1
	str r1, [r0, #8]
_0232FF76:
	ldr r0, _0232FF94 ; =SecurityType
	ldr r2, [r0, #0x1c]
	ldr r1, [r0, #0x18]
	ldr r3, [r0, #0x20]
	mul r1, r2
	add r1, r3, r1
	str r1, [r0, #0x18]
	ldr r0, _0232FFA0 ; =0x00007FFF
	lsr r1, r1, #0x10
	mul r0, r1
	lsr r0, r0, #0x10
	lsl r0, r0, #0x10
	lsr r0, r0, #0x10
	add sp, #0xc
	pop {r3, r4, pc}
	.align 2, 0
_0232FF94: .word SecurityType
_0232FF98: .word 0x5D588B65
_0232FF9C: .word 0x00269EC3
_0232FFA0: .word 0x00007FFF
	thumb_func_end AOSS_Rand

	thumb_local_func_start AOSS_FD_ZERO
AOSS_FD_ZERO: ; 0x0232FFA4
	mov r1, #0
	str r1, [r0]
	strh r1, [r0, #4]
	strh r1, [r0, #6]
	bx lr
	.align 2, 0
	thumb_func_end AOSS_FD_ZERO

	thumb_local_func_start AOSS_FD_SET
AOSS_FD_SET: ; 0x0232FFB0
	str r0, [r1]
	mov r0, #1
	strh r0, [r1, #4]
	bx lr
	thumb_func_end AOSS_FD_SET


	.rodata
ov02_0234FC58:
	.byte 0xFF, 0xFF, 0xFF, 0xFF

	.data
AttrNo:
	.byte 0x09, 0x08, 0x00, 0x00
s_sFd:
	.byte 0xFF, 0xFF, 0xFF, 0xFF
before:
	.byte 0xFF, 0xFF, 0xFF, 0xFF
soconfig:
	.byte 0x00, 0x00, 0x00, 0x01
	.word Alloc
	.word Free
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x10, 0x00, 0x00, 0x00, 0x10, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
	.byte 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
ov02_02352FC4:
	.byte 0x45, 0x53, 0x53, 0x49, 0x44, 0x2D, 0x41, 0x4F, 0x53, 0x53, 0x00, 0x00
ov02_02352FD0:
	.byte 0x4D, 0x45, 0x4C, 0x43, 0x4F, 0x00, 0x00, 0x00

	.bss
SecurityType:
	.space 0x4
bssList:
	.space 0x4
initflg:
	.space 0x4
linkInfo:
	.space 0x4
gError:
	.space 0x4
s_buf:
	.space 0x4
randContext:
	.space 0xC
gData:
	.space 0x1C
ProductInfo:
	.space 0x280
crc_table:
	.space 0x400
SecurityInfo:
	.space 0x6A0
gSeqID:
	.space 0x8
TANE:
	.space 0x64
	.space 0x18
