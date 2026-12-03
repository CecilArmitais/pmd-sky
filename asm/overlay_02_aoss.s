	.include "asm/macros.inc"
	.include "overlay_02_aoss.inc"

	.text

	thumb_func_start AOSS_MALLOC
AOSS_MALLOC: ; 0x0232DD6C
	push {r3, lr}
	ldr r1, _0232DD78 ; =AOSSi_Alloc
	ldr r1, [r1]
	blx r1
	pop {r3, pc}
	nop
_0232DD78: .word AOSSi_Alloc
	thumb_func_end AOSS_MALLOC

	thumb_func_start AOSS_FREE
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
	ldr r0, _0232DE78 ; =ov02_02352F64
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
_0232DE78: .word ov02_02352F64
	thumb_func_end AOSSi_Init

	thumb_func_start AOSS_Init_old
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
	ldr r1, _0232E1F0 ; =ov02_02352F64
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
	ldr r0, _0232E1F0 ; =ov02_02352F64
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
	ldr r0, _0232E1F0 ; =ov02_02352F64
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
_0232E1F0: .word ov02_02352F64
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
	ldr r0, _0232E540 ; =ov02_02352F64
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
	ldr r1, _0232E540 ; =ov02_02352F64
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
	ldr r0, _0232E540 ; =ov02_02352F64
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
	ldr r3, _0232E540 ; =ov02_02352F64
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
	ldr r0, _0232E540 ; =ov02_02352F64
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
	ldr r0, _0232E540 ; =ov02_02352F64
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
	ldr r0, _0232E540 ; =ov02_02352F64
	ldr r1, [sp, #0x18]
	ldr r0, [r0]
	ldr r2, _0232E55C ; =0x000005DC
	add r1, #0xc
	mov r3, #0
	bl AOSS_Recvfrom
	ldr r1, _0232E540 ; =ov02_02352F64
	lsl r0, r0, #0x10
	ldr r2, [r1]
	ldr r1, [sp, #0x18]
	lsr r0, r0, #0x10
	str r2, [r1]
	bl AOSS_Ntohs
	ldr r1, [sp, #0x18]
	add r2, sp, #0x50
	str r0, [r1, #4]
	ldr r0, _0232E540 ; =ov02_02352F64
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
_0232E540: .word ov02_02352F64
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
	ldr r0, _0232E87C ; =ov02_02352F64
	ldr r0, [r0]
	cmp r0, r5
	beq _0232E584
	bl AOSS_Close
_0232E584:
	mov r1, #0
	ldr r0, _0232E87C ; =ov02_02352F64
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
	ldr r1, _0232E87C ; =ov02_02352F64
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
	ldr r0, _0232E87C ; =ov02_02352F64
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
	ldr r0, _0232E87C ; =ov02_02352F64
	mov r1, #0
	ldr r0, [r0]
	mvn r1, r1
	cmp r0, r1
	beq _0232E7E2
	bl AOSS_Close
_0232E7E2:
	mov r1, #0
	ldr r0, _0232E87C ; =ov02_02352F64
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
_0232E87C: .word ov02_02352F64
_0232E880: .word 0x00000116
_0232E884: .word SecurityType
_0232E888: .word bssList
_0232E88C: .word 0x0000FFFF
_0232E890: .word 0x00005790
	thumb_func_end AOSS_Init_old

	thumb_func_start aoss_IP_sta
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

	thumb_func_start aoss_release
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

	thumb_func_start aoss_data_init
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

	thumb_func_start aoss_set_error
aoss_set_error: ; 0x0232E930
	ldr r1, _0232E938 ; =SecurityType
	str r0, [r1, #0x10]
	bx lr
	nop
_0232E938: .word SecurityType
	thumb_func_end aoss_set_error

	thumb_func_start aoss_get_error
aoss_get_error: ; 0x0232E93C
	ldr r0, _0232E944 ; =SecurityType
	ldr r0, [r0, #0x10]
	bx lr
	nop
_0232E944: .word SecurityType
	thumb_func_end aoss_get_error

	thumb_func_start AOSS_seq_data_copy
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

	thumb_func_start aoss_check_str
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

	thumb_func_start checkAP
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

	thumb_func_start AOSS_set_APInfo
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

	thumb_func_start MakeSendSeqID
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

	thumb_func_start AOSS_StatusExclusion
AOSS_StatusExclusion: ; 0x0232EC54
	push {r3, lr}
	mov r1, #0
	mvn r1, r1
	cmp r0, r1
	bne _0232EC66
	ldr r1, _0232EC7C ; =ov02_02352F64
	str r0, [r1, #4]
	mov r0, #0
	pop {r3, pc}
_0232EC66:
	ldr r1, _0232EC7C ; =ov02_02352F64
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
_0232EC7C: .word ov02_02352F64
	thumb_func_end AOSS_StatusExclusion

	thumb_func_start RecvMessage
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

	thumb_func_start AstsSetInitRes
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

	thumb_func_start AstsSetSecureRes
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

	thumb_func_start AstsRestartRes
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

	thumb_func_start DecodePacket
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

	thumb_func_start CheckSeqID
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

	thumb_func_start CheckRecvSeqID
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

	thumb_func_start GetProductInfo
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

	thumb_func_start aoss_get_bin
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

	thumb_func_start GetWEPData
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

	thumb_func_start GetWPAData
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

	thumb_func_start GetBssidData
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

	thumb_func_start GetSecurityData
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
	ldr r7, _0232F520 ; =ov02_02352F60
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
_0232F520: .word ov02_02352F60
_0232F524: .word SecurityType
	thumb_func_end GetSecurityData

	thumb_func_start GetSecurityType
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

	thumb_func_start SendMessage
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

	thumb_func_start AstsSetInitReq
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

	thumb_func_start AstsSetSecureReq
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

	thumb_func_start AstsRestartReq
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

	thumb_func_start SetStaData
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

	thumb_func_start PacketDataSet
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

	thumb_func_start SetPacketHeader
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

	thumb_func_start SendPacketUDP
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

	thumb_func_start EncodeRC4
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

	thumb_func_start DecodeRC4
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

	thumb_func_start RC4init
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

	thumb_func_start RC4encrypt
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

	thumb_func_start arcfour_byte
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

	thumb_func_start crc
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

	thumb_func_start update_crc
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

	thumb_func_start make_crc_table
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

	thumb_func_start CryptSeqNo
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

	thumb_func_start MakeKey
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

	thumb_func_start AddKey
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

	thumb_func_start Rotate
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

	thumb_func_start Aoss_Alloc
Aoss_Alloc: ; 0x0232FD28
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
	thumb_func_end Aoss_Alloc

	thumb_func_start ov02_0232FD40
ov02_0232FD40: ; 0x0232FD40
	push {r3, lr}
	add r0, r1, #0
	ldr r1, _0232FD4C ; =AOSSi_Free
	ldr r1, [r1]
	blx r1
	pop {r3, pc}
	.align 2, 0
_0232FD4C: .word AOSSi_Free
	thumb_func_end ov02_0232FD40

	thumb_func_start AOSS_SetIPAddr
AOSS_SetIPAddr: ; 0x0232FD50
	push {r3, r4, r5, lr}
	add r5, r1, #0
	add r4, r2, #0
	bl AOSS_Htonl
	ldr r1, _0232FD9C ; =ov02_02352F64
	str r0, [r1, #0x18]
	add r0, r5, #0
	bl AOSS_Htonl
	ldr r1, _0232FD9C ; =ov02_02352F64
	str r0, [r1, #0x1c]
	add r0, r4, #0
	bl AOSS_Htonl
	ldr r1, _0232FD9C ; =ov02_02352F64
	str r0, [r1, #0x20]
	ldr r0, _0232FDA0 ; =ov02_02352F6C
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
_0232FD9C: .word ov02_02352F64
_0232FDA0: .word ov02_02352F6C
_0232FDA4: .word CPSMyIp
	thumb_func_end AOSS_SetIPAddr

	thumb_func_start AOSS_Disconnect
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

	thumb_func_start AOSS_Memcmp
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

	thumb_func_start AOSS_Memcpy
AOSS_Memcpy: ; 0x0232FDEC
	add r3, r0, #0
	add r0, r1, #0
	add r1, r3, #0
	ldr r3, _0232FDF8 ; =MI_CpuCopy8
	bx r3
	nop
_0232FDF8: .word MI_CpuCopy8
	thumb_func_end AOSS_Memcpy

	thumb_func_start AOSS_Memset
AOSS_Memset: ; 0x0232FDFC
	ldr r3, _0232FE04 ; =MI_CpuFill8
	lsl r1, r1, #0x18
	lsr r1, r1, #0x18
	bx r3
	.align 2, 0
_0232FE04: .word MI_CpuFill8
	thumb_func_end AOSS_Memset

	thumb_func_start AOSS_Recvfrom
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

	thumb_func_start AOSS_Select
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
	bl _ll_mul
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
	bl _ll_mul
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

	thumb_func_start AOSS_Sendto
AOSS_Sendto: ; 0x0232FE70
	push {r3, r4, r5, lr}
	ldr r5, [sp, #0x14]
	ldr r4, [sp, #0x10]
	strb r5, [r4]
	str r4, [sp]
	blx SOC_SendTo
	pop {r3, r4, r5, pc}
	thumb_func_end AOSS_Sendto

	thumb_func_start AOSS_Setsockopt
AOSS_Setsockopt: ; 0x0232FE80
	bx lr
	.align 2, 0
	thumb_func_end AOSS_Setsockopt

	thumb_func_start AOSS_Socket
AOSS_Socket: ; 0x0232FE84
	ldr r3, _0232FE88 ; =SOC_Socket
	bx r3
	.align 2, 0
_0232FE88: .word SOC_Socket
	thumb_func_end AOSS_Socket

	thumb_func_start AOSS_Bind
AOSS_Bind: ; 0x0232FE8C
	ldr r3, _0232FE94 ; =SOC_Bind
	strb r2, [r1]
	bx r3
	nop
_0232FE94: .word SOC_Bind
	thumb_func_end AOSS_Bind

	thumb_func_start AOSS_Close
AOSS_Close: ; 0x0232FE98
	ldr r3, _0232FE9C ; =SOC_Close
	bx r3
	.align 2, 0
_0232FE9C: .word SOC_Close
	thumb_func_end AOSS_Close

	thumb_func_start AOSS_Htonl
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

	thumb_func_start AOSS_Htons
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

	thumb_func_start AOSS_Ntohl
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

	thumb_func_start AOSS_Ntohs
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

	thumb_func_start AOSS_Strlen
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

	thumb_func_start AOSS_Rand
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

	thumb_func_start AOSS_FD_ZERO
AOSS_FD_ZERO: ; 0x0232FFA4
	mov r1, #0
	str r1, [r0]
	strh r1, [r0, #4]
	strh r1, [r0, #6]
	bx lr
	.align 2, 0
	thumb_func_end AOSS_FD_ZERO

	thumb_func_start AOSS_FD_SET
AOSS_FD_SET: ; 0x0232FFB0
	str r0, [r1]
	mov r0, #1
	strh r0, [r1, #4]
	bx lr
	thumb_func_end AOSS_FD_SET

	thumb_func_start Set_WLLA_BSS_INFO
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
	ldr r2, _02330040 ; =ov02_02352FD8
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
_02330040: .word ov02_02352FD8
	thumb_func_end Set_WLLA_BSS_INFO

	thumb_func_start Get_WLLA_SSID_PARAM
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

	thumb_func_start Set_WLLA_LINK_STAT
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

	thumb_func_start aoss_apc_callback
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

	thumb_func_start AlarmCallback__023308B8
AlarmCallback__023308B8: ; 0x0233008C
	ldr r3, _02330098 ; =OS_SendMessage
	add r1, r0, #0
	ldr r0, _0233009C ; =aoss_mq
	mov r2, #0
	bx r3
	nop
_02330098: .word OS_SendMessage
_0233009C: .word aoss_mq
	thumb_func_end AlarmCallback__023308B8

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
	bl Apc_Init__02331368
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
	bl Apc_End__0233128C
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
	bl Apc_Disconnect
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
	bl Apc_SearchStart__02331128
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
	bl Apc_GetApList__023310E4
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
	bl Apc_GetApList__023310E4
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
_023303A4: .word AlarmCallback__023308B8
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
	bl Apc_SearchStart__02331128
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
	bl Apc_GetApList__023310E4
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
	bl Apc_Connect__023312E4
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
	bl Apc_Connect__023312E4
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
	bl Apc_Connect__023312E4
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
_0233056C: .word AlarmCallback__023308B8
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

	thumb_func_start Apci_Notify__02330DC4
Apci_Notify__02330DC4: ; 0x02330598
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
	thumb_func_end Apci_Notify__02330DC4

	thumb_func_start Apci_MoveIdleState__0233107C
Apci_MoveIdleState__0233107C: ; 0x02330850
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
_023308B4: .word Apci_Notify__02330DC4
	thumb_func_end Apci_MoveIdleState__0233107C

	thumb_func_start Apc_GetApList__023310E4
Apc_GetApList__023310E4: ; 0x023308B8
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
	thumb_func_end Apc_GetApList__023310E4

	thumb_func_start Apc_SearchStart__02331128
Apc_SearchStart__02331128: ; 0x023308FC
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
	ldr r2, _023309DC ; =apci_bssid_buf__023594A8
	mov r1, #0
_0233091A:
	ldrb r0, [r5]
	add r1, r1, #1
	add r5, r5, #1
	strb r0, [r2]
	add r2, r2, #1
	cmp r1, #6
	blt _0233091A
	ldr r1, _023309DC ; =apci_bssid_buf__023594A8
	ldr r0, _023309D8 ; =apci_WCMBuffer
	str r1, [r0, #0x10]
	b _02330940
_02330930:
	ldr r0, _023309DC ; =apci_bssid_buf__023594A8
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
	ldr r2, _023309E4 ; =apci_essid_buf__023594B0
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
	ldr r1, _023309E4 ; =apci_essid_buf__023594B0
	add r2, r1, r0
	mov r1, #0
_0233096C:
	add r0, r0, #1
	strb r1, [r2]
	add r2, r2, #1
	cmp r0, #0x20
	blt _0233096C
_02330976:
	ldr r1, _023309E4 ; =apci_essid_buf__023594B0
	ldr r0, _023309D8 ; =apci_WCMBuffer
	str r1, [r0, #0x14]
	b _0233098E
_0233097E:
	ldr r0, _023309E4 ; =apci_essid_buf__023594B0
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
	bl Apci_MoveIdleState__0233107C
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
_023309DC: .word apci_bssid_buf__023594A8
_023309E0: .word WCM_Bssid_Any
_023309E4: .word apci_essid_buf__023594B0
_023309E8: .word WCM_Essid_Any
	thumb_func_end Apc_SearchStart__02331128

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

	thumb_func_start Apc_Disconnect
Apc_Disconnect: ; 0x02330A28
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
	thumb_func_end Apc_Disconnect

	thumb_func_start Apc_End__0233128C
Apc_End__0233128C: ; 0x02330A60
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
	bl Apci_MoveIdleState__0233107C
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
	thumb_func_end Apc_End__0233128C

	thumb_func_start Apc_Connect__023312E4
Apc_Connect__023312E4: ; 0x02330AB8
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
	bl Apci_MoveIdleState__0233107C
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
	thumb_func_end Apc_Connect__023312E4

	thumb_func_start Apc_Init__02331368
Apc_Init__02331368: ; 0x02330B3C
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
_02330BF0: .word Apci_Notify__02330DC4
	thumb_func_end Apc_Init__02331368

	thumb_func_start Apci_Notify__02331420
Apci_Notify__02331420: ; 0x02330BF4
	push {r3, lr}
	cmp r0, #0
	bne _02330BFC
	b _02330EF6
_02330BFC:
	mov r1, #0
	ldrsh r2, [r0, r1]
	cmp r2, #9
	bls _02330C06
	b _02330EE8
_02330C06:
	add r2, r2, r2
	add r2, pc
	ldrh r2, [r2, #6]
	lsl r2, r2, #0x10
	asr r2, r2, #0x10
	add pc, r2
_02330C12: ; jump table
	.hword _02330EE8 - _02330C12 - 2 ; case 0
	.hword _02330C26 - _02330C12 - 2 ; case 1
	.hword _02330E76 - _02330C12 - 2 ; case 2
	.hword _02330CAC - _02330C12 - 2 ; case 3
	.hword _02330D1A - _02330C12 - 2 ; case 4
	.hword _02330CE4 - _02330C12 - 2 ; case 5
	.hword _02330DC2 - _02330C12 - 2 ; case 6
	.hword _02330EB2 - _02330C12 - 2 ; case 7
	.hword _02330EC8 - _02330C12 - 2 ; case 8
	.hword _02330ED6 - _02330C12 - 2 ; case 9
_02330C26:
	mov r2, #2
	ldrsh r0, [r0, r2]
	cmp r0, #0
	bne _02330C98
	ldr r2, _02330EF8 ; =btAutoResult
	ldr r0, [r2, #0x2c]
	cmp r0, #4
	bne _02330C48
	mov r0, #3
	str r0, [r2, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330CDC
	mov r0, #6
	blx r2
	pop {r3, pc}
_02330C48:
	cmp r0, #6
	bne _02330C70
	ldr r0, [r2, #0x44]
	ldr r1, [r2, #0x48]
	ldr r2, [r2, #0x60]
	blx WCM_SearchAsync
	cmp r0, #3
	beq _02330CDC
	ldr r0, _02330EF8 ; =btAutoResult
	mov r1, #3
	str r1, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330CDC
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_02330C70:
	cmp r0, #8
	bne _02330CDC
	ldr r0, [r2, #0x4c]
	ldr r1, [r2, #0x28]
	ldr r2, [r2, #0x58]
	blx WCM_ConnectAsync
	cmp r0, #3
	beq _02330CDC
	ldr r0, _02330EF8 ; =btAutoResult
	mov r1, #3
	str r1, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330CDC
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_02330C98:
	ldr r0, _02330EF8 ; =btAutoResult
	mov r3, #1
	str r3, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r3, [r0]
	cmp r3, #0
	beq _02330CDC
	add r0, r2, #0
	blx r3
	pop {r3, pc}
_02330CAC:
	mov r2, #2
	ldrsh r0, [r0, r2]
	cmp r0, #0
	bne _02330CCE
	ldr r0, _02330EF8 ; =btAutoResult
	ldr r2, [r0, #0x2c]
	cmp r2, #6
	bne _02330CDC
	mov r2, #5
	str r2, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330CDC
	mov r0, #8
	blx r2
	pop {r3, pc}
_02330CCE:
	ldr r0, _02330EF8 ; =btAutoResult
	mov r2, #3
	str r2, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	bne _02330CDE
_02330CDC:
	b _02330EF6
_02330CDE:
	mov r0, #9
	blx r2
	pop {r3, pc}
_02330CE4:
	mov r2, #2
	ldrsh r0, [r0, r2]
	cmp r0, #0
	bne _02330D06
	ldr r0, _02330EF8 ; =btAutoResult
	ldr r2, [r0, #0x2c]
	cmp r2, #8
	bne _02330DDE
	mov r2, #7
	str r2, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330DDE
	mov r0, #0xc
	blx r2
	pop {r3, pc}
_02330D06:
	ldr r0, _02330EF8 ; =btAutoResult
	mov r2, #3
	str r2, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330DDE
	mov r0, #0xd
	blx r2
	pop {r3, pc}
_02330D1A:
	mov r2, #2
	ldrsh r0, [r0, r2]
	cmp r0, #0
	bne _02330DAE
	ldr r2, _02330EF8 ; =btAutoResult
	ldr r0, [r2, #0x2c]
	cmp r0, #4
	bne _02330D3C
	mov r0, #3
	str r0, [r2, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330DDE
	mov r0, #0xa
	blx r2
	pop {r3, pc}
_02330D3C:
	cmp r0, #6
	bne _02330D64
	ldr r0, [r2, #0x44]
	ldr r1, [r2, #0x48]
	ldr r2, [r2, #0x60]
	blx WCM_SearchAsync
	cmp r0, #3
	beq _02330DDE
	ldr r0, _02330EF8 ; =btAutoResult
	mov r1, #3
	str r1, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330DDE
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_02330D64:
	cmp r0, #2
	bne _02330D86
	blx WCM_CleanupAsync
	cmp r0, #3
	beq _02330DDE
	ldr r0, _02330EF8 ; =btAutoResult
	mov r1, #3
	str r1, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330DDE
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_02330D86:
	cmp r0, #8
	bne _02330DDE
	ldr r0, [r2, #0x4c]
	ldr r1, [r2, #0x28]
	ldr r2, [r2, #0x58]
	blx WCM_ConnectAsync
	cmp r0, #3
	beq _02330DDE
	ldr r0, _02330EF8 ; =btAutoResult
	mov r1, #3
	str r1, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330DDE
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_02330DAE:
	ldr r0, _02330EF8 ; =btAutoResult
	mov r2, #3
	str r2, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330DDE
	mov r0, #0xb
	blx r2
	pop {r3, pc}
_02330DC2:
	mov r2, #2
	ldrsh r0, [r0, r2]
	cmp r0, #0
	bne _02330E62
	ldr r2, _02330EF8 ; =btAutoResult
	ldr r0, [r2, #0x2c]
	cmp r0, #4
	bne _02330DE6
	mov r0, #3
	str r0, [r2, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	bne _02330DE0
_02330DDE:
	b _02330EF6
_02330DE0:
	mov r0, #0xe
	blx r2
	pop {r3, pc}
_02330DE6:
	cmp r0, #6
	bne _02330E0E
	ldr r0, [r2, #0x44]
	ldr r1, [r2, #0x48]
	ldr r2, [r2, #0x60]
	blx WCM_SearchAsync
	cmp r0, #3
	beq _02330EF6
	ldr r0, _02330EF8 ; =btAutoResult
	mov r1, #3
	str r1, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330EF6
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_02330E0E:
	cmp r0, #2
	bne _02330E30
	blx WCM_CleanupAsync
	cmp r0, #3
	beq _02330EF6
	ldr r0, _02330EF8 ; =btAutoResult
	mov r1, #3
	str r1, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330EF6
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_02330E30:
	cmp r0, #8
	bne _02330E58
	ldr r0, [r2, #0x4c]
	ldr r1, [r2, #0x28]
	ldr r2, [r2, #0x58]
	blx WCM_ConnectAsync
	cmp r0, #3
	beq _02330EF6
	ldr r0, _02330EF8 ; =btAutoResult
	mov r1, #3
	str r1, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330EF6
	mov r0, #2
	mov r1, #0
	blx r2
	pop {r3, pc}
_02330E58:
	cmp r0, #7
	bne _02330EF6
	mov r0, #3
	str r0, [r2, #0x2c]
	pop {r3, pc}
_02330E62:
	ldr r0, _02330EF8 ; =btAutoResult
	mov r2, #3
	str r2, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330EF6
	mov r0, #0xf
	blx r2
	pop {r3, pc}
_02330E76:
	mov r2, #2
	ldrsh r0, [r0, r2]
	cmp r0, #0
	bne _02330E9E
	ldr r0, _02330EF8 ; =btAutoResult
	ldr r0, [r0, #0x2c]
	cmp r0, #2
	bne _02330EF6
	blx WCM_Finish
	ldr r0, _02330EF8 ; =btAutoResult
	mov r1, #0
	str r1, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330EF6
	mov r0, #0x14
	blx r2
	pop {r3, pc}
_02330E9E:
	ldr r0, _02330EF8 ; =btAutoResult
	mov r3, #3
	str r3, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r3, [r0]
	cmp r3, #0
	beq _02330EF6
	add r0, r2, #0
	blx r3
	pop {r3, pc}
_02330EB2:
	ldr r0, _02330EF8 ; =btAutoResult
	ldr r0, [r0, #0x2c]
	cmp r0, #5
	bne _02330EF6
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330EF6
	mov r0, #5
	blx r2
	pop {r3, pc}
_02330EC8:
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330EF6
	mov r0, #4
	blx r2
	pop {r3, pc}
_02330ED6:
	ldr r0, _02330EF8 ; =btAutoResult
	str r1, [r0, #0x2c]
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330EF6
	mov r0, #3
	blx r2
	pop {r3, pc}
_02330EE8:
	ldr r0, _02330EFC ; =apci_user_callback__02359550
	ldr r2, [r0]
	cmp r2, #0
	beq _02330EF6
	mov r0, #1
	mov r1, #0
	blx r2
_02330EF6:
	pop {r3, pc}
	.align 2, 0
_02330EF8: .word btAutoResult
_02330EFC: .word apci_user_callback__02359550
	thumb_func_end Apci_Notify__02331420

	thumb_func_start Apci_MoveIdleState__0233172C
Apci_MoveIdleState__0233172C: ; 0x02330F00
	push {r3, lr}
	ldr r1, _02330F60 ; =btAutoResult
	ldr r0, [r1, #0x2c]
	cmp r0, #8
	bhi _02330F56
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_02330F16: ; jump table
	.hword _02330F56 - _02330F16 - 2 ; case 0
	.hword _02330F46 - _02330F16 - 2 ; case 1
	.hword _02330F56 - _02330F16 - 2 ; case 2
	.hword _02330F56 - _02330F16 - 2 ; case 3
	.hword _02330F56 - _02330F16 - 2 ; case 4
	.hword _02330F28 - _02330F16 - 2 ; case 5
	.hword _02330F56 - _02330F16 - 2 ; case 6
	.hword _02330F3A - _02330F16 - 2 ; case 7
	.hword _02330F56 - _02330F16 - 2 ; case 8
_02330F28:
	mov r0, #0
	add r1, r0, #0
	add r2, r0, #0
	blx WCM_SearchAsync
	cmp r0, #3
	beq _02330F5A
	mov r0, #0
	pop {r3, pc}
_02330F3A:
	blx WCM_DisconnectAsync
	cmp r0, #3
	beq _02330F5A
	mov r0, #0
	pop {r3, pc}
_02330F46:
	ldr r0, [r1, #8]
	ldr r1, _02330F64 ; =ov02_02330BF5
	blx WCM_StartupAsync
	cmp r0, #3
	beq _02330F5A
	mov r0, #0
	pop {r3, pc}
_02330F56:
	mov r0, #0
	pop {r3, pc}
_02330F5A:
	mov r0, #1
	pop {r3, pc}
	nop
_02330F60: .word btAutoResult
_02330F64: .word Apci_Notify__02331420
	thumb_func_end Apci_MoveIdleState__0233172C

	thumb_func_start Apc_GetApList__02331794
Apc_GetApList__02331794: ; 0x02330F68
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	mov r0, #1
	add r7, r1, #0
	blx WCM_LockApList
	blx WCM_CountApList
	add r6, r0, #0
	cmp r6, #0
	ble _02330FA0
	mov r4, #0
	cmp r6, #0
	ble _02330FA0
_02330F84:
	cmp r4, r7
	bge _02330FA0
	lsl r0, r4, #0x10
	lsr r0, r0, #0x10
	blx WCM_PointApList
	add r1, r5, #0
	mov r2, #0xc0
	bl MIi_CpuCopy32
	add r4, r4, #1
	add r5, #0xc0
	cmp r4, r6
	blt _02330F84
_02330FA0:
	mov r0, #0
	blx WCM_LockApList
	add r0, r6, #0
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
	thumb_func_end Apc_GetApList__02331794

	thumb_func_start Apc_SearchStart__023317D8
Apc_SearchStart__023317D8: ; 0x02330FAC
	push {r3, r4, r5, r6, r7, lr}
	str r3, [sp]
	add r5, r0, #0
	add r4, r1, #0
	add r6, r2, #0
	bl OS_DisableInterrupts
	add r7, r0, #0
	ldr r1, _02331080 ; =btAutoResult
	ldr r0, [sp]
	cmp r5, #0
	str r0, [r1, #0x60]
	ldr r0, _02331084 ; =apci_bssid_buf__02359988
	str r0, [r1, #0x44]
	beq _02330FDC
	mov r2, #0
_02330FCC:
	ldrb r1, [r5]
	add r2, r2, #1
	add r5, r5, #1
	strb r1, [r0]
	add r0, r0, #1
	cmp r2, #6
	blt _02330FCC
	b _02330FEA
_02330FDC:
	mov r1, #0xff
	mov r2, #6
	bl MI_CpuFill8
	ldr r1, _02331088 ; =WCM_Bssid_Any
	ldr r0, _02331080 ; =btAutoResult
	str r1, [r0, #0x44]
_02330FEA:
	ldr r2, _0233108C ; =apci_essid_buf__023599C0
	ldr r0, _02331080 ; =btAutoResult
	cmp r4, #0
	str r2, [r0, #0x48]
	beq _02331026
	cmp r6, #0
	ble _02331026
	cmp r6, #0x20
	bge _02331026
	mov r0, #0
	cmp r6, #0
	ble _02331010
_02331002:
	ldrb r1, [r4]
	add r0, r0, #1
	add r4, r4, #1
	strb r1, [r2]
	add r2, r2, #1
	cmp r0, r6
	blt _02331002
_02331010:
	cmp r0, #0x20
	bge _02331036
	ldr r1, _0233108C ; =apci_essid_buf__023599C0
	add r2, r1, r0
	mov r1, #0
_0233101A:
	add r0, r0, #1
	strb r1, [r2]
	add r2, r2, #1
	cmp r0, #0x20
	blt _0233101A
	b _02331036
_02331026:
	ldr r0, _0233108C ; =apci_essid_buf__023599C0
	mov r1, #0xff
	mov r2, #0x20
	bl MI_CpuFill8
	ldr r1, _02331090 ; =WCM_Essid_Any
	ldr r0, _02331080 ; =btAutoResult
	str r1, [r0, #0x48]
_02331036:
	ldr r2, _02331080 ; =btAutoResult
	ldr r0, [r2, #0x2c]
	cmp r0, #3
	bne _0233105C
	ldr r1, [r2, #0x48]
	ldr r0, _02331084 ; =apci_bssid_buf__02359988
	ldr r2, [r2, #0x60]
	blx WCM_SearchAsync
	cmp r0, #3
	bne _02331074
	ldr r0, _02331080 ; =btAutoResult
	mov r1, #6
	str r1, [r0, #0x2c]
	add r0, r7, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
_0233105C:
	bl Apci_MoveIdleState__0233172C
	cmp r0, #1
	bne _02331074
	ldr r0, _02331080 ; =btAutoResult
	mov r1, #6
	str r1, [r0, #0x2c]
	add r0, r7, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
_02331074:
	add r0, r7, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02331080: .word btAutoResult
_02331084: .word apci_bssid_buf__02359988
_02331088: .word WCM_Bssid_Any
_0233108C: .word apci_essid_buf__023599C0
_02331090: .word WCM_Essid_Any
	thumb_func_end Apc_SearchStart__023317D8

	thumb_func_start Apc_Disconnect__023318C0
Apc_Disconnect__023318C0: ; 0x02331094
	push {r4, lr}
	bl OS_DisableInterrupts
	add r4, r0, #0
	ldr r0, _023310C8 ; =btAutoResult
	ldr r0, [r0, #0x2c]
	cmp r0, #7
	bne _023310BC
	blx WCM_DisconnectAsync
	cmp r0, #3
	bne _023310BC
	ldr r0, _023310C8 ; =btAutoResult
	mov r1, #4
	str r1, [r0, #0x2c]
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r4, pc}
_023310BC:
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r4, pc}
	nop
_023310C8: .word btAutoResult
	thumb_func_end Apc_Disconnect__023318C0

	thumb_func_start Apc_End__023318F8
Apc_End__023318F8: ; 0x023310CC
	push {r4, lr}
	bl OS_DisableInterrupts
	add r4, r0, #0
	ldr r0, _02331120 ; =btAutoResult
	ldr r0, [r0, #0x2c]
	cmp r0, #3
	bne _023310FE
	blx WCM_CleanupAsync
	cmp r0, #3
	beq _023310EE
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r4, pc}
_023310EE:
	ldr r0, _02331120 ; =btAutoResult
	mov r1, #2
	str r1, [r0, #0x2c]
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r4, pc}
_023310FE:
	bl Apci_MoveIdleState__0233172C
	cmp r0, #1
	bne _02331116
	ldr r0, _02331120 ; =btAutoResult
	mov r1, #2
	str r1, [r0, #0x2c]
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r4, pc}
_02331116:
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r4, pc}
	.align 2, 0
_02331120: .word btAutoResult
	thumb_func_end Apc_End__023318F8

	thumb_func_start Apc_Connect__02331950
Apc_Connect__02331950: ; 0x02331124
	push {r3, r4, r5, r6, r7, lr}
	add r7, r0, #0
	add r5, r1, #0
	add r6, r2, #0
	bl OS_DisableInterrupts
	ldr r1, _023311A4 ; =btAutoResult
	add r4, r0, #0
	str r6, [r1, #0x58]
	cmp r5, #0
	beq _02331146
	ldr r1, [r1, #0x28]
	add r0, r5, #0
	mov r2, #0x60
	bl MI_CpuCopy8
	b _02331150
_02331146:
	ldr r0, [r1, #0x28]
	mov r1, #0
	mov r2, #0x60
	bl MI_CpuFill8
_02331150:
	ldr r1, _023311A4 ; =btAutoResult
	add r0, r7, #0
	ldr r1, [r1, #0x4c]
	mov r2, #0xc0
	bl MIi_CpuCopy32
	bl Apci_MoveIdleState__0233172C
	cmp r0, #1
	bne _02331174
	ldr r0, _023311A4 ; =btAutoResult
	mov r1, #8
	str r1, [r0, #0x2c]
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
_02331174:
	ldr r2, _023311A4 ; =btAutoResult
	ldr r0, [r2, #0x2c]
	cmp r0, #3
	bne _0233119A
	ldr r0, [r2, #0x4c]
	ldr r1, [r2, #0x28]
	ldr r2, [r2, #0x58]
	blx WCM_ConnectAsync
	cmp r0, #3
	bne _0233119A
	ldr r0, _023311A4 ; =btAutoResult
	mov r1, #8
	str r1, [r0, #0x2c]
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
_0233119A:
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_023311A4: .word btAutoResult
	thumb_func_end Apc_Connect__02331950

	thumb_func_start Apc_Init__023319D4
Apc_Init__023319D4: ; 0x023311A8
	push {r3, r4, r5, r6, r7, lr}
	add r5, r1, #0
	add r7, r0, #0
	str r2, [sp]
	bl OS_DisableInterrupts
	add r4, r0, #0
	add r0, r5, #0
	ldr r2, _02331254 ; =btAutoResult
	add r0, #0x63
	mov r1, #3
	bic r0, r1
	add r6, r0, #0
	str r5, [r2, #0x28]
	add r6, #0x2f
	mov r1, #0x1f
	ldr r3, _02331258 ; =0x0000231F
	str r0, [r2, #8]
	bic r6, r1
	str r6, [r2, #0x3c]
	add r6, r6, r3
	bic r6, r1
	str r6, [r2, #0x4c]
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
	ldr r0, _0233125C ; =apci_user_callback__02359550
	str r7, [r0]
	ldr r0, [r2, #0x2c]
	cmp r0, #0
	bne _0233121C
	sub r3, #0x1f
	ldr r0, [r2, #0x3c]
	add r1, r3, #0
	blx WCM_Init
	cmp r0, #0
	beq _02331216
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_02331216:
	ldr r0, _02331254 ; =btAutoResult
	mov r1, #1
	str r1, [r0, #0x2c]
_0233121C:
	ldr r0, _02331254 ; =btAutoResult
	ldr r1, [r0, #0x2c]
	cmp r1, #1
	bne _0233124A
	ldr r0, [r0, #8]
	ldr r1, _02331260 ; =ov02_02330BF5
	blx WCM_StartupAsync
	cmp r0, #3
	beq _0233123A
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_0233123A:
	ldr r0, _02331254 ; =btAutoResult
	mov r1, #4
	str r1, [r0, #0x2c]
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
_0233124A:
	add r0, r4, #0
	bl OS_RestoreInterrupts
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02331254: .word btAutoResult
_02331258: .word 0x0000231F
_0233125C: .word apci_user_callback__02359550
_02331260: .word Apci_Notify__02331420
	thumb_func_end Apc_Init__023319D4

	thumb_func_start APC_GetState
APC_GetState: ; 0x02331264
	ldr r0, _0233126C ; =btAutoResult
	ldr r0, [r0, #0x2c]
	bx lr
	nop
_0233126C: .word btAutoResult
	thumb_func_end APC_GetState

	thumb_func_start soAlloc
soAlloc: ; 0x02331270
	push {r4, lr}
	add r4, r1, #0
	cmp r4, #0
	ble _02331292
	ldr r0, _02331298 ; =AllocLock
	bl OS_LockMutex
	ldr r1, _0233129C ; =btAutoResult
	add r0, r4, #0
	ldr r1, [r1, #4]
	blx r1
	add r4, r0, #0
	ldr r0, _02331298 ; =AllocLock
	bl OS_UnlockMutex
	add r0, r4, #0
	pop {r4, pc}
_02331292:
	mov r0, #0
	pop {r4, pc}
	nop
_02331298: .word AllocLock
_0233129C: .word btAutoResult
	thumb_func_end soAlloc

	thumb_func_start soFree
soFree: ; 0x023312A0
	push {r4, lr}
	add r4, r1, #0
	beq _023312BE
	cmp r2, #0
	ble _023312BE
	ldr r0, _023312C0 ; =AllocLock
	bl OS_LockMutex
	ldr r1, _023312C4 ; =btAutoResult
	add r0, r4, #0
	ldr r1, [r1, #0xc]
	blx r1
	ldr r0, _023312C0 ; =AllocLock
	bl OS_UnlockMutex
_023312BE:
	pop {r4, pc}
	.align 2, 0
_023312C0: .word AllocLock
_023312C4: .word btAutoResult
	thumb_func_end soFree

	thumb_func_start AtermApc_InitEventBuf
AtermApc_InitEventBuf: ; 0x023312C8
	push {r3, lr}
	bl OS_DisableInterrupts
	ldr r1, _023312E8 ; =btAutoResult
	mov r2, #0
	str r2, [r1, #0x68]
	str r2, [r1, #0x6c]
	ldr r3, _023312EC ; =event_buf
	add r1, r2, #0
_023312DA:
	add r2, r2, #1
	stmia r3!, {r1}
	cmp r2, #4
	blt _023312DA
	bl OS_RestoreInterrupts
	pop {r3, pc}
	.align 2, 0
_023312E8: .word btAutoResult
_023312EC: .word event_buf
	thumb_func_end AtermApc_InitEventBuf

	thumb_func_start AtermApc_GetEvent
AtermApc_GetEvent: ; 0x023312F0
	push {r3, r4, r5, lr}
	bl OS_DisableInterrupts
	ldr r1, _02331320 ; =btAutoResult
	ldr r5, [r1, #0x6c]
	ldr r2, [r1, #0x68]
	cmp r2, r5
	bne _02331304
	mov r4, #0
	b _02331316
_02331304:
	ldr r2, _02331324 ; =event_buf
	lsl r3, r5, #2
	ldr r4, [r2, r3]
	add r2, r5, #1
	str r2, [r1, #0x6c]
	cmp r2, #4
	blt _02331316
	mov r2, #0
	str r2, [r1, #0x6c]
_02331316:
	bl OS_RestoreInterrupts
	add r0, r4, #0
	pop {r3, r4, r5, pc}
	nop
_02331320: .word btAutoResult
_02331324: .word event_buf
	thumb_func_end AtermApc_GetEvent

	thumb_func_start AtermApc_callback
AtermApc_callback: ; 0x02331328
	push {r3, r4}
	ldr r1, _02331350 ; =btAutoResult
	ldr r3, [r1, #0x68]
	ldr r2, [r1, #0x6c]
	add r4, r3, #1
	cmp r4, r2
	beq _0233134C
	add r2, r2, #3
	cmp r3, r2
	beq _0233134C
	ldr r2, _02331354 ; =event_buf
	lsl r3, r3, #2
	str r0, [r2, r3]
	str r4, [r1, #0x68]
	cmp r4, #4
	blt _0233134C
	mov r0, #0
	str r0, [r1, #0x68]
_0233134C:
	pop {r3, r4}
	bx lr
	.align 2, 0
_02331350: .word btAutoResult
_02331354: .word event_buf
	thumb_func_end AtermApc_callback

	thumb_func_start AlarmCallback__02331B84
AlarmCallback__02331B84: ; 0x02331358
	ldr r3, _02331360 ; =AtermApc_callback
	mov r1, #0
	bx r3
	nop
_02331360: .word AtermApc_callback
	thumb_func_end AlarmCallback__02331B84

	thumb_func_start InitAtermApcNetwork
InitAtermApcNetwork: ; 0x02331364
	push {r3, r4, r5, r6, r7, lr}
	add r6, r0, #0
	ldr r0, _023313F8 ; =btAutoResult
	mov r4, #1
	str r6, [r0, #0x70]
	bl AtermApc_InitEventBuf
	mov r0, #0xd0
	add r7, r6, #0
	mul r7, r0
	ldr r0, _023313FC ; =0x000024D0
	add r1, r7, r0
	mov r0, #0xc0
	mul r0, r6
	add r0, r1, r0
	ldr r1, _023313F8 ; =btAutoResult
	ldr r1, [r1, #4]
	blx r1
	ldr r6, _023313F8 ; =btAutoResult
	cmp r0, #0
	str r0, [r6, #0x54]
	bne _02331394
	sub r0, r4, #2
	pop {r3, r4, r5, r6, r7, pc}
_02331394:
	mov r1, #0x1f
	add r2, r0, r1
	add r0, r1, #0
	sub r0, #0x3f
	add r3, r2, #0
	and r3, r0
	ldr r0, _02331400 ; =0x00002490
	str r3, [r6, #0x40]
	add r2, r7, r0
	add r0, r3, r2
	add r0, r0, r1
	sub r1, #0x3f
	and r0, r1
	str r0, [r6, #0x5c]
	ldr r0, _02331404 ; =ov02_02331329
	add r1, r3, #0
	bl Apc_Init__023319D4
	cmp r0, #0
	bne _023313C0
	sub r0, r4, #3
	pop {r3, r4, r5, r6, r7, pc}
_023313C0:
	mov r6, #0
	add r7, r4, #0
_023313C4:
	mov r0, #0xa
	bl OS_Sleep
	bl AtermApc_GetEvent
	cmp r0, #0
	beq _023313F0
_023313D2:
	cmp r0, #4
	beq _023313E8
	cmp r0, #5
	beq _023313E8
	cmp r0, #6
	bne _023313E4
	add r4, r6, #0
	add r5, r7, #0
	b _023313E8
_023313E4:
	mov r4, #0
	sub r5, r4, #2
_023313E8:
	bl AtermApc_GetEvent
	cmp r0, #0
	bne _023313D2
_023313F0:
	cmp r4, #0
	bne _023313C4
	add r0, r5, #0
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_023313F8: .word btAutoResult
_023313FC: .word 0x000024D0
_02331400: .word 0x00002490
_02331404: .word AtermApc_callback
	thumb_func_end InitAtermApcNetwork

	thumb_func_start FreeAtermApcNetwork
FreeAtermApcNetwork: ; 0x02331408
	push {r3, r4, r5, r6, r7, lr}
	mov r5, #1
	bl Apc_End__023318F8
	cmp r0, #0
	beq _02331446
	mov r6, #0
	add r4, r6, #0
	mov r7, #0xa
_0233141A:
	add r0, r7, #0
	bl OS_Sleep
	bl AtermApc_GetEvent
	cmp r0, #0
	beq _02331442
_02331428:
	cmp r0, #4
	beq _0233143A
	cmp r0, #5
	beq _0233143A
	cmp r0, #0x14
	bne _02331438
	add r5, r4, #0
	b _0233143A
_02331438:
	add r5, r6, #0
_0233143A:
	bl AtermApc_GetEvent
	cmp r0, #0
	bne _02331428
_02331442:
	cmp r5, #0
	bne _0233141A
_02331446:
	ldr r1, _0233145C ; =btAutoResult
	ldr r0, [r1, #0x54]
	cmp r0, #0
	beq _02331458
	ldr r1, [r1, #0xc]
	blx r1
	ldr r0, _0233145C ; =btAutoResult
	mov r1, #0
	str r1, [r0, #0x54]
_02331458:
	mov r0, #1
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0233145C: .word btAutoResult
	thumb_func_end FreeAtermApcNetwork

	thumb_func_start ConnectAP
ConnectAP: ; 0x02331460
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x30
	ldr r0, _02331570 ; =btAutoResult
	mov r4, #1
	ldr r3, [r0, #0x5c]
	ldr r0, [r0, #0x18]
	mov r2, #0xc0
	add r1, r0, #0
	mul r1, r2
	sub r5, r4, #3
	add r6, r3, r1
	bne _0233147E
	add sp, #0x30
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_0233147E:
	add r0, r6, #0
	mov r1, #0
	lsl r2, r2, #0xa
	bl Apc_Connect__02331950
	cmp r0, #0
	bne _02331492
	add sp, #0x30
	sub r0, r4, #3
	pop {r3, r4, r5, r6, r7, pc}
_02331492:
	add r0, sp, #4
	bl OS_CreateAlarm
	mov r0, #0x12
	str r0, [sp]
	ldr r1, _02331574 ; =0x003FEC42
	ldr r3, _02331578 ; =AlarmCallback__02331B84
	add r0, sp, #4
	mov r2, #0
	bl OS_SetAlarm
	mov r7, #0
_023314AA:
	bl GetTickCount
	ldr r1, _0233157C ; =ov02_02353008
	ldr r1, [r1, #0xc]
	cmp r0, r1
	blo _023314BC
	mov r5, #2
	mvn r5, r5
	b _0233153C
_023314BC:
	ldr r0, _02331570 ; =btAutoResult
	ldr r0, [r0, #0x10]
	cmp r0, #0
	beq _023314CA
	mov r5, #7
	mvn r5, r5
	b _0233153C
_023314CA:
	mov r0, #0xa
	bl OS_Sleep
	bl AtermApc_GetEvent
	cmp r0, #0
	beq _02331538
_023314D8:
	cmp r0, #0xc
	bgt _023314EE
	bge _02331502
	cmp r0, #5
	bgt _0233152E
	cmp r0, #4
	blt _0233152E
	beq _02331530
	cmp r0, #5
	beq _02331530
	b _0233152E
_023314EE:
	cmp r0, #0x13
	bgt _0233152E
	cmp r0, #0xd
	blt _0233152E
	beq _02331508
	cmp r0, #0x12
	beq _02331530
	cmp r0, #0x13
	beq _02331530
	b _0233152E
_02331502:
	add r4, r7, #0
	mov r5, #1
	b _02331530
_02331508:
	ldr r0, _02331570 ; =btAutoResult
	ldr r0, [r0, #0x10]
	cmp r0, #0
	beq _02331518
	mov r4, #0
	add r5, r4, #0
	sub r5, #8
	b _02331530
_02331518:
	mov r2, #3
	add r0, r6, #0
	mov r1, #0
	lsl r2, r2, #0x10
	bl Apc_Connect__02331950
	cmp r0, #0
	bne _02331530
	add sp, #0x30
	add r0, r5, #0
	pop {r3, r4, r5, r6, r7, pc}
_0233152E:
	mov r4, #0
_02331530:
	bl AtermApc_GetEvent
	cmp r0, #0
	bne _023314D8
_02331538:
	cmp r4, #0
	bne _023314AA
_0233153C:
	add r0, sp, #4
	bl OS_CancelAlarm
_02331542:
	bl AtermApc_GetEvent
	cmp r0, #0
	bne _02331542
	cmp r5, #0
	ble _0233156A
	ldr r0, _02331570 ; =btAutoResult
	mov r1, #1
	str r1, [r0, #0x20]
	ldr r0, _02331580 ; =ov02_0235301C
	blx SOC_Startup
	cmp r0, #0
	bge _02331564
	mov r5, #1
	mvn r5, r5
	b _0233156A
_02331564:
	ldr r0, _02331570 ; =btAutoResult
	mov r1, #1
	str r1, [r0, #0x24]
_0233156A:
	add r0, r5, #0
	add sp, #0x30
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02331570: .word btAutoResult
_02331574: .word 0x003FEC42
_02331578: .word AlarmCallback__02331B84
_0233157C: .word ov02_02353008
_02331580: .word ov02_0235301C
	thumb_func_end ConnectAP

	thumb_func_start DisconnectAP
DisconnectAP: ; 0x02331584
	push {r3, r4, r5, r6, r7, lr}
	ldr r0, _023315E4 ; =btAutoResult
	mov r5, #1
	ldr r0, [r0, #0x20]
	cmp r0, #0
	beq _023315D0
	bl Apc_Disconnect__023318C0
	cmp r0, #0
	beq _023315CA
	mov r6, #0
	add r4, r6, #0
	mov r7, #0xa
_0233159E:
	add r0, r7, #0
	bl OS_Sleep
	bl AtermApc_GetEvent
	cmp r0, #0
	beq _023315C6
_023315AC:
	cmp r0, #4
	beq _023315BE
	cmp r0, #5
	beq _023315BE
	cmp r0, #0xe
	bne _023315BC
	add r5, r4, #0
	b _023315BE
_023315BC:
	add r5, r6, #0
_023315BE:
	bl AtermApc_GetEvent
	cmp r0, #0
	bne _023315AC
_023315C6:
	cmp r5, #0
	bne _0233159E
_023315CA:
	ldr r0, _023315E4 ; =btAutoResult
	mov r1, #0
	str r1, [r0, #0x20]
_023315D0:
	ldr r0, _023315E4 ; =btAutoResult
	ldr r1, [r0, #0x24]
	cmp r1, #0
	beq _023315E0
	mov r1, #0
	str r1, [r0, #0x24]
	blx SOC_Cleanup
_023315E0:
	pop {r3, r4, r5, r6, r7, pc}
	nop
_023315E4: .word btAutoResult
	thumb_func_end DisconnectAP

	thumb_func_start CheckAccessPoint
CheckAccessPoint: ; 0x023315E8
	push {r4, r5, r6, r7, lr}
	sub sp, #0x6c
	str r0, [sp]
	mov r0, #0
	str r0, [sp, #0x20]
	str r0, [sp, #0x1c]
	ldr r0, [sp]
	str r1, [sp, #4]
	add r6, r0, #4
	add r0, r1, #0
	add r4, r0, #4
	ldr r0, [sp, #0x20]
	str r2, [sp, #8]
	str r0, [sp, #0xc]
	ldr r0, [sp]
	ldr r0, [r0]
	cmp r0, #0
	bls _023316BC
_0233160C:
	add r2, sp, #0x48
	add r2, #2
	mov r1, #0x22
	mov r0, #0
_02331614:
	strb r0, [r2]
	add r2, r2, #1
	sub r1, r1, #1
	bne _02331614
	add r0, sp, #0x48
	add r0, #2
	add r1, r6, #4
	mov r2, #0x20
	bl memcpy
	add r0, sp, #0x48
	ldr r1, [r6]
	mov r7, #0
	add r0, #2
	strb r7, [r0, r1]
	ldr r0, [sp, #4]
	ldr r0, [r0]
	str r0, [sp, #0x10]
	cmp r0, #0
	bls _023316A0
	add r0, r6, #0
	str r0, [sp, #0x24]
	add r0, #0x28
	ldr r5, [r6]
	str r0, [sp, #0x24]
_02331646:
	cmp r5, #0
	beq _023316A0
	cmp r5, #0x20
	bhi _023316A0
	cmp r5, #1
	bne _0233165C
	ldrb r0, [r6, #4]
	cmp r0, #0
	beq _023316A0
	cmp r0, #0x20
	beq _023316A0
_0233165C:
	add r0, sp, #0x48
	add r0, #2
	bl strlen
	add r2, r0, #0
	add r0, sp, #0x48
	add r0, #2
	add r1, r4, #4
	bl memcmp
	cmp r0, #0
	bne _02331696
	add r1, r4, #0
	ldr r0, [sp, #0x24]
	add r1, #0x28
	mov r2, #6
	bl memcmp
	cmp r0, #0
	bne _02331696
	ldrh r1, [r6, #0x2e]
	ldrh r0, [r4, #0x2e]
	cmp r1, r0
	beq _02331696
	cmp r1, #0
	bne _02331696
	mov r0, #1
	str r0, [sp, #0x20]
	b _023316A0
_02331696:
	ldr r0, [sp, #0x10]
	add r7, r7, #1
	add r4, #0x30
	cmp r7, r0
	blo _02331646
_023316A0:
	ldr r0, [sp, #0x20]
	cmp r0, #0
	bne _023316BC
	ldr r0, [sp, #4]
	add r6, #0x30
	add r4, r0, #4
	ldr r0, [sp, #0xc]
	add r0, r0, #1
	str r0, [sp, #0xc]
	ldr r0, [sp]
	ldr r1, [r0]
	ldr r0, [sp, #0xc]
	cmp r0, r1
	blo _0233160C
_023316BC:
	ldr r0, [sp, #0x20]
	cmp r0, #0
	bne _02331798
	add r2, sp, #0x28
	mov r1, #0x22
	mov r0, #0
_023316C8:
	strb r0, [r2]
	add r2, r2, #1
	sub r1, r1, #1
	bne _023316C8
	mov r0, #0
	str r0, [sp, #0x18]
	str r0, [sp, #0x14]
	ldr r0, [sp]
	ldr r6, [sp, #0x18]
	add r4, r0, #4
	ldr r0, [sp, #4]
	add r5, r0, #4
	ldr r0, [r0]
	cmp r0, #0
	bls _02331724
	add r7, sp, #0x28
_023316E8:
	add r0, r7, #0
	add r1, r5, #4
	mov r2, #0x20
	bl memcpy
	ldr r1, [r5]
	mov r0, #0
	strb r0, [r7, r1]
	ldr r0, _023317B0 ; =ov02_02353074
	bl strlen
	add r2, r0, #0
	ldr r1, _023317B0 ; =ov02_02353074
	add r0, r7, #0
	bl memcmp
	cmp r0, #0
	bne _02331718
	ldrh r0, [r5, #0x2e]
	cmp r0, #0
	bne _02331718
	mov r0, #1
	str r0, [sp, #0x14]
	b _02331724
_02331718:
	ldr r0, [sp, #4]
	add r6, r6, #1
	ldr r0, [r0]
	add r5, #0x30
	cmp r6, r0
	blo _023316E8
_02331724:
	mov r0, #0
	str r0, [sp, #0xc]
	ldr r0, [sp]
	ldr r0, [r0]
	cmp r0, #0
	bls _02331788
	ldr r7, _023317B0 ; =ov02_02353074
	add r5, sp, #0x28
_02331734:
	add r0, r5, #0
	add r1, r4, #4
	mov r2, #0x20
	bl memcpy
	ldr r1, [r4]
	mov r0, #0
	strb r0, [r5, r1]
	add r0, r5, #0
	bl strlen
	add r6, r0, #0
	add r0, r7, #0
	bl strlen
	cmp r6, r0
	bne _02331776
	add r0, r7, #0
	bl strlen
	add r2, r0, #0
	add r0, r5, #0
	add r1, r7, #0
	bl memcmp
	cmp r0, #0
	bne _02331776
	ldrh r0, [r4, #0x2e]
	cmp r0, #0
	bne _02331776
	mov r0, #1
	str r0, [sp, #0x18]
	b _02331788
_02331776:
	ldr r0, [sp, #0xc]
	add r4, #0x30
	add r0, r0, #1
	str r0, [sp, #0xc]
	ldr r0, [sp]
	ldr r1, [r0]
	ldr r0, [sp, #0xc]
	cmp r0, r1
	blo _02331734
_02331788:
	ldr r0, [sp, #0x18]
	cmp r0, #0
	beq _02331798
	ldr r0, [sp, #0x14]
	cmp r0, #0
	bne _02331798
	mov r0, #1
	str r0, [sp, #0x20]
_02331798:
	ldr r0, [sp, #0x20]
	cmp r0, #0
	beq _023317A8
	ldr r1, [sp, #0xc]
	ldr r0, [sp, #8]
	str r1, [r0]
	mov r0, #1
	str r0, [sp, #0x1c]
_023317A8:
	ldr r0, [sp, #0x1c]
	add sp, #0x6c
	pop {r4, r5, r6, r7, pc}
	nop
_023317B0: .word ov02_02353074
	thumb_func_end CheckAccessPoint

	thumb_func_start ScanAP
ScanAP: ; 0x023317B4
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x70
	mov r0, #0
	str r0, [sp, #8]
	str r0, [sp, #0x20]
	ldr r0, _02331A2C ; =btAutoResult
	mov r4, #0
	ldr r1, [r0, #0x70]
	mov r0, #0x30
	mul r0, r1
	str r0, [sp, #0x10]
	add r0, #0x34
	str r0, [sp, #0x10]
	ldr r1, [sp, #0x10]
	mov r0, #1
	mvn r4, r4
	bl Calloc
	str r0, [sp, #0xc]
	cmp r0, #0
	beq _023317EC
	ldr r1, [sp, #0x10]
	mov r0, #1
	bl Calloc
	str r0, [sp, #8]
	cmp r0, #0
	bne _023317EE
_023317EC:
	b _02331A12
_023317EE:
	mov r0, #0
	str r0, [sp, #0x1c]
	b _023319DA
_023317F4:
	bl GetTickCount
	ldr r1, _02331A30 ; =ov02_02353008
	ldr r1, [r1, #0xc]
	cmp r0, r1
	bhs _023318DE
	mov r0, #0
	ldr r3, _02331A34 ; =0x0030BFFE
	add r1, r0, #0
	add r2, r0, #0
	bl Apc_SearchStart__023317D8
	cmp r0, #0
	bne _02331816
	mov r4, #1
	mvn r4, r4
	b _02331A12
_02331816:
	add r0, sp, #0x24
	bl OS_CreateAlarm
	mov r0, #0x13
	str r0, [sp]
	ldr r1, _02331A38 ; =0x000FFB10
	ldr r3, _02331A3C ; =AlarmCallback__02331B84
	add r0, sp, #0x24
	mov r2, #0
	bl OS_SetAlarm
	ldr r7, _02331A2C ; =btAutoResult
	mov r5, #1
	mov r4, #0
	add r6, sp, #0x24
_02331834:
	mov r0, #0xa
	bl OS_Sleep
	bl GetTickCount
	ldr r1, _02331A30 ; =ov02_02353008
	ldr r1, [r1, #0xc]
	cmp r0, r1
	bhs _023318C8
	ldr r0, [r7, #0x10]
	cmp r0, #0
	bne _023318C8
	bl AtermApc_GetEvent
	cmp r0, #0
	beq _023318C4
_02331854:
	cmp r0, #0x13
	bhi _023318BA
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_02331864: ; jump table
	.hword _023318BA - _02331864 - 2 ; case 0
	.hword _023318BA - _02331864 - 2 ; case 1
	.hword _023318BA - _02331864 - 2 ; case 2
	.hword _023318BA - _02331864 - 2 ; case 3
	.hword _023318BC - _02331864 - 2 ; case 4
	.hword _02331890 - _02331864 - 2 ; case 5
	.hword _023318BA - _02331864 - 2 ; case 6
	.hword _023318BA - _02331864 - 2 ; case 7
	.hword _023318BC - _02331864 - 2 ; case 8
	.hword _023318BA - _02331864 - 2 ; case 9
	.hword _023318B6 - _02331864 - 2 ; case 10
	.hword _023318BA - _02331864 - 2 ; case 11
	.hword _023318BA - _02331864 - 2 ; case 12
	.hword _023318BA - _02331864 - 2 ; case 13
	.hword _023318BA - _02331864 - 2 ; case 14
	.hword _023318BA - _02331864 - 2 ; case 15
	.hword _023318BA - _02331864 - 2 ; case 16
	.hword _023318BA - _02331864 - 2 ; case 17
	.hword _023318BC - _02331864 - 2 ; case 18
	.hword _0233188C - _02331864 - 2 ; case 19
_0233188C:
	mov r5, #0
	b _023318BC
_02331890:
	ldr r0, [r7, #0x5c]
	ldr r1, [r7, #0x70]
	bl Apc_GetApList__02331794
	cmp r0, r4
	ble _023318BC
	add r4, r0, #0
	add r0, r6, #0
	bl OS_CancelAlarm
	mov r0, #0x13
	str r0, [sp]
	ldr r1, _02331A38 ; =0x000FFB10
	ldr r3, _02331A3C ; =AlarmCallback__02331B84
	add r0, r6, #0
	mov r2, #0
	bl OS_SetAlarm
	b _023318BC
_023318B6:
	mov r5, #0
	b _023318BC
_023318BA:
	mov r5, #0
_023318BC:
	bl AtermApc_GetEvent
	cmp r0, #0
	bne _02331854
_023318C4:
	cmp r5, #0
	bne _02331834
_023318C8:
	add r0, sp, #0x24
	bl OS_CancelAlarm
_023318CE:
	bl AtermApc_GetEvent
	cmp r0, #0
	bne _023318CE
	ldr r1, _02331A2C ; =btAutoResult
	ldr r0, [r1, #0x10]
	cmp r0, #0
	beq _023318E0
_023318DE:
	b _023319EA
_023318E0:
	mov r0, #0
	str r0, [sp, #0x14]
	ldr r0, [r1, #0x70]
	cmp r4, r0
	blt _023318F0
	ldr r0, [sp, #0x14]
	sub r4, r0, #6
	b _02331A12
_023318F0:
	ldr r0, [sp, #0x14]
	ldr r5, [r1, #0x5c]
	str r0, [sp, #0x18]
	cmp r4, #0
	ble _02331966
	ble _02331966
	ldr r0, [sp, #0xc]
	ldr r7, [sp, #0xc]
	str r0, [sp, #4]
	add r0, #8
	add r6, r7, #0
	str r0, [sp, #4]
	add r6, #0x2c
_0233190A:
	add r1, r5, #0
	ldr r0, [sp, #4]
	add r1, #0xc
	mov r2, #0x20
	bl memcpy
	ldrh r0, [r5, #0xa]
	str r0, [r7, #4]
	ldrh r0, [r5, #0xa]
	add r1, r7, r0
	mov r0, #0
	strb r0, [r1, #8]
	ldrh r1, [r5, #0x2c]
	mov r0, #0x10
	tst r0, r1
	beq _0233192E
	mov r0, #1
	b _02331930
_0233192E:
	mov r0, #0
_02331930:
	strh r0, [r7, #0x32]
	ldrb r0, [r5, #4]
	add r7, #0x30
	strb r0, [r6]
	ldrb r0, [r5, #5]
	strb r0, [r6, #1]
	ldrb r0, [r5, #6]
	strb r0, [r6, #2]
	ldrb r0, [r5, #7]
	strb r0, [r6, #3]
	ldrb r0, [r5, #8]
	strb r0, [r6, #4]
	ldrb r0, [r5, #9]
	add r5, #0xc0
	strb r0, [r6, #5]
	ldr r0, [sp, #4]
	add r6, #0x30
	add r0, #0x30
	str r0, [sp, #4]
	ldr r0, [sp, #0x14]
	add r0, r0, #1
	str r0, [sp, #0x14]
	ldr r0, [sp, #0x18]
	add r0, r0, #1
	str r0, [sp, #0x18]
	cmp r0, r4
	blt _0233190A
_02331966:
	ldr r0, [sp, #0xc]
	str r4, [r0]
	ldr r0, _02331A2C ; =btAutoResult
	ldr r0, [r0, #0x38]
	cmp r0, #1
	beq _023319C0
	ldr r0, [sp, #0xc]
	ldr r1, [sp, #8]
	add r2, sp, #0x20
	bl CheckAccessPoint
	cmp r0, #0
	beq _023319C0
	ldr r0, [sp, #0xc]
	ldr r2, [sp, #0x20]
	add r1, r0, #4
	mov r0, #0x30
	mul r0, r2
	add r4, r1, r0
	ldr r0, _02331A2C ; =btAutoResult
	add r1, r4, #4
	str r2, [r0, #0x18]
	ldr r0, _02331A40 ; =gAPSSID
	bl strcpy
	add r0, r4, #0
	add r4, #0x28
	ldrb r2, [r4]
	ldr r1, _02331A44 ; =gAPMac
	add r0, #0x28
	strb r2, [r1]
	ldrb r2, [r0, #1]
	strb r2, [r1, #1]
	ldrb r2, [r0, #2]
	strb r2, [r1, #2]
	ldrb r2, [r0, #3]
	strb r2, [r1, #3]
	ldrb r2, [r0, #4]
	strb r2, [r1, #4]
	ldrb r0, [r0, #5]
	strb r0, [r1, #5]
	add r0, sp, #0x50
	bl PutMac
	b _023319EA
_023319C0:
	ldr r0, [sp, #8]
	ldr r1, [sp, #0xc]
	ldr r2, [sp, #0x10]
	bl memcpy
	ldr r0, _02331A2C ; =btAutoResult
	mov r1, #2
	str r1, [r0, #0x38]
	bl SendNotify
	ldr r0, [sp, #0x1c]
	add r0, r0, #1
	str r0, [sp, #0x1c]
_023319DA:
	ldr r0, [sp, #0x1c]
	cmp r0, #0x1e
	bge _023319EA
	ldr r0, _02331A2C ; =btAutoResult
	ldr r0, [r0, #0x10]
	cmp r0, #0
	bne _023319EA
	b _023317F4
_023319EA:
	ldr r0, [sp, #0x1c]
	cmp r0, #0x1e
	bge _023319FC
	bl GetTickCount
	ldr r1, _02331A30 ; =ov02_02353008
	ldr r1, [r1, #0xc]
	cmp r0, r1
	bls _02331A02
_023319FC:
	mov r4, #2
	mvn r4, r4
	b _02331A12
_02331A02:
	ldr r0, _02331A2C ; =btAutoResult
	ldr r0, [r0, #0x10]
	cmp r0, #0
	beq _02331A10
	mov r4, #7
	mvn r4, r4
	b _02331A12
_02331A10:
	mov r4, #1
_02331A12:
	ldr r0, [sp, #0xc]
	cmp r0, #0
	beq _02331A1C
	bl Free
_02331A1C:
	ldr r0, [sp, #8]
	cmp r0, #0
	beq _02331A26
	bl Free
_02331A26:
	add r0, r4, #0
	add sp, #0x70
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02331A2C: .word btAutoResult
_02331A30: .word ov02_02353008
_02331A34: .word 0x0030BFFE
_02331A38: .word 0x000FFB10
_02331A3C: .word AlarmCallback__02331B84
_02331A40: .word gAPSSID
_02331A44: .word gAPMac
	thumb_func_end ScanAP

	thumb_func_start SendFrameViaInterface
SendFrameViaInterface: ; 0x02331A48
	push {r3, lr}
	ldr r2, [sp, #8]
	str r1, [sp]
	add r1, r3, #0
	mov r3, #0
	blx SOC_SendTo
	cmp r0, #0
	bge _02331A5E
	mov r0, #3
	mvn r0, r0
_02331A5E:
	pop {r3, pc}
	thumb_func_end SendFrameViaInterface

	thumb_func_start SendBroadcast
SendBroadcast: ; 0x02331A60
	push {r4, r5, r6, lr}
	sub sp, #0x10
	add r5, r0, #0
	add r6, r1, #0
	mov r1, #8
	add r0, sp, #4
	strb r1, [r0, #4]
	mov r1, #2
	strb r1, [r0, #5]
	sub r1, r1, #3
	str r1, [sp, #0xc]
	ldr r1, _02331A98 ; =0x000001E6
	add r4, r2, #0
	strh r1, [r0, #6]
	blx SOCL_GetHostID
	add r1, sp, #4
	blx SOC_U32to4U8
	add r0, r5, #0
	add r1, sp, #8
	add r2, sp, #4
	add r3, r6, #0
	str r4, [sp]
	bl SendFrameViaInterface
	add sp, #0x10
	pop {r4, r5, r6, pc}
	.align 2, 0
_02331A98: .word 0x000001E6
	thumb_func_end SendBroadcast

	thumb_func_start SendFrame
SendFrame: ; 0x02331A9C
	add r1, r2, #0
	add r2, r3, #0
	ldr r3, _02331AA4 ; =SendBroadcast
	bx r3
	.align 2, 0
_02331AA4: .word SendBroadcast
	thumb_func_end SendFrame

	thumb_func_start GetFrameData
GetFrameData: ; 0x02331AA8
	push {r3, r4, r5, r6}
	ldrh r5, [r0]
	mov r3, #0
	asr r4, r5, #8
	lsl r4, r4, #0x18
	lsr r6, r4, #0x18
	lsl r4, r5, #8
	mov r5, #0xff
	lsl r5, r5, #8
	and r4, r5
	orr r4, r6
	lsl r4, r4, #0x10
	lsr r4, r4, #0x10
	str r4, [r1]
	ldrh r6, [r0, #2]
	asr r1, r6, #8
	lsl r1, r1, #0x18
	lsr r4, r1, #0x18
	lsl r1, r6, #8
	and r1, r5
	orr r1, r4
	lsl r1, r1, #0x10
	lsr r4, r1, #0x10
	add r1, r0, #6
	str r4, [r2]
	add r2, r1, r4
	add r4, r0, #0
	cmp r0, r2
	bhs _02331AEC
_02331AE2:
	ldrb r1, [r4]
	add r4, r4, #1
	add r3, r3, r1
	cmp r4, r2
	blo _02331AE2
_02331AEC:
	ldrh r5, [r2]
	lsl r1, r3, #0x10
	lsr r1, r1, #0x10
	asr r2, r5, #8
	lsl r2, r2, #0x18
	lsr r4, r2, #0x18
	mov r2, #0xff
	lsl r3, r5, #8
	lsl r2, r2, #8
	and r2, r3
	orr r2, r4
	lsl r2, r2, #0x10
	lsr r2, r2, #0x10
	cmp r1, r2
	beq _02331B10
	mov r0, #0
	pop {r3, r4, r5, r6}
	bx lr
_02331B10:
	add r0, r0, #6
	pop {r3, r4, r5, r6}
	bx lr
	.align 2, 0
	thumb_func_end GetFrameData

	thumb_func_start GetElementData
GetElementData: ; 0x02331B18
	push {r3, r4, r5, r6}
	add r4, r0, #0
	ldr r0, [r4]
	cmp r0, r1
	blo _02331B28
	mov r0, #0
	pop {r3, r4, r5, r6}
	bx lr
_02331B28:
	ldrh r5, [r0]
	asr r1, r5, #8
	lsl r1, r1, #0x18
	lsr r6, r1, #0x18
	lsl r1, r5, #8
	mov r5, #0xff
	lsl r5, r5, #8
	and r1, r5
	orr r1, r6
	lsl r1, r1, #0x10
	lsr r1, r1, #0x10
	str r1, [r2]
	ldrh r6, [r0, #2]
	add r0, r0, #4
	asr r1, r6, #8
	lsl r1, r1, #0x18
	lsr r2, r1, #0x18
	lsl r1, r6, #8
	and r1, r5
	orr r1, r2
	lsl r1, r1, #0x10
	lsr r2, r1, #0x10
	str r2, [r3]
	add r2, #0xb
	mov r1, #7
	bic r2, r1
	sub r1, r2, #4
	add r1, r0, r1
	str r1, [r4]
	pop {r3, r4, r5, r6}
	bx lr
	.align 2, 0
	thumb_func_end GetElementData

	thumb_func_start GetFirstElement
GetFirstElement: ; 0x02331B68
	push {r3, r4, r5, r6, lr}
	sub sp, #4
	add r5, r0, #0
	add r5, #8
	str r5, [sp]
	add r3, r2, #0
	ldrh r2, [r0]
	add r4, r1, #0
	add r0, sp, #0
	asr r1, r2, #8
	lsl r6, r2, #8
	mov r2, #0xff
	lsl r1, r1, #0x18
	lsl r2, r2, #8
	lsr r1, r1, #0x18
	and r2, r6
	orr r1, r2
	lsl r1, r1, #0x10
	lsr r1, r1, #0x10
	add r1, r5, r1
	add r2, r4, #0
	bl GetElementData
	add sp, #4
	pop {r3, r4, r5, r6, pc}
	.align 2, 0
	thumb_func_end GetFirstElement

	thumb_func_start SetFrameData
SetFrameData: ; 0x02331B9C
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #8
	add r7, r3, #0
	add r6, r0, #0
	add r0, r7, #0
	sub r0, #8
	str r1, [sp, #4]
	lsl r0, r0, #0x10
	add r1, r2, #0
	mov r5, #0
	strb r5, [r1]
	lsr r0, r0, #0x10
	strb r5, [r1, #1]
	asr r2, r0, #8
	strb r5, [r1, #2]
	lsl r2, r2, #0x18
	strb r5, [r1, #3]
	lsr r3, r2, #0x18
	lsl r2, r0, #8
	mov r0, #0xff
	strb r5, [r1, #4]
	lsl r0, r0, #8
	strb r5, [r1, #5]
	and r0, r2
	strb r5, [r1, #6]
	orr r0, r3
	strb r5, [r1, #7]
	ldr r3, [sp, #0x20]
	add r4, r6, #0
	strh r0, [r1]
	cmp r3, #0
	beq _02331BEC
	mov r0, #0x10
	str r0, [sp]
	add r0, r6, #6
	add r2, r7, #0
	bl keywrap_encrypt
	add r7, #8
	b _02331BF4
_02331BEC:
	add r0, r6, #6
	add r2, r7, #0
	bl memcpy
_02331BF4:
	mov r0, #0
	strb r0, [r6]
	strb r0, [r6, #1]
	strb r0, [r6, #2]
	strb r0, [r6, #3]
	strb r0, [r6, #4]
	strb r0, [r6, #5]
	ldr r0, [sp, #4]
	lsl r0, r0, #0x10
	lsr r1, r0, #0x10
	asr r0, r1, #8
	lsl r0, r0, #0x18
	lsr r2, r0, #0x18
	mov r0, #0xff
	lsl r1, r1, #8
	lsl r0, r0, #8
	and r1, r0
	orr r1, r2
	strh r1, [r6]
	lsl r1, r7, #0x10
	lsr r2, r1, #0x10
	asr r1, r2, #8
	lsl r1, r1, #0x18
	lsl r2, r2, #8
	lsr r1, r1, #0x18
	and r0, r2
	orr r0, r1
	strh r0, [r6, #2]
	add r0, r4, #6
	add r4, r0, r7
	add r1, r6, #0
	cmp r6, r4
	bhs _02331C40
_02331C36:
	ldrb r0, [r1]
	add r1, r1, #1
	add r5, r5, r0
	cmp r1, r4
	blo _02331C36
_02331C40:
	lsl r0, r5, #0x10
	lsr r1, r0, #0x10
	asr r0, r1, #8
	lsl r0, r0, #0x18
	lsr r2, r0, #0x18
	mov r0, #0xff
	lsl r1, r1, #8
	lsl r0, r0, #8
	and r0, r1
	orr r0, r2
	strh r0, [r4]
	add r0, r4, #2
	sub r0, r0, r6
	add sp, #8
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
	thumb_func_end SetFrameData

	thumb_func_start SetElementData
SetElementData: ; 0x02331C60
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	lsl r0, r1, #0x10
	add r4, r3, #0
	mov r3, #0
	lsr r0, r0, #0x10
	add r7, r2, #0
	strb r3, [r5]
	asr r1, r0, #8
	lsl r2, r0, #8
	mov r0, #0xff
	strb r3, [r5, #1]
	lsl r1, r1, #0x18
	lsl r0, r0, #8
	strb r3, [r5, #2]
	lsr r1, r1, #0x18
	and r2, r0
	orr r1, r2
	strb r3, [r5, #3]
	add r2, r4, #0
	strh r1, [r5]
	add r2, #0xb
	mov r1, #7
	bic r2, r1
	lsl r1, r4, #0x10
	sub r6, r2, #4
	lsr r2, r1, #0x10
	asr r1, r2, #8
	lsl r1, r1, #0x18
	lsl r2, r2, #8
	and r0, r2
	lsr r1, r1, #0x18
	orr r0, r1
	strh r0, [r5, #2]
	add r5, r5, #4
	add r0, r5, #0
	add r1, r3, #0
	add r2, r6, #0
	bl memset
	add r0, r5, #0
	add r1, r7, #0
	add r2, r4, #0
	bl memcpy
	add r0, r5, r6
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
	thumb_func_end SetElementData

	thumb_func_start SetSingleElement
SetSingleElement: ; 0x02331CC0
	push {r4, lr}
	add r4, r0, #0
	mov r0, #0
	strb r0, [r4]
	strb r0, [r4, #1]
	strb r0, [r4, #2]
	strb r0, [r4, #3]
	strb r0, [r4, #4]
	strb r0, [r4, #5]
	strb r0, [r4, #6]
	strb r0, [r4, #7]
	add r0, r4, #0
	add r0, #8
	bl SetElementData
	sub r0, r0, r4
	add r1, r0, #0
	sub r1, #8
	strh r1, [r4]
	pop {r4, pc}
	thumb_func_end SetSingleElement

	thumb_func_start IsSearchCommand
IsSearchCommand: ; 0x02331CE8
	push {r4, r5, r6, r7, lr}
	sub sp, #0x1c
	str r1, [sp]
	add r1, sp, #0x18
	add r2, sp, #0x14
	bl GetFrameData
	mov r6, #0
	add r5, r0, #0
	add r7, r6, #0
	str r5, [sp, #8]
	str r6, [sp, #4]
	cmp r5, #0
	bne _02331D0A
	add sp, #0x1c
	add r0, r6, #0
	pop {r4, r5, r6, r7, pc}
_02331D0A:
	ldr r0, [sp, #0x18]
	cmp r0, #1
	beq _02331D16
	add sp, #0x1c
	add r0, r6, #0
	pop {r4, r5, r6, r7, pc}
_02331D16:
	ldr r4, [sp, #0x14]
	add r0, r5, #0
	add r0, #8
	str r0, [sp, #8]
	add r0, sp, #8
	add r1, r5, r4
	add r2, sp, #0x10
	add r3, sp, #0xc
	bl GetElementData
	cmp r0, #0
	beq _02331D96
_02331D2E:
	ldr r1, [sp, #0x10]
	cmp r1, #1
	beq _02331D3E
	cmp r1, #2
	beq _02331D56
	cmp r1, #5
	beq _02331D70
	b _02331D86
_02331D3E:
	ldrh r1, [r0]
	asr r0, r1, #8
	lsl r0, r0, #0x18
	lsr r2, r0, #0x18
	mov r0, #0xff
	lsl r1, r1, #8
	lsl r0, r0, #8
	and r0, r1
	orr r0, r2
	lsl r0, r0, #0x10
	lsr r6, r0, #0x10
	b _02331D86
_02331D56:
	ldrh r1, [r0]
	asr r0, r1, #8
	lsl r2, r1, #8
	mov r1, #0xff
	lsl r0, r0, #0x18
	lsl r1, r1, #8
	lsr r0, r0, #0x18
	and r1, r2
	orr r0, r1
	lsl r0, r0, #0x10
	lsr r0, r0, #0x10
	str r0, [sp, #4]
	b _02331D86
_02331D70:
	ldrh r1, [r0]
	asr r0, r1, #8
	lsl r0, r0, #0x18
	lsr r2, r0, #0x18
	mov r0, #0xff
	lsl r1, r1, #8
	lsl r0, r0, #8
	and r0, r1
	orr r0, r2
	lsl r0, r0, #0x10
	lsr r7, r0, #0x10
_02331D86:
	add r0, sp, #8
	add r1, r5, r4
	add r2, sp, #0x10
	add r3, sp, #0xc
	bl GetElementData
	cmp r0, #0
	bne _02331D2E
_02331D96:
	cmp r6, #1
	bne _02331DA0
	ldr r0, [sp, #4]
	cmp r0, #1
	beq _02331DA6
_02331DA0:
	add sp, #0x1c
	mov r0, #0
	pop {r4, r5, r6, r7, pc}
_02331DA6:
	cmp r7, #1
	blt _02331DB0
	mov r1, #1
	ldr r0, [sp]
	b _02331DB4
_02331DB0:
	ldr r0, [sp]
	mov r1, #0
_02331DB4:
	str r1, [r0]
	mov r0, #1
	add sp, #0x1c
	pop {r4, r5, r6, r7, pc}
	thumb_func_end IsSearchCommand

	thumb_func_start GetCommandElement
GetCommandElement: ; 0x02331DBC
	push {r3, r4, r5, r6, lr}
	sub sp, #0xc
	add r5, r1, #0
	add r6, r2, #0
	add r1, sp, #8
	add r2, sp, #4
	add r4, r3, #0
	bl GetFrameData
	add r1, r0, #0
	bne _02331DD8
	add sp, #0xc
	mov r0, #0
	pop {r3, r4, r5, r6, pc}
_02331DD8:
	ldr r0, [sp, #8]
	cmp r0, r5
	beq _02331DE4
	add sp, #0xc
	mov r0, #0
	pop {r3, r4, r5, r6, pc}
_02331DE4:
	cmp r4, #0
	beq _02331DFE
	mov r0, #0x10
	str r0, [sp]
	ldr r2, [sp, #4]
	add r0, r6, #0
	add r3, r4, #0
	bl keywrap_decrypt
	ldr r0, [sp, #4]
	sub r0, #8
	str r0, [sp, #4]
	b _02331E06
_02331DFE:
	ldr r2, [sp, #4]
	add r0, r6, #0
	bl memcpy
_02331E06:
	ldr r0, [sp, #4]
	add sp, #0xc
	pop {r3, r4, r5, r6, pc}
	thumb_func_end GetCommandElement

	thumb_func_start SetSearchRes
SetSearchRes: ; 0x02331E0C
	push {r4, lr}
	sub sp, #0x10
	mov r1, #1
	add r4, r0, #0
	add r2, sp, #4
	lsl r1, r1, #8
	add r0, sp, #4
	strh r1, [r0]
	ldr r3, _02331E94 ; =ov02_0234FC5C
	add r2, #2
	mov r1, #7
_02331E22:
	ldrb r0, [r3]
	add r3, r3, #1
	strb r0, [r2]
	add r2, r2, #1
	sub r1, r1, #1
	bne _02331E22
	ldr r0, _02331E98 ; =ov02_02353008
	mov r1, #1
	ldr r0, [r0]
	add r2, sp, #4
	mov r3, #2
	bl SetElementData
	mov r1, #2
	add r2, sp, #4
	add r3, r1, #0
	bl SetElementData
	ldr r1, _02331E9C ; =btAutoResult
	ldr r1, [r1, #0x50]
	cmp r1, #0
	beq _02331E58
	mov r1, #5
	add r2, sp, #4
	mov r3, #2
	bl SetElementData
_02331E58:
	add r2, sp, #4
	mov r1, #3
	add r2, #2
	mov r3, #7
	bl SetElementData
	ldr r1, _02331E9C ; =btAutoResult
	add r3, r0, #0
	ldr r1, [r1, #0x50]
	cmp r1, #0
	beq _02331E7A
	ldr r2, _02331EA0 ; =btAdapterMAC
	mov r1, #4
	mov r3, #6
	bl SetElementData
	add r3, r0, #0
_02331E7A:
	mov r0, #0
	str r0, [sp]
	add r0, r4, #0
	ldr r4, _02331E98 ; =ov02_02353008
	ldr r2, _02331EA4 ; =ElementData
	ldr r4, [r4]
	mov r1, #2
	sub r3, r3, r4
	add r3, #8
	bl SetFrameData
	add sp, #0x10
	pop {r4, pc}
	.align 2, 0
_02331E94: .word ov02_0234FC5C
_02331E98: .word ov02_02353008
_02331E9C: .word btAutoResult
_02331EA0: .word btAdapterMAC
_02331EA4: .word ElementData
	thumb_func_end SetSearchRes

	thumb_func_start GetAdapterMac
GetAdapterMac: ; 0x02331EA8
	push {r3, lr}
	bl OS_GetMacAddress
	mov r0, #1
	pop {r3, pc}
	.align 2, 0
	thumb_func_end GetAdapterMac

	thumb_func_start GetMacEncKey
GetMacEncKey: ; 0x02331EB4
	push {r3, r4, lr}
	sub sp, #0x4c
	ldr r1, _02331FA0 ; =ov02_023530C8
	add r4, r0, #0
	ldrb r0, [r1]
	add r2, r4, #0
	add r2, #0xc
	strb r0, [r4, #0xc]
	ldrb r0, [r1, #1]
	strb r0, [r2, #1]
	ldrb r0, [r1, #2]
	strb r0, [r2, #2]
	ldrb r0, [r1, #3]
	add r1, sp, #4
	add r1, #2
	strb r0, [r2, #3]
	ldr r0, _02331FA4 ; =gAPMac
	ldrb r2, [r0]
	strb r2, [r1]
	ldrb r2, [r0, #1]
	strb r2, [r1, #1]
	ldrb r2, [r0, #2]
	strb r2, [r1, #2]
	ldrb r2, [r0, #3]
	strb r2, [r1, #3]
	ldrb r2, [r0, #4]
	ldrb r0, [r0, #5]
	strb r2, [r1, #4]
	strb r0, [r1, #5]
	add r1, sp, #0
	ldrb r2, [r1, #6]
	mov r0, #0xfd
	and r0, r2
	strb r0, [r1, #6]
	add r0, sp, #0
	bl GetAdapterMac
	add r1, sp, #0
	ldrb r2, [r1]
	ldr r0, _02331FA8 ; =btAdapterMAC
	strb r2, [r0]
	ldrb r2, [r1, #1]
	strb r2, [r0, #1]
	ldrb r2, [r1, #2]
	strb r2, [r0, #2]
	ldrb r2, [r1, #3]
	strb r2, [r0, #3]
	ldrb r2, [r1, #4]
	strb r2, [r0, #4]
	ldrb r2, [r1, #5]
	strb r2, [r0, #5]
	add r0, sp, #4
	add r0, #2
	mov r2, #6
	bl memcmp
	cmp r0, #0
	bgt _02331F48
	add r1, sp, #0
	ldrb r0, [r1]
	strb r0, [r4]
	ldrb r0, [r1, #1]
	strb r0, [r4, #1]
	ldrb r0, [r1, #2]
	strb r0, [r4, #2]
	ldrb r0, [r1, #3]
	strb r0, [r4, #3]
	ldrb r0, [r1, #4]
	strb r0, [r4, #4]
	ldrb r0, [r1, #5]
	add r1, sp, #4
	add r1, #2
	strb r0, [r4, #5]
	b _02331F66
_02331F48:
	add r1, sp, #4
	add r1, #2
	ldrb r0, [r1]
	strb r0, [r4]
	ldrb r0, [r1, #1]
	strb r0, [r4, #1]
	ldrb r0, [r1, #2]
	strb r0, [r4, #2]
	ldrb r0, [r1, #3]
	strb r0, [r4, #3]
	ldrb r0, [r1, #4]
	strb r0, [r4, #4]
	ldrb r0, [r1, #5]
	add r1, sp, #0
	strb r0, [r4, #5]
_02331F66:
	ldrb r0, [r1]
	strb r0, [r4, #6]
	ldrb r0, [r1, #1]
	strb r0, [r4, #7]
	ldrb r0, [r1, #2]
	strb r0, [r4, #8]
	ldrb r0, [r1, #3]
	strb r0, [r4, #9]
	ldrb r0, [r1, #4]
	strb r0, [r4, #0xa]
	ldrb r0, [r1, #5]
	strb r0, [r4, #0xb]
	ldr r0, _02331FAC ; =ov02_02353008
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _02331F98
	add r0, sp, #0x2c
	add r1, sp, #0
	bl PutMac
	add r1, sp, #4
	add r0, sp, #0xc
	add r1, #2
	bl PutMac
_02331F98:
	mov r0, #1
	add sp, #0x4c
	pop {r3, r4, pc}
	nop
_02331FA0: .word ov02_023530C8
_02331FA4: .word gAPMac
_02331FA8: .word btAdapterMAC
_02331FAC: .word ov02_02353008
	thumb_func_end GetMacEncKey

	thumb_func_start GetWLanSetElement
GetWLanSetElement: ; 0x02331FB0
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x18
	add r1, r0, #0
	str r1, [sp, #4]
	add r1, #8
	str r1, [sp, #4]
	str r1, [sp, #0x14]
	mov r1, #0
	str r1, [sp]
	ldrh r1, [r0]
	add r3, sp, #0xc
	asr r0, r1, #8
	lsl r0, r0, #0x18
	lsr r2, r0, #0x18
	mov r0, #0xff
	lsl r1, r1, #8
	lsl r0, r0, #8
	and r0, r1
	orr r0, r2
	lsl r0, r0, #0x10
	lsr r0, r0, #0x10
	str r0, [sp, #8]
	ldr r2, [sp, #4]
	ldr r1, [sp, #8]
	add r0, sp, #0x14
	add r1, r2, r1
	add r2, sp, #0x10
	bl GetElementData
	add r5, r0, #0
	bne _02331FF0
	b _02332160
_02331FF0:
	ldr r2, [sp, #0x10]
	ldr r0, _02332168 ; =0x00000201
	sub r1, r2, r0
	cmp r1, #9
	bhi _0233207E
	add r1, r1, r1
	add r1, pc
	ldrh r1, [r1, #6]
	lsl r1, r1, #0x10
	asr r1, r1, #0x10
	add pc, r1
_02332006: ; jump table
	.hword _0233201A - _02332006 - 2 ; case 0
	.hword _0233203A - _02332006 - 2 ; case 1
	.hword _02332056 - _02332006 - 2 ; case 2
	.hword _02332080 - _02332006 - 2 ; case 3
	.hword _023320AA - _02332006 - 2 ; case 4
	.hword _023320C6 - _02332006 - 2 ; case 5
	.hword _023320C6 - _02332006 - 2 ; case 6
	.hword _023320C6 - _02332006 - 2 ; case 7
	.hword _023320C6 - _02332006 - 2 ; case 8
	.hword _02332126 - _02332006 - 2 ; case 9
_0233201A:
	ldr r3, _0233216C ; =AutoProfile + 0x100
	mov r0, #0
	add r2, r3, #0
	add r1, r0, #0
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	ldr r2, [sp, #0xc]
	add r0, r3, #0
	add r1, r5, #0
	bl memcpy
	mov r0, #1
	str r0, [sp]
	b _0233214A
_0233203A:
	ldrh r1, [r5]
	asr r0, r1, #8
	lsl r0, r0, #0x18
	lsr r2, r0, #0x18
	mov r0, #0xff
	lsl r1, r1, #8
	lsl r0, r0, #8
	and r0, r1
	orr r0, r2
	lsl r0, r0, #0x10
	lsr r1, r0, #0x10
	ldr r0, _02332170 ; =AutoProfile + 0x12C
	str r1, [r0]
	b _0233214A
_02332056:
	ldrh r3, [r5]
	ldr r1, _02332174 ; =AutoProfile
	mov r0, #0
	asr r2, r3, #8
	lsl r2, r2, #0x18
	lsr r4, r2, #0x18
	mov r2, #0xff
	lsl r3, r3, #8
	lsl r2, r2, #8
	and r2, r3
	orr r2, r4
	lsl r2, r2, #0x10
	lsr r3, r2, #0x10
	mov r2, #0x57
	lsl r2, r2, #2
_02332074:
	add r0, r0, #1
	str r3, [r1, r2]
	add r1, #0x28
	cmp r0, #4
	blt _02332074
_0233207E:
	b _0233214A
_02332080:
	ldrh r3, [r5]
	ldr r0, _02332174 ; =AutoProfile
	mov r1, #0
	asr r2, r3, #8
	lsl r2, r2, #0x18
	lsr r4, r2, #0x18
	mov r2, #0xff
	lsl r3, r3, #8
	lsl r2, r2, #8
	and r2, r3
	orr r2, r4
	lsl r2, r2, #0x10
	lsr r3, r2, #0x10
	mov r2, #0x16
	lsl r2, r2, #4
_0233209E:
	add r1, r1, #1
	str r3, [r0, r2]
	add r0, #0x28
	cmp r1, #4
	blt _0233209E
	b _0233214A
_023320AA:
	ldrh r1, [r5]
	asr r0, r1, #8
	lsl r0, r0, #0x18
	lsr r2, r0, #0x18
	mov r0, #0xff
	lsl r1, r1, #8
	lsl r0, r0, #8
	and r0, r1
	orr r0, r2
	lsl r0, r0, #0x10
	lsr r1, r0, #0x10
	ldr r0, _02332170 ; =AutoProfile + 0x12C
	str r1, [r0, #4]
	b _0233214A
_023320C6:
	add r0, r0, #5
	sub r2, r2, r0
	mov r0, #0x28
	mul r0, r2
	ldr r1, _02332178 ; =AutoProfile + 0x164
	mov r2, #0x20
	add r0, r1, r0
	mov r1, #0
	bl memset
	ldr r0, _02332170 ; =AutoProfile + 0x12C
	ldr r1, _0233217C ; =0x00000206
	ldr r0, [r0, #0x30]
	cmp r0, #1
	bne _02332110
	ldr r2, [sp, #0x10]
	ldr r0, _02332178 ; =AutoProfile + 0x164
	sub r2, r2, r1
	mov r1, #0x28
	mul r1, r2
	add r4, r0, r1
	ldr r0, [sp, #0xc]
	mov r6, #0
	cmp r0, #0
	ble _0233214A
	add r7, r6, #0
_023320FA:
	ldrsb r1, [r5, r7]
	add r0, r4, #0
	add r5, r5, #1
	bl PutHex
	add r4, r4, r0
	ldr r0, [sp, #0xc]
	add r6, r6, #1
	cmp r6, r0
	blt _023320FA
	b _0233214A
_02332110:
	ldr r2, [sp, #0x10]
	ldr r0, _02332178 ; =AutoProfile + 0x164
	sub r2, r2, r1
	mov r1, #0x28
	mul r1, r2
	add r0, r0, r1
	ldr r2, [sp, #0xc]
	add r1, r5, #0
	bl memcpy
	b _0233214A
_02332126:
	ldr r3, _02332180 ; =AutoProfile + 0x1FC
	mov r0, #0
	add r2, r3, #0
	add r1, r0, #0
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	ldr r2, [sp, #0xc]
	add r0, r3, #0
	add r1, r5, #0
	bl memcpy
_0233214A:
	ldr r2, [sp, #4]
	ldr r1, [sp, #8]
	add r0, sp, #0x14
	add r1, r2, r1
	add r2, sp, #0x10
	add r3, sp, #0xc
	bl GetElementData
	add r5, r0, #0
	beq _02332160
	b _02331FF0
_02332160:
	ldr r0, [sp]
	add sp, #0x18
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02332168: .word 0x00000201
_0233216C: .word AutoProfile + 0x100
_02332170: .word AutoProfile + 0x12C
_02332174: .word AutoProfile
_02332178: .word AutoProfile + 0x164
_0233217C: .word 0x00000206
_02332180: .word AutoProfile + 0x1FC
	thumb_func_end GetWLanSetElement

	thumb_func_start AsciiToHex
AsciiToHex: ; 0x02332184
	push {r4, r5, r6, r7}
	add r4, r2, #0
	mov r2, #0
	add r5, r1, #0
	add r3, r2, #0
	cmp r4, #0
	ble _02332232
	mov r7, #0x1f
_02332194:
	ldrsb r1, [r5, r3]
	cmp r1, #0x63
	bgt _023321EA
	bge _02332202
	cmp r1, #0x61
	bgt _023321E4
	bge _02332202
	add r6, r1, #0
	sub r6, #0x30
	cmp r6, #0x16
	bhi _0233220E
	add r6, r6, r6
	add r6, pc
	ldrh r6, [r6, #6]
	lsl r6, r6, #0x10
	asr r6, r6, #0x10
	add pc, r6
_023321B6: ; jump table
	.hword _023321FC - _023321B6 - 2 ; case 0
	.hword _023321FC - _023321B6 - 2 ; case 1
	.hword _023321FC - _023321B6 - 2 ; case 2
	.hword _023321FC - _023321B6 - 2 ; case 3
	.hword _023321FC - _023321B6 - 2 ; case 4
	.hword _023321FC - _023321B6 - 2 ; case 5
	.hword _023321FC - _023321B6 - 2 ; case 6
	.hword _023321FC - _023321B6 - 2 ; case 7
	.hword _023321FC - _023321B6 - 2 ; case 8
	.hword _023321FC - _023321B6 - 2 ; case 9
	.hword _0233220E - _023321B6 - 2 ; case 10
	.hword _0233220E - _023321B6 - 2 ; case 11
	.hword _0233220E - _023321B6 - 2 ; case 12
	.hword _0233220E - _023321B6 - 2 ; case 13
	.hword _0233220E - _023321B6 - 2 ; case 14
	.hword _0233220E - _023321B6 - 2 ; case 15
	.hword _0233220E - _023321B6 - 2 ; case 16
	.hword _02332208 - _023321B6 - 2 ; case 17
	.hword _02332208 - _023321B6 - 2 ; case 18
	.hword _02332208 - _023321B6 - 2 ; case 19
	.hword _02332208 - _023321B6 - 2 ; case 20
	.hword _02332208 - _023321B6 - 2 ; case 21
	.hword _02332208 - _023321B6 - 2 ; case 22
_023321E4:
	cmp r1, #0x62
	beq _02332202
	b _0233220E
_023321EA:
	cmp r1, #0x65
	bgt _023321F6
	bge _02332202
	cmp r1, #0x64
	beq _02332202
	b _0233220E
_023321F6:
	cmp r1, #0x66
	beq _02332202
	b _0233220E
_023321FC:
	sub r1, #0x30
	add r2, r2, r1
	b _02332214
_02332202:
	sub r1, #0x57
	add r2, r2, r1
	b _02332214
_02332208:
	sub r1, #0x37
	add r2, r2, r1
	b _02332214
_0233220E:
	mov r0, #0
	pop {r4, r5, r6, r7}
	bx lr
_02332214:
	lsr r6, r3, #0x1f
	lsl r1, r3, #0x1f
	sub r1, r1, r6
	ror r1, r7
	add r1, r6, r1
	bne _02332224
	lsl r2, r2, #4
	b _0233222C
_02332224:
	add r6, r3, r6
	asr r1, r6, #1
	strb r2, [r0, r1]
	mov r2, #0
_0233222C:
	add r3, r3, #1
	cmp r3, r4
	blt _02332194
_02332232:
	mov r0, #1
	pop {r4, r5, r6, r7}
	bx lr
	thumb_func_end AsciiToHex

	thumb_func_start StoreNetParam
StoreNetParam: ; 0x02332238
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x28
	mov r0, #1
	str r0, [sp]
	ldr r0, _023323A0 ; =gAtermApConfigParam
	ldr r1, _023323A4 ; =AutoProfile + 0x100
	bl strcpy
	ldr r1, _023323A8 ; =AutoProfile + 0x12C
	ldr r0, [r1]
	cmp r0, #3
	bls _02332252
	b _02332392
_02332252:
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_0233225E: ; jump table
	.hword _02332266 - _0233225E - 2 ; case 0
	.hword _0233226E - _0233225E - 2 ; case 1
	.hword _02332366 - _0233225E - 2 ; case 2
	.hword _0233237C - _0233225E - 2 ; case 3
_02332266:
	ldr r0, _023323AC ; =gAtermApConfigParam + 0x14
	mov r1, #0
	str r1, [r0, #0xc]
	b _02332398
_0233226E:
	ldr r1, [r1, #4]
	cmp r1, #0
	bne _0233227C
	mov r0, #6
	mvn r0, r0
	str r0, [sp]
	b _02332398
_0233227C:
	ldr r0, _023323AC ; =gAtermApConfigParam + 0x14
	ldr r6, _023323B0 ; =AutoProfile + 0x164
	ldr r5, _023323B4 ; =gAtermApConfigParam + 0x28
	str r1, [r0, #0x10]
	mov r7, #0
	add r4, sp, #4
_02332288:
	add r0, sp, #4
	add r1, r6, #0
	mov r2, #0x20
	bl memcpy
	mov r1, #0
	add r0, sp, #0x24
	strb r1, [r0]
	add r0, sp, #4
	bl strlen
	cmp r0, #0x10
	bhi _023322C0
	cmp r0, #0xa
	blo _023322B2
	beq _023322EA
	cmp r0, #0xd
	beq _023322FC
	cmp r0, #0x10
	beq _02332328
	b _02332354
_023322B2:
	cmp r0, #0
	bhi _023322BA
	beq _0233235A
	b _02332354
_023322BA:
	cmp r0, #5
	beq _023322CE
	b _02332354
_023322C0:
	cmp r0, #0x1a
	bhi _023322C8
	beq _02332316
	b _02332354
_023322C8:
	cmp r0, #0x20
	beq _02332342
	b _02332354
_023322CE:
	ldr r0, _023323AC ; =gAtermApConfigParam + 0x14
	mov r1, #1
	str r1, [r0, #0xc]
	ldrb r0, [r4]
	strb r0, [r5]
	ldrb r0, [r4, #1]
	strb r0, [r5, #1]
	ldrb r0, [r4, #2]
	strb r0, [r5, #2]
	ldrb r0, [r4, #3]
	strb r0, [r5, #3]
	ldrb r0, [r4, #4]
	strb r0, [r5, #4]
	b _0233235A
_023322EA:
	ldr r0, _023323AC ; =gAtermApConfigParam + 0x14
	mov r1, #1
	str r1, [r0, #0xc]
	add r0, r5, #0
	add r1, r4, #0
	mov r2, #0xa
	bl AsciiToHex
	b _0233235A
_023322FC:
	ldr r0, _023323AC ; =gAtermApConfigParam + 0x14
	mov r1, #2
	str r1, [r0, #0xc]
	add r3, r4, #0
	add r2, r5, #0
	mov r1, #0xd
_02332308:
	ldrb r0, [r3]
	add r3, r3, #1
	strb r0, [r2]
	add r2, r2, #1
	sub r1, r1, #1
	bne _02332308
	b _0233235A
_02332316:
	ldr r0, _023323AC ; =gAtermApConfigParam + 0x14
	mov r1, #2
	str r1, [r0, #0xc]
	add r0, r5, #0
	add r1, r4, #0
	mov r2, #0x1a
	bl AsciiToHex
	b _0233235A
_02332328:
	ldr r0, _023323AC ; =gAtermApConfigParam + 0x14
	mov r1, #3
	str r1, [r0, #0xc]
	add r3, r4, #0
	add r2, r5, #0
	mov r1, #0x10
_02332334:
	ldrb r0, [r3]
	add r3, r3, #1
	strb r0, [r2]
	add r2, r2, #1
	sub r1, r1, #1
	bne _02332334
	b _0233235A
_02332342:
	ldr r0, _023323AC ; =gAtermApConfigParam + 0x14
	mov r1, #3
	str r1, [r0, #0xc]
	add r0, r5, #0
	add r1, r4, #0
	mov r2, #0x20
	bl AsciiToHex
	b _0233235A
_02332354:
	mov r0, #6
	mvn r0, r0
	str r0, [sp]
_0233235A:
	add r7, r7, #1
	add r6, #0x28
	add r5, #0x20
	cmp r7, #4
	blt _02332288
	b _02332398
_02332366:
	ldr r0, _023323AC ; =gAtermApConfigParam + 0x14
	mov r1, #4
	ldr r4, _023323B8 ; =gAtermApConfigParam + 0xA8
	ldr r3, _023323BC ; =AutoProfile + 0x1FC
	str r1, [r0, #0xc]
	mov r2, #8
_02332372:
	ldmia r3!, {r0, r1}
	stmia r4!, {r0, r1}
	sub r2, r2, #1
	bne _02332372
	b _02332398
_0233237C:
	ldr r0, _023323AC ; =gAtermApConfigParam + 0x14
	mov r1, #5
	ldr r4, _023323B8 ; =gAtermApConfigParam + 0xA8
	ldr r3, _023323BC ; =AutoProfile + 0x1FC
	str r1, [r0, #0xc]
	mov r2, #8
_02332388:
	ldmia r3!, {r0, r1}
	stmia r4!, {r0, r1}
	sub r2, r2, #1
	bne _02332388
	b _02332398
_02332392:
	mov r0, #6
	mvn r0, r0
	str r0, [sp]
_02332398:
	ldr r0, [sp]
	add sp, #0x28
	pop {r3, r4, r5, r6, r7, pc}
	nop
_023323A0: .word gAtermApConfigParam
_023323A4: .word AutoProfile + 0x100
_023323A8: .word AutoProfile + 0x12C
_023323AC: .word gAtermApConfigParam + 0x14
_023323B0: .word AutoProfile + 0x164
_023323B4: .word gAtermApConfigParam + 0x28
_023323B8: .word gAtermApConfigParam + 0xA8
_023323BC: .word AutoProfile + 0x1FC
	thumb_func_end StoreNetParam

	thumb_func_start AutoConfigThreadEx
AutoConfigThreadEx: ; 0x023323C0
	push {r4, r5, r6, r7, lr}
	sub sp, #0x2c
	mov r4, #0
	sub r0, r4, #5
	str r0, [sp, #8]
	ldr r0, _02332708 ; =btAutoResult
	mov r1, #1
	str r4, [sp, #0xc]
	str r4, [sp, #4]
	add r6, r4, #0
	str r1, [r0, #0x1c]
	b _02332772
_023323D8:
	mov r0, #0x7d
	lsl r0, r0, #2
	bl OS_Sleep
	ldr r0, _02332708 ; =btAutoResult
	ldr r0, [r0, #0x1c]
	cmp r0, #0xa
	bls _023323EA
	b _02332772
_023323EA:
	add r0, r0, r0
	add r0, pc
	ldrh r0, [r0, #6]
	lsl r0, r0, #0x10
	asr r0, r0, #0x10
	add pc, r0
_023323F6: ; jump table
	.hword _02332772 - _023323F6 - 2 ; case 0
	.hword _0233240C - _023323F6 - 2 ; case 1
	.hword _0233242C - _023323F6 - 2 ; case 2
	.hword _02332442 - _023323F6 - 2 ; case 3
	.hword _02332490 - _023323F6 - 2 ; case 4
	.hword _023324F8 - _023323F6 - 2 ; case 5
	.hword _0233251C - _023323F6 - 2 ; case 6
	.hword _023325C6 - _023323F6 - 2 ; case 7
	.hword _02332622 - _023323F6 - 2 ; case 8
	.hword _023326AA - _023323F6 - 2 ; case 9
	.hword _02332748 - _023323F6 - 2 ; case 10
_0233240C:
	bl ScanAP
	str r0, [sp, #8]
	cmp r0, #1
	beq _0233241A
	mov r6, #1
	b _02332772
_0233241A:
	ldr r0, _02332708 ; =btAutoResult
	mov r1, #3
	str r1, [r0, #0x38]
	bl SendNotify
	ldr r0, _02332708 ; =btAutoResult
	mov r1, #2
	str r1, [r0, #0x1c]
	b _02332772
_0233242C:
	bl ConnectAP
	str r0, [sp, #8]
	cmp r0, #1
	beq _0233243A
	mov r6, #1
	b _02332772
_0233243A:
	ldr r0, _02332708 ; =btAutoResult
	mov r1, #3
	str r1, [r0, #0x1c]
	b _02332772
_02332442:
	mov r0, #2
	add r1, r0, #0
	mov r2, #0
	blx SOC_Socket
	add r4, r0, #0
	bpl _0233245A
	mov r0, #1
	mvn r0, r0
	str r0, [sp, #8]
	mov r6, #1
	b _02332772
_0233245A:
	add r5, sp, #0x24
	mov r1, #0
	str r1, [r5]
	str r1, [r5, #4]
	mov r3, #8
	add r2, sp, #0x10
	strb r3, [r2, #0x14]
	mov r3, #2
	strb r3, [r2, #0x15]
	ldr r3, _0233270C ; =0x000001E6
	strh r3, [r2, #0x16]
	str r1, [sp, #0x28]
	add r1, r5, #0
	blx SOC_Bind
	str r0, [sp, #8]
	cmp r0, #0
	bge _02332488
	mov r0, #1
	mvn r0, r0
	str r0, [sp, #8]
	mov r6, #1
	b _02332772
_02332488:
	ldr r0, _02332708 ; =btAutoResult
	mov r1, #4
	str r1, [r0, #0x1c]
	b _02332772
_02332490:
	bl GetTickCount
	ldr r1, _02332710 ; =ov02_02353008
	ldr r1, [r1, #0xc]
	cmp r0, r1
	blo _023324AC
	add r0, r4, #0
	blx SOC_Close
	mov r0, #2
	mvn r0, r0
	str r0, [sp, #8]
	mov r6, #1
	b _02332772
_023324AC:
	mov r1, #8
	add r0, sp, #0x10
	strb r1, [r0, #0xc]
	ldr r0, _02332714 ; =aMacEncKey
	add r1, sp, #0x1c
	bl GetMacEncKey
	add r0, sp, #0x1c
	mov r2, #2
	str r0, [sp]
	ldr r1, _02332718 ; =FrameData
	add r0, r4, #0
	lsl r2, r2, #0xa
	mov r3, #4
	blx SOC_RecvFrom
	cmp r0, #0
	ble _023325AA
	ldr r0, _02332718 ; =FrameData
	ldr r1, _0233271C ; =bDualCfg
	bl IsSearchCommand
	cmp r0, #0
	beq _023325AA
	bl GetTickCount
	ldr r1, _02332720 ; =0x00007530
	add r1, r0, r1
	ldr r0, _02332710 ; =ov02_02353008
	str r1, [r0, #0xc]
	ldr r0, _02332708 ; =btAutoResult
	mov r1, #5
	str r1, [r0, #0x1c]
	mov r1, #4
	str r1, [r0, #0x38]
	bl SendNotify
	b _02332772
_023324F8:
	ldr r0, _02332718 ; =FrameData
	bl SetSearchRes
	add r3, r0, #0
	ldr r0, _02332708 ; =btAutoResult
	ldr r2, _02332718 ; =FrameData
	str r3, [r0, #0x14]
	add r0, r4, #0
	add r1, sp, #0x1c
	bl SendFrame
	bl GetTickCount
	str r0, [sp, #0xc]
	ldr r0, _02332708 ; =btAutoResult
	mov r1, #6
	str r1, [r0, #0x1c]
	b _02332772
_0233251C:
	bl GetTickCount
	ldr r1, _02332710 ; =ov02_02353008
	ldr r1, [r1, #0xc]
	cmp r0, r1
	blo _02332538
	add r0, r4, #0
	blx SOC_Close
	mov r0, #3
	mvn r0, r0
	str r0, [sp, #8]
	mov r6, #1
	b _02332772
_02332538:
	add r0, sp, #0x1c
	mov r2, #2
	str r0, [sp]
	ldr r1, _02332718 ; =FrameData
	add r0, r4, #0
	lsl r2, r2, #0xa
	mov r3, #4
	blx SOC_RecvFrom
	cmp r0, #0
	ble _023325AC
	ldr r0, _02332718 ; =FrameData
	ldr r2, _02332724 ; =ElementData
	ldr r3, _02332714 ; =aMacEncKey
	mov r1, #3
	bl GetCommandElement
	cmp r0, #0
	beq _023325AC
	ldr r0, _02332724 ; =ElementData
	add r1, sp, #0x18
	add r2, sp, #0x14
	bl GetFirstElement
	add r5, r0, #0
	ldr r1, [sp, #0x18]
	ldr r0, _02332728 ; =0x00000101
	cmp r1, r0
	bne _023325AA
	bl GetTickCount
	ldr r2, _0233272C ; =aKeySource
	str r0, [sp, #0x10]
	mov r1, #8
_0233257C:
	ldrb r0, [r5]
	add r5, r5, #1
	strb r0, [r2]
	add r2, r2, #1
	sub r1, r1, #1
	bne _0233257C
	ldr r0, _02332730 ; =aKeySource + 0x8
	add r1, sp, #0x10
	mov r2, #4
	bl MD5Encode
	mov r0, #0
	str r0, [sp, #4]
	ldr r0, _02332708 ; =btAutoResult
	mov r1, #7
	str r1, [r0, #0x1c]
	mov r1, #5
	str r1, [r0, #0x38]
	ldr r0, _02332710 ; =ov02_02353008
	sub r1, r1, #6
	str r1, [r0, #0xc]
	bl SendNotify
_023325AA:
	b _02332772
_023325AC:
	bl GetTickCount
	mov r2, #0xfa
	ldr r1, [sp, #0xc]
	lsl r2, r2, #2
	add r1, r1, r2
	cmp r0, r1
	bhs _023325BE
	b _02332772
_023325BE:
	ldr r0, _02332708 ; =btAutoResult
	mov r1, #5
	str r1, [r0, #0x1c]
	b _02332772
_023325C6:
	ldr r0, _02332724 ; =ElementData
	ldr r1, _02332734 ; =0x00000102
	ldr r2, _02332730 ; =aKeySource + 0x8
	mov r3, #8
	bl SetSingleElement
	ldr r3, _02332708 ; =btAutoResult
	ldr r2, _02332724 ; =ElementData
	str r0, [r3, #0x34]
	ldr r0, _02332714 ; =aMacEncKey
	mov r1, #4
	str r0, [sp]
	ldr r0, _02332718 ; =FrameData
	ldr r3, [r3, #0x34]
	bl SetFrameData
	add r3, r0, #0
	ldr r0, _02332708 ; =btAutoResult
	ldr r2, _02332718 ; =FrameData
	str r3, [r0, #0x14]
	add r0, r4, #0
	add r1, sp, #0x1c
	bl SendFrame
	bl GetTickCount
	str r0, [sp, #0xc]
	mov r0, #0
	mov r5, #0x12
	ldr r7, _02332738 ; =AutoProfile
	add r1, r0, #0
	add r2, r0, #0
	add r3, r0, #0
	mov ip, r5
_0233260A:
	stmia r7!, {r0, r1, r2, r3}
	mov r5, ip
	sub r5, r5, #1
	stmia r7!, {r0, r1, r2, r3}
	mov ip, r5
	bne _0233260A
	stmia r7!, {r0, r1, r2, r3}
	str r0, [r7]
	ldr r0, _02332708 ; =btAutoResult
	mov r1, #8
	str r1, [r0, #0x1c]
	b _02332772
_02332622:
	add r0, sp, #0x1c
	mov r2, #2
	str r0, [sp]
	ldr r1, _02332718 ; =FrameData
	add r0, r4, #0
	lsl r2, r2, #0xa
	mov r3, #4
	blx SOC_RecvFrom
	cmp r0, #0
	ble _02332678
	ldr r0, _02332718 ; =FrameData
	ldr r2, _02332724 ; =ElementData
	ldr r3, _0233272C ; =aKeySource
	mov r1, #5
	bl GetCommandElement
	ldr r1, _02332708 ; =btAutoResult
	cmp r0, #0
	str r0, [r1, #0x34]
	beq _02332678
	ldr r0, _02332724 ; =ElementData
	bl GetWLanSetElement
	cmp r0, #0
	beq _02332678
	ldr r1, _0233273C ; =AutoProfile + 0xEC
	mov r0, #0x14
	ldrsb r0, [r1, r0]
	cmp r0, #0
	beq _02332666
	mov r1, #1
	ldr r0, _02332708 ; =btAutoResult
	b _0233266A
_02332666:
	ldr r0, _02332708 ; =btAutoResult
	mov r1, #0
_0233266A:
	strb r1, [r0]
	mov r0, #0
	str r0, [sp, #4]
	ldr r0, _02332708 ; =btAutoResult
	mov r1, #9
	str r1, [r0, #0x1c]
	b _02332772
_02332678:
	bl GetTickCount
	mov r2, #0xfa
	ldr r1, [sp, #0xc]
	lsl r2, r2, #2
	add r1, r1, r2
	cmp r0, r1
	blo _02332772
	ldr r0, [sp, #4]
	add r0, r0, #1
	str r0, [sp, #4]
	cmp r0, #0xa
	blt _023326A2
	add r0, r4, #0
	blx SOC_Close
	mov r0, #1
	mvn r0, r0
	str r0, [sp, #8]
	mov r6, #1
	b _02332772
_023326A2:
	ldr r0, _02332708 ; =btAutoResult
	mov r1, #7
	str r1, [r0, #0x1c]
	b _02332772
_023326AA:
	ldr r0, _02332724 ; =ElementData
	ldr r1, _02332740 ; =0x00000301
	ldr r2, _02332744 ; =btAutoResult
	mov r3, #1
	bl SetSingleElement
	ldr r3, _02332708 ; =btAutoResult
	ldr r2, _02332724 ; =ElementData
	str r0, [r3, #0x34]
	ldr r0, _0233272C ; =aKeySource
	mov r1, #6
	str r0, [sp]
	ldr r0, _02332718 ; =FrameData
	ldr r3, [r3, #0x34]
	bl SetFrameData
	ldr r1, _02332708 ; =btAutoResult
	str r0, [r1, #0x14]
	bl APC_GetState
	cmp r0, #7
	beq _023326EC
	bl GetTickCount
	mov r1, #0xfa
	lsl r1, r1, #2
	add r0, r0, r1
	str r0, [sp, #0xc]
	mov r0, #0xa
	ldr r1, _02332708 ; =btAutoResult
	str r0, [sp, #4]
	str r0, [r1, #0x1c]
	b _02332772
_023326EC:
	ldr r3, _02332708 ; =btAutoResult
	ldr r2, _02332718 ; =FrameData
	ldr r3, [r3, #0x14]
	add r0, r4, #0
	add r1, sp, #0x1c
	bl SendFrame
	bl GetTickCount
	str r0, [sp, #0xc]
	ldr r0, _02332708 ; =btAutoResult
	mov r1, #0xa
	str r1, [r0, #0x1c]
	b _02332772
	.align 2, 0
_02332708: .word btAutoResult
_0233270C: .word 0x000001E6
_02332710: .word ov02_02353008
_02332714: .word aMacEncKey
_02332718: .word FrameData
_0233271C: .word bDualCfg
_02332720: .word 0x00007530
_02332724: .word ElementData
_02332728: .word 0x00000101
_0233272C: .word aKeySource
_02332730: .word aKeySource + 0x8
_02332734: .word 0x00000102
_02332738: .word AutoProfile
_0233273C: .word AutoProfile + 0xEC
_02332740: .word 0x00000301
_02332744: .word btAutoResult
_02332748:
	bl GetTickCount
	mov r2, #0xfa
	ldr r1, [sp, #0xc]
	lsl r2, r2, #2
	add r1, r1, r2
	cmp r0, r1
	blo _02332772
	ldr r0, [sp, #4]
	add r0, r0, #1
	str r0, [sp, #4]
	cmp r0, #0xa
	blt _0233276C
	mov r6, #1
	bl StoreNetParam
	str r0, [sp, #8]
	b _02332772
_0233276C:
	ldr r0, _023327A0 ; =btAutoResult
	mov r1, #9
	str r1, [r0, #0x1c]
_02332772:
	cmp r6, #0
	bne _02332780
	ldr r0, _023327A0 ; =btAutoResult
	ldr r0, [r0, #0x10]
	cmp r0, #0
	bne _02332780
	b _023323D8
_02332780:
	cmp r4, #0
	beq _0233278A
	add r0, r4, #0
	blx SOC_Close
_0233278A:
	ldr r0, _023327A0 ; =btAutoResult
	ldr r0, [r0, #0x10]
	cmp r0, #0
	beq _02332798
	mov r0, #7
	mvn r0, r0
	str r0, [sp, #8]
_02332798:
	ldr r0, [sp, #8]
	add sp, #0x2c
	pop {r4, r5, r6, r7, pc}
	nop
_023327A0: .word btAutoResult
	thumb_func_end AutoConfigThreadEx

	thumb_func_start AutoConfigThread
AutoConfigThread: ; 0x023327A4
	push {r4, lr}
	bl AutoConfigThreadEx
	add r4, r0, #0
	ldr r0, _023327D4 ; =btAutoResult
	str r4, [r0, #0x78]
	bl DisconnectAP
	cmp r4, #1
	bne _023327BE
	mov r1, #6
	ldr r0, _023327D4 ; =btAutoResult
	b _023327C2
_023327BE:
	ldr r0, _023327D4 ; =btAutoResult
	mov r1, #7
_023327C2:
	str r1, [r0, #0x38]
	mov r1, #0
	ldr r0, _023327D8 ; =ov02_02353008
	mvn r1, r1
	str r1, [r0, #0xc]
	bl SendNotify
	pop {r4, pc}
	nop
_023327D4: .word btAutoResult
_023327D8: .word ov02_02353008
	thumb_func_end AutoConfigThread

	thumb_func_start keywrap_encrypt
keywrap_encrypt: ; 0x023327DC
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x1a8
	str r0, [sp]
	ldr r0, _02332990 ; =0xA6A6A6A6
	add r4, r2, #0
	add r5, r1, #0
	str r0, [sp, #0x48]
	str r0, [sp, #0x4c]
	mov r0, #7
	add r1, r4, #0
	tst r1, r0
	bne _023327FA
	ldr r2, [sp, #0x1c0]
	tst r0, r2
	beq _02332800
_023327FA:
	add sp, #0x1a8
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_02332800:
	lsr r0, r4, #3
	str r0, [sp, #0x14]
	cmp r0, #2
	bge _0233280E
	add sp, #0x1a8
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_0233280E:
	add r0, sp, #0x68
	add r1, r3, #0
	lsl r2, r2, #3
	bl rijndaelKeySetupEnc
	str r0, [sp, #0x1c]
	ldr r0, [sp]
	add r1, r5, #0
	add r0, #8
	add r2, r4, #0
	bl memcpy
	add r3, sp, #0x58
	add r2, sp, #0x48
	mov r1, #8
_0233282C:
	ldrb r0, [r2]
	add r2, r2, #1
	strb r0, [r3]
	add r3, r3, #1
	sub r1, r1, #1
	bne _0233282C
	mov r0, #0
	str r0, [sp, #0x20]
	ldr r0, [sp, #0x14]
	asr r0, r0, #0x1f
	str r0, [sp, #0x18]
_02332842:
	ldr r0, [sp, #0x14]
	mov r4, #1
	cmp r0, #1
	bge _0233284C
	b _02332968
_0233284C:
	ldr r2, [sp, #0x20]
	ldr r1, [sp, #0x18]
	asr r3, r2, #0x1f
	bl _ll_mul
	str r0, [sp, #0xc]
	mov r0, #0
	str r1, [sp, #8]
	str r0, [sp, #0x28]
	mov r0, #0
	mov r1, #0
	str r0, [sp, #0x30]
	add r0, r1, #0
	orr r0, r1
	str r0, [sp, #0x40]
_0233286A:
	ldr r0, [sp]
	lsl r1, r4, #3
	add r5, r0, r1
	add r3, r5, #0
	add r2, sp, #0x60
	mov r1, #8
_02332876:
	ldrb r0, [r3]
	add r3, r3, #1
	strb r0, [r2]
	add r2, r2, #1
	sub r1, r1, #1
	bne _02332876
	add r2, sp, #0x58
	ldr r1, [sp, #0x1c]
	add r0, sp, #0x68
	add r3, r2, #0
	bl rijndaelEncrypt
	ldr r0, [sp, #0xc]
	asr r1, r4, #0x1f
	add r3, r4, r0
	ldr r0, [sp, #8]
	adc r1, r0
	mov r0, #0xff
	lsl r0, r0, #0x18
	and r0, r1
	lsr r0, r0, #0x18
	str r0, [sp, #0x24]
	mov r0, #0xff
	lsl r0, r0, #0x10
	and r0, r1
	lsr r0, r0, #8
	str r0, [sp, #0x2c]
	mov r0, #0xff
	lsl r0, r0, #8
	mov r2, #0
	and r0, r1
	and r2, r3
	lsl r6, r0, #8
	lsr r2, r2, #0x18
	str r2, [sp, #0x34]
	orr r2, r6
	lsr r0, r0, #0x18
	str r2, [sp, #0x34]
	str r0, [sp, #0x38]
	mov r0, #0xff
	mov r2, #0
	and r0, r1
	and r2, r3
	lsl r6, r0, #0x18
	lsr r2, r2, #8
	str r2, [sp, #0x44]
	orr r2, r6
	lsr r0, r0, #8
	str r2, [sp, #0x44]
	str r0, [sp, #0x3c]
	mov r0, #0
	add r2, r1, #0
	and r2, r0
	mov r0, #0xff
	lsl r0, r0, #0x18
	and r0, r3
	lsr r6, r0, #0x18
	lsl r0, r0, #8
	mov ip, r0
	mov r0, #0
	and r1, r0
	mov r0, #0xff
	lsl r0, r0, #0x10
	lsl r2, r2, #8
	and r0, r3
	orr r2, r6
	lsr r6, r0, #8
	lsl r7, r0, #0x18
	mov r0, #0xff
	lsl r1, r1, #0x18
	and r0, r3
	orr r1, r6
	lsl r6, r0, #0x18
	mov r0, #0xff
	lsl r0, r0, #8
	and r0, r3
	lsl r0, r0, #8
	orr r0, r6
	orr r1, r0
	ldr r0, [sp, #0x40]
	add r3, r7, #0
	orr r3, r0
	mov r0, ip
	orr r1, r2
	add r2, r0, #0
	ldr r0, [sp, #0x3c]
	orr r2, r3
	orr r1, r0
	ldr r0, [sp, #0x44]
	orr r2, r0
	ldr r0, [sp, #0x38]
	orr r1, r0
	ldr r0, [sp, #0x34]
	orr r2, r0
	ldr r0, [sp, #0x30]
	orr r1, r0
	ldr r0, [sp, #0x2c]
	orr r2, r0
	ldr r0, [sp, #0x28]
	orr r1, r0
	ldr r0, [sp, #0x24]
	str r1, [sp, #0x54]
	orr r0, r2
	str r0, [sp, #0x50]
	add r0, sp, #0x58
	add r1, sp, #0x50
	add r2, r0, #0
	bl aeskw_xor64
	add r2, sp, #0x60
	mov r1, #8
_02332954:
	ldrb r0, [r2]
	add r2, r2, #1
	strb r0, [r5]
	add r5, r5, #1
	sub r1, r1, #1
	bne _02332954
	ldr r0, [sp, #0x14]
	add r4, r4, #1
	cmp r4, r0
	ble _0233286A
_02332968:
	ldr r0, [sp, #0x20]
	add r0, r0, #1
	str r0, [sp, #0x20]
	cmp r0, #6
	bge _02332974
	b _02332842
_02332974:
	add r3, sp, #0x58
	mov r2, #8
_02332978:
	ldrb r1, [r3]
	ldr r0, [sp]
	add r3, r3, #1
	strb r1, [r0]
	add r0, r0, #1
	str r0, [sp]
	sub r2, r2, #1
	bne _02332978
	mov r0, #1
	add sp, #0x1a8
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02332990: .word 0xA6A6A6A6
	thumb_func_end keywrap_encrypt

	thumb_func_start keywrap_decrypt
keywrap_decrypt: ; 0x02332994
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x1a8
	str r0, [sp]
	mov r0, #1
	str r0, [sp, #0x1c]
	ldr r0, _02332B48 ; =0xA6A6A6A6
	add r4, r2, #0
	add r5, r1, #0
	str r0, [sp, #0x48]
	str r0, [sp, #0x4c]
	mov r0, #7
	add r1, r4, #0
	tst r1, r0
	bne _023329B6
	ldr r2, [sp, #0x1c0]
	tst r0, r2
	beq _023329BC
_023329B6:
	add sp, #0x1a8
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_023329BC:
	sub r0, r4, #1
	lsr r0, r0, #3
	str r0, [sp, #0x14]
	cmp r0, #2
	bge _023329CC
	add sp, #0x1a8
	mov r0, #0
	pop {r3, r4, r5, r6, r7, pc}
_023329CC:
	add r0, sp, #0x68
	add r1, r3, #0
	lsl r2, r2, #3
	bl rijndaelKeySetupDec
	str r0, [sp, #0x20]
	add r3, sp, #0x58
	add r2, r5, #0
	mov r1, #8
_023329DE:
	ldrb r0, [r2]
	add r2, r2, #1
	strb r0, [r3]
	add r3, r3, #1
	sub r1, r1, #1
	bne _023329DE
	add r5, #8
	ldr r0, [sp]
	add r1, r5, #0
	sub r2, r4, #1
	bl memcpy
	mov r0, #5
	str r0, [sp, #0x24]
	ldr r0, [sp, #0x14]
	asr r0, r0, #0x1f
	str r0, [sp, #0x18]
_02332A00:
	ldr r4, [sp, #0x14]
	add r0, r4, #0
	cmp r0, #0
	bgt _02332A0A
	b _02332B24
_02332A0A:
	ldr r2, [sp, #0x24]
	ldr r1, [sp, #0x18]
	asr r3, r2, #0x1f
	bl _ll_mul
	str r0, [sp, #0xc]
	mov r0, #0
	str r1, [sp, #8]
	str r0, [sp, #0x2c]
	mov r0, #0
	mov r1, #0
	str r0, [sp, #0x34]
	add r0, r1, #0
	orr r0, r1
	str r0, [sp, #0x40]
_02332A28:
	ldr r0, [sp, #0xc]
	asr r1, r4, #0x1f
	add r5, r4, r0
	ldr r0, [sp, #8]
	adc r1, r0
	mov r0, #0xff
	lsl r0, r0, #0x18
	and r0, r1
	lsr r0, r0, #0x18
	str r0, [sp, #0x28]
	mov r0, #0xff
	lsl r0, r0, #0x10
	and r0, r1
	lsr r0, r0, #8
	str r0, [sp, #0x30]
	mov r0, #0xff
	lsl r0, r0, #8
	add r2, r1, #0
	and r2, r0
	mov r0, #0
	add r3, r5, #0
	and r3, r0
	lsl r0, r2, #8
	lsr r3, r3, #0x18
	orr r3, r0
	lsr r0, r2, #0x18
	str r0, [sp, #0x38]
	mov r0, #0xff
	mov r2, #0
	and r0, r1
	and r2, r5
	lsl r6, r0, #0x18
	lsr r2, r2, #8
	str r2, [sp, #0x44]
	orr r2, r6
	lsr r0, r0, #8
	str r2, [sp, #0x44]
	str r0, [sp, #0x3c]
	mov r0, #0
	add r2, r1, #0
	and r2, r0
	mov r0, #0xff
	lsl r0, r0, #0x18
	and r0, r5
	lsr r6, r0, #0x18
	lsl r0, r0, #8
	mov ip, r0
	mov r0, #0
	and r1, r0
	mov r0, #0xff
	lsl r0, r0, #0x10
	lsl r2, r2, #8
	and r0, r5
	orr r2, r6
	lsr r6, r0, #8
	lsl r7, r0, #0x18
	mov r0, #0xff
	lsl r1, r1, #0x18
	and r0, r5
	orr r1, r6
	lsl r6, r0, #0x18
	mov r0, #0xff
	lsl r0, r0, #8
	and r0, r5
	lsl r0, r0, #8
	orr r0, r6
	orr r1, r0
	ldr r0, [sp, #0x40]
	add r5, r7, #0
	orr r5, r0
	mov r0, ip
	orr r1, r2
	add r2, r0, #0
	ldr r0, [sp, #0x3c]
	orr r2, r5
	orr r1, r0
	ldr r0, [sp, #0x44]
	orr r2, r0
	ldr r0, [sp, #0x38]
	orr r2, r3
	orr r1, r0
	ldr r0, [sp, #0x34]
	orr r1, r0
	ldr r0, [sp, #0x30]
	orr r2, r0
	ldr r0, [sp, #0x2c]
	orr r1, r0
	ldr r0, [sp, #0x28]
	str r1, [sp, #0x54]
	orr r0, r2
	str r0, [sp, #0x50]
	add r0, sp, #0x58
	add r1, sp, #0x50
	add r2, r0, #0
	bl aeskw_xor64
	sub r0, r4, #1
	lsl r1, r0, #3
	ldr r0, [sp]
	add r2, sp, #0x60
	add r5, r0, r1
	add r3, r5, #0
	mov r1, #8
_02332AF6:
	ldrb r0, [r3]
	add r3, r3, #1
	strb r0, [r2]
	add r2, r2, #1
	sub r1, r1, #1
	bne _02332AF6
	add r2, sp, #0x58
	ldr r1, [sp, #0x20]
	add r0, sp, #0x68
	add r3, r2, #0
	bl rijndaelDecrypt
	add r2, sp, #0x60
	mov r1, #8
_02332B12:
	ldrb r0, [r2]
	add r2, r2, #1
	strb r0, [r5]
	add r5, r5, #1
	sub r1, r1, #1
	bne _02332B12
	sub r4, r4, #1
	cmp r4, #0
	bgt _02332A28
_02332B24:
	ldr r0, [sp, #0x24]
	sub r0, r0, #1
	str r0, [sp, #0x24]
	bmi _02332B2E
	b _02332A00
_02332B2E:
	add r0, sp, #0x48
	add r1, sp, #0x58
	mov r2, #8
	bl memcmp
	cmp r0, #0
	beq _02332B40
	mov r0, #0
	str r0, [sp, #0x1c]
_02332B40:
	ldr r0, [sp, #0x1c]
	add sp, #0x1a8
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02332B48: .word 0xA6A6A6A6
	thumb_func_end keywrap_decrypt

	thumb_func_start aeskw_xor64
aeskw_xor64: ; 0x02332B4C
	push {r3, r4}
	ldrb r4, [r0]
	ldrb r3, [r1]
	eor r3, r4
	strb r3, [r2]
	ldrb r4, [r0, #1]
	ldrb r3, [r1, #1]
	eor r3, r4
	strb r3, [r2, #1]
	ldrb r4, [r0, #2]
	ldrb r3, [r1, #2]
	eor r3, r4
	strb r3, [r2, #2]
	ldrb r4, [r0, #3]
	ldrb r3, [r1, #3]
	eor r3, r4
	strb r3, [r2, #3]
	ldrb r4, [r0, #4]
	ldrb r3, [r1, #4]
	eor r3, r4
	strb r3, [r2, #4]
	ldrb r4, [r0, #5]
	ldrb r3, [r1, #5]
	eor r3, r4
	strb r3, [r2, #5]
	ldrb r4, [r0, #6]
	ldrb r3, [r1, #6]
	eor r3, r4
	strb r3, [r2, #6]
	ldrb r3, [r0, #7]
	ldrb r0, [r1, #7]
	eor r0, r3
	strb r0, [r2, #7]
	pop {r3, r4}
	bx lr
	.align 2, 0
	thumb_func_end aeskw_xor64

	thumb_func_start rijndaelKeySetupEnc
rijndaelKeySetupEnc: ; 0x02332B94
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x18
	add r3, r1, #0
	add r1, r2, #0
	mov r2, #0
	str r2, [sp]
	ldrb r2, [r3, #2]
	ldrb r6, [r3, #1]
	ldrb r5, [r3, #3]
	lsl r4, r2, #8
	ldrb r2, [r3]
	lsl r6, r6, #0x10
	lsl r2, r2, #0x18
	eor r2, r6
	eor r2, r4
	eor r2, r5
	str r2, [r0]
	ldrb r2, [r3, #6]
	ldrb r6, [r3, #5]
	ldrb r5, [r3, #7]
	lsl r4, r2, #8
	ldrb r2, [r3, #4]
	lsl r6, r6, #0x10
	lsl r2, r2, #0x18
	eor r2, r6
	eor r2, r4
	eor r2, r5
	str r2, [r0, #4]
	ldrb r2, [r3, #0xa]
	ldrb r6, [r3, #9]
	ldrb r5, [r3, #0xb]
	lsl r4, r2, #8
	ldrb r2, [r3, #8]
	lsl r6, r6, #0x10
	lsl r2, r2, #0x18
	eor r2, r6
	eor r2, r4
	eor r2, r5
	str r2, [r0, #8]
	ldrb r2, [r3, #0xe]
	ldrb r6, [r3, #0xd]
	ldrb r5, [r3, #0xf]
	lsl r4, r2, #8
	ldrb r2, [r3, #0xc]
	lsl r6, r6, #0x10
	lsl r2, r2, #0x18
	eor r2, r6
	eor r2, r4
	eor r2, r5
	str r2, [r0, #0xc]
	cmp r1, #0x80
	bne _02332C78
	ldr r5, _02332E44 ; =ov02_0234FC64
	ldr r2, _02332E48 ; =ov02_0235188C
_02332C00:
	ldr r4, [r0, #0xc]
	ldr r3, [r5]
	lsr r1, r4, #0x18
	lsl r1, r1, #2
	ldr r1, [r2, r1]
	add r5, r5, #4
	lsl r1, r1, #0x18
	lsr r1, r1, #0x18
	str r1, [sp, #8]
	lsl r1, r4, #0x18
	lsr r1, r1, #0x16
	ldr r6, [r2, r1]
	mov r1, #0xff
	lsl r1, r1, #8
	add r7, r6, #0
	and r7, r1
	ldr r1, [r0]
	str r1, [sp, #4]
	lsr r1, r4, #0x10
	lsl r1, r1, #0x18
	lsr r1, r1, #0x16
	ldr r6, [r2, r1]
	mov r1, #0xff
	lsl r1, r1, #0x18
	lsr r4, r4, #8
	and r6, r1
	ldr r1, [sp, #4]
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	eor r1, r6
	ldr r6, [r2, r4]
	mov r4, #0xff
	lsl r4, r4, #0x10
	and r4, r6
	eor r1, r4
	add r4, r7, #0
	eor r4, r1
	ldr r1, [sp, #8]
	eor r1, r4
	eor r3, r1
	str r3, [r0, #0x10]
	ldr r1, [r0, #4]
	eor r3, r1
	str r3, [r0, #0x14]
	ldr r1, [r0, #8]
	eor r3, r1
	str r3, [r0, #0x18]
	ldr r1, [r0, #0xc]
	eor r1, r3
	str r1, [r0, #0x1c]
	ldr r1, [sp]
	add r1, r1, #1
	str r1, [sp]
	cmp r1, #0xa
	blt _02332C74
	add sp, #0x18
	mov r0, #0xa
	pop {r3, r4, r5, r6, r7, pc}
_02332C74:
	add r0, #0x10
	b _02332C00
_02332C78:
	ldrb r2, [r3, #0x12]
	ldrb r6, [r3, #0x11]
	ldrb r5, [r3, #0x13]
	lsl r4, r2, #8
	ldrb r2, [r3, #0x10]
	lsl r6, r6, #0x10
	lsl r2, r2, #0x18
	eor r2, r6
	eor r2, r4
	eor r2, r5
	str r2, [r0, #0x10]
	ldrb r2, [r3, #0x16]
	ldrb r6, [r3, #0x15]
	ldrb r5, [r3, #0x17]
	lsl r4, r2, #8
	ldrb r2, [r3, #0x14]
	lsl r6, r6, #0x10
	lsl r2, r2, #0x18
	eor r2, r6
	eor r2, r4
	eor r2, r5
	str r2, [r0, #0x14]
	cmp r1, #0xc0
	bne _02332D34
	ldr r5, _02332E44 ; =ov02_0234FC64
	ldr r3, _02332E48 ; =ov02_0235188C
_02332CAC:
	ldr r4, [r0, #0x14]
	ldr r6, [r5]
	lsr r1, r4, #0x18
	lsl r1, r1, #2
	ldr r1, [r3, r1]
	add r5, r5, #4
	lsl r1, r1, #0x18
	lsr r1, r1, #0x18
	str r1, [sp, #0xc]
	lsl r1, r4, #0x18
	lsr r1, r1, #0x16
	ldr r2, [r3, r1]
	mov r1, #0xff
	lsl r1, r1, #8
	add r7, r2, #0
	and r7, r1
	ldr r1, [r0]
	mov lr, r1
	lsr r1, r4, #0x10
	lsl r1, r1, #0x18
	lsr r1, r1, #0x16
	ldr r2, [r3, r1]
	mov r1, #0xff
	lsl r1, r1, #0x18
	and r1, r2
	mov r2, lr
	eor r1, r2
	lsr r2, r4, #8
	lsl r2, r2, #0x18
	lsr r2, r2, #0x16
	ldr r4, [r3, r2]
	mov r2, #0xff
	lsl r2, r2, #0x10
	and r2, r4
	eor r1, r2
	add r2, r7, #0
	eor r2, r1
	ldr r1, [sp, #0xc]
	eor r1, r2
	add r2, r6, #0
	eor r2, r1
	str r2, [r0, #0x18]
	ldr r1, [r0, #4]
	eor r2, r1
	str r2, [r0, #0x1c]
	ldr r1, [r0, #8]
	eor r2, r1
	str r2, [r0, #0x20]
	ldr r1, [r0, #0xc]
	eor r1, r2
	str r1, [r0, #0x24]
	ldr r1, [sp]
	add r1, r1, #1
	str r1, [sp]
	cmp r1, #8
	blt _02332D22
	add sp, #0x18
	mov r0, #0xc
	pop {r3, r4, r5, r6, r7, pc}
_02332D22:
	ldr r2, [r0, #0x10]
	ldr r1, [r0, #0x24]
	eor r2, r1
	str r2, [r0, #0x28]
	ldr r1, [r0, #0x14]
	eor r1, r2
	str r1, [r0, #0x2c]
	add r0, #0x18
	b _02332CAC
_02332D34:
	ldrb r2, [r3, #0x1a]
	ldrb r6, [r3, #0x19]
	ldrb r5, [r3, #0x1b]
	lsl r4, r2, #8
	ldrb r2, [r3, #0x18]
	lsl r6, r6, #0x10
	lsl r2, r2, #0x18
	eor r2, r6
	eor r2, r4
	eor r2, r5
	str r2, [r0, #0x18]
	ldrb r2, [r3, #0x1e]
	ldrb r5, [r3, #0x1f]
	lsl r4, r2, #8
	ldrb r2, [r3, #0x1c]
	ldrb r3, [r3, #0x1d]
	lsl r2, r2, #0x18
	lsl r3, r3, #0x10
	eor r2, r3
	eor r2, r4
	eor r2, r5
	str r2, [r0, #0x1c]
	mov r2, #1
	lsl r2, r2, #8
	cmp r1, r2
	bne _02332E3E
	ldr r5, _02332E44 ; =ov02_0234FC64
	ldr r3, _02332E48 ; =ov02_0235188C
_02332D6C:
	ldr r4, [r0, #0x1c]
	ldr r6, [r5]
	lsr r1, r4, #0x18
	lsl r1, r1, #2
	ldr r1, [r3, r1]
	add r5, r5, #4
	lsl r1, r1, #0x18
	lsr r1, r1, #0x18
	str r1, [sp, #0x10]
	lsl r1, r4, #0x18
	lsr r1, r1, #0x16
	ldr r2, [r3, r1]
	mov r1, #0xff
	lsl r1, r1, #8
	add r7, r2, #0
	and r7, r1
	ldr r1, [r0]
	mov ip, r1
	lsr r1, r4, #0x10
	lsl r1, r1, #0x18
	lsr r1, r1, #0x16
	ldr r2, [r3, r1]
	mov r1, #0xff
	lsl r1, r1, #0x18
	and r1, r2
	mov r2, ip
	eor r1, r2
	lsr r2, r4, #8
	lsl r2, r2, #0x18
	lsr r2, r2, #0x16
	ldr r4, [r3, r2]
	mov r2, #0xff
	lsl r2, r2, #0x10
	and r2, r4
	eor r1, r2
	add r2, r7, #0
	eor r2, r1
	ldr r1, [sp, #0x10]
	eor r1, r2
	add r2, r6, #0
	eor r2, r1
	str r2, [r0, #0x20]
	ldr r1, [r0, #4]
	eor r2, r1
	str r2, [r0, #0x24]
	ldr r1, [r0, #8]
	eor r2, r1
	str r2, [r0, #0x28]
	ldr r1, [r0, #0xc]
	eor r1, r2
	str r1, [r0, #0x2c]
	ldr r1, [sp]
	add r1, r1, #1
	str r1, [sp]
	cmp r1, #7
	blt _02332DE2
	add sp, #0x18
	mov r0, #0xe
	pop {r3, r4, r5, r6, r7, pc}
_02332DE2:
	ldr r6, [r0, #0x2c]
	ldr r7, [r0, #0x10]
	lsl r1, r6, #0x18
	lsr r1, r1, #0x16
	ldr r1, [r3, r1]
	lsl r1, r1, #0x18
	lsr r4, r1, #0x18
	lsr r1, r6, #8
	lsl r1, r1, #0x18
	lsr r1, r1, #0x16
	ldr r2, [r3, r1]
	mov r1, #0xff
	lsl r1, r1, #8
	and r1, r2
	str r1, [sp, #0x14]
	lsr r1, r6, #0x18
	lsl r1, r1, #2
	ldr r2, [r3, r1]
	mov r1, #0xff
	lsl r1, r1, #0x18
	and r1, r2
	lsr r2, r6, #0x10
	lsl r2, r2, #0x18
	lsr r2, r2, #0x16
	ldr r6, [r3, r2]
	mov r2, #0xff
	lsl r2, r2, #0x10
	eor r1, r7
	and r2, r6
	eor r2, r1
	ldr r1, [sp, #0x14]
	eor r1, r2
	add r2, r4, #0
	eor r2, r1
	str r2, [r0, #0x30]
	ldr r1, [r0, #0x14]
	eor r2, r1
	str r2, [r0, #0x34]
	ldr r1, [r0, #0x18]
	eor r2, r1
	str r2, [r0, #0x38]
	ldr r1, [r0, #0x1c]
	eor r1, r2
	str r1, [r0, #0x3c]
	add r0, #0x20
	b _02332D6C
_02332E3E:
	ldr r0, [sp]
	add sp, #0x18
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02332E44: .word ov02_0234FC64
_02332E48: .word ov02_0235188C
	thumb_func_end rijndaelKeySetupEnc

	thumb_func_start rijndaelKeySetupDec
rijndaelKeySetupDec: ; 0x02332E4C
	push {r3, r4, r5, r6, r7, lr}
	add r4, r0, #0
	bl rijndaelKeySetupEnc
	mov ip, r0
	mov r1, ip
	lsl r6, r1, #2
	mov r0, #0
	cmp r6, #0
	ble _02332E92
	lsl r2, r6, #2
	add r1, r4, #0
	add r2, r4, r2
_02332E66:
	ldr r5, [r1]
	ldr r3, [r2]
	add r0, r0, #4
	str r3, [r1]
	str r5, [r2]
	ldr r5, [r1, #4]
	ldr r3, [r2, #4]
	sub r6, r6, #4
	str r3, [r1, #4]
	str r5, [r2, #4]
	ldr r5, [r1, #8]
	ldr r3, [r2, #8]
	str r3, [r1, #8]
	str r5, [r2, #8]
	ldr r5, [r1, #0xc]
	ldr r3, [r2, #0xc]
	str r3, [r1, #0xc]
	str r5, [r2, #0xc]
	add r1, #0x10
	sub r2, #0x10
	cmp r0, r6
	blt _02332E66
_02332E92:
	mov r0, #1
	str r0, [sp]
	mov r0, ip
	cmp r0, #1
	bgt _02332E9E
	b _02332FC2
_02332E9E:
	ldr r2, _02332FC8 ; =ov02_0235188C
	ldr r7, _02332FCC ; =ov02_0235008C
_02332EA2:
	add r4, #0x10
	ldr r3, [r4]
	lsl r0, r3, #0x18
	lsr r0, r0, #0x16
	ldr r0, [r2, r0]
	lsl r0, r0, #0x18
	lsr r0, r0, #0x16
	ldr r1, [r7, r0]
	lsr r0, r3, #8
	lsl r0, r0, #0x18
	lsr r0, r0, #0x16
	ldr r0, [r2, r0]
	lsl r0, r0, #0x18
	lsr r5, r0, #0x16
	ldr r0, _02332FD0 ; =ov02_0234FC8C
	ldr r6, [r0, r5]
	lsr r0, r3, #0x18
	lsl r0, r0, #2
	lsr r3, r3, #0x10
	ldr r0, [r2, r0]
	lsl r3, r3, #0x18
	lsr r3, r3, #0x16
	lsl r0, r0, #0x18
	ldr r3, [r2, r3]
	lsr r5, r0, #0x16
	ldr r0, _02332FD4 ; =ov02_02351C8C
	lsl r3, r3, #0x18
	ldr r0, [r0, r5]
	lsr r5, r3, #0x16
	ldr r3, _02332FD8 ; =ov02_0235208C
	ldr r3, [r3, r5]
	eor r0, r3
	eor r0, r6
	eor r0, r1
	str r0, [r4]
	ldr r3, [r4, #4]
	lsl r0, r3, #0x18
	lsr r0, r0, #0x16
	ldr r0, [r2, r0]
	lsl r0, r0, #0x18
	lsr r0, r0, #0x16
	ldr r1, [r7, r0]
	lsr r0, r3, #8
	lsl r0, r0, #0x18
	lsr r0, r0, #0x16
	ldr r0, [r2, r0]
	lsl r0, r0, #0x18
	lsr r5, r0, #0x16
	ldr r0, _02332FD0 ; =ov02_0234FC8C
	ldr r6, [r0, r5]
	lsr r0, r3, #0x18
	lsl r0, r0, #2
	lsr r3, r3, #0x10
	ldr r0, [r2, r0]
	lsl r3, r3, #0x18
	lsr r3, r3, #0x16
	lsl r0, r0, #0x18
	ldr r3, [r2, r3]
	lsr r5, r0, #0x16
	ldr r0, _02332FD4 ; =ov02_02351C8C
	lsl r3, r3, #0x18
	ldr r0, [r0, r5]
	lsr r5, r3, #0x16
	ldr r3, _02332FD8 ; =ov02_0235208C
	ldr r3, [r3, r5]
	eor r0, r3
	eor r0, r6
	eor r0, r1
	str r0, [r4, #4]
	ldr r3, [r4, #8]
	lsl r0, r3, #0x18
	lsr r0, r0, #0x16
	ldr r0, [r2, r0]
	lsl r0, r0, #0x18
	lsr r0, r0, #0x16
	ldr r1, [r7, r0]
	lsr r0, r3, #8
	lsl r0, r0, #0x18
	lsr r0, r0, #0x16
	ldr r0, [r2, r0]
	lsl r0, r0, #0x18
	lsr r5, r0, #0x16
	ldr r0, _02332FD0 ; =ov02_0234FC8C
	ldr r6, [r0, r5]
	lsr r0, r3, #0x18
	lsl r0, r0, #2
	lsr r3, r3, #0x10
	ldr r0, [r2, r0]
	lsl r3, r3, #0x18
	lsr r3, r3, #0x16
	lsl r0, r0, #0x18
	ldr r3, [r2, r3]
	lsr r5, r0, #0x16
	ldr r0, _02332FD4 ; =ov02_02351C8C
	lsl r3, r3, #0x18
	ldr r0, [r0, r5]
	lsr r5, r3, #0x16
	ldr r3, _02332FD8 ; =ov02_0235208C
	ldr r3, [r3, r5]
	eor r0, r3
	eor r0, r6
	eor r0, r1
	str r0, [r4, #8]
	ldr r3, [r4, #0xc]
	lsl r0, r3, #0x18
	lsr r0, r0, #0x16
	ldr r0, [r2, r0]
	lsl r0, r0, #0x18
	lsr r0, r0, #0x16
	ldr r1, [r7, r0]
	lsr r0, r3, #8
	lsl r0, r0, #0x18
	lsr r0, r0, #0x16
	ldr r0, [r2, r0]
	lsl r0, r0, #0x18
	lsr r5, r0, #0x16
	ldr r0, _02332FD0 ; =ov02_0234FC8C
	ldr r6, [r0, r5]
	lsr r0, r3, #0x18
	lsl r0, r0, #2
	lsr r3, r3, #0x10
	ldr r0, [r2, r0]
	lsl r3, r3, #0x18
	lsr r3, r3, #0x16
	lsl r0, r0, #0x18
	ldr r3, [r2, r3]
	lsr r5, r0, #0x16
	ldr r0, _02332FD4 ; =ov02_02351C8C
	lsl r3, r3, #0x18
	ldr r0, [r0, r5]
	lsr r5, r3, #0x16
	ldr r3, _02332FD8 ; =ov02_0235208C
	ldr r3, [r3, r5]
	eor r0, r3
	eor r0, r6
	eor r0, r1
	str r0, [r4, #0xc]
	ldr r0, [sp]
	add r1, r0, #1
	mov r0, ip
	str r1, [sp]
	cmp r1, r0
	bge _02332FC2
	b _02332EA2
_02332FC2:
	mov r0, ip
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02332FC8: .word ov02_0235188C
_02332FCC: .word ov02_0235008C
_02332FD0: .word ov02_0234FC8C
_02332FD4: .word ov02_02351C8C
_02332FD8: .word ov02_0235208C
	thumb_func_end rijndaelKeySetupDec

	thumb_func_start rijndaelEncrypt
rijndaelEncrypt: ; 0x02332FDC
	push {r4, r5, r6, r7, lr}
	sub sp, #0x4c
	add r7, r1, #0
	add r1, r2, #0
	ldrb r2, [r1, #2]
	str r3, [sp]
	ldrb r6, [r1, #1]
	lsl r3, r2, #8
	ldrb r2, [r1]
	ldrb r4, [r1, #3]
	lsl r6, r6, #0x10
	lsl r2, r2, #0x18
	eor r2, r6
	eor r2, r3
	eor r2, r4
	ldr r5, [r0]
	ldrb r6, [r1, #5]
	eor r2, r5
	str r2, [sp, #0xc]
	ldrb r2, [r1, #6]
	ldrb r4, [r1, #7]
	lsl r6, r6, #0x10
	lsl r3, r2, #8
	ldrb r2, [r1, #4]
	ldr r5, [r0, #4]
	lsl r2, r2, #0x18
	eor r2, r6
	eor r2, r3
	eor r2, r4
	eor r2, r5
	str r2, [sp, #8]
	ldrb r2, [r1, #0xa]
	ldrb r6, [r1, #9]
	ldrb r4, [r1, #0xb]
	lsl r3, r2, #8
	ldrb r2, [r1, #8]
	lsl r6, r6, #0x10
	ldr r5, [r0, #8]
	lsl r2, r2, #0x18
	eor r2, r6
	eor r2, r3
	eor r2, r4
	eor r5, r2
	ldrb r2, [r1, #0xe]
	ldrb r4, [r1, #0xf]
	ldr r6, [r0, #0xc]
	lsl r3, r2, #8
	ldrb r2, [r1, #0xc]
	ldrb r1, [r1, #0xd]
	lsl r2, r2, #0x18
	lsl r1, r1, #0x10
	eor r1, r2
	eor r1, r3
	eor r1, r4
	eor r6, r1
	asr r1, r7, #1
	str r1, [sp, #4]
_0233304E:
	lsl r1, r6, #0x18
	lsr r2, r1, #0x16
	ldr r1, _02333384 ; =ov02_0235148C
	ldr r4, [r0, #0x10]
	ldr r3, [r1, r2]
	lsr r1, r5, #8
	lsl r1, r1, #0x18
	lsr r2, r1, #0x16
	ldr r1, _02333388 ; =ov02_0235108C
	ldr r1, [r1, r2]
	str r1, [sp, #0x40]
	ldr r1, [sp, #0xc]
	lsr r1, r1, #0x18
	lsl r2, r1, #2
	ldr r1, _0233338C ; =ov02_0235088C
	ldr r7, [r1, r2]
	ldr r1, [sp, #8]
	lsr r1, r1, #0x10
	lsl r1, r1, #0x18
	lsr r2, r1, #0x16
	ldr r1, _02333390 ; =ov02_02350C8C
	ldr r1, [r1, r2]
	add r2, r7, #0
	eor r2, r1
	ldr r1, [sp, #0x40]
	eor r1, r2
	eor r1, r3
	eor r1, r4
	str r1, [sp, #0x10]
	ldr r1, [sp, #0xc]
	ldr r4, [r0, #0x14]
	lsl r1, r1, #0x18
	lsr r2, r1, #0x16
	ldr r1, _02333384 ; =ov02_0235148C
	ldr r3, [r1, r2]
	lsr r1, r6, #8
	lsl r1, r1, #0x18
	lsr r2, r1, #0x16
	ldr r1, _02333388 ; =ov02_0235108C
	ldr r1, [r1, r2]
	str r1, [sp, #0x48]
	ldr r1, [sp, #8]
	lsr r1, r1, #0x18
	lsl r2, r1, #2
	ldr r1, _0233338C ; =ov02_0235088C
	ldr r7, [r1, r2]
	lsr r1, r5, #0x10
	lsl r1, r1, #0x18
	lsr r2, r1, #0x16
	ldr r1, _02333390 ; =ov02_02350C8C
	ldr r1, [r1, r2]
	add r2, r7, #0
	eor r2, r1
	ldr r1, [sp, #0x48]
	eor r1, r2
	eor r1, r3
	eor r1, r4
	str r1, [sp, #0x44]
	ldr r1, [sp, #8]
	ldr r4, [r0, #0x18]
	lsl r1, r1, #0x18
	lsr r2, r1, #0x16
	ldr r1, _02333384 ; =ov02_0235148C
	ldr r3, [r1, r2]
	ldr r1, [sp, #0xc]
	lsr r1, r1, #8
	lsl r1, r1, #0x18
	lsr r2, r1, #0x16
	ldr r1, _02333388 ; =ov02_0235108C
	ldr r1, [r1, r2]
	str r1, [sp, #0x14]
	lsr r1, r5, #0x18
	lsl r2, r1, #2
	ldr r1, _0233338C ; =ov02_0235088C
	ldr r7, [r1, r2]
	lsr r1, r6, #0x10
	lsl r1, r1, #0x18
	lsr r2, r1, #0x16
	ldr r1, _02333390 ; =ov02_02350C8C
	ldr r1, [r1, r2]
	add r2, r7, #0
	eor r2, r1
	ldr r1, [sp, #0x14]
	ldr r7, [r0, #0x1c]
	eor r1, r2
	eor r1, r3
	add r2, r4, #0
	eor r2, r1
	lsl r1, r5, #0x18
	lsr r3, r1, #0x16
	ldr r1, _02333384 ; =ov02_0235148C
	add r0, #0x20
	ldr r3, [r1, r3]
	ldr r1, [sp, #8]
	lsr r1, r1, #8
	lsl r1, r1, #0x18
	lsr r4, r1, #0x16
	ldr r1, _02333388 ; =ov02_0235108C
	ldr r1, [r1, r4]
	lsr r4, r6, #0x18
	lsl r5, r4, #2
	ldr r4, _0233338C ; =ov02_0235088C
	ldr r6, [r4, r5]
	ldr r4, [sp, #0xc]
	lsr r4, r4, #0x10
	lsl r4, r4, #0x18
	lsr r5, r4, #0x16
	ldr r4, _02333390 ; =ov02_02350C8C
	ldr r4, [r4, r5]
	eor r4, r6
	eor r1, r4
	eor r1, r3
	ldr r3, [sp, #4]
	eor r1, r7
	sub r3, r3, #1
	str r3, [sp, #4]
	beq _02333218
	lsl r3, r1, #0x18
	lsr r5, r3, #0x16
	ldr r3, _02333384 ; =ov02_0235148C
	ldr r4, [r0]
	ldr r3, [r3, r5]
	lsr r5, r2, #8
	lsl r5, r5, #0x18
	lsr r6, r5, #0x16
	ldr r5, _02333388 ; =ov02_0235108C
	ldr r7, [r5, r6]
	ldr r5, [sp, #0x10]
	lsr r5, r5, #0x18
	lsl r6, r5, #2
	ldr r5, _0233338C ; =ov02_0235088C
	ldr r5, [r5, r6]
	str r5, [sp, #0x18]
	ldr r5, [sp, #0x44]
	lsr r5, r5, #0x10
	lsl r5, r5, #0x18
	lsr r6, r5, #0x16
	ldr r5, _02333390 ; =ov02_02350C8C
	ldr r6, [r5, r6]
	ldr r5, [sp, #0x18]
	eor r5, r6
	eor r5, r7
	eor r3, r5
	eor r3, r4
	str r3, [sp, #0xc]
	ldr r3, [sp, #0x10]
	ldr r4, [r0, #4]
	lsl r3, r3, #0x18
	lsr r5, r3, #0x16
	ldr r3, _02333384 ; =ov02_0235148C
	ldr r3, [r3, r5]
	lsr r5, r1, #8
	lsl r5, r5, #0x18
	lsr r6, r5, #0x16
	ldr r5, _02333388 ; =ov02_0235108C
	ldr r7, [r5, r6]
	ldr r5, [sp, #0x44]
	lsr r5, r5, #0x18
	lsl r6, r5, #2
	ldr r5, _0233338C ; =ov02_0235088C
	ldr r5, [r5, r6]
	str r5, [sp, #0x1c]
	lsr r5, r2, #0x10
	lsl r5, r5, #0x18
	lsr r6, r5, #0x16
	ldr r5, _02333390 ; =ov02_02350C8C
	ldr r6, [r5, r6]
	ldr r5, [sp, #0x1c]
	eor r5, r6
	eor r5, r7
	eor r3, r5
	eor r3, r4
	str r3, [sp, #8]
	ldr r3, [sp, #0x44]
	ldr r6, [r0, #8]
	lsl r3, r3, #0x18
	lsr r4, r3, #0x16
	ldr r3, _02333384 ; =ov02_0235148C
	ldr r5, [r3, r4]
	ldr r3, [sp, #0x10]
	lsr r3, r3, #8
	lsl r3, r3, #0x18
	lsr r4, r3, #0x16
	ldr r3, _02333388 ; =ov02_0235108C
	ldr r3, [r3, r4]
	str r3, [sp, #0x20]
	lsr r3, r2, #0x18
	lsl r4, r3, #2
	ldr r3, _0233338C ; =ov02_0235088C
	lsl r2, r2, #0x18
	ldr r7, [r3, r4]
	lsr r3, r1, #0x10
	lsl r3, r3, #0x18
	lsr r4, r3, #0x16
	ldr r3, _02333390 ; =ov02_02350C8C
	lsr r1, r1, #0x18
	ldr r3, [r3, r4]
	add r4, r7, #0
	eor r4, r3
	ldr r3, [sp, #0x20]
	ldr r7, [r0, #0xc]
	eor r3, r4
	eor r3, r5
	add r5, r6, #0
	eor r5, r3
	lsr r3, r2, #0x16
	ldr r2, _02333384 ; =ov02_0235148C
	ldr r3, [r2, r3]
	ldr r2, [sp, #0x44]
	lsr r2, r2, #8
	lsl r2, r2, #0x18
	lsr r4, r2, #0x16
	ldr r2, _02333388 ; =ov02_0235108C
	ldr r2, [r2, r4]
	lsl r4, r1, #2
	ldr r1, _0233338C ; =ov02_0235088C
	ldr r6, [r1, r4]
	ldr r1, [sp, #0x10]
	lsr r1, r1, #0x10
	lsl r1, r1, #0x18
	lsr r4, r1, #0x16
	ldr r1, _02333390 ; =ov02_02350C8C
	ldr r1, [r1, r4]
	eor r1, r6
	eor r1, r2
	eor r1, r3
	add r6, r7, #0
	eor r6, r1
	b _0233304E
_02333218:
	ldr r3, [r0]
	mov r6, #0xff
	str r3, [sp, #0x24]
	lsl r3, r1, #0x18
	lsr r4, r3, #0x16
	ldr r3, _02333394 ; =ov02_0235188C
	lsl r6, r6, #0x10
	ldr r4, [r3, r4]
	lsl r4, r4, #0x18
	lsr r4, r4, #0x18
	str r4, [sp, #0x28]
	lsr r4, r2, #8
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	ldr r5, [r3, r4]
	mov r4, #0xff
	lsl r4, r4, #8
	and r4, r5
	str r4, [sp, #0x2c]
	ldr r4, [sp, #0x10]
	lsr r4, r4, #0x18
	lsl r4, r4, #2
	ldr r5, [r3, r4]
	mov r4, #0xff
	lsl r4, r4, #0x18
	and r5, r4
	ldr r4, [sp, #0x44]
	lsr r4, r4, #0x10
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	ldr r4, [r3, r4]
	and r4, r6
	eor r5, r4
	ldr r4, [sp, #0x2c]
	eor r5, r4
	ldr r4, [sp, #0x28]
	eor r5, r4
	ldr r4, [sp, #0x24]
	eor r4, r5
	ldr r5, [sp]
	lsr r6, r4, #0x18
	strb r6, [r5]
	lsr r6, r4, #0x10
	strb r6, [r5, #1]
	lsr r6, r4, #8
	strb r6, [r5, #2]
	strb r4, [r5, #3]
	ldr r4, [r0, #4]
	mov r6, #0xff
	str r4, [sp, #0x30]
	ldr r4, [sp, #0x10]
	lsl r6, r6, #0x10
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	ldr r4, [r3, r4]
	lsl r4, r4, #0x18
	lsr r4, r4, #0x18
	str r4, [sp, #0x34]
	lsr r4, r1, #8
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	ldr r5, [r3, r4]
	mov r4, #0xff
	lsl r4, r4, #8
	and r4, r5
	str r4, [sp, #0x38]
	ldr r4, [sp, #0x44]
	lsr r4, r4, #0x18
	lsl r4, r4, #2
	ldr r5, [r3, r4]
	mov r4, #0xff
	lsl r4, r4, #0x18
	and r5, r4
	lsr r4, r2, #0x10
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	ldr r4, [r3, r4]
	and r4, r6
	eor r5, r4
	ldr r4, [sp, #0x38]
	eor r5, r4
	ldr r4, [sp, #0x34]
	eor r5, r4
	ldr r4, [sp, #0x30]
	eor r4, r5
	ldr r5, [sp]
	lsr r6, r4, #0x18
	strb r6, [r5, #4]
	lsr r6, r4, #0x10
	strb r6, [r5, #5]
	lsr r6, r4, #8
	strb r6, [r5, #6]
	strb r4, [r5, #7]
	ldr r4, [r0, #8]
	str r4, [sp, #0x3c]
	ldr r4, [sp, #0x44]
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	ldr r4, [r3, r4]
	lsl r4, r4, #0x18
	lsr r4, r4, #0x18
	mov lr, r4
	ldr r4, [sp, #0x10]
	lsr r4, r4, #8
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	ldr r5, [r3, r4]
	mov r4, #0xff
	lsl r4, r4, #8
	and r4, r5
	mov ip, r4
	lsr r4, r2, #0x18
	lsl r4, r4, #2
	ldr r5, [r3, r4]
	mov r4, #0xff
	lsl r4, r4, #0x18
	add r6, r5, #0
	and r6, r4
	lsr r4, r1, #0x10
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	ldr r5, [r3, r4]
	mov r4, #0xff
	lsl r4, r4, #0x10
	and r4, r5
	eor r4, r6
	mov r5, ip
	eor r5, r4
	mov r4, lr
	eor r5, r4
	ldr r4, [sp, #0x3c]
	eor r4, r5
	ldr r5, [sp]
	lsr r6, r4, #0x18
	strb r6, [r5, #8]
	lsr r6, r4, #0x10
	strb r6, [r5, #9]
	lsr r6, r4, #8
	strb r6, [r5, #0xa]
	strb r4, [r5, #0xb]
	ldr r5, [r0, #0xc]
	lsl r0, r2, #0x18
	lsr r0, r0, #0x16
	ldr r0, [r3, r0]
	lsl r0, r0, #0x18
	lsr r4, r0, #0x18
	ldr r0, [sp, #0x44]
	lsr r0, r0, #8
	lsl r0, r0, #0x18
	lsr r0, r0, #0x16
	ldr r2, [r3, r0]
	mov r0, #0xff
	lsl r0, r0, #8
	and r2, r0
	lsr r0, r1, #0x18
	lsl r0, r0, #2
	ldr r1, [r3, r0]
	mov r0, #0xff
	lsl r0, r0, #0x18
	and r0, r1
	ldr r1, [sp, #0x10]
	lsr r1, r1, #0x10
	lsl r1, r1, #0x18
	lsr r1, r1, #0x16
	ldr r3, [r3, r1]
	mov r1, #0xff
	lsl r1, r1, #0x10
	and r1, r3
	eor r0, r1
	eor r0, r2
	eor r0, r4
	eor r0, r5
	ldr r1, [sp]
	lsr r2, r0, #0x18
	strb r2, [r1, #0xc]
	lsr r2, r0, #0x10
	strb r2, [r1, #0xd]
	lsr r2, r0, #8
	strb r2, [r1, #0xe]
	strb r0, [r1, #0xf]
	add sp, #0x4c
	pop {r4, r5, r6, r7, pc}
	.align 2, 0
_02333384: .word ov02_0235148C
_02333388: .word ov02_0235108C
_0233338C: .word ov02_0235088C
_02333390: .word ov02_02350C8C
_02333394: .word ov02_0235188C
	thumb_func_end rijndaelEncrypt

	thumb_func_start rijndaelDecrypt
rijndaelDecrypt: ; 0x02333398
	push {r3, r4, r5, r6, r7, lr}
	sub sp, #0x48
	add r7, r1, #0
	add r1, r2, #0
	ldrb r2, [r1, #2]
	str r3, [sp]
	ldrb r6, [r1, #1]
	lsl r3, r2, #8
	ldrb r2, [r1]
	ldrb r4, [r1, #3]
	lsl r6, r6, #0x10
	lsl r2, r2, #0x18
	eor r2, r6
	eor r2, r3
	eor r2, r4
	ldr r5, [r0]
	ldrb r6, [r1, #5]
	eor r2, r5
	str r2, [sp, #0xc]
	ldrb r2, [r1, #6]
	ldrb r4, [r1, #7]
	lsl r6, r6, #0x10
	lsl r3, r2, #8
	ldrb r2, [r1, #4]
	ldr r5, [r0, #4]
	lsl r2, r2, #0x18
	eor r2, r6
	eor r2, r3
	eor r2, r4
	eor r2, r5
	str r2, [sp, #8]
	ldrb r2, [r1, #0xa]
	ldrb r6, [r1, #9]
	ldrb r4, [r1, #0xb]
	lsl r3, r2, #8
	ldrb r2, [r1, #8]
	lsl r6, r6, #0x10
	ldr r5, [r0, #8]
	lsl r2, r2, #0x18
	eor r2, r6
	eor r2, r3
	eor r2, r4
	eor r2, r5
	str r2, [sp, #0x40]
	ldrb r2, [r1, #0xe]
	ldr r5, [r0, #0xc]
	ldrb r4, [r1, #0xf]
	lsl r3, r2, #8
	ldrb r2, [r1, #0xc]
	ldrb r1, [r1, #0xd]
	add r6, r5, #0
	lsl r2, r2, #0x18
	lsl r1, r1, #0x10
	eor r1, r2
	eor r1, r3
	eor r1, r4
	eor r6, r1
	asr r1, r7, #1
	str r1, [sp, #4]
_0233340E:
	ldr r1, [sp, #8]
	ldr r5, [r0, #0x10]
	lsl r1, r1, #0x18
	lsr r2, r1, #0x16
	ldr r1, _02333740 ; =ov02_0235008C
	ldr r4, [r1, r2]
	ldr r1, [sp, #0x40]
	lsr r1, r1, #8
	lsl r1, r1, #0x18
	lsr r2, r1, #0x16
	ldr r1, _02333744 ; =ov02_0234FC8C
	ldr r3, [r1, r2]
	ldr r1, [sp, #0xc]
	lsr r1, r1, #0x18
	lsl r2, r1, #2
	ldr r1, _02333748 ; =ov02_02351C8C
	ldr r7, [r1, r2]
	lsr r1, r6, #0x10
	lsl r1, r1, #0x18
	lsr r2, r1, #0x16
	ldr r1, _0233374C ; =ov02_0235208C
	ldr r1, [r1, r2]
	eor r1, r7
	eor r1, r3
	eor r1, r4
	eor r1, r5
	str r1, [sp, #0x10]
	ldr r1, [sp, #0x40]
	ldr r5, [r0, #0x14]
	lsl r1, r1, #0x18
	lsr r2, r1, #0x16
	ldr r1, _02333740 ; =ov02_0235008C
	ldr r4, [r1, r2]
	lsr r1, r6, #8
	lsl r1, r1, #0x18
	lsr r2, r1, #0x16
	ldr r1, _02333744 ; =ov02_0234FC8C
	ldr r3, [r1, r2]
	ldr r1, [sp, #8]
	lsr r1, r1, #0x18
	lsl r2, r1, #2
	ldr r1, _02333748 ; =ov02_02351C8C
	ldr r7, [r1, r2]
	ldr r1, [sp, #0xc]
	lsr r1, r1, #0x10
	lsl r1, r1, #0x18
	lsr r2, r1, #0x16
	ldr r1, _0233374C ; =ov02_0235208C
	ldr r1, [r1, r2]
	eor r1, r7
	eor r1, r3
	eor r1, r4
	eor r1, r5
	str r1, [sp, #0x44]
	lsl r1, r6, #0x18
	lsr r2, r1, #0x16
	ldr r1, _02333740 ; =ov02_0235008C
	ldr r3, [r0, #0x18]
	ldr r2, [r1, r2]
	ldr r1, [sp, #0xc]
	lsr r1, r1, #8
	lsl r1, r1, #0x18
	lsr r4, r1, #0x16
	ldr r1, _02333744 ; =ov02_0234FC8C
	ldr r1, [r1, r4]
	str r1, [sp, #0x14]
	ldr r1, [sp, #0x40]
	lsr r1, r1, #0x18
	lsl r4, r1, #2
	ldr r1, _02333748 ; =ov02_02351C8C
	ldr r1, [r1, r4]
	ldr r4, [sp, #8]
	lsr r4, r4, #0x10
	lsl r4, r4, #0x18
	lsr r5, r4, #0x16
	ldr r4, _0233374C ; =ov02_0235208C
	ldr r4, [r4, r5]
	eor r4, r1
	ldr r1, [sp, #0x14]
	eor r1, r4
	eor r1, r2
	add r2, r3, #0
	eor r2, r1
	ldr r1, [sp, #0xc]
	ldr r3, [r0, #0x1c]
	lsl r1, r1, #0x18
	lsr r4, r1, #0x16
	ldr r1, _02333740 ; =ov02_0235008C
	add r0, #0x20
	ldr r1, [r1, r4]
	ldr r4, [sp, #8]
	lsr r4, r4, #8
	lsl r4, r4, #0x18
	lsr r5, r4, #0x16
	ldr r4, _02333744 ; =ov02_0234FC8C
	ldr r7, [r4, r5]
	lsr r4, r6, #0x18
	lsl r5, r4, #2
	ldr r4, _02333748 ; =ov02_02351C8C
	ldr r6, [r4, r5]
	ldr r4, [sp, #0x40]
	lsr r4, r4, #0x10
	lsl r4, r4, #0x18
	lsr r5, r4, #0x16
	ldr r4, _0233374C ; =ov02_0235208C
	ldr r4, [r4, r5]
	eor r4, r6
	eor r4, r7
	eor r1, r4
	eor r1, r3
	ldr r3, [sp, #4]
	sub r3, r3, #1
	str r3, [sp, #4]
	beq _023335D2
	ldr r3, [sp, #0x44]
	ldr r4, [r0]
	lsl r3, r3, #0x18
	lsr r5, r3, #0x16
	ldr r3, _02333740 ; =ov02_0235008C
	ldr r3, [r3, r5]
	lsr r5, r2, #8
	lsl r5, r5, #0x18
	lsr r6, r5, #0x16
	ldr r5, _02333744 ; =ov02_0234FC8C
	ldr r7, [r5, r6]
	ldr r5, [sp, #0x10]
	lsr r5, r5, #0x18
	lsl r6, r5, #2
	ldr r5, _02333748 ; =ov02_02351C8C
	ldr r5, [r5, r6]
	str r5, [sp, #0x18]
	lsr r5, r1, #0x10
	lsl r5, r5, #0x18
	lsr r6, r5, #0x16
	ldr r5, _0233374C ; =ov02_0235208C
	ldr r6, [r5, r6]
	ldr r5, [sp, #0x18]
	eor r5, r6
	eor r5, r7
	eor r3, r5
	eor r3, r4
	str r3, [sp, #0xc]
	lsl r3, r2, #0x18
	lsr r5, r3, #0x16
	ldr r3, _02333740 ; =ov02_0235008C
	ldr r4, [r0, #4]
	ldr r3, [r3, r5]
	lsr r5, r1, #8
	lsl r5, r5, #0x18
	lsr r6, r5, #0x16
	ldr r5, _02333744 ; =ov02_0234FC8C
	ldr r7, [r5, r6]
	ldr r5, [sp, #0x44]
	lsr r5, r5, #0x18
	lsl r6, r5, #2
	ldr r5, _02333748 ; =ov02_02351C8C
	ldr r5, [r5, r6]
	str r5, [sp, #0x1c]
	ldr r5, [sp, #0x10]
	lsr r5, r5, #0x10
	lsl r5, r5, #0x18
	lsr r6, r5, #0x16
	ldr r5, _0233374C ; =ov02_0235208C
	ldr r6, [r5, r6]
	ldr r5, [sp, #0x1c]
	eor r5, r6
	eor r5, r7
	eor r3, r5
	eor r3, r4
	str r3, [sp, #8]
	lsl r3, r1, #0x18
	lsr r4, r3, #0x16
	ldr r3, _02333740 ; =ov02_0235008C
	ldr r6, [r0, #8]
	ldr r5, [r3, r4]
	ldr r3, [sp, #0x10]
	lsr r1, r1, #0x18
	lsr r3, r3, #8
	lsl r3, r3, #0x18
	lsr r4, r3, #0x16
	ldr r3, _02333744 ; =ov02_0234FC8C
	ldr r3, [r3, r4]
	str r3, [sp, #0x20]
	lsr r3, r2, #0x18
	lsl r4, r3, #2
	ldr r3, _02333748 ; =ov02_02351C8C
	lsr r2, r2, #0x10
	ldr r7, [r3, r4]
	ldr r3, [sp, #0x44]
	lsl r2, r2, #0x18
	lsr r3, r3, #0x10
	lsl r3, r3, #0x18
	lsr r4, r3, #0x16
	ldr r3, _0233374C ; =ov02_0235208C
	ldr r3, [r3, r4]
	add r4, r7, #0
	eor r4, r3
	ldr r3, [sp, #0x20]
	eor r3, r4
	eor r3, r5
	eor r3, r6
	str r3, [sp, #0x40]
	ldr r3, [sp, #0x10]
	ldr r5, [r0, #0xc]
	lsl r3, r3, #0x18
	lsr r4, r3, #0x16
	ldr r3, _02333740 ; =ov02_0235008C
	ldr r4, [r3, r4]
	ldr r3, [sp, #0x44]
	lsr r3, r3, #8
	lsl r3, r3, #0x18
	lsr r6, r3, #0x16
	ldr r3, _02333744 ; =ov02_0234FC8C
	ldr r3, [r3, r6]
	lsl r6, r1, #2
	ldr r1, _02333748 ; =ov02_02351C8C
	ldr r1, [r1, r6]
	lsr r6, r2, #0x16
	ldr r2, _0233374C ; =ov02_0235208C
	ldr r2, [r2, r6]
	add r6, r5, #0
	eor r1, r2
	eor r1, r3
	eor r1, r4
	eor r6, r1
	b _0233340E
_023335D2:
	ldr r3, [r0]
	mov r6, #0xff
	str r3, [sp, #0x24]
	ldr r3, [sp, #0x44]
	lsl r6, r6, #0x10
	lsl r3, r3, #0x18
	lsr r4, r3, #0x16
	ldr r3, _02333750 ; =ov02_0235048C
	ldr r4, [r3, r4]
	lsl r4, r4, #0x18
	lsr r4, r4, #0x18
	str r4, [sp, #0x28]
	lsr r4, r2, #8
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	ldr r5, [r3, r4]
	mov r4, #0xff
	lsl r4, r4, #8
	and r4, r5
	str r4, [sp, #0x2c]
	ldr r4, [sp, #0x10]
	lsr r4, r4, #0x18
	lsl r4, r4, #2
	ldr r5, [r3, r4]
	mov r4, #0xff
	lsl r4, r4, #0x18
	and r5, r4
	lsr r4, r1, #0x10
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	ldr r4, [r3, r4]
	and r4, r6
	eor r5, r4
	ldr r4, [sp, #0x2c]
	eor r5, r4
	ldr r4, [sp, #0x28]
	eor r5, r4
	ldr r4, [sp, #0x24]
	eor r4, r5
	ldr r5, [sp]
	lsr r6, r4, #0x18
	strb r6, [r5]
	lsr r6, r4, #0x10
	strb r6, [r5, #1]
	lsr r6, r4, #8
	strb r6, [r5, #2]
	strb r4, [r5, #3]
	ldr r4, [r0, #4]
	mov r6, #0xff
	str r4, [sp, #0x30]
	lsl r4, r2, #0x18
	lsr r4, r4, #0x16
	ldr r4, [r3, r4]
	lsl r6, r6, #0x10
	lsl r4, r4, #0x18
	lsr r4, r4, #0x18
	str r4, [sp, #0x34]
	lsr r4, r1, #8
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	ldr r5, [r3, r4]
	mov r4, #0xff
	lsl r4, r4, #8
	and r4, r5
	str r4, [sp, #0x38]
	ldr r4, [sp, #0x44]
	lsr r4, r4, #0x18
	lsl r4, r4, #2
	ldr r5, [r3, r4]
	mov r4, #0xff
	lsl r4, r4, #0x18
	and r5, r4
	ldr r4, [sp, #0x10]
	lsr r4, r4, #0x10
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	ldr r4, [r3, r4]
	and r4, r6
	eor r5, r4
	ldr r4, [sp, #0x38]
	eor r5, r4
	ldr r4, [sp, #0x34]
	eor r5, r4
	ldr r4, [sp, #0x30]
	eor r4, r5
	ldr r5, [sp]
	lsr r6, r4, #0x18
	strb r6, [r5, #4]
	lsr r6, r4, #0x10
	strb r6, [r5, #5]
	lsr r6, r4, #8
	strb r6, [r5, #6]
	strb r4, [r5, #7]
	ldr r4, [r0, #8]
	str r4, [sp, #0x3c]
	lsl r4, r1, #0x18
	lsr r4, r4, #0x16
	ldr r4, [r3, r4]
	lsl r4, r4, #0x18
	lsr r4, r4, #0x18
	mov lr, r4
	ldr r4, [sp, #0x10]
	lsr r4, r4, #8
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	ldr r5, [r3, r4]
	mov r4, #0xff
	lsl r4, r4, #8
	and r4, r5
	mov ip, r4
	lsr r4, r2, #0x18
	lsl r4, r4, #2
	ldr r5, [r3, r4]
	mov r4, #0xff
	lsl r4, r4, #0x18
	add r6, r5, #0
	and r6, r4
	ldr r4, [sp, #0x44]
	lsr r4, r4, #0x10
	lsl r4, r4, #0x18
	lsr r4, r4, #0x16
	ldr r5, [r3, r4]
	mov r4, #0xff
	lsl r4, r4, #0x10
	and r4, r5
	eor r4, r6
	mov r5, ip
	eor r5, r4
	mov r4, lr
	eor r5, r4
	ldr r4, [sp, #0x3c]
	eor r4, r5
	ldr r5, [sp]
	lsr r6, r4, #0x18
	strb r6, [r5, #8]
	lsr r6, r4, #0x10
	strb r6, [r5, #9]
	lsr r6, r4, #8
	strb r6, [r5, #0xa]
	strb r4, [r5, #0xb]
	ldr r5, [r0, #0xc]
	ldr r0, [sp, #0x10]
	lsr r2, r2, #0x10
	lsl r0, r0, #0x18
	lsr r0, r0, #0x16
	ldr r0, [r3, r0]
	lsr r1, r1, #0x18
	lsl r0, r0, #0x18
	lsr r4, r0, #0x18
	ldr r0, [sp, #0x44]
	lsl r2, r2, #0x18
	lsr r0, r0, #8
	lsl r0, r0, #0x18
	lsr r0, r0, #0x16
	ldr r6, [r3, r0]
	mov r0, #0xff
	lsl r0, r0, #8
	lsl r1, r1, #2
	and r0, r6
	mov r6, #0xff
	lsr r2, r2, #0x16
	ldr r1, [r3, r1]
	ldr r3, [r3, r2]
	mov r2, #0xff
	lsl r6, r6, #0x18
	lsl r2, r2, #0x10
	and r1, r6
	and r2, r3
	eor r1, r2
	eor r0, r1
	eor r0, r4
	eor r0, r5
	ldr r1, [sp]
	lsr r2, r0, #0x18
	strb r2, [r1, #0xc]
	lsr r2, r0, #0x10
	strb r2, [r1, #0xd]
	lsr r2, r0, #8
	strb r2, [r1, #0xe]
	strb r0, [r1, #0xf]
	add sp, #0x48
	pop {r3, r4, r5, r6, r7, pc}
	nop
_02333740: .word ov02_0235008C
_02333744: .word ov02_0234FC8C
_02333748: .word ov02_02351C8C
_0233374C: .word ov02_0235208C
_02333750: .word ov02_0235048C
	thumb_func_end rijndaelDecrypt

	thumb_func_start MY_MD5Init
MY_MD5Init: ; 0x02333754
	mov r1, #0
	str r1, [r0, #0x14]
	str r1, [r0, #0x10]
	ldr r1, _0233376C ; =0x67452301
	str r1, [r0]
	ldr r1, _02333770 ; =0xEFCDAB89
	str r1, [r0, #4]
	ldr r1, _02333774 ; =0x98BADCFE
	str r1, [r0, #8]
	ldr r1, _02333778 ; =0x10325476
	str r1, [r0, #0xc]
	bx lr
	.align 2, 0
_0233376C: .word 0x67452301
_02333770: .word 0xEFCDAB89
_02333774: .word 0x98BADCFE
_02333778: .word 0x10325476
	thumb_func_end MY_MD5Init

	thumb_func_start MY_MD5Update
MY_MD5Update: ; 0x0233377C
	push {r3, r4, r5, r6, r7, lr}
	add r5, r0, #0
	add r7, r1, #0
	ldr r1, [r5, #0x10]
	add r6, r2, #0
	lsr r2, r1, #3
	mov r0, #0x3f
	and r0, r2
	lsl r2, r6, #3
	add r1, r1, r2
	str r1, [r5, #0x10]
	cmp r1, r2
	bhs _0233379C
	ldr r1, [r5, #0x14]
	add r1, r1, #1
	str r1, [r5, #0x14]
_0233379C:
	ldr r2, [r5, #0x14]
	lsr r1, r6, #0x1d
	add r1, r2, r1
	str r1, [r5, #0x14]
	mov r1, #0x40
	sub r4, r1, r0
	cmp r6, r4
	blo _023337E2
	add r1, r5, #0
	add r1, #0x18
	add r0, r1, r0
	add r1, r7, #0
	add r2, r4, #0
	bl MD5_Memcpy
	add r1, r5, #0
	add r0, r5, #0
	add r1, #0x18
	bl MD5Transform
	add r0, r4, #0
	add r0, #0x3f
	cmp r0, r6
	bhs _023337DE
_023337CC:
	add r0, r5, #0
	add r1, r7, r4
	bl MD5Transform
	add r4, #0x40
	add r0, r4, #0
	add r0, #0x3f
	cmp r0, r6
	blo _023337CC
_023337DE:
	mov r0, #0
	b _023337E4
_023337E2:
	mov r4, #0
_023337E4:
	add r5, #0x18
	add r0, r5, r0
	add r1, r7, r4
	sub r2, r6, r4
	bl MD5_Memcpy
	pop {r3, r4, r5, r6, r7, pc}
	.align 2, 0
	thumb_func_end MY_MD5Update

	thumb_func_start MY_MD5Final
MY_MD5Final: ; 0x023337F4
	push {r3, r4, r5, lr}
	sub sp, #8
	add r5, r0, #0
	add r4, r1, #0
	add r0, sp, #0
	add r1, #0x10
	mov r2, #8
	bl Encode
	ldr r0, [r4, #0x10]
	lsr r1, r0, #3
	mov r0, #0x3f
	and r1, r0
	cmp r1, #0x38
	bhs _02333816
	mov r0, #0x38
	b _02333818
_02333816:
	mov r0, #0x78
_02333818:
	sub r2, r0, r1
	ldr r1, _02333844 ; =ov02_02353088
	add r0, r4, #0
	bl MY_MD5Update
	add r0, r4, #0
	add r1, sp, #0
	mov r2, #8
	bl MY_MD5Update
	add r0, r5, #0
	add r1, r4, #0
	mov r2, #0x10
	bl Encode
	add r0, r4, #0
	mov r1, #0
	mov r2, #0x58
	bl MD5_Memset
	add sp, #8
	pop {r3, r4, r5, pc}
	.align 2, 0
_02333844: .word ov02_02353088
	thumb_func_end MY_MD5Final

	thumb_func_start MD5Transform
MD5Transform: ; 0x02333848
	push {r4, r5, r6, r7, lr}
	sub sp, #0x84
	add r7, r0, #0
	ldr r0, [r7]
	mov r2, #0x40
	str r0, [sp]
	add r0, sp, #0x44
	ldr r4, [r7, #4]
	ldr r5, [r7, #8]
	ldr r6, [r7, #0xc]
	bl Decode
	ldr r0, [sp, #0x44]
	add r1, r4, #0
	str r0, [sp, #4]
	mvn r0, r4
	and r1, r5
	and r0, r6
	orr r1, r0
	ldr r0, [sp, #4]
	add r1, r0, r1
	ldr r0, _02333C20 ; =0x28955B88
	sub r1, r1, r0
	ldr r0, [sp]
	add r0, r0, r1
	lsl r1, r0, #7
	lsr r0, r0, #0x19
	orr r0, r1
	add r3, r0, r4
	ldr r0, [sp, #0x48]
	mvn r1, r3
	str r0, [sp, #8]
	add r0, r3, #0
	and r0, r4
	and r1, r5
	orr r1, r0
	ldr r0, [sp, #8]
	add r1, r0, r1
	ldr r0, _02333C24 ; =0x173848AA
	sub r0, r1, r0
	add r0, r6, r0
	lsl r1, r0, #0xc
	lsr r0, r0, #0x14
	orr r0, r1
	add r2, r0, r3
	ldr r0, [sp, #0x4c]
	mvn r1, r2
	str r0, [sp, #0xc]
	add r0, r2, #0
	and r0, r3
	and r1, r4
	orr r1, r0
	ldr r0, [sp, #0xc]
	add r1, r0, r1
	ldr r0, _02333C28 ; =0x242070DB
	add r0, r1, r0
	add r0, r5, r0
	lsl r1, r0, #0x11
	lsr r0, r0, #0xf
	orr r0, r1
	add r1, r0, r2
	ldr r0, [sp, #0x50]
	mvn r5, r1
	str r0, [sp, #0x10]
	add r0, r1, #0
	and r0, r2
	and r5, r3
	orr r5, r0
	ldr r0, [sp, #0x10]
	add r5, r0, r5
	ldr r0, _02333C2C ; =0x3E423112
	sub r0, r5, r0
	add r0, r4, r0
	lsl r4, r0, #0x16
	lsr r0, r0, #0xa
	orr r0, r4
	ldr r4, [sp, #0x54]
	add r0, r0, r1
	str r4, [sp, #0x14]
	add r4, r0, #0
	mvn r5, r0
	and r4, r1
	and r5, r2
	orr r5, r4
	ldr r4, [sp, #0x14]
	add r5, r4, r5
	ldr r4, _02333C30 ; =0x0A83F051
	sub r4, r5, r4
	add r3, r3, r4
	lsl r4, r3, #7
	lsr r3, r3, #0x19
	orr r3, r4
	ldr r4, [sp, #0x58]
	add r3, r3, r0
	str r4, [sp, #0x18]
	add r4, r3, #0
	mvn r5, r3
	and r4, r0
	and r5, r1
	orr r5, r4
	ldr r4, [sp, #0x18]
	add r5, r4, r5
	ldr r4, _02333C34 ; =0x4787C62A
	add r4, r5, r4
	add r2, r2, r4
	lsl r4, r2, #0xc
	lsr r2, r2, #0x14
	orr r2, r4
	ldr r4, [sp, #0x5c]
	add r2, r2, r3
	str r4, [sp, #0x1c]
	add r4, r2, #0
	mvn r5, r2
	and r4, r3
	and r5, r0
	orr r5, r4
	ldr r4, [sp, #0x1c]
	add r5, r4, r5
	ldr r4, _02333C38 ; =0x57CFB9ED
	sub r4, r5, r4
	add r1, r1, r4
	lsl r4, r1, #0x11
	lsr r1, r1, #0xf
	orr r1, r4
	ldr r4, [sp, #0x60]
	add r1, r1, r2
	str r4, [sp, #0x20]
	add r4, r1, #0
	mvn r5, r1
	and r4, r2
	and r5, r3
	orr r5, r4
	ldr r4, [sp, #0x20]
	add r5, r4, r5
	ldr r4, _02333C3C ; =0x02B96AFF
	sub r4, r5, r4
	add r0, r0, r4
	lsl r4, r0, #0x16
	lsr r0, r0, #0xa
	orr r0, r4
	ldr r4, [sp, #0x64]
	add r0, r0, r1
	str r4, [sp, #0x24]
	add r4, r0, #0
	mvn r5, r0
	and r4, r1
	and r5, r2
	orr r5, r4
	ldr r4, [sp, #0x24]
	add r5, r4, r5
	ldr r4, _02333C40 ; =0x698098D8
	add r4, r5, r4
	add r3, r3, r4
	lsl r4, r3, #7
	lsr r3, r3, #0x19
	orr r3, r4
	ldr r4, [sp, #0x68]
	add r3, r3, r0
	str r4, [sp, #0x28]
	add r4, r3, #0
	mvn r5, r3
	and r4, r0
	and r5, r1
	orr r5, r4
	ldr r4, [sp, #0x28]
	add r5, r4, r5
	ldr r4, _02333C44 ; =0x74BB0851
	sub r4, r5, r4
	add r2, r2, r4
	lsl r4, r2, #0xc
	lsr r2, r2, #0x14
	orr r2, r4
	ldr r4, [sp, #0x6c]
	add r2, r2, r3
	str r4, [sp, #0x2c]
	add r4, r2, #0
	mvn r5, r2
	and r4, r3
	and r5, r0
	orr r5, r4
	ldr r4, [sp, #0x2c]
	add r5, r4, r5
	ldr r4, _02333C48 ; =0x0000A44F
	sub r4, r5, r4
	add r1, r1, r4
	lsl r4, r1, #0x11
	lsr r1, r1, #0xf
	orr r1, r4
	ldr r4, [sp, #0x70]
	add r1, r1, r2
	str r4, [sp, #0x30]
	add r4, r1, #0
	mvn r5, r1
	and r4, r2
	and r5, r3
	orr r5, r4
	ldr r4, [sp, #0x30]
	add r5, r4, r5
	ldr r4, _02333C4C ; =0x76A32842
	sub r4, r5, r4
	add r0, r0, r4
	lsl r4, r0, #0x16
	lsr r0, r0, #0xa
	orr r0, r4
	add r0, r0, r1
	ldr r4, [sp, #0x74]
	mvn r5, r0
	str r4, [sp, #0x34]
	add r4, r0, #0
	and r4, r1
	and r5, r2
	orr r5, r4
	ldr r4, [sp, #0x34]
	add r5, r4, r5
	ldr r4, _02333C50 ; =0x6B901122
	add r4, r5, r4
	add r3, r3, r4
	lsl r4, r3, #7
	lsr r3, r3, #0x19
	orr r3, r4
	add r4, r3, r0
	ldr r3, [sp, #0x78]
	mvn r5, r4
	str r3, [sp, #0x38]
	add r3, r4, #0
	and r3, r0
	and r5, r1
	orr r5, r3
	ldr r3, [sp, #0x38]
	add r5, r3, r5
	ldr r3, _02333C54 ; =0x02678E6D
	sub r3, r5, r3
	add r2, r2, r3
	lsl r3, r2, #0xc
	lsr r2, r2, #0x14
	orr r2, r3
	add r3, r2, r4
	mvn r2, r3
	str r2, [sp, #0x3c]
	ldr r2, [sp, #0x7c]
	ldr r5, [sp, #0x3c]
	str r2, [sp, #0x40]
	add r2, r3, #0
	and r2, r4
	and r5, r0
	orr r5, r2
	ldr r2, [sp, #0x40]
	add r5, r2, r5
	ldr r2, _02333C58 ; =0x5986BC72
	sub r2, r5, r2
	add r1, r1, r2
	lsl r2, r1, #0x11
	lsr r1, r1, #0xf
	orr r1, r2
	add r2, r1, r3
	ldr r1, [sp, #0x80]
	add r5, r2, #0
	mvn r6, r2
	mov ip, r1
	add r1, r6, #0
	and r5, r3
	and r1, r4
	orr r5, r1
	mov r1, ip
	add r5, r1, r5
	ldr r1, _02333C5C ; =0x49B40821
	add r1, r5, r1
	add r0, r0, r1
	lsl r1, r0, #0x16
	lsr r0, r0, #0xa
	orr r0, r1
	add r1, r0, r2
	ldr r5, [sp, #0x3c]
	add r0, r1, #0
	and r0, r3
	and r5, r2
	orr r5, r0
	ldr r0, [sp, #8]
	add r5, r0, r5
	ldr r0, _02333C60 ; =0x09E1DA9E
	sub r0, r5, r0
	add r0, r4, r0
	lsl r4, r0, #5
	lsr r0, r0, #0x1b
	orr r0, r4
	add r0, r0, r1
	add r4, r0, #0
	add r5, r1, #0
	and r4, r2
	bic r5, r2
	orr r5, r4
	ldr r4, [sp, #0x1c]
	add r5, r4, r5
	ldr r4, _02333C64 ; =0x3FBF4CC0
	sub r4, r5, r4
	add r3, r3, r4
	lsl r4, r3, #9
	lsr r3, r3, #0x17
	orr r3, r4
	add r3, r3, r0
	add r4, r3, #0
	mvn r5, r1
	and r4, r1
	and r5, r0
	orr r5, r4
	ldr r4, [sp, #0x30]
	add r5, r4, r5
	ldr r4, _02333C68 ; =0x265E5A51
	add r4, r5, r4
	add r2, r2, r4
	lsl r4, r2, #0xe
	lsr r2, r2, #0x12
	orr r2, r4
	add r2, r2, r3
	add r4, r2, #0
	mvn r5, r0
	and r4, r0
	and r5, r3
	orr r5, r4
	ldr r4, [sp, #4]
	add r5, r4, r5
	ldr r4, _02333C6C ; =0x16493856
	sub r4, r5, r4
	add r1, r1, r4
	lsl r4, r1, #0x14
	lsr r1, r1, #0xc
	orr r1, r4
	add r1, r1, r2
	add r4, r1, #0
	mvn r5, r3
	and r4, r3
	and r5, r2
	orr r5, r4
	ldr r4, [sp, #0x18]
	add r5, r4, r5
	ldr r4, _02333C70 ; =0x29D0EFA3
	sub r4, r5, r4
	add r0, r0, r4
	lsl r4, r0, #5
	lsr r0, r0, #0x1b
	orr r0, r4
	add r4, r0, r1
	add r0, r4, #0
	mvn r5, r2
	and r0, r2
	and r5, r1
	orr r5, r0
	ldr r0, [sp, #0x2c]
	add r5, r0, r5
	ldr r0, _02333C74 ; =0x02441453
	add r0, r5, r0
	add r0, r3, r0
	lsl r3, r0, #9
	lsr r0, r0, #0x17
	orr r0, r3
	add r3, r0, r4
	add r0, r3, #0
	mvn r5, r1
	and r0, r1
	and r5, r4
	orr r5, r0
	mov r0, ip
	add r5, r0, r5
	ldr r0, _02333C78 ; =0x275E197F
	sub r0, r5, r0
	add r0, r2, r0
	lsl r2, r0, #0xe
	lsr r0, r0, #0x12
	orr r0, r2
	add r0, r0, r3
	add r2, r0, #0
	mvn r5, r4
	and r2, r4
	and r5, r3
	orr r5, r2
	ldr r2, [sp, #0x14]
	add r5, r2, r5
	ldr r2, _02333C7C ; =0x182C0438
	sub r2, r5, r2
	add r1, r1, r2
	lsl r2, r1, #0x14
	lsr r1, r1, #0xc
	orr r1, r2
	add r5, r1, r0
	add r1, r5, #0
	mvn r2, r3
	and r1, r3
	and r2, r0
	orr r2, r1
	ldr r1, [sp, #0x28]
	add r2, r1, r2
	ldr r1, _02333C80 ; =0x21E1CDE6
	add r1, r2, r1
	add r1, r4, r1
	lsl r2, r1, #5
	lsr r1, r1, #0x1b
	orr r1, r2
	add r2, r1, r5
	add r1, r2, #0
	mvn r4, r0
	and r1, r0
	and r4, r5
	orr r4, r1
	ldr r1, [sp, #0x40]
	add r4, r1, r4
	ldr r1, _02333C84 ; =0x3CC8F82A
	sub r1, r4, r1
	add r1, r3, r1
	lsl r3, r1, #9
	lsr r1, r1, #0x17
	orr r1, r3
	add r1, r1, r2
	add r3, r1, #0
	mvn r4, r5
	and r3, r5
	and r4, r2
	orr r4, r3
	ldr r3, [sp, #0x10]
	add r4, r3, r4
	ldr r3, _02333C88 ; =0x0B2AF279
	sub r3, r4, r3
	add r0, r0, r3
	lsl r3, r0, #0xe
	lsr r0, r0, #0x12
	orr r0, r3
	add r4, r0, r1
	add r0, r4, #0
	mvn r3, r2
	and r0, r2
	and r3, r1
	orr r3, r0
	ldr r0, [sp, #0x24]
	add r3, r0, r3
	ldr r0, _02333C8C ; =0x455A14ED
	add r0, r3, r0
	add r0, r5, r0
	lsl r3, r0, #0x14
	lsr r0, r0, #0xc
	orr r0, r3
	add r3, r0, r4
	add r0, r3, #0
	mvn r5, r1
	and r0, r1
	and r5, r4
	orr r5, r0
	ldr r0, [sp, #0x38]
	add r5, r0, r5
	ldr r0, _02333C90 ; =0x561C16FB
	sub r0, r5, r0
	add r0, r2, r0
	lsl r2, r0, #5
	lsr r0, r0, #0x1b
	orr r0, r2
	add r0, r0, r3
	add r2, r0, #0
	mvn r5, r4
	and r2, r4
	and r5, r3
	orr r5, r2
	ldr r2, [sp, #0xc]
	add r5, r2, r5
	ldr r2, _02333C94 ; =0x03105C08
	sub r2, r5, r2
	add r1, r1, r2
	lsl r2, r1, #9
	lsr r1, r1, #0x17
	orr r1, r2
	add r5, r1, r0
	add r1, r5, #0
	mvn r2, r3
	and r1, r3
	and r2, r0
	orr r2, r1
	ldr r1, [sp, #0x20]
	add r2, r1, r2
	ldr r1, _02333C98 ; =0x676F02D9
	add r1, r2, r1
	add r1, r4, r1
	lsl r2, r1, #0xe
	lsr r1, r1, #0x12
	orr r1, r2
	add r2, r1, r5
	add r1, r2, #0
	mvn r4, r0
	and r1, r0
	and r4, r5
	orr r4, r1
	ldr r1, [sp, #0x34]
	add r4, r1, r4
	ldr r1, _02333C9C ; =0x72D5B376
	b _02333CA0
	nop
_02333C20: .word 0x28955B88
_02333C24: .word 0x173848AA
_02333C28: .word 0x242070DB
_02333C2C: .word 0x3E423112
_02333C30: .word 0x0A83F051
_02333C34: .word 0x4787C62A
_02333C38: .word 0x57CFB9ED
_02333C3C: .word 0x02B96AFF
_02333C40: .word 0x698098D8
_02333C44: .word 0x74BB0851
_02333C48: .word 0x0000A44F
_02333C4C: .word 0x76A32842
_02333C50: .word 0x6B901122
_02333C54: .word 0x02678E6D
_02333C58: .word 0x5986BC72
_02333C5C: .word 0x49B40821
_02333C60: .word 0x09E1DA9E
_02333C64: .word 0x3FBF4CC0
_02333C68: .word 0x265E5A51
_02333C6C: .word 0x16493856
_02333C70: .word 0x29D0EFA3
_02333C74: .word 0x02441453
_02333C78: .word 0x275E197F
_02333C7C: .word 0x182C0438
_02333C80: .word 0x21E1CDE6
_02333C84: .word 0x3CC8F82A
_02333C88: .word 0x0B2AF279
_02333C8C: .word 0x455A14ED
_02333C90: .word 0x561C16FB
_02333C94: .word 0x03105C08
_02333C98: .word 0x676F02D9
_02333C9C: .word 0x72D5B376
_02333CA0:
	sub r1, r4, r1
	add r1, r3, r1
	lsl r3, r1, #0x14
	lsr r1, r1, #0xc
	orr r1, r3
	add r1, r1, r2
	add r3, r1, #0
	eor r3, r2
	add r4, r5, #0
	eor r4, r3
	ldr r3, [sp, #0x18]
	add r4, r3, r4
	ldr r3, _02334010 ; =0x0005C6BE
	sub r3, r4, r3
	add r0, r0, r3
	lsl r3, r0, #4
	lsr r0, r0, #0x1c
	orr r0, r3
	add r4, r0, r1
	add r0, r4, #0
	eor r0, r1
	add r3, r2, #0
	eor r3, r0
	ldr r0, [sp, #0x24]
	add r3, r0, r3
	ldr r0, _02334014 ; =0x788E097F
	sub r0, r3, r0
	add r0, r5, r0
	lsl r3, r0, #0xb
	lsr r0, r0, #0x15
	orr r0, r3
	add r3, r0, r4
	add r0, r3, #0
	eor r0, r4
	add r5, r1, #0
	eor r5, r0
	ldr r0, [sp, #0x30]
	add r5, r0, r5
	ldr r0, _02334018 ; =0x6D9D6122
	add r0, r5, r0
	add r0, r2, r0
	lsl r2, r0, #0x10
	lsr r0, r0, #0x10
	orr r0, r2
	add r0, r0, r3
	add r2, r0, #0
	eor r2, r3
	add r5, r4, #0
	eor r5, r2
	ldr r2, [sp, #0x40]
	add r5, r2, r5
	ldr r2, _0233401C ; =0x021AC7F4
	sub r2, r5, r2
	add r1, r1, r2
	lsl r2, r1, #0x17
	lsr r1, r1, #9
	orr r1, r2
	add r5, r1, r0
	add r1, r5, #0
	eor r1, r0
	add r2, r3, #0
	eor r2, r1
	ldr r1, [sp, #8]
	add r2, r1, r2
	ldr r1, _02334020 ; =0x5B4115BC
	sub r1, r2, r1
	add r1, r4, r1
	lsl r2, r1, #4
	lsr r1, r1, #0x1c
	orr r1, r2
	add r2, r1, r5
	add r1, r2, #0
	eor r1, r5
	add r4, r0, #0
	eor r4, r1
	ldr r1, [sp, #0x14]
	add r4, r1, r4
	ldr r1, _02334024 ; =0x4BDECFA9
	add r1, r4, r1
	add r1, r3, r1
	lsl r3, r1, #0xb
	lsr r1, r1, #0x15
	orr r1, r3
	add r1, r1, r2
	add r3, r1, #0
	eor r3, r2
	add r4, r5, #0
	eor r4, r3
	ldr r3, [sp, #0x20]
	add r4, r3, r4
	ldr r3, _02334028 ; =0x0944B4A0
	sub r3, r4, r3
	add r0, r0, r3
	lsl r3, r0, #0x10
	lsr r0, r0, #0x10
	orr r0, r3
	add r4, r0, r1
	add r0, r4, #0
	eor r0, r1
	add r3, r2, #0
	eor r3, r0
	ldr r0, [sp, #0x2c]
	add r3, r0, r3
	ldr r0, _0233402C ; =0x41404390
	sub r0, r3, r0
	add r0, r5, r0
	lsl r3, r0, #0x17
	lsr r0, r0, #9
	orr r0, r3
	add r3, r0, r4
	add r0, r3, #0
	eor r0, r4
	add r5, r1, #0
	eor r5, r0
	ldr r0, [sp, #0x38]
	add r5, r0, r5
	ldr r0, _02334030 ; =0x289B7EC6
	add r0, r5, r0
	add r0, r2, r0
	lsl r2, r0, #4
	lsr r0, r0, #0x1c
	orr r0, r2
	add r0, r0, r3
	add r2, r0, #0
	eor r2, r3
	add r5, r4, #0
	eor r5, r2
	ldr r2, [sp, #4]
	add r5, r2, r5
	ldr r2, _02334034 ; =0x155ED806
	sub r2, r5, r2
	add r1, r1, r2
	lsl r2, r1, #0xb
	lsr r1, r1, #0x15
	orr r1, r2
	add r5, r1, r0
	add r1, r5, #0
	eor r1, r0
	add r2, r3, #0
	eor r2, r1
	ldr r1, [sp, #0x10]
	add r2, r1, r2
	ldr r1, _02334038 ; =0x2B10CF7B
	sub r1, r2, r1
	add r1, r4, r1
	lsl r2, r1, #0x10
	lsr r1, r1, #0x10
	orr r1, r2
	add r2, r1, r5
	add r1, r2, #0
	eor r1, r5
	add r4, r0, #0
	eor r4, r1
	ldr r1, [sp, #0x1c]
	add r4, r1, r4
	ldr r1, _0233403C ; =0x04881D05
	add r1, r4, r1
	add r1, r3, r1
	lsl r3, r1, #0x17
	lsr r1, r1, #9
	orr r1, r3
	add r1, r1, r2
	add r3, r1, #0
	eor r3, r2
	add r4, r5, #0
	eor r4, r3
	ldr r3, [sp, #0x28]
	add r4, r3, r4
	ldr r3, _02334040 ; =0x262B2FC7
	sub r3, r4, r3
	add r0, r0, r3
	lsl r3, r0, #4
	lsr r0, r0, #0x1c
	orr r0, r3
	add r4, r0, r1
	add r0, r4, #0
	eor r0, r1
	add r3, r2, #0
	eor r3, r0
	ldr r0, [sp, #0x34]
	add r3, r0, r3
	ldr r0, _02334044 ; =0x1924661B
	sub r0, r3, r0
	add r0, r5, r0
	lsl r3, r0, #0xb
	lsr r0, r0, #0x15
	orr r0, r3
	add r3, r0, r4
	add r0, r3, #0
	eor r0, r4
	add r5, r1, #0
	eor r5, r0
	mov r0, ip
	add r5, r0, r5
	ldr r0, _02334048 ; =0x1FA27CF8
	add r0, r5, r0
	add r0, r2, r0
	lsl r2, r0, #0x10
	lsr r0, r0, #0x10
	orr r0, r2
	add r0, r0, r3
	add r2, r0, #0
	eor r2, r3
	add r5, r4, #0
	eor r5, r2
	ldr r2, [sp, #0xc]
	add r5, r2, r5
	ldr r2, _0233404C ; =0x3B53A99B
	sub r2, r5, r2
	add r1, r1, r2
	lsl r2, r1, #0x17
	lsr r1, r1, #9
	orr r1, r2
	add r5, r1, r0
	mvn r1, r3
	orr r1, r5
	add r2, r0, #0
	eor r2, r1
	ldr r1, [sp, #4]
	add r2, r1, r2
	ldr r1, _02334050 ; =0x0BD6DDBC
	sub r1, r2, r1
	add r1, r4, r1
	lsl r2, r1, #6
	lsr r1, r1, #0x1a
	orr r1, r2
	add r2, r1, r5
	mvn r1, r0
	orr r1, r2
	add r4, r5, #0
	eor r4, r1
	ldr r1, [sp, #0x20]
	add r4, r1, r4
	ldr r1, _02334054 ; =0x432AFF97
	add r1, r4, r1
	add r1, r3, r1
	lsl r3, r1, #0xa
	lsr r1, r1, #0x16
	orr r1, r3
	add r1, r1, r2
	mvn r3, r5
	orr r3, r1
	add r4, r2, #0
	eor r4, r3
	ldr r3, [sp, #0x40]
	add r4, r3, r4
	ldr r3, _02334058 ; =0x546BDC59
	sub r3, r4, r3
	add r0, r0, r3
	lsl r3, r0, #0xf
	lsr r0, r0, #0x11
	orr r0, r3
	add r4, r0, r1
	mvn r0, r2
	orr r0, r4
	add r3, r1, #0
	eor r3, r0
	ldr r0, [sp, #0x18]
	add r3, r0, r3
	ldr r0, _0233405C ; =0x036C5FC7
	sub r0, r3, r0
	add r0, r5, r0
	lsl r3, r0, #0x15
	lsr r0, r0, #0xb
	orr r0, r3
	add r3, r0, r4
	mvn r0, r1
	orr r0, r3
	add r5, r4, #0
	eor r5, r0
	ldr r0, [sp, #0x34]
	add r5, r0, r5
	ldr r0, _02334060 ; =0x655B59C3
	add r0, r5, r0
	add r0, r2, r0
	lsl r2, r0, #6
	lsr r0, r0, #0x1a
	orr r0, r2
	add r0, r0, r3
	mvn r2, r4
	orr r2, r0
	add r5, r3, #0
	eor r5, r2
	ldr r2, [sp, #0x10]
	add r5, r2, r5
	ldr r2, _02334064 ; =0x70F3336E
	sub r2, r5, r2
	add r1, r1, r2
	lsl r2, r1, #0xa
	lsr r1, r1, #0x16
	orr r1, r2
	add r5, r1, r0
	mvn r1, r3
	orr r1, r5
	add r2, r0, #0
	eor r2, r1
	ldr r1, [sp, #0x2c]
	add r2, r1, r2
	ldr r1, _02334068 ; =0x00100B83
	sub r1, r2, r1
	add r1, r4, r1
	lsl r2, r1, #0xf
	lsr r1, r1, #0x11
	orr r1, r2
	add r2, r1, r5
	mvn r1, r0
	orr r1, r2
	add r4, r5, #0
	eor r4, r1
	ldr r1, [sp, #8]
	add r4, r1, r4
	ldr r1, _0233406C ; =0x7A7BA22F
	sub r1, r4, r1
	add r1, r3, r1
	lsl r3, r1, #0x15
	lsr r1, r1, #0xb
	orr r1, r3
	add r1, r1, r2
	mvn r3, r5
	orr r3, r1
	add r4, r2, #0
	eor r4, r3
	ldr r3, [sp, #0x24]
	add r4, r3, r4
	ldr r3, _02334070 ; =0x6FA87E4F
	add r3, r4, r3
	add r0, r0, r3
	lsl r3, r0, #6
	lsr r0, r0, #0x1a
	orr r0, r3
	add r3, r0, r1
	mvn r0, r2
	orr r0, r3
	eor r0, r1
	mov r4, ip
	add r4, r4, r0
	ldr r0, _02334074 ; =0x01D31920
	sub r0, r4, r0
	add r0, r5, r0
	lsl r4, r0, #0xa
	lsr r0, r0, #0x16
	orr r0, r4
	add r0, r0, r3
	mvn r4, r1
	orr r4, r0
	add r5, r3, #0
	eor r5, r4
	ldr r4, [sp, #0x1c]
	add r5, r4, r5
	ldr r4, _02334078 ; =0x5CFEBCEC
	sub r4, r5, r4
	add r2, r2, r4
	lsl r4, r2, #0xf
	lsr r2, r2, #0x11
	orr r2, r4
	add r4, r2, r0
	mvn r2, r3
	orr r2, r4
	add r5, r0, #0
	eor r5, r2
	ldr r2, [sp, #0x38]
	add r5, r2, r5
	ldr r2, _0233407C ; =0x4E0811A1
	add r2, r5, r2
	add r1, r1, r2
	lsl r2, r1, #0x15
	lsr r1, r1, #0xb
	orr r1, r2
	add r2, r1, r4
	mvn r1, r0
	orr r1, r2
	add r5, r4, #0
	eor r5, r1
	ldr r1, [sp, #0x14]
	add r5, r1, r5
	ldr r1, _02334080 ; =0x08AC817E
	sub r1, r5, r1
	add r1, r3, r1
	lsl r3, r1, #6
	lsr r1, r1, #0x1a
	orr r1, r3
	add r1, r1, r2
	mvn r3, r4
	orr r3, r1
	add r5, r2, #0
	eor r5, r3
	ldr r3, [sp, #0x30]
	add r5, r3, r5
	ldr r3, _02334084 ; =0x42C50DCB
	sub r3, r5, r3
	add r0, r0, r3
	lsl r3, r0, #0xa
	lsr r0, r0, #0x16
	orr r0, r3
	add r5, r0, r1
	mvn r0, r2
	orr r0, r5
	add r3, r1, #0
	eor r3, r0
	ldr r0, [sp, #0xc]
	add r3, r0, r3
	ldr r0, _02334088 ; =0x2AD7D2BB
	add r0, r3, r0
	add r0, r4, r0
	lsl r3, r0, #0xf
	lsr r0, r0, #0x11
	orr r0, r3
	add r3, r0, r5
	mvn r0, r1
	orr r0, r3
	add r4, r5, #0
	eor r4, r0
	ldr r0, [sp, #0x28]
	add r4, r0, r4
	ldr r0, _0233408C ; =0x14792C6F
	sub r0, r4, r0
	add r0, r2, r0
	lsl r2, r0, #0x15
	lsr r0, r0, #0xb
	orr r0, r2
	ldr r2, [r7]
	add r0, r0, r3
	add r1, r2, r1
	str r1, [r7]
	ldr r1, [r7, #4]
	mov r2, #0x40
	add r0, r1, r0
	str r0, [r7, #4]
	ldr r0, [r7, #8]
	mov r1, #0
	add r0, r0, r3
	str r0, [r7, #8]
	ldr r0, [r7, #0xc]
	add r0, r0, r5
	str r0, [r7, #0xc]
	add r0, sp, #0x44
	bl MD5_Memset
	add sp, #0x84
	pop {r4, r5, r6, r7, pc}
	.align 2, 0
_02334010: .word 0x0005C6BE
_02334014: .word 0x788E097F
_02334018: .word 0x6D9D6122
_0233401C: .word 0x021AC7F4
_02334020: .word 0x5B4115BC
_02334024: .word 0x4BDECFA9
_02334028: .word 0x0944B4A0
_0233402C: .word 0x41404390
_02334030: .word 0x289B7EC6
_02334034: .word 0x155ED806
_02334038: .word 0x2B10CF7B
_0233403C: .word 0x04881D05
_02334040: .word 0x262B2FC7
_02334044: .word 0x1924661B
_02334048: .word 0x1FA27CF8
_0233404C: .word 0x3B53A99B
_02334050: .word 0x0BD6DDBC
_02334054: .word 0x432AFF97
_02334058: .word 0x546BDC59
_0233405C: .word 0x036C5FC7
_02334060: .word 0x655B59C3
_02334064: .word 0x70F3336E
_02334068: .word 0x00100B83
_0233406C: .word 0x7A7BA22F
_02334070: .word 0x6FA87E4F
_02334074: .word 0x01D31920
_02334078: .word 0x5CFEBCEC
_0233407C: .word 0x4E0811A1
_02334080: .word 0x08AC817E
_02334084: .word 0x42C50DCB
_02334088: .word 0x2AD7D2BB
_0233408C: .word 0x14792C6F
	thumb_func_end MD5Transform

	thumb_func_start Encode
Encode: ; 0x02334090
	push {r4, r5}
	mov r4, #0
	cmp r2, #0
	bls _023340B8
_02334098:
	ldr r5, [r1]
	add r3, r0, r4
	strb r5, [r0, r4]
	ldr r5, [r1]
	add r4, r4, #4
	lsr r5, r5, #8
	strb r5, [r3, #1]
	ldr r5, [r1]
	lsr r5, r5, #0x10
	strb r5, [r3, #2]
	ldr r5, [r1]
	add r1, r1, #4
	lsr r5, r5, #0x18
	strb r5, [r3, #3]
	cmp r4, r2
	blo _02334098
_023340B8:
	pop {r4, r5}
	bx lr
	thumb_func_end Encode

	thumb_func_start Decode
Decode: ; 0x023340BC
	push {r4, r5, r6, r7}
	mov r7, #0
	cmp r2, #0
	bls _023340E2
_023340C4:
	add r6, r1, r7
	ldrb r3, [r6, #3]
	lsl r5, r3, #0x18
	ldrb r3, [r6, #2]
	ldrb r6, [r6, #1]
	lsl r4, r3, #0x10
	ldrb r3, [r1, r7]
	lsl r6, r6, #8
	add r7, r7, #4
	orr r3, r6
	orr r3, r4
	orr r3, r5
	stmia r0!, {r3}
	cmp r7, r2
	blo _023340C4
_023340E2:
	pop {r4, r5, r6, r7}
	bx lr
	.align 2, 0
	thumb_func_end Decode

	thumb_func_start MD5_Memcpy
MD5_Memcpy: ; 0x023340E8
	push {r3, r4}
	mov r4, #0
	cmp r2, #0
	bls _023340FA
_023340F0:
	ldrb r3, [r1, r4]
	strb r3, [r0, r4]
	add r4, r4, #1
	cmp r4, r2
	blo _023340F0
_023340FA:
	pop {r3, r4}
	bx lr
	.align 2, 0
	thumb_func_end MD5_Memcpy

	thumb_func_start MD5_Memset
MD5_Memset: ; 0x02334100
	mov r3, #0
	cmp r2, #0
	bls _02334114
	lsl r1, r1, #0x18
	asr r1, r1, #0x18
_0233410A:
	add r3, r3, #1
	strb r1, [r0]
	add r0, r0, #1
	cmp r3, r2
	blo _0233410A
_02334114:
	bx lr
	.align 2, 0
	thumb_func_end MD5_Memset

	thumb_func_start MD5Encode
MD5Encode: ; 0x02334118
	push {r4, r5, r6, lr}
	sub sp, #0x58
	add r5, r0, #0
	add r4, r1, #0
	add r6, r2, #0
	add r0, sp, #0
	bl MY_MD5Init
	add r0, sp, #0
	add r1, r4, #0
	add r2, r6, #0
	bl MY_MD5Update
	add r0, r5, #0
	add r1, sp, #0
	bl MY_MD5Final
	add sp, #0x58
	pop {r4, r5, r6, pc}
	.align 2, 0
	thumb_func_end MD5Encode

	thumb_func_start GetTickCount
GetTickCount: ; 0x02334140
	push {r3, lr}
	bl OS_GetTick
	lsr r2, r0, #0x1a
	lsl r1, r1, #6
	orr r1, r2
	ldr r2, _02334158 ; =0x000082EA
	lsl r0, r0, #6
	mov r3, #0
	bl _ll_udiv
	pop {r3, pc}
	.align 2, 0
_02334158: .word 0x000082EA
	thumb_func_end GetTickCount

	thumb_func_start Calloc
Calloc: ; 0x0233415C
	push {r3, r4, r5, lr}
	add r4, r0, #0
	mul r4, r1
	ldr r1, _0233417C ; =btAutoResult
	add r0, r4, #0
	ldr r1, [r1, #4]
	blx r1
	add r5, r0, #0
	beq _02334176
	mov r1, #0
	add r2, r4, #0
	bl memset
_02334176:
	add r0, r5, #0
	pop {r3, r4, r5, pc}
	nop
_0233417C: .word btAutoResult
	thumb_func_end Calloc

	thumb_func_start Free
Free: ; 0x02334180
	push {r3, lr}
	ldr r1, _0233418C ; =btAutoResult
	ldr r1, [r1, #0xc]
	blx r1
	pop {r3, pc}
	nop
_0233418C: .word btAutoResult
	thumb_func_end Free

	thumb_func_start PutHex
PutHex: ; 0x02334190
	push {r4, r5}
	lsl r1, r1, #0x18
	lsr r3, r1, #0x18
	mov r1, #0xf0
	and r1, r3
	asr r5, r1, #4
	mov r1, #0xf
	add r2, r0, #0
	mov r4, #0
	and r1, r3
_023341A4:
	cmp r5, #9
	bgt _023341AC
	add r5, #0x30
	b _023341AE
_023341AC:
	add r5, #0x37
_023341AE:
	add r4, r4, #1
	strb r5, [r2]
	add r2, r2, #1
	add r5, r1, #0
	cmp r4, #2
	blt _023341A4
	mov r1, #0
	strb r1, [r2]
	sub r0, r2, r0
	pop {r4, r5}
	bx lr
	thumb_func_end PutHex

	thumb_func_start PutMac
PutMac: ; 0x023341C4
	push {r3, r4, r5, r6, r7, lr}
	str r0, [sp]
	add r6, r1, #0
	add r4, r0, #0
	mov r5, #0
	mov r7, #0x3a
_023341D0:
	mov r1, #0
	ldrsb r1, [r6, r1]
	add r0, r4, #0
	add r6, r6, #1
	bl PutHex
	add r0, r4, r0
	add r4, r0, #0
	cmp r5, #5
	bge _023341E8
	add r4, r0, #1
	strb r7, [r0]
_023341E8:
	add r5, r5, #1
	cmp r5, #6
	blt _023341D0
	mov r0, #0
	strb r0, [r4]
	ldr r0, [sp]
	sub r0, r4, r0
	pop {r3, r4, r5, r6, r7, pc}
	thumb_func_end PutMac

	thumb_func_start ATERMi_ApConfigStart
ATERMi_ApConfigStart: ; 0x023341F8
	push {r4, r5, r6, lr}
	sub sp, #8
	add r4, r0, #0
	ldr r0, _023342C8 ; =btAutoResult
	ldr r0, [r0, #0x38]
	cmp r0, #1
	blt _02334212
	cmp r0, #5
	bgt _02334212
	mov r0, #9
	add sp, #8
	mvn r0, r0
	pop {r4, r5, r6, pc}
_02334212:
	ldr r5, _023342CC ; =ov02_02353008
	ldr r0, _023342C8 ; =btAutoResult
	mov r6, #7
	str r1, [r5, #0x10]
	str r6, [r0, #0x38]
	str r2, [r0, #0x7c]
	ldr r2, [sp, #0x18]
	str r3, [r0, #4]
	str r2, [r0, #0xc]
	ldr r0, [sp, #0x1c]
	str r0, [r5, #8]
	add r0, r1, #0
	bl InitAtermApcNetwork
	mov r2, #1
	ldr r1, _023342C8 ; =btAutoResult
	cmp r0, #0
	str r2, [r1, #0x74]
	bge _0233423E
	str r0, [r1, #0x78]
	add sp, #8
	pop {r4, r5, r6, pc}
_0233423E:
	add r0, r5, #0
	ldr r0, [r0, #8]
	ldr r1, [r1, #4]
	blx r1
	ldr r1, _023342C8 ; =btAutoResult
	cmp r0, #0
	str r0, [r1, #0x30]
	bne _02334258
	add r0, r6, #0
	sub r0, #8
	str r0, [r1, #0x78]
	add sp, #8
	pop {r4, r5, r6, pc}
_02334258:
	bl OS_IsThreadAvailable
	cmp r0, #1
	beq _0233426C
	add r0, r6, #0
	ldr r1, _023342C8 ; =btAutoResult
	sub r0, #0x10
	str r0, [r1, #0x78]
	add sp, #8
	pop {r4, r5, r6, pc}
_0233426C:
	add r0, r5, #0
	ldr r3, [r0, #8]
	ldr r0, _023342D0 ; =gAtermThread
	str r3, [sp]
	str r4, [sp, #4]
	ldr r4, _023342C8 ; =btAutoResult
	ldr r1, _023342D4 ; =ov02_023327A5
	ldr r5, [r4, #0x30]
	mov r4, #7
	bic r3, r4
	mov r2, #0
	add r3, r5, r3
	bl OS_CreateThread
	ldr r0, _023342C8 ; =btAutoResult
	mov r1, #1
	str r1, [r0, #0x38]
	bl GetTickCount
	ldr r1, _023342D8 ; =0x0000EA60
	ldr r5, _023342DC ; =gAtermApConfigParam
	add r1, r0, r1
	ldr r0, _023342CC ; =ov02_02353008
	add r4, r6, #0
	str r1, [r0, #0xc]
	mov r0, #0
	ldr r1, _023342C8 ; =btAutoResult
	add r2, r0, #0
	str r0, [r1, #0x10]
	add r1, r0, #0
	add r3, r0, #0
_023342AA:
	stmia r5!, {r0, r1, r2, r3}
	stmia r5!, {r0, r1, r2, r3}
	sub r4, r4, #1
	bne _023342AA
	stmia r5!, {r0, r1}
	bl SendNotify
	ldr r0, _023342D0 ; =gAtermThread
	bl OS_WakeupThreadDirect
	ldr r1, _023342C8 ; =btAutoResult
	mov r0, #1
	str r0, [r1, #0x64]
	add sp, #8
	pop {r4, r5, r6, pc}
	.align 2, 0
_023342C8: .word btAutoResult
_023342CC: .word ov02_02353008
_023342D0: .word gAtermThread
_023342D4: .word AutoConfigThread
_023342D8: .word 0x0000EA60
_023342DC: .word gAtermApConfigParam
	thumb_func_end ATERMi_ApConfigStart

	thumb_func_start ATERMi_ApConfigEnd
ATERMi_ApConfigEnd: ; 0x023342E0
	push {r4, r5, r6, lr}
	ldr r4, _0233436C ; =btAutoResult
	ldr r0, [r4, #0x64]
	cmp r0, #0
	beq _02334350
	ldr r6, [r4, #0x38]
	mov r0, #1
	str r0, [r4, #0x10]
	mov r5, #0x64
	b _023342FA
_023342F4:
	add r0, r5, #0
	bl OS_Sleep
_023342FA:
	ldr r0, [r4, #0x38]
	cmp r0, #1
	blt _02334304
	cmp r0, #5
	ble _023342F4
_02334304:
	mov r0, #0x7d
	lsl r0, r0, #2
	bl OS_Sleep
	ldr r0, _02334370 ; =gAtermThread
	bl OS_IsThreadTerminated
	cmp r0, #0
	bne _0233432E
	ldr r4, _02334370 ; =gAtermThread
_02334318:
	add r0, r4, #0
	bl OS_WakeupThreadDirect
	add r0, r4, #0
	bl OS_JoinThread
	add r0, r4, #0
	bl OS_IsThreadTerminated
	cmp r0, #0
	beq _02334318
_0233432E:
	ldr r1, _0233436C ; =btAutoResult
	ldr r0, [r1, #0x30]
	cmp r0, #0
	beq _02334340
	ldr r1, [r1, #0xc]
	blx r1
	ldr r0, _0233436C ; =btAutoResult
	mov r1, #0
	str r1, [r0, #0x30]
_02334340:
	ldr r0, _0233436C ; =btAutoResult
	mov r1, #0
	str r1, [r0, #0x64]
	ldr r0, [r0, #0x38]
	cmp r6, r0
	beq _02334350
	bl SendNotify
_02334350:
	ldr r0, _0233436C ; =btAutoResult
	ldr r0, [r0, #0x74]
	cmp r0, #0
	ble _02334364
	bl FreeAtermApcNetwork
	ldr r1, _0233436C ; =btAutoResult
	mov r2, #0
	str r2, [r1, #0x74]
	pop {r4, r5, r6, pc}
_02334364:
	mov r0, #9
	mvn r0, r0
	pop {r4, r5, r6, pc}
	nop
_0233436C: .word btAutoResult
_02334370: .word gAtermThread
	thumb_func_end ATERMi_ApConfigEnd

	thumb_func_start ATERMi_ApConfigGetState
ATERMi_ApConfigGetState: ; 0x02334374
	push {r4, lr}
	add r4, r0, #0
	ldr r0, _023343A4 ; =btAutoResult
	ldr r0, [r0, #0x38]
	str r0, [r4]
	ldr r0, _023343A8 ; =ov02_02353008
	ldr r1, [r0, #0xc]
	mov r0, #0
	mvn r0, r0
	cmp r1, r0
	bne _0233438C
	b _02334396
_0233438C:
	bl GetTickCount
	ldr r1, _023343A8 ; =ov02_02353008
	ldr r1, [r1, #0xc]
	sub r0, r1, r0
_02334396:
	str r0, [r4, #4]
	ldr r0, _023343A4 ; =btAutoResult
	ldr r0, [r0, #0x78]
	str r0, [r4, #8]
	mov r0, #1
	pop {r4, pc}
	nop
_023343A4: .word btAutoResult
_023343A8: .word ov02_02353008
	thumb_func_end ATERMi_ApConfigGetState

	thumb_func_start ATERMi_ApConfigGetResult
ATERMi_ApConfigGetResult: ; 0x023343AC
	push {r3, lr}
	ldr r1, _023343BC ; =gAtermApConfigParam
	mov r2, #0xe8
	bl memcpy
	mov r0, #1
	pop {r3, pc}
	nop
_023343BC: .word gAtermApConfigParam
	thumb_func_end ATERMi_ApConfigGetResult

	thumb_func_start SendNotify
SendNotify: ; 0x023343C0
	push {lr}
	sub sp, #0xc
	add r0, sp, #0
	bl ATERMi_ApConfigGetState
	ldr r1, _023343D8 ; =btAutoResult
	add r0, sp, #0
	ldr r1, [r1, #0x7c]
	blx r1
	add sp, #0xc
	pop {pc}
	nop
_023343D8: .word btAutoResult
	thumb_func_end SendNotify
