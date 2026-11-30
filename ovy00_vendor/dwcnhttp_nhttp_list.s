	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_list.inc"

	.text

	arm_func_start NHTTPi_setReqQueue
NHTTPi_setReqQueue: ; 0x022F1708
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _022F17B0 ; =NHTTPi_alloc
	mov r4, r0
	ldr r2, [r1]
	mov r0, #0x14
	mov r1, #4
	mvn r5, #0
	blx r2
	cmp r0, #0
	beq _022F17A8
	ldr r1, _022F17B4 ; =NHTTPi_reqQueue
	ldr r2, [r1]
	cmp r2, #0
	streq r0, [r0]
	streq r0, [r0, #4]
	streq r0, [r1]
	beq _022F1770
	ldr r2, [r2]
	str r2, [r0]
	ldr r2, [r1]
	str r2, [r0, #4]
	ldr r2, [r1]
	ldr r2, [r2]
	str r0, [r2, #4]
	ldr r1, [r1]
	str r0, [r1]
_022F1770:
	ldr r1, _022F17B8 ; =NHTTPi_idRequest
	mvn r2, #0
	ldr ip, [r1]
	ldr r3, [r1]
	add r3, r3, #1
	str r3, [r1]
	str ip, [r0, #8]
	str r4, [r0, #0xc]
	str r2, [r0, #0x10]
	ldr r2, [r1]
	ldr r5, [r0, #8]
	cmp r2, #0
	movlt r0, #0
	strlt r0, [r1]
_022F17A8:
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F17B0: .word NHTTPi_alloc
_022F17B4: .word NHTTPi_reqQueue
_022F17B8: .word NHTTPi_idRequest
	arm_func_end NHTTPi_setReqQueue

	arm_func_start NHTTPi_findReqQueue
NHTTPi_findReqQueue: ; 0x022F17BC
	ldr r1, _022F1810 ; =NHTTPi_reqQueue
	mov r2, #0
	ldr r3, [r1]
	cmp r3, #0
	beq _022F1808
	ldr r1, [r3, #8]
	cmp r1, r0
	moveq r2, r3
	beq _022F1808
	ldr ip, [r3, #4]
	cmp ip, r3
	beq _022F1808
_022F17EC:
	ldr r1, [ip, #8]
	cmp r1, r0
	moveq r2, ip
	beq _022F1808
	ldr ip, [ip, #4]
	cmp ip, r3
	bne _022F17EC
_022F1808:
	mov r0, r2
	bx lr
	.align 2, 0
_022F1810: .word NHTTPi_reqQueue
	arm_func_end NHTTPi_findReqQueue

	arm_func_start NHTTPi_freeReqQueue
NHTTPi_freeReqQueue: ; 0x022F1814
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, #0
	bl NHTTPi_findReqQueue
	movs r4, r0
	beq _022F18A4
	ldr r0, _022F18AC ; =NHTTPi_reqQueue
	ldr r2, [r0]
	ldr r1, [r2]
	cmp r2, r1
	beq _022F1864
	ldmia r4, {r1, r2}
	str r2, [r1, #4]
	ldr r2, [r4]
	ldr r1, [r4, #4]
	str r2, [r1]
	ldr r1, [r0]
	cmp r1, r4
	ldreq r1, [r4, #4]
	streq r1, [r0]
	b _022F186C
_022F1864:
	mov r1, r5
	str r1, [r0]
_022F186C:
	ldr r0, [r4, #0xc]
	ldr r5, [r0, #0x3c]
	ldr r6, [r0, #0x30]
	ldr r7, [r0, #0x2c]
	bl NHTTPi_destroyRequestObject
	ldr r1, _022F18B0 ; =NHTTPi_free
	mov r0, r4
	ldr r1, [r1]
	blx r1
	mov r1, r6
	mov r2, r7
	mov r0, #8
	blx r5
	mov r5, #1
_022F18A4:
	mov r0, r5
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022F18AC: .word NHTTPi_reqQueue
_022F18B0: .word NHTTPi_free
	arm_func_end NHTTPi_freeReqQueue

	arm_func_start NHTTPi_allFreeReqQueue
NHTTPi_allFreeReqQueue: ; 0x022F18B4
	stmdb sp!, {r4, lr}
	ldr r4, _022F18E0 ; =NHTTPi_reqQueue
	ldr r0, [r4]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
_022F18C8:
	ldr r0, [r0, #8]
	bl NHTTPi_freeReqQueue
	ldr r0, [r4]
	cmp r0, #0
	bne _022F18C8
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F18E0: .word NHTTPi_reqQueue
	arm_func_end NHTTPi_allFreeReqQueue

	arm_func_start NHTTPi_getReqFromReqQueue
NHTTPi_getReqFromReqQueue: ; 0x022F18E4
	ldr ip, _022F18F0 ; =NHTTPi_getHdrFromList
	ldr r0, _022F18F4 ; =NHTTPi_reqQueue
	bx ip
	.align 2, 0
_022F18F0: .word NHTTPi_getHdrFromList
_022F18F4: .word NHTTPi_reqQueue
	arm_func_end NHTTPi_getReqFromReqQueue

