	.include "asm/macros.inc"
	.include "overlay_02_sound.inc"

	.text

	arm_func_start Dwci_SndlInit
Dwci_SndlInit: ; 0x02348024
	stmdb sp!, {r3, lr}
	mov r0, #0xa0
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	ldr r2, _023480A8 ; =ov02_0235AB4C
	add r1, sp, #0
	str r0, [r2]
	ldr r0, _023480AC ; =ov02_02353D54
	mov r2, #0x20
	bl Dwci_ArclReadEx
	ldr r1, _023480A8 ; =ov02_0235AB4C
	ldr r1, [r1]
	str r0, [r1, #0x98]
	bl NNS_SndInit
	ldr r0, _023480A8 ; =ov02_0235AB4C
	ldr r0, [r0]
	ldr r1, [r0, #0x98]
	bl NNS_SndArcInitOnMemory
	mov r0, #0
	bl NNS_SndArcPlayerSetup
	ldr r0, _023480A8 ; =ov02_0235AB4C
	ldr r0, [r0]
	add r0, r0, #0x94
	bl NNS_SndHandleInit
	mov r0, #0
	ldr r1, _023480B0 ; =Sound_TaskSound
	mov r2, r0
	mov r3, #0xc8
	bl Dwci_TsklForm
	ldr r1, _023480A8 ; =ov02_0235AB4C
	ldr r1, [r1]
	str r0, [r1, #0x9c]
	ldmia sp!, {r3, pc}
	.align 2, 0
_023480A8: .word ov02_0235AB4C
_023480AC: .word ov02_02353D54
_023480B0: .word Sound_TaskSound
	arm_func_end Dwci_SndlInit

	arm_func_start Dwci_SndlEnd
Dwci_SndlEnd: ; 0x023480B4
	stmdb sp!, {r3, lr}
	ldr r1, _023480D8 ; =ov02_0235AB4C
	mov r0, #0
	ldr r1, [r1]
	ldr r1, [r1, #0x9c]
	bl Dwci_TsklDelete
	ldr r0, _023480DC ; =ov02_0235AB4C
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, pc}
	.align 2, 0
_023480D8: .word ov02_0235AB4C
_023480DC: .word ov02_0235AB4C
	arm_func_end Dwci_SndlEnd

	arm_func_start Dwci_SndlPlay
Dwci_SndlPlay: ; 0x023480E0
	ldr r1, _023480FC ; =ov02_0235AB4C
	mov r2, r0
	ldr r0, [r1]
	ldr ip, _02348100 ; =NNS_SndArcPlayerStartSeqArc
	mov r1, #0
	add r0, r0, #0x94
	bx ip
	.align 2, 0
_023480FC: .word ov02_0235AB4C
_02348100: .word NNS_SndArcPlayerStartSeqArc
	arm_func_end Dwci_SndlPlay

	arm_func_start Dwci_SndlSetVolume
Dwci_SndlSetVolume: ; 0x02348104
	ldr r2, _0234811C ; =ov02_0235AB4C
	mov r1, r0
	ldr r0, [r2]
	ldr ip, _02348120 ; =NNS_SndPlayerSetVolume
	add r0, r0, #0x94
	bx ip
	.align 2, 0
_0234811C: .word ov02_0235AB4C
_02348120: .word NNS_SndPlayerSetVolume
	arm_func_end Dwci_SndlSetVolume

	arm_func_start Dwci_SndlSetPitch
Dwci_SndlSetPitch: ; 0x02348124
	ldr r2, _02348140 ; =ov02_0235AB4C
	ldr ip, _02348144 ; =NNS_SndPlayerSetTrackPitch
	ldr r3, [r2]
	mov r2, r1
	mov r1, r0
	add r0, r3, #0x94
	bx ip
	.align 2, 0
_02348140: .word ov02_0235AB4C
_02348144: .word NNS_SndPlayerSetTrackPitch
	arm_func_end Dwci_SndlSetPitch

	arm_func_start Dwci_SndlStop
Dwci_SndlStop: ; 0x02348148
	ldr r0, _02348160 ; =ov02_0235AB4C
	ldr ip, _02348164 ; =NNS_SndPlayerStopSeq
	ldr r0, [r0]
	mov r1, #0
	add r0, r0, #0x94
	bx ip
	.align 2, 0
_02348160: .word ov02_0235AB4C
_02348164: .word NNS_SndPlayerStopSeq
	arm_func_end Dwci_SndlStop

	arm_func_start Sound_TaskSound
Sound_TaskSound: ; 0x02348168
	ldr ip, _02348170 ; =NNS_SndMain
	bx ip
	.align 2, 0
_02348170: .word NNS_SndMain
	arm_func_end Sound_TaskSound
