	.include "asm/macros.inc"
	.include "overlay_02_dwc_mov_wh.inc"

	.text

	arm_func_start Dwci_Mov_WH_MemInit
Dwci_Mov_WH_MemInit: ; 0x0234AB94
	ldr r1, _0234ABCC ; =ov02_0235AB64
	mov r2, #0
	str r0, [r1, #4]
	str r2, [r0, #0x40]
	ldr r0, [r1, #4]
	add r0, r0, #0x1000
	str r2, [r0, #0x3a8]
	ldr r0, [r1, #4]
	add r0, r0, #0x1000
	str r2, [r0, #0x3ac]
	ldr r0, [r1, #4]
	add r0, r0, #0x1000
	str r2, [r0, #0x3b0]
	bx lr
	.align 2, 0
_0234ABCC: .word ov02_0235AB64
	arm_func_end Dwci_Mov_WH_MemInit

	arm_func_start Dwci_Mov_WH_ChangeSysState
Dwci_Mov_WH_ChangeSysState: ; 0x0234ABD0
	stmdb sp!, {r4, lr}
	ldr r1, _0234AC3C ; =ov02_0235AB64
	mov r4, r0
	ldr r3, [r1]
	cmp r3, #0
	beq _0234AC04
	ldr r1, [r1, #4]
	ldr r0, _0234AC40 ; =ov02_0235420C
	ldr r2, [r1, #0x40]
	ldr r1, _0234AC44 ; =ov02_02354234
	ldr r2, [r0, r2, lsl #2]
	mov r0, #0x8000000
	blx r3
_0234AC04:
	ldr r0, _0234AC3C ; =ov02_0235AB64
	ldr r1, [r0, #4]
	str r4, [r1, #0x40]
	ldr r3, [r0]
	cmp r3, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r0, #4]
	ldr r0, _0234AC40 ; =ov02_0235420C
	ldr r2, [r1, #0x40]
	ldr r1, _0234AC48 ; =ov02_0235423C
	ldr r2, [r0, r2, lsl #2]
	mov r0, #0x8000000
	blx r3
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234AC3C: .word ov02_0235AB64
_0234AC40: .word ov02_0235420C
_0234AC44: .word ov02_02354234
_0234AC48: .word ov02_0235423C
	arm_func_end Dwci_Mov_WH_ChangeSysState

	arm_func_start Dwci_Mov_WH_SetError
Dwci_Mov_WH_SetError: ; 0x0234AC4C
	ldr r1, _0234AC68 ; =ov02_0235AB64
	ldr r2, [r1, #4]
	ldr r1, [r2, #0x40]
	sub r1, r1, #9
	cmp r1, #1
	strhi r0, [r2, #0x54]
	bx lr
	.align 2, 0
_0234AC68: .word ov02_0235AB64
	arm_func_end Dwci_Mov_WH_SetError

	arm_func_start Dwci_Mov_WH_StateInSetParentParam
Dwci_Mov_WH_StateInSetParentParam: ; 0x0234AC6C
	stmdb sp!, {r3, lr}
	mov r0, #3
	bl Dwci_Mov_WH_ChangeSysState
	ldr r1, _0234ACA8 ; =ov02_0235AB64
	ldr r0, _0234ACAC ; =Dwci_Mov_WH_StateOutSetParentParam
	ldr r1, [r1, #4]
	bl WM_SetParentParameter
	cmp r0, #2
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl Dwci_Mov_WH_SetError
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234ACA8: .word ov02_0235AB64
_0234ACAC: .word Dwci_Mov_WH_StateOutSetParentParam
	arm_func_end Dwci_Mov_WH_StateInSetParentParam

	arm_func_start Dwci_Mov_WH_StateOutSetParentParam
Dwci_Mov_WH_StateOutSetParentParam: ; 0x0234ACB0
	stmdb sp!, {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _0234ACD0
	bl Dwci_Mov_WH_SetError
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
_0234ACD0:
	ldr r0, _0234AD18 ; =ov02_0235AB64
	ldr r0, [r0, #4]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x3ac]
	cmp r0, #0
	beq _0234AD00
	bl DWCi_MOV_WH_StateInSetParentWEPKey
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
_0234AD00:
	bl DWCi_MOV_WH_StateInStartParent
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234AD18: .word ov02_0235AB64
	arm_func_end Dwci_Mov_WH_StateOutSetParentParam

	arm_func_start DWCi_MOV_WH_StateInSetParentWEPKey
DWCi_MOV_WH_StateInSetParentWEPKey: ; 0x0234AD1C
	stmdb sp!, {r3, lr}
	mov r0, #3
	bl Dwci_Mov_WH_ChangeSysState
	ldr r0, _0234AD78 ; =ov02_0235AB64
	ldr r1, [r0, #4]
	add r0, r1, #0x1000
	ldr r2, [r0, #0x3ac]
	add r0, r1, #0x13c0
	blx r2
	ldr r2, _0234AD78 ; =ov02_0235AB64
	mov r1, r0
	ldr r2, [r2, #4]
	ldr r0, _0234AD7C ; =Dwci_Mov_WH_StateOutSetParentWepKey
	add r2, r2, #0x13c0
	bl WM_SetWEPKey
	cmp r0, #2
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl Dwci_Mov_WH_SetError
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234AD78: .word ov02_0235AB64
_0234AD7C: .word Dwci_Mov_WH_StateOutSetParentWepKey
	arm_func_end DWCi_MOV_WH_StateInSetParentWEPKey

	arm_func_start Dwci_Mov_WH_StateOutSetParentWepKey
Dwci_Mov_WH_StateOutSetParentWepKey: ; 0x0234AD80
	stmdb sp!, {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _0234ADA0
	bl Dwci_Mov_WH_SetError
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
_0234ADA0:
	bl DWCi_MOV_WH_StateInStartParent
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_Mov_WH_StateOutSetParentWepKey

	arm_func_start DWCi_MOV_WH_StateInStartParent
DWCi_MOV_WH_StateInStartParent: ; 0x0234ADB8
	stmdb sp!, {r3, lr}
	ldr r0, _0234AE14 ; =ov02_0235AB64
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x40]
	sub r0, r0, #4
	cmp r0, #2
	movls r0, #1
	ldmlsia sp!, {r3, pc}
	ldr r0, _0234AE18 ; =Dwci_Mov_WH_StateOutStartParent
	bl WM_StartParent
	cmp r0, #2
	beq _0234ADF4
	bl Dwci_Mov_WH_SetError
	mov r0, #0
	ldmia sp!, {r3, pc}
_0234ADF4:
	ldr r1, _0234AE14 ; =ov02_0235AB64
	mov r3, #0
	ldr r2, [r1, #4]
	mov r0, #1
	strh r3, [r2, #0x50]
	ldr r1, [r1, #4]
	strh r0, [r1, #0x52]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234AE14: .word ov02_0235AB64
_0234AE18: .word Dwci_Mov_WH_StateOutStartParent
	arm_func_end DWCi_MOV_WH_StateInStartParent

	arm_func_start Dwci_Mov_WH_StateOutStartParent
Dwci_Mov_WH_StateOutStartParent: ; 0x0234AE1C
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	ldrh r2, [r4, #0x10]
	ldrh r0, [r4, #2]
	mov r1, #1
	mov r1, r1, lsl r2
	cmp r0, #0
	mov r5, r1, lsl #0x10
	beq _0234AE50
	bl Dwci_Mov_WH_SetError
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, r4, r5, pc}
_0234AE50:
	ldrh ip, [r4, #8]
	cmp ip, #7
	bgt _0234AE80
	bge _0234AE8C
	cmp ip, #2
	bgt _0234AF58
	cmp ip, #0
	blt _0234AF58
	beq _0234AF40
	cmp ip, #2
	ldmeqia sp!, {r3, r4, r5, pc}
	b _0234AF58
_0234AE80:
	cmp ip, #9
	beq _0234AF08
	b _0234AF58
_0234AE8C:
	ldr r0, _0234AF7C ; =ov02_0235AB64
	ldr r3, [r0]
	cmp r3, #0
	beq _0234AEA8
	ldr r1, _0234AF80 ; =ov02_02354240
	mov r0, #0x8000000
	blx r3
_0234AEA8:
	ldr r0, _0234AF7C ; =ov02_0235AB64
	ldr r0, [r0, #4]
	ldr r1, [r0, #0x4c]
	cmp r1, #0
	beq _0234AEF0
	mov r0, r4
	blx r1
	cmp r0, #0
	bne _0234AEF0
	ldrh r1, [r4, #0x10]
	mov r0, #0
	bl WM_Disconnect
	cmp r0, #2
	ldmeqia sp!, {r3, r4, r5, pc}
	bl Dwci_Mov_WH_SetError
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, r4, r5, pc}
_0234AEF0:
	ldr r0, _0234AF7C ; =ov02_0235AB64
	ldr r1, [r0, #4]
	ldrh r0, [r1, #0x52]
	orr r0, r0, r5, lsr #16
	strh r0, [r1, #0x52]
	ldmia sp!, {r3, r4, r5, pc}
_0234AF08:
	ldr r0, _0234AF7C ; =ov02_0235AB64
	ldr r3, [r0]
	cmp r3, #0
	beq _0234AF24
	ldr r1, _0234AF84 ; =ov02_0235426C
	mov r0, #0x8000000
	blx r3
_0234AF24:
	ldr r0, _0234AF7C ; =ov02_0235AB64
	mvn r1, r5, lsr #16
	ldr r2, [r0, #4]
	ldrh r0, [r2, #0x52]
	and r0, r0, r1
	strh r0, [r2, #0x52]
	ldmia sp!, {r3, r4, r5, pc}
_0234AF40:
	bl Dwci_Mov_WH_StateInStartParentMP
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, r4, r5, pc}
_0234AF58:
	ldr r0, _0234AF7C ; =ov02_0235AB64
	ldr r3, [r0]
	cmp r3, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, _0234AF88 ; =ov02_02354298
	mov r2, ip
	mov r0, #0x8000000
	blx r3
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0234AF7C: .word ov02_0235AB64
_0234AF80: .word ov02_02354240
_0234AF84: .word ov02_0235426C
_0234AF88: .word ov02_02354298
	arm_func_end Dwci_Mov_WH_StateOutStartParent

	arm_func_start Dwci_Mov_WH_StateInStartParentMP
Dwci_Mov_WH_StateInStartParentMP: ; 0x0234AF8C
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r0, _0234B01C ; =ov02_0235AB64
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x40]
	sub r0, r0, #4
	cmp r0, #2
	addls sp, sp, #8
	movls r0, #1
	ldmlsia sp!, {r3, pc}
	mov r0, #4
	bl Dwci_Mov_WH_ChangeSysState
	ldr r0, _0234B01C ; =ov02_0235AB64
	mov ip, #1
	ldr lr, [r0, #4]
	ldr r0, _0234B020 ; =Dwci_Mov_WH_StateOutStartParentMP
	add r3, lr, #0x1000
	ldr r1, [r3, #0x2a0]
	add r2, lr, #0x60
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	stmia sp, {r1, ip}
	ldr r3, [r3, #0x2a4]
	add r1, r2, #0x1000
	mov r2, r3, lsl #0x10
	mov r2, r2, lsr #0x10
	add r3, lr, #0xf80
	bl WM_StartMP
	cmp r0, #2
	addeq sp, sp, #8
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl Dwci_Mov_WH_SetError
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B01C: .word ov02_0235AB64
_0234B020: .word Dwci_Mov_WH_StateOutStartParentMP
	arm_func_end Dwci_Mov_WH_StateInStartParentMP

	arm_func_start Dwci_Mov_WH_StateOutStartParentMP
Dwci_Mov_WH_StateOutStartParentMP: ; 0x0234B024
	stmdb sp!, {r3, lr}
	ldrh r1, [r0, #2]
	cmp r1, #0
	beq _0234B048
	mov r0, r1
	bl Dwci_Mov_WH_SetError
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
_0234B048:
	ldrh r2, [r0, #4]
	sub r0, r2, #0xa
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _0234B124
_0234B05C: ; jump table
	b _0234B06C ; case 0
	ldmia sp!, {r3, pc} ; case 1
	b _0234B124 ; case 2
	b _0234B124 ; case 3
_0234B06C:
	ldr r0, _0234B144 ; =ov02_0235AB64
	ldr r1, [r0, #4]
	ldr r0, [r1, #0x44]
	cmp r0, #2
	bne _0234B0CC
	ldr r0, [r1, #0x40]
	cmp r0, #4
	bne _0234B0C0
	bl Dwci_Mov_WH_StateInStartParentKeyShare
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0234B144 ; =ov02_0235AB64
	ldr r2, [r0]
	cmp r2, #0
	beq _0234B0B4
	ldr r1, _0234B148 ; =ov02_023542B8
	mov r0, #0x8000000
	blx r2
_0234B0B4:
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
_0234B0C0:
	cmp r0, #6
	bne _0234B118
	ldmia sp!, {r3, pc}
_0234B0CC:
	cmp r0, #4
	bne _0234B118
	add r0, r1, #0x3e0
	mov ip, #1
	add r0, r0, #0x1000
	mov r1, #0xd
	mov r2, #7
	mov r3, #0x44
	str ip, [sp]
	bl WM_StartDataSharing
	cmp r0, #0
	beq _0234B10C
	bl Dwci_Mov_WH_SetError
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
_0234B10C:
	mov r0, #5
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
_0234B118:
	mov r0, #4
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
_0234B124:
	ldr r0, _0234B144 ; =ov02_0235AB64
	ldr r3, [r0]
	cmp r3, #0
	ldmeqia sp!, {r3, pc}
	ldr r1, _0234B14C ; =ov02_02354298
	mov r0, #0x8000000
	blx r3
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B144: .word ov02_0235AB64
_0234B148: .word ov02_023542B8
_0234B14C: .word ov02_02354298
	arm_func_end Dwci_Mov_WH_StateOutStartParentMP

	arm_func_start Dwci_Mov_WH_StateInStartParentKeyShare
Dwci_Mov_WH_StateInStartParentKeyShare: ; 0x0234B150
	stmdb sp!, {r3, lr}
	mov r0, #6
	bl Dwci_Mov_WH_ChangeSysState
	ldr r0, _0234B188 ; =ov02_0235AB64
	mov r1, #0xd
	ldr r0, [r0, #4]
	add r0, r0, #0x1e00
	bl WM_StartKeySharing
	cmp r0, #2
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl Dwci_Mov_WH_SetError
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B188: .word ov02_0235AB64
	arm_func_end Dwci_Mov_WH_StateInStartParentKeyShare

	arm_func_start Dwci_Mov_WH_StateInEndParentKeyShare
Dwci_Mov_WH_StateInEndParentKeyShare: ; 0x0234B18C
	stmdb sp!, {r3, lr}
	ldr r0, _0234B1B8 ; =ov02_0235AB64
	ldr r0, [r0, #4]
	add r0, r0, #0x1e00
	bl WM_EndKeySharing
	cmp r0, #2
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl Dwci_Mov_WH_SetError
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B1B8: .word ov02_0235AB64
	arm_func_end Dwci_Mov_WH_StateInEndParentKeyShare

	arm_func_start Dwci_Mov_WH_StateInEndParentMP
Dwci_Mov_WH_StateInEndParentMP: ; 0x0234B1BC
	stmdb sp!, {r3, lr}
	mov r0, #3
	bl Dwci_Mov_WH_ChangeSysState
	ldr r0, _0234B1E8 ; =Dwci_Mov_WH_StateOutEndParentMP
	bl WM_EndMP
	cmp r0, #2
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl Dwci_Mov_WH_SetError
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B1E8: .word Dwci_Mov_WH_StateOutEndParentMP
	arm_func_end Dwci_Mov_WH_StateInEndParentMP

	arm_func_start Dwci_Mov_WH_StateOutEndParentMP
Dwci_Mov_WH_StateOutEndParentMP: ; 0x0234B1EC
	stmdb sp!, {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _0234B208
	bl Dwci_Mov_WH_SetError
	bl Dwci_Mov_WH_Reset
	ldmia sp!, {r3, pc}
_0234B208:
	bl Dwci_Mov_WH_StateInEndParent
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0234B238 ; =ov02_0235AB64
	ldr r2, [r0]
	cmp r2, #0
	beq _0234B230
	ldr r1, _0234B23C ; =ov02_023542E8
	mov r0, #0x8000000
	blx r2
_0234B230:
	bl Dwci_Mov_WH_Reset
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B238: .word ov02_0235AB64
_0234B23C: .word ov02_023542E8
	arm_func_end Dwci_Mov_WH_StateOutEndParentMP

	arm_func_start Dwci_Mov_WH_StateInEndParent
Dwci_Mov_WH_StateInEndParent: ; 0x0234B240
	stmdb sp!, {r3, lr}
	ldr r0, _0234B264 ; =Dwci_Mov_WH_StateOutEndParent
	bl WM_EndParent
	cmp r0, #2
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl Dwci_Mov_WH_SetError
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B264: .word Dwci_Mov_WH_StateOutEndParent
	arm_func_end Dwci_Mov_WH_StateInEndParent

	arm_func_start Dwci_Mov_WH_StateOutEndParent
Dwci_Mov_WH_StateOutEndParent: ; 0x0234B268
	stmdb sp!, {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _0234B280
	bl Dwci_Mov_WH_SetError
	ldmia sp!, {r3, pc}
_0234B280:
	mov r0, #1
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_Mov_WH_StateOutEndParent

	arm_func_start Dwci_Mov_WH_StateInEndChildKeyShare
Dwci_Mov_WH_StateInEndChildKeyShare: ; 0x0234B28C
	stmdb sp!, {r3, lr}
	ldr r0, _0234B2D8 ; =ov02_0235AB64
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x40]
	cmp r0, #6
	movne r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #3
	bl Dwci_Mov_WH_ChangeSysState
	ldr r0, _0234B2D8 ; =ov02_0235AB64
	ldr r0, [r0, #4]
	add r0, r0, #0x1e00
	bl WM_EndKeySharing
	cmp r0, #2
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl Dwci_Mov_WH_SetError
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B2D8: .word ov02_0235AB64
	arm_func_end Dwci_Mov_WH_StateInEndChildKeyShare

	arm_func_start Dwci_Mov_WH_StateInEndChildMP
Dwci_Mov_WH_StateInEndChildMP: ; 0x0234B2DC
	stmdb sp!, {r3, lr}
	mov r0, #3
	bl Dwci_Mov_WH_ChangeSysState
	ldr r0, _0234B308 ; =Dwci_Mov_WH_StateOutEndChildMP
	bl WM_EndMP
	cmp r0, #2
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl Dwci_Mov_WH_SetError
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B308: .word Dwci_Mov_WH_StateOutEndChildMP
	arm_func_end Dwci_Mov_WH_StateInEndChildMP

	arm_func_start Dwci_Mov_WH_StateOutEndChildMP
Dwci_Mov_WH_StateOutEndChildMP: ; 0x0234B30C
	stmdb sp!, {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _0234B328
	bl Dwci_Mov_WH_SetError
	bl Dwci_Mov_WH_Finalize
	ldmia sp!, {r3, pc}
_0234B328:
	bl Dwci_Mov_WH_StateInEndChild
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_Mov_WH_StateOutEndChildMP

	arm_func_start Dwci_Mov_WH_StateInEndChild
Dwci_Mov_WH_StateInEndChild: ; 0x0234B340
	stmdb sp!, {r3, lr}
	mov r0, #3
	bl Dwci_Mov_WH_ChangeSysState
	ldr r0, _0234B374 ; =Dwci_Mov_WH_StateOutEndChild
	mov r1, #0
	bl WM_Disconnect
	cmp r0, #2
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl Dwci_Mov_WH_SetError
	bl Dwci_Mov_WH_Reset
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B374: .word Dwci_Mov_WH_StateOutEndChild
	arm_func_end Dwci_Mov_WH_StateInEndChild

	arm_func_start Dwci_Mov_WH_StateOutEndChild
Dwci_Mov_WH_StateOutEndChild: ; 0x0234B378
	stmdb sp!, {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _0234B390
	bl Dwci_Mov_WH_SetError
	ldmia sp!, {r3, pc}
_0234B390:
	mov r0, #1
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_Mov_WH_StateOutEndChild

	arm_func_start Dwci_Mov_WH_StateInReset
Dwci_Mov_WH_StateInReset: ; 0x0234B39C
	stmdb sp!, {r3, lr}
	mov r0, #3
	bl Dwci_Mov_WH_ChangeSysState
	ldr r0, _0234B3C8 ; =Dwci_Mov_WH_StateOutReset
	bl WM_Reset
	cmp r0, #2
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl Dwci_Mov_WH_SetError
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B3C8: .word Dwci_Mov_WH_StateOutReset
	arm_func_end Dwci_Mov_WH_StateInReset

	arm_func_start Dwci_Mov_WH_StateOutReset
Dwci_Mov_WH_StateOutReset: ; 0x0234B3CC
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldrh r0, [r4, #2]
	cmp r0, #0
	beq _0234B3F4
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldrh r0, [r4, #2]
	bl Dwci_Mov_WH_SetError
	ldmia sp!, {r4, pc}
_0234B3F4:
	mov r0, #1
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_Mov_WH_StateOutReset

	arm_func_start Dwci_Mov_WH_StateOutEnd
Dwci_Mov_WH_StateOutEnd: ; 0x0234B400
	stmdb sp!, {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _0234B41C
	mov r0, #0xa
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
_0234B41C:
	mov r0, #0
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_Mov_WH_StateOutEnd

	arm_func_start Dwci_Mov_WH_SetGgid
Dwci_Mov_WH_SetGgid: ; 0x0234B428
	ldr r1, _0234B438 ; =ov02_0235AB64
	ldr r1, [r1, #4]
	str r0, [r1, #8]
	bx lr
	.align 2, 0
_0234B438: .word ov02_0235AB64
	arm_func_end Dwci_Mov_WH_SetGgid

	arm_func_start Dwci_Mov_WH_GetBitmap
Dwci_Mov_WH_GetBitmap: ; 0x0234B43C
	ldr r0, _0234B44C ; =ov02_0235AB64
	ldr r0, [r0, #4]
	ldrh r0, [r0, #0x52]
	bx lr
	.align 2, 0
_0234B44C: .word ov02_0235AB64
	arm_func_end Dwci_Mov_WH_GetBitmap

	arm_func_start Dwci_Mov_WH_GetSystemState
Dwci_Mov_WH_GetSystemState: ; 0x0234B450
	ldr r0, _0234B460 ; =ov02_0235AB64
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x40]
	bx lr
	.align 2, 0
_0234B460: .word ov02_0235AB64
	arm_func_end Dwci_Mov_WH_GetSystemState

	arm_func_start Dwci_Mov_WH_StartMeasureChannel
Dwci_Mov_WH_StartMeasureChannel: ; 0x0234B464
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	add r0, sp, #0
	bl OS_GetMacAddress
	ldr r2, _0234B530 ; =0x027FFC3C
	ldrh r0, [sp]
	ldr r3, [r2]
	ldrh r2, [sp, #2]
	add r0, r0, r3
	ldr r1, _0234B534 ; =ov02_0235AB64
	add r2, r2, r0
	ldrh r3, [sp, #4]
	ldr r0, [r1, #4]
	add r2, r3, r2
	str r2, [r0, #0x58]
	ldr ip, [r1, #4]
	ldr r0, _0234B538 ; =0x00010DCD
	ldr r2, [ip, #0x58]
	mov r3, #0
	mul r0, r2, r0
	add r0, r0, #0x39
	add r0, r0, #0x3000
	str r0, [ip, #0x58]
	ldr r0, [r1, #4]
	mov r2, #0x65
	strh r3, [r0, #0x5c]
	ldr r1, [r1, #4]
	mov r0, #3
	strh r2, [r1, #0x5e]
	bl Dwci_Mov_WH_ChangeSysState
	mov r0, #1
	bl Dwci_Mov_WH_StateInMeasureChannel
	cmp r0, #0x18
	bne _0234B508
	mov r0, #0x18
	bl Dwci_Mov_WH_SetError
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r3, pc}
_0234B508:
	cmp r0, #2
	addeq sp, sp, #8
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl Dwci_Mov_WH_SetError
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B530: .word 0x027FFC3C
_0234B534: .word ov02_0235AB64
_0234B538: .word 0x00010DCD
	arm_func_end Dwci_Mov_WH_StartMeasureChannel

	arm_func_start Dwci_Mov_WH_StateInMeasureChannel
Dwci_Mov_WH_StateInMeasureChannel: ; 0x0234B53C
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl WM_GetAllowedChannel
	cmp r0, #0x8000
	bne _0234B568
	mov r0, #3
	bl Dwci_Mov_WH_SetError
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	mov r0, #3
	ldmia sp!, {r4, pc}
_0234B568:
	cmp r0, #0
	bne _0234B588
	mov r0, #0x16
	bl Dwci_Mov_WH_SetError
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	mov r0, #0x18
	ldmia sp!, {r4, pc}
_0234B588:
	sub r1, r4, #1
	mov r2, #1
	tst r0, r2, lsl r1
	bne _0234B5BC
_0234B598:
	add r1, r4, #1
	mov r1, r1, lsl #0x10
	mov r4, r1, lsr #0x10
	cmp r4, #0x10
	movhi r0, #0x18
	ldmhiia sp!, {r4, pc}
	sub r1, r4, #1
	tst r0, r2, lsl r1
	beq _0234B598
_0234B5BC:
	ldr r0, _0234B5D4 ; =Dwci_Mov_WH_StateOutMeasureChannel
	mov r1, r4
	bl WHi_MeasureChannel
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234B5D4: .word Dwci_Mov_WH_StateOutMeasureChannel
	arm_func_end Dwci_Mov_WH_StateInMeasureChannel

	arm_func_start Dwci_Mov_WH_StateOutMeasureChannel
Dwci_Mov_WH_StateOutMeasureChannel: ; 0x0234B5D8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldrh r0, [r4, #2]
	cmp r0, #0
	beq _0234B5FC
	bl Dwci_Mov_WH_SetError
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r4, pc}
_0234B5FC:
	ldr r0, _0234B6A8 ; =ov02_0235AB64
	ldr ip, [r0]
	cmp ip, #0
	beq _0234B620
	ldrh r2, [r4, #8]
	ldrh r3, [r4, #0xa]
	ldr r1, _0234B6AC ; =ov02_02354340
	mov r0, #0x8000000
	blx ip
_0234B620:
	ldr r0, _0234B6A8 ; =ov02_0235AB64
	ldrh r2, [r4, #0xa]
	ldr r3, [r0, #4]
	ldrh ip, [r4, #8]
	ldrh r1, [r3, #0x5e]
	cmp r1, r2
	bls _0234B658
	strh r2, [r3, #0x5e]
	sub r1, ip, #1
	mov r2, #1
	mov r1, r2, lsl r1
	ldr r0, [r0, #4]
	strh r1, [r0, #0x60]
	b _0234B670
_0234B658:
	bne _0234B670
	ldrh r2, [r3, #0x60]
	sub r0, ip, #1
	mov r1, #1
	orr r0, r2, r1, lsl r0
	strh r0, [r3, #0x60]
_0234B670:
	add r0, ip, #1
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bl Dwci_Mov_WH_StateInMeasureChannel
	cmp r0, #0x18
	bne _0234B694
	mov r0, #7
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r4, pc}
_0234B694:
	cmp r0, #2
	ldmeqia sp!, {r4, pc}
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234B6A8: .word ov02_0235AB64
_0234B6AC: .word ov02_02354340
	arm_func_end Dwci_Mov_WH_StateOutMeasureChannel

	arm_func_start WHi_MeasureChannel
WHi_MeasureChannel: ; 0x0234B6B0
	stmdb sp!, {r3, lr}
	mov r3, r1
	mov ip, #0x1e
	mov r1, #3
	mov r2, #0x11
	str ip, [sp]
	bl WM_MeasureChannel
	ldmia sp!, {r3, pc}
	arm_func_end WHi_MeasureChannel

	arm_func_start Dwci_Mov_WH_GetMeasureChannel
Dwci_Mov_WH_GetMeasureChannel: ; 0x0234B6D0
	stmdb sp!, {r3, lr}
	ldr r0, _0234B740 ; =ov02_0235AB64
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x40]
	cmp r0, #7
	beq _0234B6EC
	bl OS_Terminate
_0234B6EC:
	mov r0, #1
	bl Dwci_Mov_WH_ChangeSysState
	ldr r0, _0234B740 ; =ov02_0235AB64
	ldr r0, [r0, #4]
	ldrh r0, [r0, #0x60]
	bl SelectChannel
	ldr r1, _0234B740 ; =ov02_0235AB64
	ldr r2, [r1, #4]
	strh r0, [r2, #0x5c]
	ldr r3, [r1]
	cmp r3, #0
	beq _0234B730
	ldr r0, [r1, #4]
	ldr r1, _0234B744 ; =ov02_02354358
	ldrh r2, [r0, #0x5c]
	mov r0, #0x8000000
	blx r3
_0234B730:
	ldr r0, _0234B740 ; =ov02_0235AB64
	ldr r0, [r0, #4]
	ldrh r0, [r0, #0x5c]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B740: .word ov02_0235AB64
_0234B744: .word ov02_02354358
	arm_func_end Dwci_Mov_WH_GetMeasureChannel

	arm_func_start SelectChannel
SelectChannel: ; 0x0234B748
	stmdb sp!, {r4, lr}
	mov r3, #0
	mov r1, r3
	mov ip, r3
	mov r4, #1
_0234B75C:
	tst r0, r4, lsl ip
	beq _0234B77C
	add r3, ip, #1
	add r2, r1, #1
	mov r1, r3, lsl #0x10
	mov r2, r2, lsl #0x10
	mov r3, r1, asr #0x10
	mov r1, r2, lsr #0x10
_0234B77C:
	add r2, ip, #1
	mov r2, r2, lsl #0x10
	mov ip, r2, asr #0x10
	cmp ip, #0x10
	blt _0234B75C
	cmp r1, #1
	movls r0, r3
	ldmlsia sp!, {r4, pc}
	ldr ip, _0234B828 ; =ov02_0235AB64
	ldr r3, _0234B82C ; =0x00010DCD
	ldr r4, [ip, #4]
	mov r2, #0
	ldr lr, [r4, #0x58]
	mul r3, lr, r3
	add r3, r3, #0x39
	add r3, r3, #0x3000
	str r3, [r4, #0x58]
	ldr r3, [ip, #4]
	ldr r3, [r3, #0x58]
	and r3, r3, #0xff
	mul r3, r1, r3
	mov r1, r3, lsl #8
	mov r3, r1, lsr #0x10
_0234B7D8:
	tst r0, #1
	beq _0234B804
	cmp r3, #0
	bne _0234B7F8
	add r0, r2, #1
	mov r0, r0, lsl #0x10
	mov r0, r0, asr #0x10
	ldmia sp!, {r4, pc}
_0234B7F8:
	sub r1, r3, #1
	mov r1, r1, lsl #0x10
	mov r3, r1, lsr #0x10
_0234B804:
	add r1, r2, #1
	mov r1, r1, lsl #0x10
	mov r0, r0, lsl #0xf
	mov r2, r1, asr #0x10
	cmp r2, #0x10
	mov r0, r0, lsr #0x10
	blt _0234B7D8
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234B828: .word ov02_0235AB64
_0234B82C: .word 0x00010DCD
	arm_func_end SelectChannel

	arm_func_start Dwci_Mov_WH_Initialize
Dwci_Mov_WH_Initialize: ; 0x0234B830
	stmdb sp!, {r3, lr}
	ldr r2, _0234B8A4 ; =ov02_0235AB64
	mov r0, #0
	ldr r1, [r2, #4]
	mov r3, #1
	add r1, r1, #0x1000
	str r0, [r1, #0x2a4]
	ldr r1, [r2, #4]
	add r1, r1, #0x1000
	str r0, [r1, #0x2a0]
	ldr r1, [r2, #4]
	str r0, [r1, #0x48]
	ldr r1, [r2, #4]
	strh r0, [r1, #0x50]
	ldr r1, [r2, #4]
	strh r3, [r1, #0x52]
	ldr r1, [r2, #4]
	str r0, [r1, #0x54]
	ldr r1, [r2, #4]
	str r0, [r1]
	ldr r1, [r2, #4]
	strh r0, [r1, #4]
	ldr r1, [r2, #4]
	str r0, [r1, #0x4c]
	bl Dwci_Mov_WH_StateInInitialize
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B8A4: .word ov02_0235AB64
	arm_func_end Dwci_Mov_WH_Initialize

	arm_func_start Dwci_Mov_WH_IndicateHandler
Dwci_Mov_WH_IndicateHandler: ; 0x0234B8A8
	stmdb sp!, {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #8
	ldmneia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	bl OS_Terminate
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_Mov_WH_IndicateHandler

	arm_func_start Dwci_Mov_WH_StateInInitialize
Dwci_Mov_WH_StateInInitialize: ; 0x0234B8C8
	stmdb sp!, {r3, lr}
	mov r0, #3
	bl Dwci_Mov_WH_ChangeSysState
	ldr r0, _0234B90C ; =ov02_0235AB64
	ldr r1, _0234B910 ; =Dwci_Mov_WH_StateOutInitialize
	ldr r0, [r0, #4]
	mov r2, #2
	add r0, r0, #0x80
	bl WM_Initialize
	cmp r0, #2
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl Dwci_Mov_WH_SetError
	mov r0, #0xa
	bl Dwci_Mov_WH_ChangeSysState
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B90C: .word ov02_0235AB64
_0234B910: .word Dwci_Mov_WH_StateOutInitialize
	arm_func_end Dwci_Mov_WH_StateInInitialize

	arm_func_start Dwci_Mov_WH_StateOutInitialize
Dwci_Mov_WH_StateOutInitialize: ; 0x0234B914
	stmdb sp!, {r3, lr}
	ldrh r0, [r0, #2]
	cmp r0, #0
	beq _0234B934
	bl Dwci_Mov_WH_SetError
	mov r0, #0xa
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
_0234B934:
	ldr r0, _0234B960 ; =Dwci_Mov_WH_IndicateHandler
	bl WM_SetIndCallback
	cmp r0, #0
	beq _0234B954
	bl Dwci_Mov_WH_SetError
	mov r0, #0xa
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
_0234B954:
	mov r0, #1
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234B960: .word Dwci_Mov_WH_IndicateHandler
	arm_func_end Dwci_Mov_WH_StateOutInitialize

	arm_func_start Dwci_Mov_WH_ParentConnect
Dwci_Mov_WH_ParentConnect: ; 0x0234B964
	stmdb sp!, {r4, r5, r6, lr}
	ldr r3, _0234BACC ; =ov02_0235AB64
	mov r6, r0
	ldr r0, [r3, #4]
	mov r5, r1
	ldr r0, [r0, #0x40]
	mov r4, r2
	cmp r0, #1
	beq _0234B990
	bl OS_Terminate
	movs r0, #0
_0234B990:
	ldr r1, _0234BACC ; =ov02_0235AB64
	mov r3, #0x180
	ldr r0, [r1, #4]
	mov r2, #0xe0
	add r0, r0, #0x1000
	str r3, [r0, #0x2a4]
	ldr r0, [r1, #4]
	add r0, r0, #0x1000
	str r2, [r0, #0x2a0]
	ldr r3, [r1]
	cmp r3, #0
	beq _0234B9D8
	ldr r0, [r1, #4]
	ldr r1, _0234BAD0 ; =ov02_02354310
	add r0, r0, #0x1000
	ldr r2, [r0, #0x2a4]
	mov r0, #0x8000000
	blx r3
_0234B9D8:
	ldr r0, _0234BACC ; =ov02_0235AB64
	ldr r3, [r0]
	cmp r3, #0
	beq _0234BA00
	ldr r0, [r0, #4]
	ldr r1, _0234BAD4 ; =ov02_02354328
	add r0, r0, #0x1000
	ldr r2, [r0, #0x2a0]
	mov r0, #0x8000000
	blx r3
_0234BA00:
	ldr r1, _0234BACC ; =ov02_0235AB64
	mov r0, #3
	ldr r1, [r1, #4]
	str r6, [r1, #0x44]
	bl Dwci_Mov_WH_ChangeSysState
	ldr r0, _0234BACC ; =ov02_0235AB64
	ldr r1, [r0, #4]
	strh r5, [r1, #0xc]
	ldr r0, [r0, #4]
	strh r4, [r0, #0x32]
	bl WM_GetDispersionBeaconPeriod
	ldr r1, _0234BACC ; =ov02_0235AB64
	mov r2, #0xd0
	ldr r3, [r1, #4]
	mov r4, #0x44
	strh r0, [r3, #0x18]
	ldr r0, [r1, #4]
	mov r3, #2
	strh r2, [r0, #0x34]
	ldr r0, [r1, #4]
	mov r2, #0
	strh r4, [r0, #0x36]
	ldr r0, [r1, #4]
	mov r4, #1
	strh r3, [r0, #0x10]
	ldr r0, [r1, #4]
	cmp r6, #2
	strh r2, [r0, #0x16]
	ldr r0, [r1, #4]
	strh r2, [r0, #0x12]
	ldr r0, [r1, #4]
	strh r4, [r0, #0xe]
	ldr r0, _0234BACC ; =ov02_0235AB64
	movne r4, r2
	ldr r1, [r0, #4]
	cmp r6, #0
	cmpne r6, #2
	strh r4, [r1, #0x14]
	cmpne r6, #4
	bne _0234BAA8
	bl Dwci_Mov_WH_StateInSetParentParam
	ldmia sp!, {r4, r5, r6, pc}
_0234BAA8:
	ldr r3, [r0]
	cmp r3, #0
	beq _0234BAC4
	ldr r1, _0234BAD8 ; =ov02_02354370
	mov r2, r6
	mov r0, #0x8000000
	blx r3
_0234BAC4:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0234BACC: .word ov02_0235AB64
_0234BAD0: .word ov02_02354310
_0234BAD4: .word ov02_02354328
_0234BAD8: .word ov02_02354370
	arm_func_end Dwci_Mov_WH_ParentConnect

	arm_func_start Dwci_Mov_WH_SetJudgeAcceptFunc
Dwci_Mov_WH_SetJudgeAcceptFunc: ; 0x0234BADC
	ldr r1, _0234BAEC ; =ov02_0235AB64
	ldr r1, [r1, #4]
	str r0, [r1, #0x4c]
	bx lr
	.align 2, 0
_0234BAEC: .word ov02_0235AB64
	arm_func_end Dwci_Mov_WH_SetJudgeAcceptFunc

	arm_func_start Dwci_Mov_WH_GetSharedDataAdr
Dwci_Mov_WH_GetSharedDataAdr: ; 0x0234BAF0
	ldr r1, _0234BB10 ; =ov02_0235AB64
	ldr ip, _0234BB14 ; =WM_GetSharedDataAddress
	ldr r1, [r1, #4]
	mov r2, r0
	add r0, r1, #0x3e0
	add r0, r0, #0x1000
	add r1, r1, #0x1c00
	bx ip
	.align 2, 0
_0234BB10: .word ov02_0235AB64
_0234BB14: .word WM_GetSharedDataAddress
	arm_func_end Dwci_Mov_WH_GetSharedDataAdr

	arm_func_start Dwci_Mov_WH_StepDS
Dwci_Mov_WH_StepDS: ; 0x0234BB18
	stmdb sp!, {r4, lr}
	ldr r2, _0234BBB4 ; =ov02_0235AB64
	mov r1, r0
	ldr r2, [r2, #4]
	add r0, r2, #0x3e0
	add r0, r0, #0x1000
	add r2, r2, #0x1c00
	bl WM_StepDataSharing
	mov r4, r0
	cmp r4, #7
	bne _0234BB68
	ldr r0, _0234BBB4 ; =ov02_0235AB64
	ldr r2, [r0]
	cmp r2, #0
	beq _0234BB60
	ldr r1, _0234BBB8 ; =ov02_0235438C
	mov r0, #0x8000000
	blx r2
_0234BB60:
	mov r0, #0
	ldmia sp!, {r4, pc}
_0234BB68:
	cmp r4, #5
	bne _0234BB9C
	ldr r0, _0234BBB4 ; =ov02_0235AB64
	ldr r2, [r0]
	cmp r2, #0
	beq _0234BB8C
	ldr r1, _0234BBBC ; =ov02_023543BC
	mov r0, #0x8000000
	blx r2
_0234BB8C:
	mov r0, r4
	bl Dwci_Mov_WH_SetError
	mov r0, #0
	ldmia sp!, {r4, pc}
_0234BB9C:
	cmp r4, #0
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
	bl Dwci_Mov_WH_SetError
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234BBB4: .word ov02_0235AB64
_0234BBB8: .word ov02_0235438C
_0234BBBC: .word ov02_023543BC
	arm_func_end Dwci_Mov_WH_StepDS

	arm_func_start Dwci_Mov_WH_Reset
Dwci_Mov_WH_Reset: ; 0x0234BBC0
	stmdb sp!, {r3, lr}
	bl Dwci_Mov_WH_StateInReset
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0xa
	bl Dwci_Mov_WH_ChangeSysState
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_Mov_WH_Reset

	arm_func_start Dwci_Mov_WH_Finalize
Dwci_Mov_WH_Finalize: ; 0x0234BBDC
	stmdb sp!, {r3, lr}
	ldr r0, _0234BCD8 ; =ov02_0235AB64
	ldr r1, [r0, #4]
	ldr r2, [r1, #0x40]
	cmp r2, #1
	bne _0234BC10
	ldr r2, [r0]
	cmp r2, #0
	ldmeqia sp!, {r3, pc}
	ldr r1, _0234BCDC ; =ov02_023543F0
	mov r0, #0x8000000
	blx r2
	ldmia sp!, {r3, pc}
_0234BC10:
	ldr r3, [r0]
	cmp r3, #0
	beq _0234BC28
	ldr r1, _0234BCE0 ; =ov02_02354414
	mov r0, #0x8000000
	blx r3
_0234BC28:
	ldr r0, _0234BCD8 ; =ov02_0235AB64
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x40]
	cmp r0, #6
	cmpne r0, #5
	cmpne r0, #4
	mov r0, #3
	beq _0234BC54
	bl Dwci_Mov_WH_ChangeSysState
	bl Dwci_Mov_WH_Reset
	ldmia sp!, {r3, pc}
_0234BC54:
	bl Dwci_Mov_WH_ChangeSysState
	ldr r0, _0234BCD8 ; =ov02_0235AB64
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x44]
	cmp r0, #5
	addls pc, pc, r0, lsl #2
	ldmia sp!, {r3, pc}
_0234BC70: ; jump table
	b _0234BCC4 ; case 0
	b _0234BC9C ; case 1
	b _0234BCB0 ; case 2
	b _0234BC88 ; case 3
	b _0234BCC4 ; case 4
	b _0234BC9C ; case 5
_0234BC88:
	bl Dwci_Mov_WH_StateInEndChildKeyShare
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_Mov_WH_Reset
	ldmia sp!, {r3, pc}
_0234BC9C:
	bl Dwci_Mov_WH_StateInEndChildMP
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_Mov_WH_Reset
	ldmia sp!, {r3, pc}
_0234BCB0:
	bl Dwci_Mov_WH_StateInEndParentKeyShare
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_Mov_WH_Reset
	ldmia sp!, {r3, pc}
_0234BCC4:
	bl Dwci_Mov_WH_StateInEndParentMP
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	bl Dwci_Mov_WH_Reset
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234BCD8: .word ov02_0235AB64
_0234BCDC: .word ov02_023543F0
_0234BCE0: .word ov02_02354414
	arm_func_end Dwci_Mov_WH_Finalize

	arm_func_start Dwci_Mov_WH_End
Dwci_Mov_WH_End: ; 0x0234BCE4
	stmdb sp!, {r3, lr}
	ldr r0, _0234BD2C ; =ov02_0235AB64
	ldr r0, [r0, #4]
	ldr r0, [r0, #0x40]
	cmp r0, #1
	beq _0234BD00
	bl OS_Terminate
_0234BD00:
	mov r0, #3
	bl Dwci_Mov_WH_ChangeSysState
	ldr r0, _0234BD30 ; =Dwci_Mov_WH_StateOutEnd
	bl WM_End
	cmp r0, #2
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	mov r0, #9
	bl Dwci_Mov_WH_ChangeSysState
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234BD2C: .word ov02_0235AB64
_0234BD30: .word Dwci_Mov_WH_StateOutEnd
	arm_func_end Dwci_Mov_WH_End
