	.include "asm/macros.inc"
	.include "include/gpi.inc"

	.text

	arm_func_start gpiProcess
gpiProcess: ; 0x023003B4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	ldr r6, [sl]
	mov sb, r1
	ldr r0, [r6, #0x1f4]
	mov r7, #0
	cmp r0, #1
	bne _0230044C
	mov r4, r7
	mov r5, #1
	mov fp, #0xa
_023003E0:
	mov r0, sl
	bl GpiCheckConnect
	movs r7, r0
	bne _02300408
	cmp sb, #0
	beq _02300408
	ldr r0, [r6, #0x1f4]
	cmp r0, #1
	moveq r8, r5
	beq _0230040C
_02300408:
	mov r8, r4
_0230040C:
	cmp r8, #0
	beq _0230041C
	mov r0, fp
	bl msleep
_0230041C:
	cmp r8, #0
	bne _023003E0
	cmp r7, #0
	beq _0230044C
	add r1, sp, #0
	mov r0, sl
	mov r2, #1
	bl GpiFindOperationByID
	cmp r0, #0
	ldrne r0, [sp]
	movne r1, #4
	strne r1, [r0, #0x1c]
_0230044C:
	ldr r0, [r6, #0x1f4]
	cmp r0, #3
	cmpne r0, #2
	cmpne r0, #5
	bne _02300488
	cmp r7, #0
	bne _02300474
	mov r0, sl
	bl GpiProcessConnectionManager
	mov r7, r0
_02300474:
	cmp r7, #0
	bne _02300488
	mov r0, sl
	bl GpiProcessPeers
	mov r7, r0
_02300488:
	cmp r7, #0
	bne _0230049C
	mov r0, sl
	bl GpiProcessSearches
	mov r7, r0
_0230049C:
	ldr r1, [r6, #0x5c4]
	str r1, [sp]
	cmp r1, #0
	beq _023004E8
_023004AC:
	ldr r0, [r1, #0x1c]
	cmp r0, #0
	ldreq r0, [r1, #0x20]
	streq r0, [sp]
	beq _023004DC
	mov r0, sl
	bl GpiFailedOpCallback
	ldr r1, [sp]
	mov r0, sl
	ldr r2, [r1, #0x20]
	str r2, [sp]
	bl gpiRemoveOperation
_023004DC:
	ldr r1, [sp]
	cmp r1, #0
	bne _023004AC
_023004E8:
	mov r0, sl
	mov r1, sb
	bl GpiProcessCallbacks
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r6, #0x5bc]
	cmp r0, #0
	beq _0230051C
	mov r0, sl
	mov r1, #0
	bl gpiDisconnect
	mov r0, sl
	bl gpiReset
_0230051C:
	mov r0, r7
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end gpiProcess

