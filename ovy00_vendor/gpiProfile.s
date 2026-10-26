	.include "asm/macros.inc"
	.include "include/gpiProfile.inc"

	.text

	arm_func_start gpiProfilesTableHash
gpiProfilesTableHash: ; 0x023086AC
	stmdb sp!, {r3, lr}
	ldr r0, [r0]
	bl _s32_div_f
	mov r0, r1
	ldmia sp!, {r3, pc}
	arm_func_end gpiProfilesTableHash

	arm_func_start gpiProfilesTableCompare
gpiProfilesTableCompare: ; 0x023086C0
	ldr r2, [r0]
	ldr r0, [r1]
	sub r0, r2, r0
	bx lr
	arm_func_end gpiProfilesTableCompare

	arm_func_start gpiProfilesTableFree
gpiProfilesTableFree: ; 0x023086D0
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #8]
	cmp r0, #0
	beq _02308720
	ldr r0, [r0, #8]
	bl gsifree
	ldr r0, [r4, #8]
	mov r1, #0
	str r1, [r0, #8]
	ldr r0, [r4, #8]
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, [r4, #8]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [r4, #8]
	bl gsifree
	mov r0, #0
	str r0, [r4, #8]
_02308720:
	ldr r0, [r4, #0xc]
	cmp r0, #0
	beq _023087B8
	ldr r0, [r0, #8]
	bl gsifree
	ldr r0, [r4, #0xc]
	mov r1, #0
	str r1, [r0, #8]
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, [r4, #0xc]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x10]
	bl gsifree
	ldr r0, [r4, #0xc]
	mov r1, #0
	str r1, [r0, #0x10]
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x14]
	bl gsifree
	ldr r0, [r4, #0xc]
	mov r1, #0
	str r1, [r0, #0x14]
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x38]
	cmp r0, #0
	beq _023087A8
	bl ArrayFree
	ldr r0, [r4, #0xc]
	mov r1, #0
	str r1, [r0, #0x38]
_023087A8:
	ldr r0, [r4, #0xc]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0xc]
_023087B8:
	mov r0, r4
	bl gpiFreeInfoCache
	ldr r0, [r4, #0x14]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x14]
	ldr r0, [r4, #0x1c]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x1c]
	ldmia sp!, {r4, pc}
	arm_func_end gpiProfilesTableFree

	arm_func_start gpiInitProfiles
gpiInitProfiles: ; 0x023087E4
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r4, [r0]
	mov r0, #0
	str r0, [r4, #0x5d0]
	str r0, [r4, #0x5cc]
	ldr ip, _02308830 ; =gpiProfilesTableFree
	ldr r2, _02308834 ; =gpiProfilesTableHash
	ldr r3, _02308838 ; =gpiProfilesTableCompare
	mov r0, #0x20
	mov r1, #4
	str ip, [sp]
	bl TableNew
	str r0, [r4, #0x5c8]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_02308830: .word gpiProfilesTableFree
_02308834: .word gpiProfilesTableHash
_02308838: .word gpiProfilesTableCompare
	arm_func_end gpiInitProfiles

	arm_func_start gpiProcessNewProfile
gpiProcessNewProfile: ; 0x0230883C
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x20
	mov r6, r2
	mov r4, r1
	mov r1, r6
	mov r2, #1
	mov r5, r0
	bl gpiCheckForError
	cmp r0, #0
	addne sp, sp, #0x20
	movne r0, #4
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r1, _0230898C ; =ov00_0231B8C0
	mov r0, r6
	mov r2, #5
	bl strncmp
	cmp r0, #0
	beq _023088B0
	ldr r2, _02308990 ; =ov00_0231B8C8
	mov r0, r5
	mov r1, #1
	bl gpiSetError
	mov r0, r5
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x20
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_023088B0:
	ldr r1, _02308994 ; =ov00_0231B8F8
	add r2, sp, #0x10
	mov r0, r6
	mov r3, #0x10
	bl gpiValueForKey
	cmp r0, #0
	bne _023088F8
	ldr r2, _02308990 ; =ov00_0231B8C8
	mov r0, r5
	mov r1, #1
	bl gpiSetError
	mov r0, r5
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x20
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_023088F8:
	add r0, sp, #0x10
	bl atoi
	ldr r2, [r4, #0xc]
	ldr r1, [r4, #0x10]
	mov r6, r0
	str r2, [sp, #8]
	str r1, [sp, #0xc]
	cmp r2, #0
	beq _02308974
	mov r0, #8
	bl gsimalloc
	movs r3, r0
	bne _02308944
	ldr r1, _02308998 ; =ov00_0231B904
	mov r0, r5
	bl gpiSetErrorString
	add sp, sp, #0x20
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_02308944:
	str r6, [r3, #4]
	mov r2, #0
	str r2, [r3]
	str r4, [sp]
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, r5
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x20
	ldmneia sp!, {r4, r5, r6, pc}
_02308974:
	mov r0, r5
	mov r1, r4
	bl gpiRemoveOperation
	mov r0, #0
	add sp, sp, #0x20
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0230898C: .word ov00_0231B8C0
_02308990: .word ov00_0231B8C8
_02308994: .word ov00_0231B8F8
_02308998: .word ov00_0231B904
	arm_func_end gpiProcessNewProfile

	arm_func_start gpiProfileListAdd
gpiProfileListAdd: ; 0x0230899C
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x24
	mov r6, r0
	mov r5, r1
	cmp r5, #0
	ldr r4, [r6]
	addle sp, sp, #0x24
	movle r0, #0
	ldmleia sp!, {r3, r4, r5, r6, pc}
	add r2, sp, #0
	bl gpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	addne sp, sp, #0x24
	ldmneia sp!, {r3, r4, r5, r6, pc}
	add r3, sp, #4
	mov r0, #0
	mov r2, r3
	mov r1, r0
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2, {r0, r1}
	str r5, [sp, #4]
	str r0, [sp, #8]
	str r0, [sp, #0x14]
	str r0, [sp, #0x18]
	str r0, [sp, #0x20]
	str r0, [sp, #0x1c]
	ldr r0, [r4, #0x5c8]
	mov r1, r3
	bl TableEnter
	ldr r0, [r4, #0x5cc]
	add r2, sp, #0
	add r3, r0, #1
	mov r0, r6
	mov r1, r5
	str r3, [r4, #0x5cc]
	bl gpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	moveq r0, #0
	add sp, sp, #0x24
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end gpiProfileListAdd

	arm_func_start gpiGetProfile
gpiGetProfile: ; 0x02308A4C
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x20
	ldr r0, [r0]
	mov r4, r2
	str r1, [sp]
	ldr r0, [r0, #0x5c8]
	add r1, sp, #0
	bl TableLookup
	cmp r4, #0
	strne r0, [r4]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #0x20
	ldmia sp!, {r4, pc}
	arm_func_end gpiGetProfile

	arm_func_start gpiProcessDeleteProfle
gpiProcessDeleteProfle: ; 0x02308A88
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r7, r2
	mov r5, r0
	mov r4, r1
	mov r1, r7
	mov r2, #1
	ldr r6, [r5]
	bl gpiCheckForError
	cmp r0, #0
	addne sp, sp, #0x10
	movne r0, #4
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, _02308B8C ; =ov00_0231B914
	mov r0, r7
	mov r2, #5
	bl strncmp
	cmp r0, #0
	beq _02308B00
	ldr r2, _02308B90 ; =ov00_0231B8C8
	mov r0, r5
	mov r1, #1
	bl gpiSetError
	mov r0, r5
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x10
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02308B00:
	ldr r1, [r4, #0xc]
	ldr r0, [r4, #0x10]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	beq _02308B74
	mov r0, #8
	bl gsimalloc
	movs r3, r0
	bne _02308B40
	ldr r1, _02308B94 ; =ov00_0231B904
	mov r0, r5
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02308B40:
	ldr r0, [r6, #0x1a0]
	mov r2, #0
	str r0, [r3, #4]
	str r2, [r3]
	str r4, [sp]
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, r5
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
_02308B74:
	mov r0, r5
	mov r1, r4
	bl gpiRemoveOperation
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02308B8C: .word ov00_0231B914
_02308B90: .word ov00_0231B8C8
_02308B94: .word ov00_0231B904
	arm_func_end gpiProcessDeleteProfle

	arm_func_start gpiRemoveProfileByID
gpiRemoveProfileByID: ; 0x02308B98
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	add r2, sp, #0
	ldr r4, [r0]
	bl gpiGetProfile
	cmp r0, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	ldr r0, [r4, #0x5c8]
	ldr r1, [sp]
	bl TableRemove
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end gpiRemoveProfileByID

	arm_func_start gpiRemoveProfile
gpiRemoveProfile: ; 0x02308BCC
	ldr r0, [r0]
	ldr ip, _02308BDC ; =TableRemove
	ldr r0, [r0, #0x5c8]
	bx ip
	.align 2, 0
_02308BDC: .word TableRemove
	arm_func_end gpiRemoveProfile

	arm_func_start gpiCheckProfileForUser
gpiCheckProfileForUser: ; 0x02308BE0
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	ldr r4, [r6, #0x10]
	mov r5, r2
	cmp r4, #0
	beq _02308C38
	ldr r0, [r5]
	ldr r1, [r4]
	bl strcmp
	cmp r0, #0
	bne _02308C38
	ldr r0, [r5, #4]
	ldr r1, [r4, #8]
	bl strcmp
	cmp r0, #0
	bne _02308C38
	ldr r1, [r5, #8]
	mov r0, #1
	str r6, [r1]
	str r0, [r5, #0xc]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_02308C38:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end gpiCheckProfileForUser

	arm_func_start gpiFindProfileByUser
gpiFindProfileByUser: ; 0x02308C40
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	str r1, [sp]
	mov ip, #0
	str r2, [sp, #4]
	mov r4, r3
	ldr r1, _02308C88 ; =gpiCheckProfileForUser
	add r2, sp, #0
	str ip, [sp, #0xc]
	str r4, [sp, #8]
	bl gpiProfileMap
	ldr r0, [sp, #0xc]
	cmp r0, #0
	moveq r0, #0
	streq r0, [r4]
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_02308C88: .word gpiCheckProfileForUser
	arm_func_end gpiFindProfileByUser

	arm_func_start gpiProfileMapCallback
gpiProfileMapCallback: ; 0x02308C8C
	stmdb sp!, {r3, lr}
	mov ip, r0
	ldr r2, [r1, #8]
	ldmia r1, {r0, r3}
	mov r1, ip
	blx r3
	ldmia sp!, {r3, pc}
	arm_func_end gpiProfileMapCallback

	arm_func_start gpiProfileMap
gpiProfileMap: ; 0x02308CA8
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	ldr r3, [r0]
	str r1, [sp, #4]
	str r2, [sp, #8]
	str r0, [sp]
	ldr r0, [r3, #0x5c8]
	ldr r1, _02308CE4 ; =gpiProfileMapCallback
	add r2, sp, #0
	bl TableMapSafe2
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	add sp, sp, #0xc
	ldmia sp!, {pc}
	.align 2, 0
_02308CE4: .word gpiProfileMapCallback
	arm_func_end gpiProfileMap

	arm_func_start gpiCheckForBuddy
gpiCheckForBuddy: ; 0x02308CE8
	ldr r0, [r1, #8]
	cmp r0, #0
	beq _02308D0C
	ldr r3, [r2]
	ldr r0, [r0]
	cmp r3, r0
	streq r1, [r2, #4]
	moveq r0, #0
	bxeq lr
_02308D0C:
	ldr r0, [r1, #0xc]
	cmp r0, #0
	beq _02308D30
	ldr r3, [r2]
	ldr r0, [r0]
	cmp r3, r0
	streq r1, [r2, #4]
	moveq r0, #0
	bxeq lr
_02308D30:
	mov r0, #1
	bx lr
	arm_func_end gpiCheckForBuddy

	arm_func_start gpiFindBuddy
gpiFindBuddy: ; 0x02308D38
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	str r1, [sp]
	mov r3, #0
	ldr r1, _02308D64 ; =gpiCheckForBuddy
	add r2, sp, #0
	str r3, [sp, #4]
	bl gpiProfileMap
	ldr r0, [sp, #4]
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_02308D64: .word gpiCheckForBuddy
	arm_func_end gpiFindBuddy


	arm_func_start gpiRemoveBuddyStatus
gpiRemoveBuddyStatus: ; 0x02308D68
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0xc]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0xc]
	ldr r0, [r4, #8]
	bl gsifree
	mov r1, #0
	mov r0, r4
	str r1, [r4, #8]
	bl gsifree
	ldmia sp!, {r4, pc}
	arm_func_end gpiRemoveBuddyStatus

	arm_func_start gpiRemoveBuddyStatusInfo
gpiRemoveBuddyStatusInfo: ; 0x02308D9C
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #8]
	bl gsifree
	mov r0, #0
	str r0, [r4, #8]
	ldr r0, [r4, #0xc]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0xc]
	ldr r0, [r4, #0x10]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x10]
	ldr r0, [r4, #0x14]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x14]
	ldr r0, [r4, #0x38]
	bl ArrayFree
	mov r1, #0
	mov r0, r4
	str r1, [r4, #0x38]
	bl gsifree
	ldmia sp!, {r4, pc}
	arm_func_end gpiRemoveBuddyStatusInfo

	arm_func_start gpiCanFreeProfile
gpiCanFreeProfile: ; 0x02308E00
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
	arm_func_end gpiCanFreeProfile

