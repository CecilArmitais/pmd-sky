	.include "asm/macros.inc"
	.include "include/overlay_00_02308D68.inc"

	.text

	arm_func_start GpiRemoveBuddyStatus
GpiRemoveBuddyStatus: ; 0x02308D68
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0xc]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #0xc]
	ldr r0, [r4, #8]
	bl gsifree__cfg
	mov r1, #0
	mov r0, r4
	str r1, [r4, #8]
	bl gsifree__cfg
	ldmia sp!, {r4, pc}
	arm_func_end GpiRemoveBuddyStatus

	arm_func_start GpiRemoveBuddyStatusInfo
GpiRemoveBuddyStatusInfo: ; 0x02308D9C
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #8]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #8]
	ldr r0, [r4, #0xc]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #0xc]
	ldr r0, [r4, #0x10]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #0x10]
	ldr r0, [r4, #0x14]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r4, #0x14]
	ldr r0, [r4, #0x38]
	bl ArrayFree
	mov r1, #0
	mov r0, r4
	str r1, [r4, #0x38]
	bl gsifree__cfg
	ldmia sp!, {r4, pc}
	arm_func_end GpiRemoveBuddyStatusInfo

	arm_func_start GpiCanFreeProfile
GpiCanFreeProfile: ; 0x02308E00
	cmp r0, #0
	beq _02308E38
	ldr r1, [r0, #0x10]
	cmp r1, #0
	ldreq r1, [r0, #8]
	cmpeq r1, #0
	ldreq r1, [r0, #0xc]
	cmpeq r1, #0
	ldreq r1, [r0, #0x1c]
	cmpeq r1, #0
	ldreq r0, [r0, #0x14]
	cmpeq r0, #0
	moveq r0, #1
	bxeq lr
_02308E38:
	mov r0, #0
	bx lr
	arm_func_end GpiCanFreeProfile

	arm_func_start GpiStartProfileSearch
GpiStartProfileSearch: ; 0x02308E40
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	mov r5, r1
	ldr r4, [r5, #4]
	mov r1, #0x1000
	mov r6, r0
	add r0, r1, #1
	str r1, [r4, #0xc]
	bl gsimalloc__cfg
	str r0, [r4, #8]
	cmp r0, #0
	bne _02308E88
	ldr r1, _02309000 ; =ov00_0231B95C
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #8
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_02308E88:
	mov r0, #2
	mov r1, #1
	mov r2, #0
	bl SocketCreate
	mvn r1, #0
	str r0, [r4, #4]
	cmp r0, r1
	bne _02308ED4
	ldr r2, _02309004 ; =ov00_0231B96C
	mov r0, r6
	mov r1, #5
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #8
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_02308ED4:
	mov r1, #0
	bl SetSockBlocking
	cmp r0, #0
	bne _02308F10
	ldr r2, _02309008 ; =ov00_0231B994
	mov r0, r6
	mov r1, #5
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #8
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_02308F10:
	ldr r0, _0230900C ; =ov00_0231B91C
	bl SOC_GetHostByName
	cmp r0, #0
	bne _02308F4C
	ldr r2, _02309010 ; =ov00_0231B9C8
	mov r0, r6
	mov r1, #5
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #8
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_02308F4C:
	add r1, sp, #0
	mov r3, #0
	str r3, [r1]
	mov r2, #2
	str r3, [r1, #4]
	strb r2, [sp, #1]
	ldr r2, [r0, #0xc]
	ldr r0, _02309014 ; =0x0000CD74
	ldr r3, [r2]
	mov r2, #8
	ldr r3, [r3]
	str r3, [sp, #4]
	strh r0, [sp, #2]
	ldr r0, [r4, #4]
	bl SocketConnect
	mvn r1, #0
	cmp r0, r1
	bne _02308FE4
	ldr r0, [r4, #4]
	bl GOAGetLastError
	mvn r2, #5
	cmp r0, r2
	subne r1, r2, #0x14
	cmpne r0, r1
	subne r1, r2, #0x46
	cmpne r0, r1
	beq _02308FE4
	ldr r2, _02309018 ; =ov00_0231B9F8
	mov r0, r6
	mov r1, #5
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #8
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_02308FE4:
	mov r0, #1
	str r0, [r5, #0x14]
	bl current_time
	str r0, [r4, #0x148]
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02309000: .word ov00_0231B95C
_02309004: .word ov00_0231B96C
_02309008: .word ov00_0231B994
_0230900C: .word ov00_0231B91C
_02309010: .word ov00_0231B9C8
_02309014: .word 0x0000CD74
_02309018: .word ov00_0231B9F8
	arm_func_end GpiStartProfileSearch

	arm_func_start GpiInitSearchData
GpiInitSearchData: ; 0x0230901C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r0, #0x154
	mov r6, r1
	mov r5, r2
	bl gsimalloc__cfg
	movs r4, r0
	bne _02309050
	ldr r1, _023090C8 ; =ov00_0231B95C
	mov r0, r7
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02309050:
	mov r1, #0
	mov r2, #0x154
	bl memset
	str r5, [r4]
	mvn r0, #0
	str r0, [r4, #4]
	mov r0, #0
	str r0, [r4, #8]
	str r0, [r4, #0x10]
	str r0, [r4, #0x14]
	str r0, [r4, #0xc]
	str r0, [r4, #0x20]
	mov r1, #0x1000
	str r0, [r4, #0x24]
	add r0, r1, #1
	str r1, [r4, #0x1c]
	bl gsimalloc__cfg
	str r0, [r4, #0x18]
	cmp r0, #0
	bne _023090B4
	ldr r1, _023090C8 ; =ov00_0231B95C
	mov r0, r7
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_023090B4:
	mov r0, #0
	str r0, [r4, #0x140]
	str r0, [r4, #0x144]
	str r4, [r6]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_023090C8: .word ov00_0231B95C
	arm_func_end GpiInitSearchData

	arm_func_start GpiStartSearch
GpiStartSearch: ; 0x023090CC
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x10
	mov r5, r0
	ldr r4, [r5]
	ldr ip, [sp, #0x20]
	ldr lr, [r4, #0x238]
	add lr, lr, #1
	str lr, [r4, #0x238]
	stmia sp, {r2, r3}
	mov r2, r1
	add r3, sp, #0xc
	mov r1, #3
	str ip, [sp, #8]
	bl GpiAddOperation
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, [sp, #0xc]
	mov r0, r5
	bl GpiStartProfileSearch
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, [sp, #0xc]
	ldr r0, [r1, #8]
	cmp r0, #0
	beq _02309150
	ldr r1, [r1, #0x18]
	mov r0, r5
	bl gpiProcess
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, pc}
_02309150:
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GpiStartSearch

	arm_func_start GpiProfileSearch
GpiProfileSearch: ; 0x0230915C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #8
	movs r8, r1
	mov sb, r0
	ldrnesb r0, [r8]
	mov r7, r2
	mov r6, r3
	ldr r5, [sp, #0x28]
	ldr r4, [sp, #0x2c]
	cmpne r0, #0
	bne _023091EC
	cmp r6, #0
	ldrnesb r0, [r6]
	cmpne r0, #0
	bne _023091EC
	cmp r5, #0
	ldrnesb r0, [r5]
	cmpne r0, #0
	bne _023091EC
	cmp r4, #0
	ldrnesb r0, [r4]
	cmpne r0, #0
	bne _023091EC
	ldr r0, [sp, #0x30]
	cmp r0, #0
	bne _023091EC
	cmp r7, #0
	ldrnesb r0, [r7]
	cmpne r0, #0
	bne _023091EC
	ldr r1, _02309344 ; =ov00_0231BA20
	mov r0, sb
	bl gpiSetErrorString
	add sp, sp, #8
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_023091EC:
	add r1, sp, #4
	mov r0, sb
	mov r2, #1
	bl GpiInitSearchData
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	cmp r8, #0
	bne _02309220
	ldr r0, [sp, #4]
	mov r1, #0
	strb r1, [r0, #0x28]
	b _02309234
_02309220:
	ldr r0, [sp, #4]
	mov r1, r8
	add r0, r0, #0x28
	mov r2, #0x1f
	bl strzcpy
_02309234:
	cmp r7, #0
	bne _0230924C
	ldr r0, [sp, #4]
	mov r1, #0
	strb r1, [r0, #0x47]
	b _02309260
_0230924C:
	ldr r0, [sp, #4]
	mov r1, r7
	add r0, r0, #0x47
	mov r2, #0x15
	bl strzcpy
_02309260:
	cmp r6, #0
	bne _02309278
	ldr r0, [sp, #4]
	mov r1, #0
	strb r1, [r0, #0x5c]
	b _0230928C
_02309278:
	ldr r0, [sp, #4]
	mov r1, r6
	add r0, r0, #0x5c
	mov r2, #0x33
	bl strzcpy
_0230928C:
	ldr r0, [sp, #4]
	add r0, r0, #0x5c
	bl _strlwr
	cmp r5, #0
	bne _023092B0
	ldr r0, [sp, #4]
	mov r1, #0
	strb r1, [r0, #0x8f]
	b _023092C4
_023092B0:
	ldr r0, [sp, #4]
	mov r1, r5
	add r0, r0, #0x8f
	mov r2, #0x1f
	bl strzcpy
_023092C4:
	cmp r4, #0
	bne _023092DC
	ldr r0, [sp, #4]
	mov r1, #0
	strb r1, [r0, #0xae]
	b _023092F0
_023092DC:
	ldr r0, [sp, #4]
	mov r1, r4
	add r0, r0, #0xae
	mov r2, #0x1f
	bl strzcpy
_023092F0:
	ldr r0, [sp, #0x34]
	ldr r2, [sp, #0x30]
	ldr r1, [sp, #4]
	cmp r0, #0
	movlt r0, #0
	strlt r0, [sp, #0x34]
	str r2, [r1, #0x134]
	ldr r2, [sp, #0x34]
	ldr r1, [sp, #4]
	ldr r0, [sp, #0x40]
	str r2, [r1, #0x138]
	str r0, [sp]
	ldr r1, [sp, #4]
	ldr r2, [sp, #0x38]
	ldr r3, [sp, #0x3c]
	mov r0, sb
	bl GpiStartSearch
	cmp r0, #0
	moveq r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_02309344: .word ov00_0231BA20
	arm_func_end GpiProfileSearch

	arm_func_start GpiOthersBuddyList
GpiOthersBuddyList: ; 0x02309348
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	mov r6, r1
	mov r5, r2
	add r1, sp, #4
	mov r2, #9
	mov r7, r0
	mov r4, r3
	bl GpiInitSearchData
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [sp, #4]
	ldr r0, [sp, #0x24]
	str r6, [r1, #0x14c]
	ldr r1, [sp, #4]
	ldr r3, [sp, #0x20]
	str r5, [r1, #0x150]
	str r0, [sp]
	ldr r1, [sp, #4]
	mov r0, r7
	mov r2, r4
	bl GpiStartSearch
	cmp r0, #0
	moveq r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GpiOthersBuddyList

	arm_func_start GpiProcessSearch
GpiProcessSearch: ; 0x023093B4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xcc
	sub sp, sp, #0x400
	mov sl, r0
	ldr r0, [sl]
	str r1, [sp, #0x1c]
	ldr r1, [r1, #8]
	str r0, [sp, #0x2c]
	ldr r0, [sp, #0x1c]
	cmp r1, #0
	movne r4, #1
	moveq r4, #0
	ldr r6, [r0, #4]
	cmp r1, #0
	bne _02309440
	bl current_time
	ldr r2, [r6, #0x148]
	ldr r1, _0230A144 ; =0x0000EA60
	sub r0, r0, r2
	cmp r0, r1
	bls _02309440
	ldr r1, _0230A148 ; =0x00000D02
	mov r3, #1
	ldr r2, _0230A14C ; =ov00_0231BA34
	mov r0, sl
	str r3, [r6, #0x144]
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #0
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02309440:
	mov r1, #1
	ldr r0, _0230A150 ; =ov00_0231BA4C
	str r1, [sp]
	str r0, [sp, #4]
	ldr r1, [r6, #4]
	add r3, sp, #0x74
	mov r0, sl
	add r2, r6, #0x18
	bl GpiSendFromBuffer
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #0x1c]
	ldr r0, [r0, #0x14]
	cmp r0, #1
	bne _02309C8C
	ldr r1, [r6, #4]
	add r2, sp, #0x88
	mov r0, sl
	bl GpiCheckSocketConnect
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #0x88]
	cmp r0, #4
	bne _023094E0
	ldr r1, _0230A154 ; =0x00000D01
	ldr r2, _0230A158 ; =ov00_0231BA50
	mov r0, sl
	bl gpiSetError
	mov r0, sl
	mov r1, #4
	mov r2, #0
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #4
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023094E0:
	cmp r0, #3
	bne _0230B46C
	ldr r0, [r6]
	cmp r0, #1
	bne _023096CC
	ldr r2, _0230A15C ; =ov00_0231BA7C
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A160 ; =ov00_0231BA88
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [sp, #0x2c]
	add r1, r6, #0x18
	ldr r2, [r0, #0x198]
	mov r0, sl
	bl gpiAppendIntToBuffer
	ldr r2, _0230A164 ; =ov00_0231BA94
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a0]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A168 ; =ov00_0231BAA0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x60c]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A16C ; =ov00_0231BAB0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a4]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldrsb r0, [r6, #0x28]
	cmp r0, #0
	beq _023095C0
	ldr r2, _0230A170 ; =ov00_0231BABC
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x28
	bl gpiAppendStringToBuffer
_023095C0:
	ldrsb r0, [r6, #0x47]
	cmp r0, #0
	beq _023095EC
	ldr r2, _0230A174 ; =ov00_0231BAC4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x47
	bl gpiAppendStringToBuffer
_023095EC:
	ldrsb r0, [r6, #0x5c]
	cmp r0, #0
	beq _02309618
	ldr r2, _0230A178 ; =ov00_0231BAD4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x5c
	bl gpiAppendStringToBuffer
_02309618:
	ldrsb r0, [r6, #0x8f]
	cmp r0, #0
	beq _02309644
	ldr r2, _0230A17C ; =ov00_0231BADC
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x8f
	bl gpiAppendStringToBuffer
_02309644:
	ldrsb r0, [r6, #0xae]
	cmp r0, #0
	beq _02309670
	ldr r2, _0230A180 ; =ov00_0231BAE8
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0xae
	bl gpiAppendStringToBuffer
_02309670:
	ldr r0, [r6, #0x134]
	cmp r0, #0
	beq _0230969C
	ldr r2, _0230A184 ; =ov00_0231BAF4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [r6, #0x134]
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
_0230969C:
	ldr r0, [r6, #0x138]
	cmp r0, #0
	ble _02309C4C
	ldr r2, _0230A188 ; =ov00_0231BB00
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [r6, #0x138]
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	b _02309C4C
_023096CC:
	cmp r0, #2
	bne _0230972C
	ldr r2, _0230A18C ; =ov00_0231BB08
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A178 ; =ov00_0231BAD4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x5c
	bl gpiAppendStringToBuffer
	ldr r2, _0230A16C ; =ov00_0231BAB0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a4]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	b _02309C4C
_0230972C:
	cmp r0, #3
	bne _023097DC
	ldr r2, _0230A190 ; =ov00_0231BB10
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A178 ; =ov00_0231BAD4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x5c
	bl gpiAppendStringToBuffer
	add r0, r6, #0xcd
	add r1, sp, #0x9c
	bl PasswordEncryptString
	ldr r2, _0230A194 ; =ov00_0231BB18
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, sp, #0x9c
	bl gpiAppendStringToBuffer
	ldr r2, _0230A168 ; =ov00_0231BAA0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x60c]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A16C ; =ov00_0231BAB0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a4]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	b _02309C4C
_023097DC:
	cmp r0, #4
	bne _02309860
	ldr r2, _0230A198 ; =ov00_0231BB24
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A160 ; =ov00_0231BA88
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [sp, #0x2c]
	add r1, r6, #0x18
	ldr r2, [r0, #0x198]
	mov r0, sl
	bl gpiAppendIntToBuffer
	ldr r2, _0230A164 ; =ov00_0231BA94
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a0]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A19C ; =ov00_0231BB30
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [r6, #0x13c]
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	b _02309C4C
_02309860:
	cmp r0, #5
	bne _0230990C
	ldr r2, _0230A1A0 ; =ov00_0231BB3C
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A170 ; =ov00_0231BABC
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x28
	bl gpiAppendStringToBuffer
	ldr r2, _0230A178 ; =ov00_0231BAD4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x5c
	bl gpiAppendStringToBuffer
	ldr r2, _0230A16C ; =ov00_0231BAB0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a4]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	add r0, r6, #0xcd
	add r1, sp, #0x9c
	bl PasswordEncryptString
	ldr r2, _0230A194 ; =ov00_0231BB18
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, sp, #0x9c
	bl gpiAppendStringToBuffer
	b _02309C4C
_0230990C:
	cmp r0, #6
	bne _02309A4C
	ldr r2, _0230A1A4 ; =ov00_0231BB44
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A170 ; =ov00_0231BABC
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x28
	bl gpiAppendStringToBuffer
	ldr r2, _0230A178 ; =ov00_0231BAD4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x5c
	bl gpiAppendStringToBuffer
	add r0, r6, #0xcd
	add r1, sp, #0x9c
	bl PasswordEncryptString
	ldr r2, _0230A194 ; =ov00_0231BB18
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, sp, #0x9c
	bl gpiAppendStringToBuffer
	ldr r2, _0230A1A8 ; =ov00_0231BB50
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x608]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A168 ; =ov00_0231BAA0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x60c]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A174 ; =ov00_0231BAC4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x47
	bl gpiAppendStringToBuffer
	ldrsb r0, [r6, #0xec]
	cmp r0, #0
	beq _02309A24
	ldr r2, _0230A1AC ; =ov00_0231BB5C
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0xec
	bl gpiAppendStringToBuffer
_02309A24:
	ldr r2, _0230A16C ; =ov00_0231BAB0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [sp, #0x2c]
	add r1, r6, #0x18
	ldr r2, [r0, #0x1a4]
	mov r0, sl
	bl gpiAppendIntToBuffer
	b _02309C4C
_02309A4C:
	cmp r0, #7
	bne _02309AD4
	ldr r2, _0230A1B0 ; =ov00_0231BB64
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A160 ; =ov00_0231BA88
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [sp, #0x2c]
	add r1, r6, #0x18
	ldr r2, [r0, #0x198]
	mov r0, sl
	bl gpiAppendIntToBuffer
	ldr r2, _0230A164 ; =ov00_0231BA94
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a0]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A168 ; =ov00_0231BAA0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x60c]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	b _02309C4C
_02309AD4:
	cmp r0, #9
	bne _02309BF0
	ldr r2, _0230A1B4 ; =ov00_0231BB70
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A160 ; =ov00_0231BA88
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [sp, #0x2c]
	add r1, r6, #0x18
	ldr r2, [r0, #0x198]
	mov r0, sl
	bl gpiAppendIntToBuffer
	ldr r2, _0230A164 ; =ov00_0231BA94
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a0]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A1B8 ; =ov00_0231BB80
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [r6, #0x150]
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A1BC ; =ov00_0231BB8C
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [r6, #0x14c]
	cmp r0, #0
	beq _02309BC8
	ldr r2, [r0]
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r0, [r6, #0x150]
	mov r5, #1
	cmp r0, #1
	ble _02309BC8
	ldr r7, _0230A1C0 ; =ov00_0231BB94
_02309B94:
	mov r0, sl
	mov r2, r7
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r1, [r6, #0x14c]
	mov r0, sl
	ldr r2, [r1, r5, lsl #2]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r0, [r6, #0x150]
	add r5, r5, #1
	cmp r5, r0
	blt _02309B94
_02309BC8:
	ldr r2, _0230A168 ; =ov00_0231BAA0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [sp, #0x2c]
	add r1, r6, #0x18
	ldr r2, [r0, #0x60c]
	mov r0, sl
	bl gpiAppendIntToBuffer
	b _02309C4C
_02309BF0:
	cmp r0, #8
	bne _02309C4C
	ldr r2, _0230A1C4 ; =ov00_0231BB98
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A1C8 ; =ov00_0231BBA8
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x47
	bl gpiAppendStringToBuffer
	ldr r2, _0230A168 ; =ov00_0231BAA0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x60c]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
_02309C4C:
	ldr r2, _0230A1CC ; =ov00_0231BBB8
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A1D0 ; =ov00_02328804
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A1D4 ; =ov00_0231BBC4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [sp, #0x1c]
	mov r1, #4
	str r1, [r0, #0x14]
	b _0230B46C
_02309C8C:
	cmp r0, #4
	bne _0230B46C
	add r1, sp, #0x74
	ldr r0, _0230A150 ; =ov00_0231BA4C
	str r1, [sp]
	str r0, [sp, #4]
	ldr r1, [r6, #4]
	add r3, sp, #0x78
	mov r0, sl
	add r2, r6, #8
	bl GpiRecvToBuffer
	cmp r0, #0
	beq _02309D00
	cmp r0, #3
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230A154 ; =0x00000D01
	ldr r2, _0230A1D8 ; =ov00_0231BBCC
	mov r0, sl
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #0
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02309D00:
	ldr r0, [sp, #0x1c]
	ldr r0, [r0, #8]
	cmp r0, #0
	beq _02309D60
	bl current_time
	ldr r2, [r6, #0x148]
	ldr r1, _0230A144 ; =0x0000EA60
	sub r0, r0, r2
	cmp r0, r1
	bls _02309D60
	ldr r1, _0230A148 ; =0x00000D02
	mov r3, #1
	ldr r2, _0230A14C ; =ov00_0231BA34
	mov r0, sl
	str r3, [r6, #0x144]
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #0
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02309D60:
	ldr r0, [r6, #8]
	ldr r1, _0230A1D4 ; =ov00_0231BBC4
	bl strstr
	cmp r0, #0
	beq _0230B46C
	mov r0, #0
	str r0, [sp, #0x84]
	ldr r0, [sp, #0x1c]
	mov r1, #5
	str r1, [r0, #0x14]
	ldr r1, [r6, #8]
	mov r0, sl
	mov r2, #1
	bl gpiCheckForError
	cmp r0, #0
	beq _02309DB8
	add sp, sp, #0xcc
	mov r0, #1
	str r0, [r6, #0x144]
	add sp, sp, #0x400
	mov r0, #4
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02309DB8:
	ldr r0, [r6]
	cmp r0, #1
	bne _0230A214
	ldr r1, _0230A1DC ; =0x00000601
	mov r0, #0
	add r4, sp, #0x200
	str r0, [sp, #0x30]
	str r0, [sp, #0x8c]
	str r0, [sp, #0x90]
	str r0, [sp, #0x98]
	str r1, [sp, #0x94]
	add r4, r4, #0xc9
	add r5, sp, #0xc9
	add fp, sp, #0x84
_02309DF0:
	str r5, [sp]
	ldr r1, [r6, #8]
	mov r0, sl
	mov r2, fp
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230A1E0 ; =ov00_0231BBF8
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _02309E8C
	str r5, [sp]
	ldr r1, [r6, #8]
	mov r0, sl
	mov r2, fp
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230A1E4 ; =ov00_0231BC00
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _02309E80
	ldr r1, _0230A1E8 ; =ov00_0231BC08
	mov r0, r5
	bl strcmp
	cmp r0, #0
	movne r0, #0x600
	strne r0, [sp, #0x94]
_02309E80:
	mov r0, #1
	str r0, [sp, #0x30]
	b _0230A078
_02309E8C:
	ldr r1, _0230A1EC ; =ov00_0231BC0C
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A048
	ldr r1, [sp, #0x90]
	ldr r0, [sp, #0x98]
	add r2, r1, #1
	mov r1, #0xac
	mul r1, r2, r1
	str r2, [sp, #0x90]
	bl gsirealloc
	movs r7, r0
	str r7, [sp, #0x98]
	bne _02309EE4
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02309EE4:
	ldr r0, [sp, #0x90]
	mov r1, #0
	sub r2, r0, #1
	mov r0, #0xac
	mul r8, r2, r0
	add sb, r7, r8
	mov r0, sb
	mov r2, #0xac
	bl memset
	mov r0, r5
	bl atoi
	str r0, [r7, r8]
	mov r8, #0
_02309F18:
	ldr r7, [sp, #0x84]
	mov r0, sl
	str r5, [sp]
	ldr r1, [r6, #8]
	mov r2, fp
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230A1F4 ; =ov00_0231BC10
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _02309F6C
	add r0, sb, #4
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy
	b _0230A03C
_02309F6C:
	ldr r1, _0230A1F8 ; =ov00_0231BC18
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _02309F94
	add r0, sb, #0x23
	mov r1, r5
	mov r2, #0x15
	bl strzcpy
	b _0230A03C
_02309F94:
	ldr r1, _0230A1FC ; =ov00_0231BC24
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _02309FBC
	add r0, sb, #0x38
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy
	b _0230A03C
_02309FBC:
	ldr r1, _0230A200 ; =ov00_0231BC30
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _02309FE4
	add r0, sb, #0x57
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy
	b _0230A03C
_02309FE4:
	ldr r1, _0230A204 ; =ov00_0231BC3C
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A00C
	add r0, sb, #0x76
	mov r1, r5
	mov r2, #0x33
	bl strzcpy
	b _0230A03C
_0230A00C:
	ldr r1, _0230A1EC ; =ov00_0231BC0C
	mov r0, r4
	bl strcmp
	cmp r0, #0
	beq _0230A034
	ldr r1, _0230A1E0 ; =ov00_0231BBF8
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A03C
_0230A034:
	str r7, [sp, #0x84]
	mov r8, #1
_0230A03C:
	cmp r8, #0
	beq _02309F18
	b _0230A078
_0230A048:
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A078:
	ldr r0, [sp, #0x30]
	cmp r0, #0
	beq _02309DF0
	ldr r0, [sp, #0x1c]
	ldr r4, [sp, #0x94]
	ldr r3, [r0, #0xc]
	ldr r2, [r0, #0x10]
	str r3, [sp, #0x7c]
	str r2, [sp, #0x80]
	cmp r3, #0
	beq _0230A0B0
	add r1, sp, #0x8c
	mov r0, sl
	blx r3
_0230A0B0:
	cmp r4, #0x600
	ldreq r0, [sp, #0x94]
	cmpeq r0, #0x600
	bne _0230A130
	add r0, r6, #0x8f
	str r0, [sp]
	add r0, r6, #0xae
	str r0, [sp, #4]
	ldr r1, [r6, #0x134]
	mov r0, sl
	str r1, [sp, #8]
	ldr r3, [sp, #0x90]
	ldr r2, [r6, #0x138]
	add r1, r6, #0x28
	add r2, r3, r2
	str r2, [sp, #0xc]
	ldr r2, [sp, #0x1c]
	ldr r3, [r2, #8]
	add r2, r6, #0x47
	str r3, [sp, #0x10]
	ldr r3, [sp, #0x1c]
	ldr r4, [r3, #0xc]
	add r3, r6, #0x5c
	str r4, [sp, #0x14]
	ldr r4, [sp, #0x1c]
	ldr r4, [r4, #0x10]
	str r4, [sp, #0x18]
	bl GpiProfileSearch
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A130:
	ldr r0, [sp, #0x98]
	bl gsifree__cfg
	mov r0, #0
	str r0, [sp, #0x98]
	b _0230B460
	.align 2, 0
_0230A144: .word 0x0000EA60
_0230A148: .word 0x00000D02
_0230A14C: .word ov00_0231BA34
_0230A150: .word ov00_0231BA4C
_0230A154: .word 0x00000D01
_0230A158: .word ov00_0231BA50
_0230A15C: .word ov00_0231BA7C
_0230A160: .word ov00_0231BA88
_0230A164: .word ov00_0231BA94
_0230A168: .word ov00_0231BAA0
_0230A16C: .word ov00_0231BAB0
_0230A170: .word ov00_0231BABC
_0230A174: .word ov00_0231BAC4
_0230A178: .word ov00_0231BAD4
_0230A17C: .word ov00_0231BADC
_0230A180: .word ov00_0231BAE8
_0230A184: .word ov00_0231BAF4
_0230A188: .word ov00_0231BB00
_0230A18C: .word ov00_0231BB08
_0230A190: .word ov00_0231BB10
_0230A194: .word ov00_0231BB18
_0230A198: .word ov00_0231BB24
_0230A19C: .word ov00_0231BB30
_0230A1A0: .word ov00_0231BB3C
_0230A1A4: .word ov00_0231BB44
_0230A1A8: .word ov00_0231BB50
_0230A1AC: .word ov00_0231BB5C
_0230A1B0: .word ov00_0231BB64
_0230A1B4: .word ov00_0231BB70
_0230A1B8: .word ov00_0231BB80
_0230A1BC: .word ov00_0231BB8C
_0230A1C0: .word ov00_0231BB94
_0230A1C4: .word ov00_0231BB98
_0230A1C8: .word ov00_0231BBA8
_0230A1CC: .word ov00_0231BBB8
_0230A1D0: .word ov00_02328804
_0230A1D4: .word ov00_0231BBC4
_0230A1D8: .word ov00_0231BBCC
_0230A1DC: .word 0x00000601
_0230A1E0: .word ov00_0231BBF8
_0230A1E4: .word ov00_0231BC00
_0230A1E8: .word ov00_0231BC08
_0230A1EC: .word ov00_0231BC0C
_0230A1F0: .word ov00_0231B95C
_0230A1F4: .word ov00_0231BC10
_0230A1F8: .word ov00_0231BC18
_0230A1FC: .word ov00_0231BC24
_0230A200: .word ov00_0231BC30
_0230A204: .word ov00_0231BC3C
_0230A208: .word ov00_0231BC44
_0230A20C: .word ov00_0231BC6C
_0230A210: .word ov00_0231BC70
_0230A214:
	cmp r0, #2
	bne _0230A340
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x34]
	str r0, [sp, #0x38]
	cmp r1, #0
	beq _0230B460
	add r0, sp, #0xc9
	str r0, [sp]
	add r3, sp, #0x200
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	add r3, r3, #0xc9
	mov r0, sl
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x200
	ldr r1, _0230A20C ; =ov00_0231BC6C
	add r0, r0, #0xc9
	bl strcmp
	cmp r0, #0
	beq _0230A2B0
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A2B0:
	mov r0, #0x3c
	bl gsimalloc__cfg
	movs r4, r0
	bne _0230A2DC
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A2DC:
	mov r0, #0
	str r0, [r4]
	add r0, r4, #4
	add r1, r6, #0x5c
	mov r2, #0x33
	bl strzcpy
	ldrsb r0, [sp, #0xc9]
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x34
	cmp r0, #0x30
	moveq r0, #0
	movne r0, #1
	str r0, [r4, #0x38]
	str r1, [sp]
	mov r1, #0
	str r1, [sp, #4]
	mov r0, sl
	mov r3, r4
	ldmia r2, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _0230B460
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A340:
	cmp r0, #3
	bne _0230A654
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x3c]
	str r0, [sp, #0x40]
	cmp r1, #0
	beq _0230B460
	mov r0, #0x44
	bl gsimalloc__cfg
	movs r8, r0
	bne _0230A390
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A390:
	mov r2, #0
	add r0, r8, #4
	add r1, r6, #0x5c
	str r2, [r8]
	bl strcpy
	mov r1, #0
	str r1, [r8, #0x38]
	str r1, [r8, #0x3c]
	add r3, sp, #0x200
	add r0, sp, #0xc9
	str r1, [r8, #0x40]
	str r0, [sp]
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	add r3, r3, #0xc9
	mov r0, sl
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x200
	ldr r1, _0230A210 ; =ov00_0231BC70
	add r0, r0, #0xc9
	bl strcmp
	cmp r0, #0
	beq _0230A42C
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A42C:
	add r4, sp, #0x200
	ldr fp, _0230A1F4 ; =ov00_0231BC10
	mov sb, #0
	add r4, r4, #0xc9
	add r7, sp, #0xc9
	add r5, sp, #0x84
_0230A444:
	str r7, [sp]
	ldr r1, [r6, #8]
	mov r0, sl
	mov r2, r5
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r4
	mov r1, fp
	bl strcmp
	cmp r0, #0
	bne _0230A51C
	ldr r0, [r8, #0x3c]
	ldr r1, [r8, #0x38]
	add r1, r1, #1
	mov r1, r1, lsl #2
	bl gsirealloc
	cmp r0, #0
	bne _0230A4B8
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A4B8:
	str r0, [r8, #0x3c]
	mov r0, #0x1f
	bl gsimalloc__cfg
	cmp r0, #0
	bne _0230A4E8
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A4E8:
	ldr r3, [r8, #0x3c]
	ldr r2, [r8, #0x38]
	mov r1, r7
	str r0, [r3, r2, lsl #2]
	ldr r3, [r8, #0x3c]
	ldr r0, [r8, #0x38]
	mov r2, #0x1f
	ldr r0, [r3, r0, lsl #2]
	bl strzcpy
	ldr r0, [r8, #0x38]
	add r0, r0, #1
	str r0, [r8, #0x38]
	b _0230A614
_0230A51C:
	ldr r1, _0230A1F8 ; =ov00_0231BC18
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A5CC
	ldr r0, [r8, #0x38]
	cmp r0, #0
	ble _0230A614
	mov r1, r0, lsl #2
	ldr r0, [r8, #0x40]
	bl gsirealloc
	cmp r0, #0
	bne _0230A56C
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A56C:
	str r0, [r8, #0x40]
	mov r0, #0x15
	bl gsimalloc__cfg
	cmp r0, #0
	bne _0230A59C
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A59C:
	ldr r3, [r8, #0x40]
	ldr r2, [r8, #0x38]
	mov r1, r7
	add r2, r3, r2, lsl #2
	str r0, [r2, #-4]
	ldr r3, [r8, #0x40]
	ldr r0, [r8, #0x38]
	mov r2, #0x15
	add r0, r3, r0, lsl #2
	ldr r0, [r0, #-4]
	bl strzcpy
	b _0230A614
_0230A5CC:
	ldr r1, _0230B494 ; =ov00_0231BC74
	mov r0, r4
	bl strcmp
	cmp r0, #0
	moveq sb, #1
	beq _0230A614
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A614:
	cmp sb, #0
	beq _0230A444
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x3c
	str r1, [sp]
	mov r1, #3
	str r1, [sp, #4]
	mov r0, sl
	mov r3, r8
	ldmia r2, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _0230B460
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A654:
	cmp r0, #4
	bne _0230A8EC
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x44]
	str r0, [sp, #0x48]
	cmp r1, #0
	beq _0230B460
	mov r0, #0x10
	bl gsimalloc__cfg
	movs fp, r0
	bne _0230A6A4
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A6A4:
	ldr r1, [r6, #0x13c]
	mov r0, #0
	stmia fp, {r0, r1}
	str r0, [fp, #8]
	add r4, sp, #0x200
	str r0, [sp, #0x20]
	str r0, [fp, #0xc]
	add r4, r4, #0xc9
	add r5, sp, #0xc9
_0230A6C8:
	str r5, [sp]
	ldr r1, [r6, #8]
	mov r0, sl
	add r2, sp, #0x84
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230B498 ; =ov00_0231BC7C
	mov r0, r4
	bl strcmp
	cmp r0, #0
	moveq r0, #1
	streq r0, [sp, #0x20]
	beq _0230A8A8
	ldr r1, _0230B49C ; =ov00_0231BC84
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A878
	ldr r0, [fp, #8]
	add r2, r0, #1
	mov r0, #0x128
	mul r1, r2, r0
	str r2, [fp, #8]
	ldr r0, [fp, #0xc]
	bl gsirealloc
	str r0, [fp, #0xc]
	movs r8, r0
	bne _0230A764
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A764:
	ldr r0, [fp, #8]
	mov r1, #0
	sub r2, r0, #1
	mov r0, #0x128
	mul sb, r2, r0
	add r7, r8, sb
	mov r0, r7
	mov r2, #0x128
	bl memset
	mov r0, #1
	str r0, [r7, #0x24]
	mov r0, r5
	bl atoi
	str r0, [r8, sb]
	mov r8, #0
_0230A7A0:
	ldr sb, [sp, #0x84]
	mov r0, sl
	str r5, [sp]
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230B4A0 ; =ov00_0231BC88
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A7F4
	add r0, r7, #0x28
	mov r1, r5
	mov r2, #0x100
	bl strzcpy
	b _0230A818
_0230A7F4:
	ldr r1, _0230A1F4 ; =ov00_0231BC10
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A818
	add r0, r7, #4
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy
_0230A818:
	ldr r1, _0230B4A4 ; =ov00_0231BC90
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A83C
	mov r0, r5
	bl atoi
	str r0, [r7, #0x24]
	b _0230A86C
_0230A83C:
	ldr r1, _0230B49C ; =ov00_0231BC84
	mov r0, r4
	bl strcmp
	cmp r0, #0
	beq _0230A864
	ldr r1, _0230B498 ; =ov00_0231BC7C
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A86C
_0230A864:
	str sb, [sp, #0x84]
	mov r8, #1
_0230A86C:
	cmp r8, #0
	beq _0230A7A0
	b _0230A8A8
_0230A878:
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A8A8:
	ldr r0, [sp, #0x20]
	cmp r0, #0
	beq _0230A6C8
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x44
	str r1, [sp]
	mov r1, #4
	str r1, [sp, #4]
	mov r0, sl
	mov r3, fp
	ldmia r2, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _0230B460
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A8EC:
	cmp r0, #5
	bne _0230AA64
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x4c]
	str r0, [sp, #0x50]
	cmp r1, #0
	beq _0230B460
	add r0, sp, #0xc9
	str r0, [sp]
	add r3, sp, #0x200
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	add r3, r3, #0xc9
	mov r0, sl
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x200
	ldr r1, _0230B4A8 ; =ov00_0231BC9C
	add r0, r0, #0xc9
	bl strcmp
	cmp r0, #0
	beq _0230A988
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A988:
	add r0, sp, #0xc9
	bl atoi
	movs r4, r0
	beq _0230A9A8
	ldr r0, [sp, #0x2c]
	mov r5, #0
	str r4, [r0, #0x5b8]
	b _0230AA00
_0230A9A8:
	ldr r0, [r6, #8]
	ldr r1, _0230B4AC ; =ov00_0231BCA0
	add r2, sp, #0xc9
	mov r3, #0x200
	bl gpiValueForKey
	cmp r0, #0
	bne _0230A9F4
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A9F4:
	add r0, sp, #0xc9
	bl atoi
	mov r5, r0
_0230AA00:
	mov r0, #8
	bl gsimalloc__cfg
	movs r3, r0
	bne _0230AA2C
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AA2C:
	stmia r3, {r4, r5}
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x4c
	str r1, [sp]
	mov r1, #0
	str r1, [sp, #4]
	mov r0, sl
	ldmia r2, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _0230B460
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AA64:
	cmp r0, #6
	bne _0230ABE0
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x54]
	str r0, [sp, #0x58]
	cmp r1, #0
	beq _0230B460
	add r0, sp, #0xc9
	str r0, [sp]
	add r3, sp, #0x200
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	add r3, r3, #0xc9
	mov r0, sl
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x200
	ldr r1, _0230B4B0 ; =ov00_0231BCA8
	add r0, r0, #0xc9
	bl strcmp
	cmp r0, #0
	beq _0230AB00
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AB00:
	add r0, sp, #0xc9
	bl atoi
	movs r4, r0
	ldrne r0, [sp, #0x2c]
	ldr r1, _0230B4AC ; =ov00_0231BCA0
	strne r4, [r0, #0x5b8]
	ldr r0, [r6, #8]
	add r2, sp, #0xc9
	mov r3, #0x200
	bl gpiValueForKey
	cmp r0, #0
	bne _0230AB70
	cmp r4, #0
	bne _0230AB68
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AB68:
	mov r5, #0
	b _0230AB7C
_0230AB70:
	add r0, sp, #0xc9
	bl atoi
	mov r5, r0
_0230AB7C:
	mov r0, #8
	bl gsimalloc__cfg
	movs r3, r0
	bne _0230ABA8
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230ABA8:
	stmia r3, {r4, r5}
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x54
	str r1, [sp]
	mov r1, #0
	str r1, [sp, #4]
	mov r0, sl
	ldmia r2, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _0230B460
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230ABE0:
	cmp r0, #7
	bne _0230AF48
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x5c]
	str r0, [sp, #0x60]
	cmp r1, #0
	beq _0230B460
	mov r0, #0xc
	bl gsimalloc__cfg
	movs fp, r0
	bne _0230AC30
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AC30:
	mov r1, #0
	str r1, [fp]
	str r1, [fp, #4]
	add r0, sp, #0xc9
	str r1, [fp, #8]
	str r0, [sp]
	add r3, sp, #0x200
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	add r3, r3, #0xc9
	mov r0, sl
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x200
	ldr r1, _0230B4B4 ; =ov00_0231BCAC
	add r0, r0, #0xc9
	bl strcmp
	cmp r0, #0
	beq _0230ACB8
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230ACB8:
	mov r0, #0
	add r4, sp, #0x200
	str r0, [sp, #0x24]
	add r4, r4, #0xc9
	add r5, sp, #0xc9
_0230ACCC:
	str r5, [sp]
	ldr r1, [r6, #8]
	mov r0, sl
	add r2, sp, #0x84
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230B4B8 ; =ov00_0231BCB4
	mov r0, r4
	bl strcmp
	cmp r0, #0
	moveq r0, #1
	streq r0, [sp, #0x24]
	beq _0230AF04
	ldr r1, _0230B4BC ; =ov00_0231BCBC
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230AED4
	ldr r1, [fp, #4]
	ldr r0, [fp, #8]
	add r2, r1, #1
	mov r1, #0xac
	mul r1, r2, r1
	bl gsirealloc
	cmp r0, #0
	bne _0230AD60
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AD60:
	str r0, [fp, #8]
	ldr r2, [fp, #4]
	mov r8, r0
	mov r0, #0xac
	mul sb, r2, r0
	add r7, r8, sb
	mov r1, #0
	mov r0, r7
	mov r2, #0xac
	bl memset
	ldr r1, [fp, #4]
	mov r0, r5
	add r1, r1, #1
	str r1, [fp, #4]
	bl atoi
	str r0, [r8, sb]
	mov r8, #0
_0230ADA4:
	ldr sb, [sp, #0x84]
	mov r0, sl
	str r5, [sp]
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230A1F4 ; =ov00_0231BC10
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230ADF8
	add r0, r7, #4
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy
	b _0230AEC8
_0230ADF8:
	ldr r1, _0230A1F8 ; =ov00_0231BC18
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230AE20
	add r0, r7, #0x23
	mov r1, r5
	mov r2, #0x15
	bl strzcpy
	b _0230AEC8
_0230AE20:
	ldr r1, _0230B4C0 ; =ov00_0231BCC0
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230AE48
	add r0, r7, #0x38
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy
	b _0230AEC8
_0230AE48:
	ldr r1, _0230B4C4 ; =ov00_0231BCC8
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230AE70
	add r0, r7, #0x57
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy
	b _0230AEC8
_0230AE70:
	ldr r1, _0230A204 ; =ov00_0231BC3C
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230AE98
	add r0, r7, #0x76
	mov r1, r5
	mov r2, #0x33
	bl strzcpy
	b _0230AEC8
_0230AE98:
	ldr r1, _0230B4BC ; =ov00_0231BCBC
	mov r0, r4
	bl strcmp
	cmp r0, #0
	beq _0230AEC0
	ldr r1, _0230B4B8 ; =ov00_0231BCB4
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230AEC8
_0230AEC0:
	str sb, [sp, #0x84]
	mov r8, #1
_0230AEC8:
	cmp r8, #0
	beq _0230ADA4
	b _0230AF04
_0230AED4:
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AF04:
	ldr r0, [sp, #0x24]
	cmp r0, #0
	beq _0230ACCC
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x5c
	str r1, [sp]
	mov r1, #8
	str r1, [sp, #4]
	mov r0, sl
	mov r3, fp
	ldmia r2, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _0230B460
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AF48:
	cmp r0, #9
	bne _0230B220
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x64]
	str r0, [sp, #0x68]
	cmp r1, #0
	beq _0230B460
	mov r0, #0xc
	bl gsimalloc__cfg
	movs fp, r0
	bne _0230AF98
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AF98:
	mov r1, #0
	str r1, [fp]
	str r1, [fp, #4]
	add r0, sp, #0xc9
	str r1, [fp, #8]
	str r0, [sp]
	add r3, sp, #0x200
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	add r3, r3, #0xc9
	mov r0, sl
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x200
	ldr r1, _0230B4C8 ; =ov00_0231BCD0
	add r0, r0, #0xc9
	bl strcmp
	cmp r0, #0
	beq _0230B020
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B020:
	mov r0, #0
	add r4, sp, #0x200
	str r0, [sp, #0x28]
	add r4, r4, #0xc9
	add r5, sp, #0xc9
_0230B034:
	str r5, [sp]
	ldr r1, [r6, #8]
	mov r0, sl
	add r2, sp, #0x84
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230B4CC ; =ov00_0231BCDC
	mov r0, r4
	bl strcmp
	cmp r0, #0
	moveq r0, #1
	streq r0, [sp, #0x28]
	beq _0230B1DC
	ldr r1, _0230B4BC ; =ov00_0231BCBC
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230B1AC
	ldr r1, [fp, #4]
	ldr r0, [fp, #8]
	add r2, r1, #1
	mov r1, #0x1c
	mul r1, r2, r1
	bl gsirealloc
	cmp r0, #0
	bne _0230B0C8
	ldr r1, _0230B4D0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B0C8:
	str r0, [fp, #8]
	ldr r3, [fp, #4]
	mov r1, #0x1c
	mla r7, r3, r1, r0
	mov r2, #7
	mov r1, r7
_0230B0E0:
	mov r0, #0
	strb r0, [r1]
	strb r0, [r1, #1]
	strb r0, [r1, #2]
	strb r0, [r1, #3]
	add r1, r1, #4
	subs r2, r2, #1
	bne _0230B0E0
	ldr r1, [fp, #4]
	mov r0, r5
	add r1, r1, #1
	str r1, [fp, #4]
	bl atoi
	str r0, [r7]
	mov r8, #0
_0230B11C:
	ldr sb, [sp, #0x84]
	mov r0, sl
	str r5, [sp]
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230B4D4 ; =ov00_0231BC18
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230B170
	add r0, r7, #4
	mov r1, r5
	mov r2, #0x15
	bl strzcpy
	b _0230B1A0
_0230B170:
	ldr r1, _0230B4BC ; =ov00_0231BCBC
	mov r0, r4
	bl strcmp
	cmp r0, #0
	beq _0230B198
	ldr r1, _0230B4CC ; =ov00_0231BCDC
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230B1A0
_0230B198:
	str sb, [sp, #0x84]
	mov r8, #1
_0230B1A0:
	cmp r8, #0
	beq _0230B11C
	b _0230B1DC
_0230B1AC:
	ldr r2, _0230B4D8 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B1DC:
	ldr r0, [sp, #0x28]
	cmp r0, #0
	beq _0230B034
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x64
	str r1, [sp]
	mov r1, #0xd
	str r1, [sp, #4]
	mov r0, sl
	mov r3, fp
	ldmia r2, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _0230B460
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B220:
	cmp r0, #8
	bne _0230B460
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x6c]
	str r0, [sp, #0x70]
	cmp r1, #0
	beq _0230B460
	mov r0, #0xc
	mov r7, #0
	bl gsimalloc__cfg
	movs r8, r0
	bne _0230B274
	ldr r1, _0230B4D0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B274:
	mov r1, r7
	str r1, [r8]
	str r1, [r8, #4]
	add r0, sp, #0xc9
	str r1, [r8, #8]
	str r0, [sp]
	add r3, sp, #0x200
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	add r3, r3, #0xc9
	mov r0, sl
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x200
	ldr r1, _0230B4DC ; =ov00_0231BCE4
	add r0, r0, #0xc9
	bl strcmp
	cmp r0, #0
	beq _0230B2FC
	ldr r2, _0230B4D8 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B2FC:
	add r0, sp, #0xc9
	bl atoi
	str r0, [r8, #4]
	mov r0, r0, lsl #2
	bl gsimalloc__cfg
	str r0, [r8, #8]
	cmp r0, #0
	bne _0230B338
	ldr r1, _0230B4D0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B338:
	add r4, sp, #0x200
	mov sb, r7
	add r4, r4, #0xc9
	add r5, sp, #0xc9
	add fp, sp, #0x84
_0230B34C:
	str r5, [sp]
	ldr r1, [r6, #8]
	mov r0, sl
	mov r2, fp
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230B4E0 ; =ov00_0231BC10
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230B3D8
	mov r0, #0x15
	bl gsimalloc__cfg
	ldr r1, [r8, #8]
	str r0, [r1, r7, lsl #2]
	ldr r0, [r8, #8]
	ldr r0, [r0, r7, lsl #2]
	cmp r0, #0
	bne _0230B3C4
	ldr r1, _0230B4D0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B3C4:
	mov r1, r5
	mov r2, #0x15
	bl strzcpy
	add r7, r7, #1
	b _0230B424
_0230B3D8:
	ldr r1, _0230B4E4 ; =ov00_0231BCE8
	mov r0, r4
	bl strcmp
	cmp r0, #0
	streq r7, [r8, #4]
	moveq sb, #1
	beq _0230B424
	ldr r2, _0230B4D8 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B424:
	cmp sb, #0
	beq _0230B34C
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x6c
	str r1, [sp]
	mov r1, #9
	str r1, [sp, #4]
	mov r0, sl
	mov r3, r8
	ldmia r2, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B460:
	mov r0, #1
	str r0, [r6, #0x144]
	mov r4, #0
_0230B46C:
	cmp r4, #0
	beq _0230B47C
	mov r0, #0xa
	bl msleep
_0230B47C:
	cmp r4, #0
	bne _02309440
	mov r0, #0
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0230B494: .word ov00_0231BC74
_0230B498: .word ov00_0231BC7C
_0230B49C: .word ov00_0231BC84
_0230B4A0: .word ov00_0231BC88
_0230B4A4: .word ov00_0231BC90
_0230B4A8: .word ov00_0231BC9C
_0230B4AC: .word ov00_0231BCA0
_0230B4B0: .word ov00_0231BCA8
_0230B4B4: .word ov00_0231BCAC
_0230B4B8: .word ov00_0231BCB4
_0230B4BC: .word ov00_0231BCBC
_0230B4C0: .word ov00_0231BCC0
_0230B4C4: .word ov00_0231BCC8
_0230B4C8: .word ov00_0231BCD0
_0230B4CC: .word ov00_0231BCDC
_0230B4D0: .word ov00_0231B95C
_0230B4D4: .word ov00_0231BC18
_0230B4D8: .word ov00_0231BC44
_0230B4DC: .word ov00_0231BCE4
_0230B4E0: .word ov00_0231BC10
_0230B4E4: .word ov00_0231BCE8
	arm_func_end GpiProcessSearch

	arm_func_start GpiProcessSearches
GpiProcessSearches: ; 0x0230B4E8
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r0
	ldr r6, [r7]
	mov r5, #0
	ldr r0, [r6, #0x238]
	cmp r0, #0
	ble _0230B5F4
	mov r0, r0, lsl #2
	bl gsimalloc__cfg
	movs r4, r0
	bne _0230B528
	ldr r1, _0230B5FC ; =ov00_0231B95C
	mov r0, r7
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_0230B528:
	ldr r2, [r6, #0x5c4]
	cmp r2, #0
	beq _0230B57C
	mov r1, #1
_0230B538:
	ldr r0, [r2]
	cmp r0, #3
	bne _0230B570
	ldr r0, [r2, #0x14]
	cmp r0, #5
	beq _0230B570
	ldr r0, [r2, #4]
	ldr r0, [r0, #0x140]
	cmp r0, #0
	bne _0230B570
	str r2, [r4, r5, lsl #2]
	ldr r0, [r2, #4]
	add r5, r5, #1
	str r1, [r0, #0x140]
_0230B570:
	ldr r2, [r2, #0x20]
	cmp r2, #0
	bne _0230B538
_0230B57C:
	cmp r5, #0
	mov r6, #0
	ble _0230B5AC
_0230B588:
	ldr r1, [r4, r6, lsl #2]
	mov r0, r7
	bl GpiProcessSearch
	cmp r0, #0
	ldrne r1, [r4, r6, lsl #2]
	add r6, r6, #1
	strne r0, [r1, #0x1c]
	cmp r6, r5
	blt _0230B588
_0230B5AC:
	cmp r5, #0
	mov r6, #0
	ble _0230B5EC
	mov r8, r6
_0230B5BC:
	ldr r0, [r4, r6, lsl #2]
	ldr r0, [r0, #4]
	str r8, [r0, #0x140]
	ldr r0, [r0, #0x144]
	cmp r0, #0
	beq _0230B5E0
	ldr r1, [r4, r6, lsl #2]
	mov r0, r7
	bl gpiRemoveOperation
_0230B5E0:
	add r6, r6, #1
	cmp r6, r5
	blt _0230B5BC
_0230B5EC:
	mov r0, r4
	bl gsifree__cfg
_0230B5F4:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0230B5FC: .word ov00_0231B95C
	arm_func_end GpiProcessSearches

