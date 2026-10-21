	.include "asm/macros.inc"
	.include "include/dwcac_makelist.inc"

	.text

	arm_func_start DWCi_AC_MakeSearchList
DWCi_AC_MakeSearchList: ; 0x022D8DCC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #0x10
	bl DWCi_AC_GetMemPtr
	mov r4, r0
	cmp r5, #0
	beq _022D8DFC
	cmp r5, #1
	beq _022D8E1C
	cmp r5, #2
	beq _022D8E34
	b _022D8E58
_022D8DFC:
	add r1, r4, #0x300
	mov r0, #0
	mov r2, #0x144
	bl MIi_CpuClear32
	mov r0, r4
	bl MakeAroundList
	strb r0, [r4, #0xd10]
	b _022D8E58
_022D8E1C:
	bl MakeDifferChannelList
	strb r0, [r4, #0xd10]
	mov r0, r4
	bl CheckDifferChannelStart
	strb r0, [r4, #0xd0f]
	b _022D8E58
_022D8E34:
	add r1, r4, #0x300
	mov r0, #0
	mov r2, #0x144
	bl MIi_CpuClear32
	mov r1, #0
	mov r0, r4
	strb r1, [r4, #0xd0f]
	bl MakeStealthList
	strb r0, [r4, #0xd10]
_022D8E58:
	ldrb r0, [r4, #0xd10]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCi_AC_MakeSearchList

	arm_func_start DWCi_AC_CheckFreespot
DWCi_AC_CheckFreespot: ; 0x022D8E60
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x10
	bl DWCi_AC_GetMemPtr
	ldrb r0, [r0, #0xd0c]
	mov r0, r0, lsl #0x1c
	movs r0, r0, lsr #0x1c
	cmpne r0, #6
	bne _022D8EA0
	ldr r1, _022D8EA8 ; =ov00_02318188
	add r0, r4, #0xc
	mov r2, #8
	bl strncmp
	cmp r0, #0
	moveq r0, #8
	ldmeqia sp!, {r4, pc}
_022D8EA0:
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D8EA8: .word ov00_02318188
	arm_func_end DWCi_AC_CheckFreespot

	arm_func_start MakeAroundList
MakeAroundList: ; 0x022D8EAC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	add r4, r5, #0x300
	bl MakeUserList
	ldrb r1, [r5, #0xd0c]
	mov r5, r0
	mov r0, #0x24
	mla r4, r5, r0, r4
	mov r1, r1, lsl #0x1c
	movs r0, r1, lsr #0x1c
	cmpne r0, #6
	bne _022D8F00
	ldr r0, _022D8F08 ; =ov00_02318188
	add r1, r4, #4
	mov r2, #8
	bl MI_CpuCopy8
	mov r1, #8
	strb r1, [r4, #3]
	add r0, r5, #1
	strb r1, [r4, #1]
	and r5, r0, #0xff
_022D8F00:
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D8F08: .word ov00_02318188
	arm_func_end MakeAroundList

	arm_func_start MakeStealthList
MakeStealthList: ; 0x022D8F0C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	add r5, r6, #0x300
	bl MakeUserList
	ldrb r1, [r6, #0xd0c]
	mov r4, r0
	mov r0, #0x24
	mla r5, r4, r0, r5
	mov r1, r1, lsl #0x1c
	movs r0, r1, lsr #0x1c
	cmpne r0, #4
	bne _022D8F68
	ldr r0, _022D8FEC ; =ov00_02318AF4
	add r1, r5, #4
	mov r2, #8
	bl MI_CpuCopy8
	mov r1, #8
	add r0, r4, #1
	strb r1, [r5, #3]
	mov r1, #6
	strb r1, [r5, #1]
	and r4, r0, #0xff
	add r5, r5, #0x24
_022D8F68:
	ldrb r0, [r6, #0xd0c]
	mov r0, r0, lsl #0x1c
	movs r0, r0, lsr #0x1c
	cmpne r0, #7
	bne _022D8FA8
	ldr r0, _022D8FF0 ; =ov00_02318180
	add r1, r5, #4
	mov r2, #8
	bl MI_CpuCopy8
	mov r1, #8
	add r0, r4, #1
	strb r1, [r5, #3]
	mov r1, #9
	strb r1, [r5, #1]
	and r4, r0, #0xff
	add r5, r5, #0x24
_022D8FA8:
	ldrb r0, [r6, #0xd0c]
	mov r0, r0, lsl #0x1c
	movs r0, r0, lsr #0x1c
	cmpne r0, #8
	bne _022D8FE4
	ldr r0, _022D8FF4 ; =ov00_02318190
	add r1, r5, #4
	mov r2, #0xb
	bl MI_CpuCopy8
	mov r1, #0xb
	add r0, r4, #1
	strb r1, [r5, #3]
	mov r1, #0xa
	strb r1, [r5, #1]
	and r4, r0, #0xff
_022D8FE4:
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022D8FEC: .word ov00_02318AF4
_022D8FF0: .word ov00_02318180
_022D8FF4: .word ov00_02318190
	arm_func_end MakeStealthList

	arm_func_start MakeUserList
MakeUserList: ; 0x022D8FF8
	stmdb sp!, {r4, r5, r6, lr}
	mov r2, #0
	mov r3, r0
	mov r1, r2
	add ip, r0, #0x300
_022D900C:
	ldrb r4, [r0, #0xd0c]
	mov r4, r4, lsl #0x1c
	movs r5, r4, lsr #0x1c
	addne r4, r1, #1
	cmpne r5, r4
	bne _022D90E8
	ldrb r4, [r3, #0xe7]
	cmp r4, #0xff
	beq _022D90E8
	mov r6, #0
_022D9034:
	add r4, r3, r6
	ldrb lr, [r4, #0x40]
	cmp lr, #0
	beq _022D905C
	add r4, r6, #1
	add r5, ip, r6
	and r6, r4, #0xff
	strb lr, [r5, #4]
	cmp r6, #0x20
	blo _022D9034
_022D905C:
	cmp r6, #0
	moveq r4, #0
	beq _022D9074
	strb r6, [ip, #3]
	strb r1, [ip, #1]
	mov r4, #1
_022D9074:
	cmp r4, #0
	ldrb r4, [r3, #0xe7]
	addne r2, r2, #1
	andne r2, r2, #0xff
	addne ip, ip, #0x24
	cmp r4, #1
	bne _022D90E8
	mov r6, #0
_022D9094:
	add r4, r3, r6
	ldrb r5, [r4, #0x60]
	cmp r5, #0
	beq _022D90BC
	add lr, r6, #1
	add r4, ip, r6
	and r6, lr, #0xff
	strb r5, [r4, #4]
	cmp r6, #0x20
	blo _022D9094
_022D90BC:
	cmp r6, #0
	moveq r4, #0
	beq _022D90D8
	strb r6, [ip, #3]
	add lr, r1, #3
	strb lr, [ip, #1]
	mov r4, #1
_022D90D8:
	cmp r4, #0
	addne r2, r2, #1
	andne r2, r2, #0xff
	addne ip, ip, #0x24
_022D90E8:
	add r1, r1, #1
	cmp r1, #3
	add r3, r3, #0x100
	blt _022D900C
	mov r0, r2
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end MakeUserList

	arm_func_start MakeDifferChannelList
MakeDifferChannelList: ; 0x022D9100
	stmdb sp!, {r3, r4, r5, lr}
	ldrb r3, [r0, #0xd12]
	mov r2, #0
	mov r1, r2
	cmp r3, #0
	ble _022D9188
	add r3, r0, #0x47
	mov ip, r0
	add r3, r3, #0x400
_022D9124:
	add r4, r0, r1, lsl #2
	ldrb r4, [r4, #0x444]
	cmp r4, #0
	bne _022D9164
	add lr, ip, #0x400
	ldrh r4, [lr, #0xa6]
	ldrb lr, [r3]
	sub r5, r4, #1
	mov r4, lr, lsl #0x19
	cmp r5, r4, lsr #25
	beq _022D9164
	bic lr, lr, #0x80
	add r2, r2, #1
	strb lr, [r3]
	and r2, r2, #0xff
	b _022D9170
_022D9164:
	ldrb lr, [r3]
	orr lr, lr, #0x80
	strb lr, [r3]
_022D9170:
	ldrb lr, [r0, #0xd12]
	add r1, r1, #1
	add r3, r3, #4
	cmp r1, lr
	add ip, ip, #0xc0
	blt _022D9124
_022D9188:
	mov r0, r2
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end MakeDifferChannelList

	arm_func_start CheckDifferChannelStart
CheckDifferChannelStart: ; 0x022D9190
	ldrb ip, [r0, #0xd12]
	mov r3, #0
	mov r2, r3
	cmp ip, #0
	bls _022D91CC
_022D91A4:
	add r1, r0, r2, lsl #2
	ldrb r1, [r1, #0x447]
	mov r1, r1, lsl #0x18
	movs r1, r1, lsr #0x1f
	moveq r3, r2
	beq _022D91CC
	add r1, r2, #1
	and r2, r1, #0xff
	cmp r2, ip
	blo _022D91A4
_022D91CC:
	mov r0, r3
	bx lr
	arm_func_end CheckDifferChannelStart

