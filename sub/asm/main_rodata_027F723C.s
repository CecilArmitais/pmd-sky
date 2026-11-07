	.include "asm/macros.inc"

	.include "asm/include/main_rodata_027F723C.inc"

	.rodata
	.global _027F723C
_027F723C:
	.word MLME_ScanTask
	.word MLME_JoinTask
	.word MLME_AuthTask
	.word MLME_AssTask
	.word MLME_ReAssTask
	.word MLME_MeasChannelTask
	.word RxDataFrameTask
	.word RxManCtrlTask
	.word WlIntrTxBeaconTask
	.word DefragTask
	.word CAM_TimerTask
	.word RequestCmdTask
	.word LowestIdleTask
	.word MLME_BeaconLostTask
	.word WlIntrTxEndTask
	.word WlIntrRxEndTask
	.word WlIntrMpEndTask
	.word DefragTimerTask
	.word UpdateApListTask
	.word SendMessageToWmTask
	.word SetParentTbttTxqTask
	.word SendFatalErrMsgTask
	.word TerminateWlTask
	.word ReleaseWlTask
