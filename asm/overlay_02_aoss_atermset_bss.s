	.include "asm/macros.inc"

	.bss
	.global btAutoResult
btAutoResult:
	.space 0x1
	.space 0x3
	.global gAtermAlloc
gAtermAlloc:
	.space 0x4
	.global apci_IWConfig
apci_IWConfig:
	.space 0x4
	.global gAtermFree
gAtermFree:
	.space 0x4
	.global bAtermApCanceled
bAtermApCanceled:
	.space 0x4
	.global cbFrameData
cbFrameData:
	.space 0x4
	.global gAPId
gAPId:
	.space 0x4
	.global AutoPhase
AutoPhase:
	.space 0x4
	.global bApConnect
bApConnect:
	.space 0x4
	.global bSO_Startup
bSO_Startup:
	.space 0x4
	.global apci_Wep__023594F8
apci_Wep__023594F8:
	.space 0x4
	.global apci_state__023594FC
apci_state__023594FC:
	.space 0x4
	.global gThreadStack
gThreadStack:
	.space 0x4
	.global cbElementData
cbElementData:
	.space 0x4
	.global gAtermApState
gAtermApState:
	.space 0x4
	.global apci_IWBuffer
apci_IWBuffer:
	.space 0x4
	.global apc_work
apc_work:
	.space 0x4
	.global apci_bssid_ptr__02359514
apci_bssid_ptr__02359514:
	.space 0x4
	.global apci_essid_ptr__02359518
apci_essid_ptr__02359518:
	.space 0x4
	.global apci_wmbssdesc__0235951C
apci_wmbssdesc__0235951C:
	.space 0x4
	.global bDualCfg
bDualCfg:
	.space 0x4
	.global atermapc_work
atermapc_work:
	.space 0x4
	.global apci_connect_option__02359528
apci_connect_option__02359528:
	.space 0x4
	.global ap_list
ap_list:
	.space 0x4
	.global apci_search_option__02359530
apci_search_option__02359530:
	.space 0x4
	.global gAtermThreadId
gAtermThreadId:
	.space 0x4
	.global event_set_ptr
event_set_ptr:
	.space 0x4
	.global event_get_ptr
event_get_ptr:
	.space 0x4
	.global gMaxApList
gMaxApList:
	.space 0x4
	.global bInitAtermApNetwork
bInitAtermApNetwork:
	.space 0x4
	.global gAtermApResult
gAtermApResult:
	.space 0x4
	.global gAtermNotify
gAtermNotify:
	.space 0x4
	.global apci_user_callback__02359550
apci_user_callback__02359550:
	.space 0x4
	.global event_buf
event_buf:
	.space 0x10
	.global AllocLock
AllocLock:
	.space 0x18
	.global gAtermThread
gAtermThread:
	.space 0xC0
	.global gAtermApConfigParam
gAtermApConfigParam:
	.space 0xE8
	.global AutoProfile
AutoProfile:
	.space 0x254
	.global btAdapterMAC
btAdapterMAC:
	.space 0x6
	.space 0x2
	.global gAPMac
gAPMac:
	.space 0x6
	.space 0x2
	.global apci_bssid_buf__02359988
apci_bssid_buf__02359988:
	.space 0x6
	.space 0x2
	.global aMacEncKey
aMacEncKey:
	.space 0x10
	.global aKeySource
aKeySource:
	.space 0x20
	.global apci_essid_buf__023599C0
apci_essid_buf__023599C0:
	.space 0x20
	.global gAPSSID
gAPSSID:
	.space 0x22
	.space 0x2
	.global ElementData
ElementData:
	.space 0x800
	.global FrameData
FrameData:
	.space 0x800
