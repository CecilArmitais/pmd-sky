	.include "asm/macros.inc"
	.include "include/mb_wm_base.inc"

	.text

	arm_func_start changeScanChannel
changeScanChannel: ; 0x022C5C3C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	bl WM_GetAllowedChannel
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldrh lr, [r4, #4]
	mov r2, #1
	mov ip, #0
	mov r5, lr
	mov r3, r2
_022C5C68:
	sub r1, r5, #1
	tst r0, r3, lsl r1
	cmpne lr, r5
	strneh r5, [r4, #4]
	bne _022C5CA4
	add r1, ip, #1
	mov r1, r1, lsl #0x10
	cmp r5, #0x10
	mov ip, r1, lsr #0x10
	moveq r1, r2
	addne r1, r5, #1
	mov r1, r1, lsl #0x10
	cmp ip, #0x10
	mov r5, r1, lsr #0x10
	blo _022C5C68
_022C5CA4:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end changeScanChannel

	arm_func_start MBi_IsSendEnabled
MBi_IsSendEnabled: ; 0x022C5CAC
	ldr r1, _022C5D08 ; =ov00_02325020
	mov r0, #0
	ldr ip, [r1, #8]
	mov r3, r0
	add r1, ip, #0x500
	ldrh r1, [r1, #0x28]
	mov r2, r0
	cmp r1, #1
	ldreqb r1, [ip, #0x50c]
	cmpeq r1, #0
	moveq r3, #1
	cmp r3, #0
	beq _022C5CF0
	add r1, ip, #0x500
	ldrh r1, [r1, #0x26]
	cmp r1, #0
	moveq r2, #1
_022C5CF0:
	cmp r2, #0
	addne r1, ip, #0x500
	ldrneh r1, [r1, #0x2a]
	cmpne r1, #0
	movne r0, #1
	bx lr
	.align 2, 0
_022C5D08: .word ov00_02325020
	arm_func_end MBi_IsSendEnabled

	arm_func_start MBi_OnInitializeDone
MBi_OnInitializeDone: ; 0x022C5D0C
	stmdb sp!, {r3, lr}
	ldr r0, _022C5D54 ; =MBi_ParentCallback
	bl WM_SetIndCallback
	mov r1, r0
	mov r0, #0x80
	bl MBi_CheckWmErrcode
	ldr r3, _022C5D58 ; =ov00_02318820
	ldr r0, _022C5D54 ; =MBi_ParentCallback
	ldrh r1, [r3, #4]
	str r1, [sp]
	ldrh r1, [r3, #6]
	ldrh r2, [r3, #2]
	ldrh r3, [r3]
	bl WM_SetLifeTime
	mov r1, r0
	mov r0, #0x1d
	bl MBi_CheckWmErrcode
	ldmia sp!, {r3, pc}
	.align 2, 0
_022C5D54: .word MBi_ParentCallback
_022C5D58: .word ov00_02318820
	arm_func_end MBi_OnInitializeDone

	arm_func_start MBi_EndCommon
MBi_EndCommon: ; 0x022C5D5C
	stmdb sp!, {r3, lr}
	ldr r2, _022C5D9C ; =ov00_02325020
	mov ip, #0
	ldr r3, [r2, #8]
	mov r1, r0
	strb ip, [r3, #0x50d]
	ldr r0, [r2, #0xc]
	add r0, r0, #0x1300
	strh ip, [r0, #0x16]
	ldr r0, [r2, #8]
	ldr r2, [r0, #0x51c]
	cmp r2, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #0x11
	blx r2
	ldmia sp!, {r3, pc}
	.align 2, 0
_022C5D9C: .word ov00_02325020
	arm_func_end MBi_EndCommon

	arm_func_start MBi_ParentCallback
MBi_ParentCallback: ; 0x022C5DA0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x1c
	mov r4, r0
	ldrh r1, [r4]
	cmp r1, #0x19
	bgt _022C5E08
	bge _022C5EE4
	cmp r1, #0xf
	addls pc, pc, r1, lsl #2
	b _022C65C8
_022C5DC8: ; jump table
	b _022C5E24 ; case 0
	b _022C6398 ; case 1
	b _022C6488 ; case 2
	b _022C65C8 ; case 3
	b _022C65C8 ; case 4
	b _022C65C8 ; case 5
	b _022C65C8 ; case 6
	b _022C5EAC ; case 7
	b _022C5F80 ; case 8
	b _022C65C8 ; case 9
	b _022C65C8 ; case 10
	b _022C65C8 ; case 11
	b _022C65C8 ; case 12
	b _022C64D0 ; case 13
	b _022C61D4 ; case 14
	b _022C6274 ; case 15
_022C5E08:
	cmp r1, #0x1d
	bgt _022C5E18
	beq _022C5E5C
	b _022C65C8
_022C5E18:
	cmp r1, #0x80
	beq _022C6508
	b _022C65C8
_022C5E24:
	ldrh r0, [r4, #2]
	cmp r0, #0
	beq _022C5E50
	ldr r0, _022C65E8 ; =ov00_02325020
	mov r1, r4
	ldr r2, [r0, #8]
	mov r0, #0x100
	ldr r2, [r2, #0x51c]
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C5E50:
	bl MBi_OnInitializeDone
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C5E5C:
	ldrh r0, [r4, #2]
	cmp r0, #0
	beq _022C5E88
	ldr r0, _022C65E8 ; =ov00_02325020
	mov r1, r4
	ldr r2, [r0, #8]
	mov r0, #0x100
	ldr r2, [r2, #0x51c]
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C5E88:
	ldr r1, _022C65E8 ; =ov00_02325020
	ldr r0, _022C65EC ; =MBi_ParentCallback
	ldr r1, [r1, #8]
	bl WM_SetParentParameter
	mov r1, r0
	mov r0, #7
	bl MBi_CheckWmErrcode
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C5EAC:
	ldr r0, _022C65E8 ; =ov00_02325020
	mov r1, r4
	ldr r2, [r0, #8]
	mov r0, #0x15
	ldr r2, [r2, #0x51c]
	blx r2
	ldr r0, _022C65EC ; =MBi_ParentCallback
	mov r1, #1
	bl WM_SetBeaconIndication
	mov r1, r0
	mov r0, #0x19
	bl MBi_CheckWmErrcode
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C5EE4:
	ldr r2, _022C65E8 ; =ov00_02325020
	ldr ip, [r2, #8]
	add r1, ip, #0x500
	ldrh r3, [r1, #0x26]
	cmp r3, #0
	bne _022C5F44
	ldrh r0, [r4, #2]
	cmp r0, #0
	beq _022C5F20
	ldr r2, [ip, #0x51c]
	mov r1, r4
	mov r0, #0x100
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C5F20:
	ldr r1, _022C65F0 ; =ov00_02318820
	ldr r0, _022C65EC ; =MBi_ParentCallback
	ldr r1, [r1, #0xc]
	bl WMi_StartParentEx
	mov r1, r0
	mov r0, #8
	bl MBi_CheckWmErrcode
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C5F44:
	ldrh r3, [r4, #2]
	cmp r3, #0
	beq _022C5F74
	mov r0, #0
	strh r0, [r1, #0x26]
	ldr r0, [r2, #8]
	mov r1, r4
	ldr r2, [r0, #0x51c]
	mov r0, #0x100
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C5F74:
	bl MBi_EndCommon
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C5F80:
	ldrh r0, [r4, #2]
	cmp r0, #0
	beq _022C5FAC
	ldr r0, _022C65E8 ; =ov00_02325020
	mov r1, r4
	ldr r2, [r0, #8]
	mov r0, #0x100
	ldr r2, [r2, #0x51c]
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C5FAC:
	ldrh r0, [r4, #8]
	cmp r0, #7
	bgt _022C5FDC
	bge _022C6024
	cmp r0, #2
	bgt _022C61B4
	cmp r0, #0
	blt _022C61B4
	beq _022C5FFC
	cmp r0, #2
	beq _022C6180
	b _022C61B4
_022C5FDC:
	cmp r0, #9
	bgt _022C5FEC
	beq _022C6144
	b _022C61B4
_022C5FEC:
	cmp r0, #0x1a
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r3, r4, pc}
	b _022C61B4
_022C5FFC:
	ldr r1, _022C65E8 ; =ov00_02325020
	mov r2, #0
	ldr r0, [r1, #8]
	add sp, sp, #0x1c
	add r0, r0, #0x500
	strh r2, [r0, #0x2a]
	ldr r0, [r1, #8]
	add r0, r0, #0x500
	strh r2, [r0, #0x28]
	ldmia sp!, {r3, r4, pc}
_022C6024:
	ldr r2, _022C65E8 ; =ov00_02325020
	ldr r0, [r2, #8]
	add r0, r0, #0x500
	ldrh r1, [r0, #0x26]
	cmp r1, #1
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r3, r4, pc}
	ldrh lr, [r0, #0x2a]
	ldrh r3, [r4, #0x10]
	mov ip, #1
	mov r1, r4
	orr r3, lr, ip, lsl r3
	strh r3, [r0, #0x2a]
	ldr r2, [r2, #8]
	mov r0, #0
	ldr r2, [r2, #0x51c]
	blx r2
	ldr r1, _022C65E8 ; =ov00_02325020
	ldr r0, [r1, #8]
	add r0, r0, #0x500
	ldrh r0, [r0, #0x28]
	cmp r0, #0
	bne _022C6114
	ldr r0, [r1, #0xc]
	add r0, r0, #0x1000
	ldr r2, [r0, #0x31c]
	cmp r2, #0
	bne _022C6114
	mov r2, #1
	str r2, [r0, #0x31c]
	ldr r0, [r1, #8]
	ldr r1, _022C65E8 ; =ov00_02325020
	add r0, r0, #0x500
	ldrh r0, [r0, #0x2c]
	ldr ip, [r1, #8]
	mov r1, #1
	cmp r0, #0
	movne r2, #0
	mov r0, r2, lsl #0x10
	mov r3, r0, lsr #0x10
	add r0, ip, #0x500
	ldrh r4, [r0, #0x18]
	mov r2, #0
	str r4, [sp]
	str r3, [sp, #4]
	str r2, [sp, #8]
	str r2, [sp, #0xc]
	str r2, [sp, #0x10]
	str r1, [sp, #0x14]
	str r1, [sp, #0x18]
	ldrh r2, [r0, #0x1a]
	ldr r1, [ip, #0x504]
	ldr r0, _022C65EC ; =MBi_ParentCallback
	add r3, ip, #0x40
	bl WM_StartMPEx
	mov r1, r0
	mov r0, #0xe
	bl MBi_CheckWmErrcode
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C6114:
	bl MBi_IsSendEnabled
	cmp r0, #0
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r3, r4, pc}
	ldr r1, _022C65E8 ; =ov00_02325020
	mov r0, #0x19
	ldr r2, [r1, #8]
	mov r1, #0
	ldr r2, [r2, #0x51c]
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C6144:
	ldr r2, _022C65E8 ; =ov00_02325020
	ldrh r3, [r4, #0x10]
	ldr r1, [r2, #8]
	mov r0, #1
	add r1, r1, #0x500
	ldrh ip, [r1, #0x2a]
	mvn r3, r0, lsl r3
	and r3, ip, r3
	strh r3, [r1, #0x2a]
	ldr r2, [r2, #8]
	mov r1, r4
	ldr r2, [r2, #0x51c]
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C6180:
	ldr r0, _022C65E8 ; =ov00_02325020
	ldr r1, [r0, #8]
	add r0, r1, #0x500
	ldrh r0, [r0, #0x26]
	cmp r0, #1
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r3, r4, pc}
	ldr r2, [r1, #0x51c]
	mov r1, r4
	mov r0, #0x1c
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C61B4:
	ldr r0, _022C65E8 ; =ov00_02325020
	mov r1, r4
	ldr r2, [r0, #8]
	mov r0, #0x100
	ldr r2, [r2, #0x51c]
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C61D4:
	ldr r2, _022C65E8 ; =ov00_02325020
	mov r1, #0
	ldr r0, [r2, #0xc]
	add r0, r0, #0x1000
	str r1, [r0, #0x31c]
	ldrh r0, [r4, #4]
	cmp r0, #0xa
	beq _022C6200
	cmp r0, #0xb
	beq _022C623C
	b _022C6258
_022C6200:
	ldr r0, [r2, #8]
	mov r3, #1
	add r0, r0, #0x500
	strh r3, [r0, #0x28]
	ldr r2, [r2, #8]
	add r0, r2, #0x500
	ldrh r0, [r0, #0x26]
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, pc}
	ldr r2, [r2, #0x51c]
	mov r0, #0x19
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C623C:
	ldr r0, [r2, #8]
	ldr r1, [r4, #8]
	ldr r2, [r0, #0x51c]
	mov r0, #3
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C6258:
	ldr r0, [r2, #8]
	mov r1, r4
	ldr r2, [r0, #0x51c]
	mov r0, #0x100
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C6274:
	ldr r0, _022C65E8 ; =ov00_02325020
	ldr r3, [r0, #0xc]
	add r0, r3, #0x7000
	ldr r0, [r0, #0x4c8]
	cmp r0, #0
	beq _022C62D0
	mov r2, #0
	mov r1, r2
_022C6294:
	add r0, r3, r1, lsl #2
	add r0, r0, #0x1000
	ldr r0, [r0, #0x4e8]
	cmp r0, #0
	beq _022C62B4
	add r2, r2, #1
	cmp r2, #2
	bhs _022C62C0
_022C62B4:
	add r1, r1, #1
	cmp r1, #0xf
	blo _022C6294
_022C62C0:
	cmp r2, #1
	bne _022C62D0
	ldr r0, _022C65F4 ; =0x000032C8
	bl OS_SpinWait
_022C62D0:
	ldr r0, _022C65E8 ; =ov00_02325020
	mov r2, #0
	ldr r1, [r0, #8]
	strb r2, [r1, #0x50c]
	ldrh r1, [r4, #2]
	cmp r1, #0
	bne _022C6334
	ldr r0, [r0, #8]
	mov r1, r4
	ldr r2, [r0, #0x51c]
	mov r0, #2
	blx r2
	ldr r0, _022C65E8 ; =ov00_02325020
	ldr r1, [r0, #8]
	add r0, r1, #0x500
	ldrh r0, [r0, #0x26]
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, pc}
	ldr r2, [r1, #0x51c]
	mov r0, #0x19
	mov r1, #0
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C6334:
	cmp r1, #0xa
	ldr r0, [r0, #8]
	mov r1, r4
	bne _022C6358
	ldr r2, [r0, #0x51c]
	mov r0, #0x2a
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C6358:
	ldr r2, [r0, #0x51c]
	mov r0, #0x13
	blx r2
	ldr r0, _022C65E8 ; =ov00_02325020
	ldr r1, [r0, #8]
	add r0, r1, #0x500
	ldrh r0, [r0, #0x26]
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, pc}
	ldr r2, [r1, #0x51c]
	mov r0, #0x19
	mov r1, #0
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C6398:
	ldr r1, _022C65E8 ; =ov00_02325020
	ldr r0, [r1, #0xc]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x320]
	cmp r0, #0
	bne _022C6414
	ldrh r0, [r4, #2]
	mov r2, #0
	cmp r0, #0
	ldr r0, [r1, #8]
	add r0, r0, #0x500
	beq _022C63E8
	strh r2, [r0, #0x26]
	ldr r0, [r1, #8]
	mov r1, r4
	ldr r2, [r0, #0x51c]
	mov r0, #0x100
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C63E8:
	strh r2, [r0, #0x2a]
	ldr r1, [r1, #8]
	ldr r0, _022C65EC ; =MBi_ParentCallback
	add r1, r1, #0x500
	strh r2, [r1, #0x28]
	bl WM_End
	mov r1, r0
	mov r0, #2
	bl MBi_CheckWmErrcode
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C6414:
	mov r1, #0
	mov r2, r1
	mov r0, #1
	bl WM_SetPortCallback
	mov r0, #0
	bl WM_SetIndCallback
	ldrh r0, [r4, #2]
	cmp r0, #0
	beq _022C6468
	ldr r2, _022C65E8 ; =ov00_02325020
	mov r3, #0
	ldr r0, [r2, #8]
	mov r1, r4
	add r0, r0, #0x500
	strh r3, [r0, #0x26]
	ldr r2, [r2, #8]
	mov r0, #0x100
	ldr r2, [r2, #0x51c]
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C6468:
	ldr r0, _022C65EC ; =MBi_ParentCallback
	mov r1, #0
	bl WM_SetBeaconIndication
	mov r1, r0
	mov r0, #0x19
	bl MBi_CheckWmErrcode
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C6488:
	ldrh r1, [r4, #2]
	cmp r1, #0
	beq _022C64C4
	ldr r2, _022C65E8 ; =ov00_02325020
	mov r3, #0
	ldr r0, [r2, #8]
	mov r1, r4
	add r0, r0, #0x500
	strh r3, [r0, #0x26]
	ldr r2, [r2, #8]
	mov r0, #0x100
	ldr r2, [r2, #0x51c]
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C64C4:
	bl MBi_EndCommon
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C64D0:
	ldrh r0, [r4, #2]
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, pc}
	ldr r0, _022C65E8 ; =ov00_02325020
	ldrh r1, [r4, #0xa]
	ldr r0, [r0, #8]
	add sp, sp, #0x1c
	add r0, r0, #0x500
	ldrh r2, [r0, #0x2a]
	mvn r1, r1
	and r1, r2, r1
	strh r1, [r0, #0x2a]
	ldmia sp!, {r3, r4, pc}
_022C6508:
	ldrh r0, [r4, #4]
	sub r0, r0, #0x10
	cmp r0, #7
	addls pc, pc, r0, lsl #2
	b _022C65E0
_022C651C: ; jump table
	b _022C653C ; case 0
	b _022C655C ; case 1
	b _022C657C ; case 2
	b _022C659C ; case 3
	b _022C65E0 ; case 4
	b _022C65E0 ; case 5
	b _022C65BC ; case 6
	b _022C65E0 ; case 7
_022C653C:
	ldr r0, _022C65E8 ; =ov00_02325020
	mov r1, r4
	ldr r2, [r0, #8]
	mov r0, #0x1d
	ldr r2, [r2, #0x51c]
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C655C:
	ldr r0, _022C65E8 ; =ov00_02325020
	mov r1, r4
	ldr r2, [r0, #8]
	mov r0, #0x1f
	ldr r2, [r2, #0x51c]
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C657C:
	ldr r0, _022C65E8 ; =ov00_02325020
	mov r1, r4
	ldr r2, [r0, #8]
	mov r0, #0x20
	ldr r2, [r2, #0x51c]
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C659C:
	ldr r0, _022C65E8 ; =ov00_02325020
	mov r1, r4
	ldr r2, [r0, #8]
	mov r0, #0x21
	ldr r2, [r2, #0x51c]
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C65BC:
	bl OS_Terminate
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
_022C65C8:
	ldr r0, _022C65E8 ; =ov00_02325020
	mov r1, r4
	ldr r2, [r0, #8]
	mov r0, #0x100
	ldr r2, [r2, #0x51c]
	blx r2
_022C65E0:
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022C65E8: .word ov00_02325020
_022C65EC: .word MBi_ParentCallback
_022C65F0: .word ov00_02318820
_022C65F4: .word 0x000032C8
	arm_func_end MBi_ParentCallback

	arm_func_start MBi_ChildPortCallback
MBi_ChildPortCallback: ; 0x022C65F8
	stmdb sp!, {r3, lr}
	mov r1, r0
	ldrh r0, [r1, #2]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldrh r0, [r1, #4]
	cmp r0, #0x15
	bgt _022C6634
	bge _022C664C
	cmp r0, #9
	ldmgtia sp!, {r3, pc}
	cmp r0, #7
	ldmltia sp!, {r3, pc}
	cmpne r0, #9
	ldmia sp!, {r3, pc}
_022C6634:
	cmp r0, #0x1a
	ldmgtia sp!, {r3, pc}
	cmp r0, #0x19
	ldmltia sp!, {r3, pc}
	cmpne r0, #0x1a
	ldmia sp!, {r3, pc}
_022C664C:
	ldr r2, _022C6664 ; =ov00_02325020
	mov r0, #9
	ldr r2, [r2, #8]
	ldr r2, [r2, #0x51c]
	blx r2
	ldmia sp!, {r3, pc}
	.align 2, 0
_022C6664: .word ov00_02325020
	arm_func_end MBi_ChildPortCallback

	arm_func_start MBi_ChildCallback
MBi_ChildCallback: ; 0x022C6668
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x1c
	mov r6, r0
	ldrh r2, [r6]
	ldr r1, _022C6E80 ; =ov00_02325020
	cmp r2, #0x1d
	ldr r4, [r1, #8]
	bgt _022C66F4
	cmp r2, #0x1d
	bge _022C6760
	cmp r2, #0x15
	addls pc, pc, r2, lsl #2
	b _022C6E68
_022C669C: ; jump table
	b _022C6700 ; case 0
	b _022C6D80 ; case 1
	b _022C6DE0 ; case 2
	b _022C6E68 ; case 3
	b _022C6E68 ; case 4
	b _022C6E68 ; case 5
	b _022C6E68 ; case 6
	b _022C6E68 ; case 7
	b _022C6E68 ; case 8
	b _022C6E68 ; case 9
	b _022C67FC ; case 10
	b _022C6AC4 ; case 11
	b _022C6B14 ; case 12
	b _022C6E68 ; case 13
	b _022C6C8C ; case 14
	b _022C6D00 ; case 15
	b _022C6E68 ; case 16
	b _022C6E68 ; case 17
	b _022C6E68 ; case 18
	b _022C6E68 ; case 19
	b _022C6E68 ; case 20
	b _022C6E1C ; case 21
_022C66F4:
	cmp r2, #0x80
	beq _022C6E44
	b _022C6E68
_022C6700:
	ldrh r0, [r6, #2]
	ldr r2, [r4, #0x51c]
	mov r1, r6
	cmp r0, #0
	beq _022C6724
	mov r0, #0x100
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6724:
	mov r0, #0x15
	blx r2
	ldr r3, _022C6E84 ; =ov00_02318820
	ldr r0, _022C6E88 ; =MBi_ChildCallback
	ldrh r1, [r3, #4]
	str r1, [sp]
	ldrh r1, [r3, #6]
	ldrh r2, [r3, #2]
	ldrh r3, [r3]
	bl WM_SetLifeTime
	mov r1, r0
	mov r0, #0x1d
	bl MBi_CheckWmErrcode
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6760:
	ldrh r0, [r6, #2]
	cmp r0, #0
	beq _022C6784
	ldr r2, [r4, #0x51c]
	mov r1, r6
	mov r0, #0x100
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6784:
	add r0, r4, #0x440
	str r0, [r1, #0x20]
	ldrh r0, [r1, #0x24]
	mov r2, #1
	cmp r0, #0
	moveq r0, #1
	streqh r0, [r1, #0x24]
	ldr r0, _022C6E80 ; =ov00_02325020
	ldrh r1, [r0, #0x26]
	cmp r1, #0
	moveq r1, #0xc8
	streqh r1, [r0, #0x26]
	ldr r0, _022C6E80 ; =ov00_02325020
	mov r1, #0xff
	strb r1, [r0, #0x28]
	strb r1, [r0, #0x29]
	strb r1, [r0, #0x2a]
	strb r1, [r0, #0x2b]
	strb r1, [r0, #0x2c]
	strb r1, [r0, #0x2d]
	str r2, [r4, #0x5e4]
	ldr r0, _022C6E88 ; =MBi_ChildCallback
	ldr r1, _022C6E8C ; =ov00_02325040
	str r2, [r4, #0x5e8]
	bl WM_StartScan
	mov r1, r0
	mov r0, #0xa
	bl MBi_CheckWmErrcode
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C67FC:
	ldrh r0, [r6, #2]
	cmp r0, #0
	beq _022C6820
	ldr r2, [r4, #0x51c]
	mov r1, r6
	mov r0, #0x100
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6820:
	ldrh r0, [r6, #8]
	cmp r0, #3
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #4
	beq _022C6A4C
	cmp r0, #5
	bne _022C6AAC
	add ip, r4, #0x600
	mov r5, #0
	add r0, r4, #0x500
	mov fp, #0x180
	b _022C697C
_022C6854:
	mla r2, r5, fp, ip
	ldrb r3, [r6, #0xa]
	ldrb r1, [r2, #0xca]
	mov lr, #0
	mov sl, lr
	cmp r3, r1
	ldreqb r1, [r2, #0xcb]
	ldreqb r2, [r6, #0xb]
	mov r7, lr
	mov r8, lr
	cmpeq r2, r1
	moveq sl, #1
	mov sb, lr
	cmp sl, #0
	beq _022C68A8
	mov r2, #0x180
	mla r2, r5, r2, ip
	ldrb r1, [r6, #0xc]
	ldrb r2, [r2, #0xcc]
	cmp r1, r2
	moveq sb, #1
_022C68A8:
	cmp sb, #0
	beq _022C68C8
	mov r1, #0x180
	mla r1, r5, r1, ip
	ldrb r2, [r6, #0xd]
	ldrb r1, [r1, #0xcd]
	cmp r2, r1
	moveq r8, #1
_022C68C8:
	cmp r8, #0
	beq _022C68E8
	mov r1, #0x180
	mla r1, r5, r1, ip
	ldrb r2, [r6, #0xe]
	ldrb r1, [r1, #0xce]
	cmp r2, r1
	moveq r7, #1
_022C68E8:
	cmp r7, #0
	beq _022C6908
	mov r1, #0x180
	mla r1, r5, r1, ip
	ldrb r2, [r6, #0xf]
	ldrb r1, [r1, #0xcf]
	cmp r2, r1
	moveq lr, #1
_022C6908:
	cmp lr, #0
	beq _022C6978
	mov r0, #0x180
	mla r0, r5, r0, ip
	ldrh r1, [r6, #0x36]
	add sb, r6, #0x38
	add r8, r0, #0xf8
	strh r1, [r0, #0xf6]
	mov r7, #8
_022C692C:
	ldmia sb!, {r0, r1, r2, r3}
	stmia r8!, {r0, r1, r2, r3}
	subs r7, r7, #1
	bne _022C692C
	add r1, r4, #0x600
	mov r0, #0x180
	mla r0, r5, r0, r1
	mov r1, #0xc0
	bl DC_InvalidateRange
	ldr r1, _022C6E80 ; =ov00_02325020
	add r2, r4, #0x600
	mov r0, #0x180
	mla r2, r5, r0, r2
	ldrh r0, [r1]
	add r1, r4, #0x440
	mov r3, #0xc0
	bl MI_DmaCopy16
	str r5, [r4, #0x5ec]
	b _022C69EC
_022C6978:
	add r5, r5, #1
_022C697C:
	ldrh r1, [r0, #0xe0]
	cmp r5, r1
	blt _022C6854
	cmp r5, #0x10
	bge _022C69EC
	mov r0, #0x180
	mla r1, r5, r0, ip
	mov r0, r6
	add r7, r5, #1
	add r3, r4, #0x500
	add r1, r1, #0xc0
	mov r2, #0xb8
	strh r7, [r3, #0xe0]
	bl MIi_CpuCopy16
	add r1, r4, #0x600
	mov r0, #0x180
	mla r0, r5, r0, r1
	mov r1, #0xc0
	bl DC_InvalidateRange
	ldr r1, _022C6E80 ; =ov00_02325020
	add r2, r4, #0x600
	mov r0, #0x180
	mla r2, r5, r0, r2
	ldrh r0, [r1]
	add r1, r4, #0x440
	mov r3, #0xc0
	bl MI_DmaCopy16
	str r5, [r4, #0x5ec]
_022C69EC:
	ldr r2, [r4, #0x51c]
	mov r1, r6
	mov r0, #4
	blx r2
	ldr r0, [r4, #0x5e4]
	cmp r0, #0
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x5e8]
	cmp r0, #0
	beq _022C6A2C
	ldr r0, _022C6E8C ; =ov00_02325040
	bl changeScanChannel
	cmp r0, #0
	bne _022C6A2C
	bl MBi_CommEnd
_022C6A2C:
	ldr r0, _022C6E88 ; =MBi_ChildCallback
	ldr r1, _022C6E8C ; =ov00_02325040
	bl WM_StartScan
	mov r1, r0
	mov r0, #0xa
	bl MBi_CheckWmErrcode
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6A4C:
	ldr r2, [r4, #0x51c]
	mov r1, r6
	mov r0, #5
	blx r2
	ldr r0, [r4, #0x5e4]
	cmp r0, #0
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x5e8]
	cmp r0, #0
	beq _022C6A8C
	ldr r0, _022C6E8C ; =ov00_02325040
	bl changeScanChannel
	cmp r0, #0
	bne _022C6A8C
	bl MBi_CommEnd
_022C6A8C:
	ldr r0, _022C6E88 ; =MBi_ChildCallback
	ldr r1, _022C6E8C ; =ov00_02325040
	bl WM_StartScan
	mov r1, r0
	mov r0, #0xa
	bl MBi_CheckWmErrcode
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6AAC:
	ldr r2, [r4, #0x51c]
	mov r1, r6
	mov r0, #0x100
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6AC4:
	ldrh r0, [r6, #2]
	cmp r0, #0
	beq _022C6AE8
	ldr r2, [r4, #0x51c]
	mov r1, r6
	mov r0, #0x100
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6AE8:
	ldr r1, [r4, #0x520]
	mov r2, #0
	ldr r0, _022C6E88 ; =MBi_ChildCallback
	mov r3, #1
	str r2, [sp]
	bl WM_StartConnectEx
	mov r1, r0
	mov r0, #0xc
	bl MBi_CheckWmErrcode
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6B14:
	ldrh r0, [r6, #2]
	cmp r0, #0
	beq _022C6B44
	add r0, r4, #0x500
	mov r1, #0
	strh r1, [r0, #0xe0]
	ldr r2, [r4, #0x51c]
	mov r1, r6
	mov r0, #0xb
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6B44:
	ldrh r0, [r6, #8]
	cmp r0, #9
	bgt _022C6B70
	cmp r0, #6
	blt _022C6C74
	beq _022C6B80
	cmp r0, #7
	beq _022C6B9C
	cmp r0, #9
	beq _022C6C4C
	b _022C6C74
_022C6B70:
	cmp r0, #0x1a
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	b _022C6C74
_022C6B80:
	add r0, r4, #0x500
	mov r1, #0
	strh r1, [r0, #0x2a]
	mov r1, #1
	strh r1, [r0, #0x28]
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6B9C:
	ldrh r2, [r6, #0xa]
	add r0, r4, #0x500
	mov r1, r6
	strh r2, [r0, #0xe2]
	ldr r2, [r4, #0x51c]
	mov r0, #6
	blx r2
	ldr r1, _022C6E90 ; =MBi_ChildPortCallback
	add r3, r4, #0x500
	mov r0, #1
	mov r2, #0
	strh r0, [r3, #0x2a]
	bl WM_SetPortCallback
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, r4, #0x500
	ldrh r0, [r0, #0x2c]
	add r1, r4, #0x500
	ldrh r2, [r1, #0x18]
	cmp r0, #0
	movne r0, #0
	moveq r0, #1
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	str r2, [sp]
	str r0, [sp, #4]
	mov r0, #0
	str r0, [sp, #8]
	str r0, [sp, #0xc]
	str r0, [sp, #0x10]
	mov r0, #1
	str r0, [sp, #0x14]
	str r0, [sp, #0x18]
	ldrh r2, [r1, #0x1a]
	ldr r1, [r4, #0x504]
	ldr r0, _022C6E88 ; =MBi_ChildCallback
	add r3, r4, #0x40
	bl WM_StartMPEx
	mov r1, r0
	mov r0, #0xe
	bl MBi_CheckWmErrcode
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6C4C:
	ldr r2, [r4, #0x51c]
	mov r1, r6
	mov r0, #0xa
	blx r2
	add r0, r4, #0x500
	mov r1, #0
	strh r1, [r0, #0x2a]
	strh r1, [r0, #0x28]
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6C74:
	ldr r2, [r4, #0x51c]
	mov r1, r6
	mov r0, #0x100
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6C8C:
	ldrh r0, [r6, #4]
	cmp r0, #0xa
	beq _022C6CB4
	cmp r0, #0xc
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #0xd
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	b _022C6CE8
_022C6CB4:
	add r0, r4, #0x500
	mov r1, #1
	strh r1, [r0, #0x28]
	bl MBi_IsSendEnabled
	cmp r0, #0
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x51c]
	mov r0, #0x19
	mov r1, #0
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6CE8:
	ldr r2, [r4, #0x51c]
	mov r1, r6
	mov r0, #0x100
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6D00:
	mov r0, #0
	strb r0, [r4, #0x50c]
	ldrh r0, [r6, #2]
	cmp r0, #0
	bne _022C6D28
	ldr r2, [r4, #0x51c]
	mov r1, r6
	mov r0, #8
	blx r2
	b _022C6D4C
_022C6D28:
	cmp r0, #9
	ldr r2, [r4, #0x51c]
	mov r1, r6
	bne _022C6D44
	mov r0, #0x29
	blx r2
	b _022C6D4C
_022C6D44:
	mov r0, #0x12
	blx r2
_022C6D4C:
	ldr r0, _022C6E80 ; =ov00_02325020
	ldr r0, [r0, #8]
	add r0, r0, #0x500
	ldrh r0, [r0, #0x26]
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x51c]
	mov r0, #0x19
	mov r1, #0
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6D80:
	ldrh r0, [r6, #2]
	cmp r0, #0
	add r0, r4, #0x500
	beq _022C6DB0
	mov r1, #0
	strh r1, [r0, #0x26]
	ldr r2, [r4, #0x51c]
	mov r1, r6
	mov r0, #0x100
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6DB0:
	mov r2, #0
	strh r2, [r0, #0x2a]
	ldr r1, [r1, #8]
	ldr r0, _022C6E88 ; =MBi_ChildCallback
	add r1, r1, #0x500
	strh r2, [r1, #0x28]
	bl WM_End
	mov r1, r0
	mov r0, #2
	bl MBi_CheckWmErrcode
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6DE0:
	ldrh r1, [r6, #2]
	cmp r1, #0
	beq _022C6E10
	add r0, r4, #0x500
	mov r1, #0
	strh r1, [r0, #0x26]
	ldr r2, [r4, #0x51c]
	mov r1, r6
	mov r0, #0x100
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6E10:
	bl MBi_EndCommon
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6E1C:
	bl MBi_IsSendEnabled
	cmp r0, #0
	addeq sp, sp, #0x1c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x51c]
	mov r0, #0x19
	mov r1, #0
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6E44:
	ldrh r0, [r6, #4]
	cmp r0, #0x16
	beq _022C6E5C
	add sp, sp, #0x1c
	cmp r0, #0x17
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6E5C:
	bl OS_Terminate
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022C6E68:
	ldr r2, [r4, #0x51c]
	mov r1, r6
	mov r0, #0x100
	blx r2
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022C6E80: .word ov00_02325020
_022C6E84: .word ov00_02318820
_022C6E88: .word MBi_ChildCallback
_022C6E8C: .word ov00_02325040
_022C6E90: .word MBi_ChildPortCallback
	arm_func_end MBi_ChildCallback

	arm_func_start MBi_GetBeaconPeriodDispersion
MBi_GetBeaconPeriodDispersion: ; 0x022C6E94
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	add r0, sp, #0
	bl OS_GetMacAddress
	mov r1, #0
	add r2, sp, #0
	mov r3, r1
_022C6EB0:
	ldrb r0, [r2], #1
	add r1, r1, #1
	cmp r1, #6
	add r3, r3, r0
	blt _022C6EB0
	ldr r1, _022C6EF4 ; =0x027FFC3C
	ldr r0, _022C6EF8 ; =0xCCCCCCCD
	ldr r1, [r1]
	mov r2, #0x14
	add r1, r3, r1
	rsb r3, r1, r1, lsl #3
	umull r1, r0, r3, r0
	mov r0, r0, lsr #4
	umull r0, r1, r2, r0
	sub r0, r3, r0
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022C6EF4: .word 0x027FFC3C
_022C6EF8: .word 0xCCCCCCCD
	arm_func_end MBi_GetBeaconPeriodDispersion

	arm_func_start MB_Init
MB_Init: ; 0x022C6EFC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r4, _022C70D4 ; =ov00_02325020
	mov sb, r1
	ldr r1, [r4, #0xc]
	mov r8, r2
	cmp r1, #0
	addne r1, r1, #0x1300
	ldrneh r1, [r1, #0x16]
	mov r7, r3
	cmpne r1, #0
	movne r0, #2
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r0, r0, #0x1f
	bic r4, r0, #0x1f
	add r0, r4, #0x1f
	add r0, r0, #0x1e00
	cmp r7, #0x10000
	bic r5, r0, #0x1f
	bne _022C6F50
	bl WM_GetNextTgid
	mov r7, r0
_022C6F50:
	bl OS_DisableInterrupts
	ldr r3, _022C70D8 ; =0x0000FFFF
	ldr r1, _022C70DC ; =ov00_02318820
	mov r2, #5
	strh r3, [r1, #6]
	strh r2, [r1]
	mov r2, #0x28
	strh r2, [r1, #2]
	mov r6, r0
	strh r2, [r1, #4]
	mov r2, #1
	ldr r0, [sp, #0x20]
	ldr r3, _022C70D4 ; =ov00_02325020
	str r2, [r1, #0xc]
	strh r0, [r3]
	str r4, [r3, #8]
	mov r1, r4
	mov r0, #0
	mov r2, #0x1e00
	str r5, [r3, #0xc]
	bl MIi_CpuClear32
	mov r1, r5
	mov r0, #0
	mov r2, #0x1340
	bl MIi_CpuClear16
	ldrb r0, [sb, #1]
	add r2, r4, #0x530
	mov r1, #0
	cmp r0, #0
	ble _022C6FE4
_022C6FC8:
	add r0, sb, r1, lsl #1
	ldrh r0, [r0, #2]
	add r1, r1, #1
	strh r0, [r2], #2
	ldrb r0, [sb, #1]
	cmp r1, r0
	blt _022C6FC8
_022C6FE4:
	add r0, r4, #0x138
	add r3, r0, #0x400
	ldr r0, _022C70DC ; =ov00_02318820
	mov ip, #0
	ldr r1, [r0, #8]
_022C6FF8:
	ldrh r2, [r1]
	cmp r2, #0
	beq _022C701C
	add r1, r1, #2
	add ip, ip, #1
	str r1, [r0, #8]
	cmp ip, #0x10
	strh r2, [r3], #2
	blt _022C6FF8
_022C701C:
	mov r0, sb
	add r1, r5, #0x1300
	mov r2, #0x16
	bl MI_CpuCopy8
	ldrb r0, [sb, #1]
	cmp r0, #0xa
	bhs _022C7048
	add r0, r5, r0, lsl #1
	add r0, r0, #0x1300
	mov r1, #0
	strh r1, [r0, #2]
_022C7048:
	add r0, r4, #0x500
	mov r1, #0x100
	strh r1, [r0]
	mov r1, #8
	strh r1, [r0, #2]
	mov r2, #0
	strh r2, [r0, #0x18]
	strh r2, [r0, #0x1a]
	mov r1, #1
	strh r1, [r0, #0x2c]
	add r0, r5, #0x400
	str r0, [r4, #0x504]
	strh r2, [r4, #0xe]
	strh r2, [r4, #0x12]
	strh r1, [r4, #0x16]
	strh r2, [r4, #0x14]
	str r8, [r4, #8]
	strh r7, [r4, #0xc]
	bl MBi_GetBeaconPeriodDispersion
	add r0, r0, #0xc8
	strh r0, [r4, #0x18]
	mov r0, #0xf
	strh r0, [r4, #0x10]
	mov r3, #0
	strb r3, [r4, #0x50c]
	strb r3, [r4, #0x50d]
	add r1, r5, #0x1300
	mov r2, #1
	mov r0, r6
	strh r2, [r1, #0x16]
	add r1, r5, #0x1000
	str r3, [r1, #0x31c]
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022C70D4: .word ov00_02325020
_022C70D8: .word 0x0000FFFF
_022C70DC: .word ov00_02318820
	arm_func_end MB_Init

	arm_func_start MBi_IsCommSizeValid
MBi_IsCommSizeValid: ; 0x022C70E0
	ldr r3, _022C7148 ; =0x000001FE
	cmp r0, r3
	bhi _022C70F4
	cmp r0, #0xe4
	bhs _022C70FC
_022C70F4:
	mov r0, #0
	bx lr
_022C70FC:
	cmp r1, #0x10
	bhi _022C710C
	cmp r1, #8
	bhs _022C7114
_022C710C:
	mov r0, #0
	bx lr
_022C7114:
	add r0, r0, #0x26
	mov r0, r0, lsl #2
	add r1, r1, #0x20
	add r0, r0, #0x4a
	mov r1, r1, lsl #2
	add r3, r0, #0x100
	add r0, r1, #0x70
	mla r1, r2, r0, r3
	ldr r0, _022C714C ; =0x000015E0
	cmp r1, r0
	movlt r0, #1
	movge r0, #0
	bx lr
	.align 2, 0
_022C7148: .word 0x000001FE
_022C714C: .word 0x000015E0
	arm_func_end MBi_IsCommSizeValid

	arm_func_start MB_SetParentCommParam
MB_SetParentCommParam: ; 0x022C7150
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	mov r4, r1
	bl OS_DisableInterrupts
	ldr r1, _022C71E4 ; =ov00_02325020
	mov r6, r0
	ldr r1, [r1, #8]
	ldrb r1, [r1, #0x50d]
	cmp r1, #0
	beq _022C7184
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022C7184:
	mov r0, r5
	mov r2, r4
	mov r1, #8
	bl MBi_IsCommSizeValid
	cmp r0, #0
	bne _022C71AC
	mov r0, r6
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022C71AC:
	ldr r2, _022C71E4 ; =ov00_02325020
	mov r0, r6
	ldr r1, [r2, #8]
	mov r3, #8
	strh r4, [r1, #0x10]
	ldr r1, [r2, #8]
	add r1, r1, #0x500
	strh r5, [r1]
	ldr r1, [r2, #8]
	add r1, r1, #0x500
	strh r3, [r1, #2]
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022C71E4: .word ov00_02325020
	arm_func_end MB_SetParentCommParam

	arm_func_start MBi_StartCommon
MBi_StartCommon: ; 0x022C71E8
	stmdb sp!, {r4, lr}
	ldr r2, _022C72B8 ; =ov00_02325020
	mov r3, #0
	ldr r1, [r2, #8]
	mov r0, #0xa
	add r1, r1, #0x500
	strh r3, [r1, #0x28]
	ldr r1, [r2, #8]
	add r1, r1, #0x500
	strh r3, [r1, #0x2a]
	ldr r1, [r2, #8]
	add r1, r1, #0x500
	strh r3, [r1, #0x26]
	ldr r1, [r2, #8]
	add r1, r1, #0x500
	strh r3, [r1, #0x48]
	bl MBi_SetMaxScanTime
	ldr r4, _022C72B8 ; =ov00_02325020
	ldr r0, [r4, #0xc]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x320]
	cmp r0, #0
	bne _022C7290
_022C7244:
	ldrh r2, [r4]
	ldmib r4, {r0, r1}
	ldr r1, [r1, #0x508]
	bl WM_Initialize
	cmp r0, #4
	beq _022C7244
	cmp r0, #2
	movne r0, #8
	ldmneia sp!, {r4, pc}
	ldr r0, _022C72B8 ; =ov00_02325020
	ldr r0, [r0, #8]
	ldr r0, [r0, #0x508]
	bl WM_SetIndCallback
	ldr r0, _022C72B8 ; =ov00_02325020
	mov r2, #1
	ldr r1, [r0, #8]
	mov r0, #0
	strb r2, [r1, #0x50d]
	ldmia sp!, {r4, pc}
_022C7290:
	ldr r0, [r4, #8]
	ldr r0, [r0, #0x508]
	bl WM_SetIndCallback
	mov r0, r4
	ldr r0, [r0, #8]
	mov r1, #1
	strb r1, [r0, #0x50d]
	bl MBi_OnInitializeDone
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022C72B8: .word ov00_02325020
	arm_func_end MBi_StartCommon

	arm_func_start MBi_StartParentCore
MBi_StartParentCore: ; 0x022C72BC
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	ldr r3, _022C748C ; =ov00_02325020
	mov r4, r0
	ldr r0, [r3, #8]
	ldr r2, _022C7490 ; =0x000069C0
	strh r5, [r0, #0x32]
	ldr r5, [r3, #0xc]
	mov r0, #0
	add r1, r5, #0x1f
	add r1, r1, #0x7d00
	bic r1, r1, #0x1f
	str r1, [r3, #4]
	add r1, r5, #0x1000
	ldr r6, [r1, #0x4e4]
	add r1, r5, #0x1340
	bl MIi_CpuClear16
	mov r0, r6
	bl MB_CommSetParentStateCallback
	ldr r1, _022C748C ; =ov00_02325020
	ldr r0, [r1, #8]
	ldr r2, [r1, #0xc]
	add r0, r0, #0x500
	ldrh r3, [r0]
	add r0, r2, #0x1000
	sub r2, r3, #6
	str r2, [r0, #0x318]
	ldr r0, [r1, #8]
	add r0, r0, #0x500
	ldrh r0, [r0, #2]
	bl MBi_SetChildMPMaxSize
	ldr r0, _022C748C ; =ov00_02325020
	ldr r0, [r0, #0xc]
	add r0, r0, #0x138
	add r0, r0, #0x1400
	bl MBi_SetParentPieceBuffer
	mov r5, #0
	ldr r2, _022C748C ; =ov00_02325020
	mov r0, r5
	mvn r3, #0
_022C7360:
	ldr r1, [r2, #0xc]
	add r1, r1, r5, lsl #2
	add r1, r1, #0x1000
	str r0, [r1, #0x4e8]
	ldr r1, [r2, #0xc]
	add r1, r1, r5
	add r1, r1, #0x1000
	add r5, r5, #1
	strb r3, [r1, #0x526]
	cmp r5, #0xf
	blt _022C7360
	ldr r3, _022C748C ; =ov00_02325020
	ldr r2, _022C7494 ; =0x00005D40
	ldr r1, [r3, #0xc]
	add r1, r1, #0x1000
	strb r0, [r1, #0x524]
	ldr r1, [r3, #0xc]
	add r1, r1, #0x388
	add r1, r1, #0x1400
	bl MIi_CpuClear16
	ldr r0, _022C748C ; =ov00_02325020
	mov r1, #0
	ldr r0, [r0, #0xc]
	mov r2, #0x1e
	add r0, r0, #0x354
	add r0, r0, #0x1400
	bl MI_CpuFill8
	ldr r1, _022C748C ; =ov00_02325020
	mov r2, #1
	ldr r0, [r1, #8]
	ldr r3, _022C7498 ; =MBi_CommParentCallback
	add r0, r0, #0x500
	strh r2, [r0, #0x24]
	ldr r0, [r1, #8]
	ldr r2, _022C749C ; =MBi_ParentCallback
	str r3, [r0, #0x51c]
	ldr r0, [r1, #8]
	str r2, [r0, #0x508]
	ldr r2, [r1, #8]
	add r0, r2, #0x500
	ldrh r0, [r0]
	strh r0, [r2, #0x34]
	ldr r0, [r1, #8]
	ldrh r2, [r0, #0x34]
	add r0, r0, #0x500
	add r2, r2, #0x23
	bic r2, r2, #0x1f
	strh r2, [r0, #0x18]
	ldr r2, [r1, #8]
	add r0, r2, #0x500
	ldrh r0, [r0, #2]
	strh r0, [r2, #0x36]
	ldr r0, [r1, #8]
	ldrh r1, [r0, #0x36]
	add r0, r0, #0x500
	add r1, r1, #0xe
	rsb r1, r1, r1, lsl #4
	add r1, r1, #0x29
	bic r1, r1, #0x1f
	mov r1, r1, lsl #1
	strh r1, [r0, #0x1a]
	bl MB_InitSendGameInfoStatus
	bl MBi_StartCommon
	mov r5, r0
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #0xf
	mov r1, #1
	bl PXI_IsCallbackReady
	ldr r1, _022C748C ; =ov00_02325020
	ldr r1, [r1, #0xc]
	add r1, r1, #0x7000
	str r0, [r1, #0x4c8]
	mov r0, r5
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022C748C: .word ov00_02325020
_022C7490: .word 0x000069C0
_022C7494: .word 0x00005D40
_022C7498: .word MBi_CommParentCallback
_022C749C: .word MBi_ParentCallback
	arm_func_end MBi_StartParentCore

	arm_func_start MB_StartParentFromIdle
MB_StartParentFromIdle: ; 0x022C74A0
	ldr r1, _022C74BC ; =ov00_02325020
	ldr ip, _022C74C0 ; =MBi_StartParentCore
	ldr r1, [r1, #0xc]
	mov r2, #1
	add r1, r1, #0x1000
	str r2, [r1, #0x320]
	bx ip
	.align 2, 0
_022C74BC: .word ov00_02325020
_022C74C0: .word MBi_StartParentCore
	arm_func_end MB_StartParentFromIdle

	arm_func_start MBi_CallReset
MBi_CallReset: ; 0x022C74C4
	stmdb sp!, {r4, lr}
	ldr r0, _022C74F8 ; =ov00_02325020
	ldr r0, [r0, #8]
	ldr r0, [r0, #0x508]
	bl WM_Reset
	mov r4, r0
	mov r1, r4
	mov r0, #1
	bl MBi_CheckWmErrcode
	cmp r4, #2
	moveq r4, #0
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022C74F8: .word ov00_02325020
	arm_func_end MBi_CallReset

	arm_func_start MBi_OnReset
MBi_OnReset: ; 0x022C74FC
	ldr ip, _022C7504 ; =MBi_CallReset
	bx ip
	.align 2, 0
_022C7504: .word MBi_CallReset
	arm_func_end MBi_OnReset

	arm_func_start MBi_CommEnd
MBi_CommEnd: ; 0x022C7508
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, #1
	bl OS_DisableInterrupts
	ldr r1, _022C7594 ; =ov00_02325020
	mov r4, r0
	ldr r2, [r1, #8]
	ldrb r0, [r2, #0x50d]
	cmp r0, #0
	bne _022C7538
	mov r0, #0
	bl MBi_EndCommon
	b _022C7584
_022C7538:
	add r0, r2, #0x500
	ldrh r0, [r0, #0x26]
	cmp r0, #0
	bne _022C7584
	mov r0, #0
	str r0, [r2, #0x5e4]
	ldr r0, [r1, #8]
	mov r1, r5
	add r0, r0, #0x500
	strh r1, [r0, #0x26]
	bl MBi_IsTaskAvailable
	cmp r0, #0
	beq _022C757C
	ldr r0, _022C7598 ; =MBi_OnReset
	bl MBi_EndTaskThread
	mov r5, #0
	b _022C7584
_022C757C:
	bl MBi_CallReset
	mov r5, r0
_022C7584:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022C7594: .word ov00_02325020
_022C7598: .word MBi_OnReset
	arm_func_end MBi_CommEnd

	arm_func_start MB_EndToIdle
MB_EndToIdle: ; 0x022C759C
	stmdb sp!, {r4, lr}
	bl OS_DisableInterrupts
	ldr r1, _022C75D4 ; =ov00_02325020
	mov r4, r0
	ldr r0, [r1, #0xc]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x320]
	cmp r0, #0
	bne _022C75C4
	bl OS_Terminate
_022C75C4:
	bl MBi_CommEnd
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, pc}
	.align 2, 0
_022C75D4: .word ov00_02325020
	arm_func_end MB_EndToIdle

	arm_func_start MB_DisconnectChild
MB_DisconnectChild: ; 0x022C75D8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, r0
	ldr r0, _022C7758 ; =MBi_ParentCallback
	mov r1, r5
	bl WM_Disconnect
	cmp r5, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r5, #0x10
	ldmhsia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r2, _022C775C ; =ov00_02325020
	sub r4, r5, #1
	ldr r0, [r2, #0xc]
	mov r1, #0
	add r0, r0, r4, lsl #1
	add r0, r0, #0x1400
	strh r1, [r0, #0x8a]
	ldr r0, [r2, #0xc]
	mov r2, #4
	add r0, r0, #0xa8
	add r0, r0, #0x1400
	add r0, r0, r4, lsl #2
	bl MI_CpuFill8
	ldr r0, _022C775C ; =ov00_02325020
	mov r2, #0x16
	ldr r0, [r0, #0xc]
	mov r1, #0
	add r0, r0, #0x1340
	mla r0, r4, r2, r0
	bl MI_CpuFill8
	mov r0, r5
	bl MBi_ClearParentPieceBuffer
	ldr ip, _022C775C ; =ov00_02325020
	mov r2, #0
	ldr r0, [ip, #0xc]
	sub r1, r2, #1
	add r0, r0, r4, lsl #1
	add r0, r0, #0x1700
	strh r2, [r0, #0x54]
	ldr r3, [ip, #0xc]
	add r0, r3, r4
	add r0, r0, #0x1500
	ldrsb r2, [r0, #0x26]
	cmp r2, r1
	beq _022C76F8
	ldr r0, _022C7760 ; =0x000005D4
	and r1, r2, #0xff
	mul r0, r1, r0
	add r1, r3, r0
	add r3, r1, #0x1d00
	mov r2, #1
	ldrh r6, [r3, #0x4e]
	mvn r1, r2, lsl r5
	and r6, r6, r1
	strh r6, [r3, #0x4e]
	ldr r3, [ip, #0xc]
	sub r6, r2, #2
	add r3, r3, r0
	add r3, r3, #0x1d00
	ldrh r7, [r3, #0x50]
	mov lr, r4
	orr r2, r7, r2, lsl r5
	strh r2, [r3, #0x50]
	ldr r2, [ip, #0xc]
	add r2, r2, lr
	add r2, r2, #0x1000
	strb r6, [r2, #0x526]
	ldr r2, [ip, #0xc]
	add r0, r2, r0
	add r0, r0, #0x1d00
	ldrh r2, [r0, #0x4c]
	and r1, r2, r1
	strh r1, [r0, #0x4c]
_022C76F8:
	ldr r1, _022C775C ; =ov00_02325020
	mov ip, #1
	ldr r2, [r1, #0xc]
	add r0, r2, #0x1500
	ldrh r0, [r0, #0x36]
	tst r0, ip, lsl r5
	beq _022C773C
	add r0, r2, #0x1000
	ldrb r3, [r0, #0x535]
	mvn r2, ip, lsl r5
	sub r3, r3, #1
	strb r3, [r0, #0x535]
	ldr r0, [r1, #0xc]
	add r0, r0, #0x1500
	ldrh r1, [r0, #0x36]
	and r1, r1, r2
	strh r1, [r0, #0x36]
_022C773C:
	ldr r0, _022C775C ; =ov00_02325020
	mov r1, #0
	ldr r0, [r0, #0xc]
	add r0, r0, r4, lsl #2
	add r0, r0, #0x1000
	str r1, [r0, #0x4e8]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C7758: .word MBi_ParentCallback
_022C775C: .word ov00_02325020
_022C7760: .word 0x000005D4
	arm_func_end MB_DisconnectChild

	arm_func_start MBi_SetMaxScanTime
MBi_SetMaxScanTime: ; 0x022C7764
	ldr r1, _022C7770 ; =ov00_02325020
	strh r0, [r1, #0x26]
	bx lr
	.align 2, 0
_022C7770: .word ov00_02325020
	arm_func_end MBi_SetMaxScanTime

	arm_func_start MBi_SetMPData
MBi_SetMPData: ; 0x022C7774
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0xc
	ldrh r4, [sp, #0x18]
	mov r3, r2
	mov r2, r1
	str r4, [sp]
	mov r4, #1
	str r4, [sp, #4]
	mov r4, #3
	mov r1, #0
	str r4, [sp, #8]
	bl WM_SetMPDataToPortEx
	mov r4, r0
	mov r1, r4
	mov r0, #0xf
	bl MBi_CheckWmErrcode
	mov r0, r4
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, pc}
	arm_func_end MBi_SetMPData

	arm_func_start MBi_SendMP
MBi_SendMP: ; 0x022C77C0
	stmdb sp!, {r3, r4, r5, lr}
	ldr ip, _022C7898 ; =ov00_02325020
	mov r3, r1, lsl #0x10
	ldr r5, [ip, #8]
	mov ip, r2, lsl #0x10
	add lr, r5, #0x500
	ldrh r4, [lr, #0x28]
	mov r1, r0
	mov r2, r3, lsr #0x10
	cmp r4, #0
	ldrneh r0, [lr, #0x26]
	mov r4, ip, lsr #0x10
	cmpne r0, #1
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	ldrh r0, [lr, #0x24]
	cmp r0, #1
	beq _022C7814
	cmp r0, #2
	beq _022C785C
	b _022C7890
_022C7814:
	ldrh r0, [lr, #0x2c]
	cmp r0, #0
	moveq r0, #0x3e8
	movne r0, #0
	mov r3, r0, lsl #0x10
	str r4, [sp]
	ldr r0, [r5, #0x508]
	mov r3, r3, lsr #0x10
	bl MBi_SetMPData
	cmp r0, #2
	bne _022C7850
	ldr r1, _022C7898 ; =ov00_02325020
	mov r2, #1
	ldr r1, [r1, #8]
	strb r2, [r1, #0x50c]
_022C7850:
	cmp r0, #2
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022C785C:
	ldr r0, _022C789C ; =MBi_ChildCallback
	mov r3, #0
	str r4, [sp]
	bl MBi_SetMPData
	cmp r0, #2
	bne _022C7884
	ldr r1, _022C7898 ; =ov00_02325020
	mov r2, #1
	ldr r1, [r1, #8]
	strb r2, [r1, #0x50c]
_022C7884:
	cmp r0, #2
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022C7890:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022C7898: .word ov00_02325020
_022C789C: .word MBi_ChildCallback
	arm_func_end MBi_SendMP

	arm_func_start MBi_GetGgid
MBi_GetGgid: ; 0x022C78A0
	ldr r0, _022C78B0 ; =ov00_02325020
	ldr r0, [r0, #8]
	ldr r0, [r0, #8]
	bx lr
	.align 2, 0
_022C78B0: .word ov00_02325020
	arm_func_end MBi_GetGgid

	arm_func_start MBi_GetTgid
MBi_GetTgid: ; 0x022C78B4
	ldr r0, _022C78C4 ; =ov00_02325020
	ldr r0, [r0, #8]
	ldrh r0, [r0, #0xc]
	bx lr
	.align 2, 0
_022C78C4: .word ov00_02325020
	arm_func_end MBi_GetTgid

	arm_func_start MBi_GetAttribute
MBi_GetAttribute: ; 0x022C78C8
	ldr r0, _022C7924 ; =ov00_02325020
	ldr r1, [r0, #8]
	ldrh r0, [r1, #0x12]
	cmp r0, #0
	ldrh r0, [r1, #0xe]
	movne r2, #2
	moveq r2, #0
	cmp r0, #0
	movne r3, #1
	ldrh r0, [r1, #0x14]
	moveq r3, #0
	cmp r0, #0
	movne ip, #4
	ldrh r0, [r1, #0x16]
	moveq ip, #0
	cmp r0, #0
	movne r1, #8
	orr r0, r3, r2
	moveq r1, #0
	orr r0, ip, r0
	orr r0, r1, r0
	and r0, r0, #0xff
	bx lr
	.align 2, 0
_022C7924: .word ov00_02325020
	arm_func_end MBi_GetAttribute

	arm_func_start MBi_IsStarted
MBi_IsStarted: ; 0x022C7928
	ldr r0, _022C7944 ; =ov00_02325020
	ldr r0, [r0, #8]
	ldrb r0, [r0, #0x50d]
	cmp r0, #1
	moveq r0, #1
	movne r0, #0
	bx lr
	.align 2, 0
_022C7944: .word ov00_02325020
	arm_func_end MBi_IsStarted

	arm_func_start MBi_CheckWmErrcode
MBi_CheckWmErrcode: ; 0x022C7948
	stmdb sp!, {r3, lr}
	cmp r1, #2
	cmpne r1, #0
	ldmeqia sp!, {r3, pc}
	ldr r2, _022C797C ; =ov00_02325020
	strh r0, [sp]
	ldr r0, [r2, #8]
	strh r1, [sp, #2]
	ldr r2, [r0, #0x51c]
	add r1, sp, #0
	mov r0, #0xff
	blx r2
	ldmia sp!, {r3, pc}
	.align 2, 0
_022C797C: .word ov00_02325020
	arm_func_end MBi_CheckWmErrcode

