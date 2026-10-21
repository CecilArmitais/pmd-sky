	.include "asm/macros.inc"
	.include "include/gpiSearch.inc"

	.text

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

