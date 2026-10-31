	.include "asm/macros.inc"
	.include "snd_resource_mgr.inc"

	.text

	arm_func_start NNS_SndUnlockChannel
NNS_SndUnlockChannel: ; 0x0232BE14
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldmeqia sp!, {r4, pc}
	mov r1, #0
	bl SND_UnlockChannel
	ldr r0, _0232BE40 ; =ov02_023568E0
	mvn r1, r4
	ldr r2, [r0, #8]
	and r1, r2, r1
	str r1, [r0, #8]
	ldmia sp!, {r4, pc}
	.align 2, 0
_0232BE40: .word ov02_023568E0
	arm_func_end NNS_SndUnlockChannel

	arm_func_start Nns_SndUnlockCapture
Nns_SndUnlockCapture: ; 0x0232BE44
	ldr r1, _0232BE5C ; =ov02_023568E0
	mvn r0, r0
	ldr r2, [r1]
	and r0, r2, r0
	str r0, [r1]
	bx lr
	.align 2, 0
_0232BE5C: .word ov02_023568E0
	arm_func_end Nns_SndUnlockCapture

	arm_func_start Nns_SndFreeAlarm
Nns_SndFreeAlarm: ; 0x0232BE60
	ldr r1, _0232BE7C ; =ov02_023568E0
	mov r2, #1
	mvn r0, r2, lsl r0
	ldr r2, [r1, #4]
	and r0, r2, r0
	str r0, [r1, #4]
	bx lr
	.align 2, 0
_0232BE7C: .word ov02_023568E0
	arm_func_end Nns_SndFreeAlarm

	arm_func_start Nnsi_SndInitResourceMgr
Nnsi_SndInitResourceMgr: ; 0x0232BE80
	ldr r0, _0232BE98 ; =ov02_023568E0
	mov r1, #0
	str r1, [r0, #8]
	str r1, [r0]
	str r1, [r0, #4]
	bx lr
	.align 2, 0
_0232BE98: .word ov02_023568E0
	arm_func_end Nnsi_SndInitResourceMgr
