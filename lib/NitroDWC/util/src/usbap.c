/*****************************************************************************/
/*                                                                           */
/*  任天堂 USB-AP 設定                                                       */
/*      usbap.c                                                              */
/*          ver. 1.2                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[2] 2005.09.12 14:43
	キャッシュの破棄方法を修正

	[1] 2005.09.08 20:29
	SDK の仕様変更に対応

	[0] 2005.08.10 15:35
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// 初回スキャン時間
#define  SCAN_TIME    OS_SecondsToTicks(3)

// WM が使用する DMA 番号
#define  DMA_NO              3
// 親機情報格納バッファサイズ
#define  SCAN_BUF_SIZE    1024
// USB-AP 情報格納数
#define  AP_NUM             16

// スキャン制御情報
static const WMScanExParam  SCAN_PRM =
{
	NULL,                      // 親機情報格納バッファ
	SCAN_BUF_SIZE,             // 親機情報格納バッファサイズ
	0x3FFF,                    // 探索する無線チャンネル
	0,                         // 1 チャンネル探索最大時間 (ms)
	{ 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF },
	                           // 探索対象 BSSID
	WM_SCANTYPE_ACTIVE_CUSTOM, // スキャン種類
	WM_SIZE_SSID,              // SSID の長さ
	{ 0x00, },                 // SSID
	8,                         // SSID の中で一致確認を行う長さ
};

//=============================================================================
// 定義
//=============================================================================
// 空の ESSID
static const u8  ESSID_EMPTY[] = { 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 };
// USB-AP の SSID
static const char  USBAP_SSID[] = "NWCUSBAP";

//=============================================================================
// 構造体
//=============================================================================
// USB-AP
typedef struct  tagUSBAP {
	u8    bssid[6];            // BSSID
	bool  admit;               // 許可されているか？
}  USBAP;

// メモリ
typedef struct  tagMEMUSB {
	u8             wmBuf[WM_SYSTEM_BUF_SIZE] ATTRIBUTE_ALIGN(32);
	                           // WM 用バッファ
	u8             scanBuf[SCAN_BUF_SIZE] ATTRIBUTE_ALIGN(32);
	                           // 親機情報格納バッファ
	USBAP          ap[AP_NUM]; // USB-AP
	USBAPCALLBACK  callback;   // コールバック関数
	WMScanExParam  param;      // スキャン制御情報
	WMStatus       status;     // WM ステータス
	OSTick         start;      // 開始時刻
	TASK           task;       // タスクハンドラ
	vu8            end;        // 終了フラグ
	u8             stack;      // メッセージスタック
	bool           wait;       // 許可待ちフラグ
}  MEMUSB;

//=============================================================================
// 変数
//=============================================================================
static MEMUSB*  MemUsb;                // メモリ

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// 親機探索開始
static bool  startScan();
// WM コールバック関数
static void  cbWm(void* arg);
// 初回検索処理
static void  scanFirst(WMStartScanExCallback* prm);
// 接続許可待ち処理
static void  scanWait(WMStartScanExCallback* prm);
// 初回検索タスク
static void  taskFirst(TASK task, void* work);

//=============================================================================
// マクロ
//=============================================================================
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// 機能 : IDLE ステート待ち
// 引数 :
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
#define  WAIT_IDLE()                                                          \
{                                                                             \
	while (true) {                                                            \
		WM_ReadStatus(&MemUsb->status);                                       \
		if (MemUsb->status.state == WM_STATE_IDLE)  break;                    \
	}                                                                         \
}

//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// 機能 : WM API 実行
// 引数 : _func  - API 関数
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
#define  CHECK_ERR(_func)                                                     \
{                                                                             \
	if (rs != WM_ERRCODE_OPERATING) {                                         \
		DWC_Printf(DWC_REPORTFLAG_UTIL, "fail : _func -> %x\n", rs);          \
		return  false;                                                        \
	}                                                                         \
}

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 任天堂 USB-AP 設定開始
// 引数 : callback  - コールバック関数
// 返値 : bool      - true : 成功 / false : 失敗
//*****************************************************************************
bool  DWCi_USBAPlBegin(USBAPCALLBACK callback)
{
	OSOwnerInfo  owner;
	WMErrCode    rs;

	// メモリ確保
	MemUsb = DWCi_HEAPlAllocEx(sizeof(MEMUSB), 32);
	MemUsb->callback = callback;
	MemUsb->start    = OS_GetTick();

	// WM ライブラリ初期化
	rs = WM_Initialize(MemUsb->wmBuf, cbWm, DMA_NO);
	if (rs != WM_ERRCODE_OPERATING) {
		DWC_Printf(DWC_REPORTFLAG_UTIL, "fail : WM_Initialize -> %x\n", rs);
		goto  _error;
	}

	WAIT_IDLE();

	// スキャン制御情報を作成
	MemUsb->param                = SCAN_PRM;
	MemUsb->param.scanBuf        = (WMBssDesc*)MemUsb->scanBuf;
	MemUsb->param.maxChannelTime = WM_GetDispersionScanPeriod();
	OS_GetOwnerInfo(&owner);
	MI_CpuCopy8(USBAP_SSID, &MemUsb->param.ssid[0], 8);
	MemUsb->param.ssid[9] = 0x01;
	MI_CpuCopy8(owner.nickName, &MemUsb->param.ssid[12]
	          , (u32)(owner.nickNameLength * 2));

	if (! startScan())  goto  _error;

	// タスク起動
	MemUsb->task = DWCi_TSKlForm(TSK_MAIN, taskFirst, NULL, 120);
	return  true;

_error :
	DWCi_HEAPlFree(MemUsb);
	return  false;
}

//-----------------------------------------------------------------------------
// 機能 : 親機探索開始
// 引数 :
// 返値 : bool  - true : 成功 / false : 失敗
//-----------------------------------------------------------------------------
static bool  startScan()
{
	WMErrCode  rs;

	rs = WM_StartScanEx(cbWm, &MemUsb->param);
	CHECK_ERR(WM_StartScanEx);
	return  true;
}

//*****************************************************************************
// 機能 : 任天堂 USB-AP 設定終了
// 引数 :
// 返値 : bool  - true : 成功 / false : 失敗
//*****************************************************************************
bool  DWCi_USBAPlEnd()
{
	WMErrCode  rs;

	MemUsb->end = 1;

	WM_ReadStatus(&MemUsb->status);

	switch (MemUsb->status.state) {
		default :
			rs = WM_Reset(cbWm);
			CHECK_ERR(WM_Reset);
			WAIT_IDLE();
		case  WM_STATE_IDLE :
			rs = WM_End(cbWm);
			CHECK_ERR(WM_End);
			break;
	}
	if (MemUsb->task)  DWCi_TSKlDeleteEx(TSK_MAIN, MemUsb->task);
	while (MemUsb->end != 2)  ;
	DWCi_HEAPlFree(MemUsb);
	return  true;
}

//*****************************************************************************
// 機能 : 任天堂 USB-AP 設定コールバック関数セット
// 引数 : callback  - コールバック関数
// 返値 :
//*****************************************************************************
void  DWCi_USBAPlSetCallback(USBAPCALLBACK callback)
{
	MemUsb->callback = callback;
}

//-----------------------------------------------------------------------------
// 機能 : WM コールバック関数
// 引数 : arg  - コールバック構造体
// 返値 :
//-----------------------------------------------------------------------------
static void  cbWm(void* arg)
{
	WMStartScanExCallback*  prm = arg;

	// 非同期処理の結果をチェック
	if (prm->errcode != WM_ERRCODE_SUCCESS) {
		DWC_Printf(DWC_REPORTFLAG_UTIL, "fail : WM_StartScanEx -> %x %x %x\n"
			     , prm->errcode, prm->wlCmdID, prm->wlResult);
		return;
	}

	// 終了フラグが ON なら何もしない
	if (MemUsb->end) {
		if (prm->apiid == WM_APIID_END)  MemUsb->end = 2;
		return;
	}

	// 親機探索状態でなければリターン
	if (prm->apiid != WM_APIID_START_SCAN_EX)  return;

	switch (prm->state) {
		// 親機を発見
		case  WM_STATECODE_PARENT_FOUND :
			if (MemUsb->wait)  scanWait (prm);
			else               scanFirst(prm);
			startScan();
			break;
		// 親機探索タイムアウト
		case  WM_STATECODE_PARENT_NOT_FOUND :
			// 親機探索開始
			startScan();
			break;
		// エラー
		default :
			OS_Panic("fail : WM_StartScanEx callback -> %x\n", prm->state);
	}
}

//-----------------------------------------------------------------------------
// 機能 : 初回検索処理
// 引数 : prm  - コールバック構造体
// 返値 :
//-----------------------------------------------------------------------------
static void  scanFirst(WMStartScanExCallback* prm)
{
	WMBssDesc*  info;
	int         i, j;

	for (i = 0; i < prm->bssDescCount; ++ i) {
		info = prm->bssDesc[i];
		// 親機情報格納バッファのキャッシュ破棄
		DC_InvalidateRange(info, sizeof(WMBssDesc));
		// SSID の確認
		if (memcmp(info->ssid, USBAP_SSID, 8))  continue;
		// すでに見つかった AP か？
		for (j = 0; j < AP_NUM; ++ j) {
			if (memcmp(info->bssid, &MemUsb->ap[j].bssid, WM_SIZE_BSSID)) {
				continue;
			}
			if ((! MemUsb->ap[j].admit) && (info->ssid[9] & 0x01)) {
				if (MemUsb->callback)  MemUsb->callback(USBAP_FOUND);
				return;
			}
			goto  _next;
		}
		// 新規 AP
		for (j = 0; j < AP_NUM; ++ j) {
			if (memcmp(&MemUsb->ap[j].bssid, ESSID_EMPTY, WM_SIZE_BSSID)) {
				continue;
			}
			MI_CpuCopy8(info->bssid, MemUsb->ap[j].bssid, WM_SIZE_BSSID);
			MemUsb->ap[j].admit = (bool)(info->ssid[9] & 0x01);
			break;
		}

		_next :
		;
	}
}

//-----------------------------------------------------------------------------
// 機能 : 接続許可待ち処理
// 引数 : prm  - コールバック構造体
// 返値 :
//-----------------------------------------------------------------------------
static void  scanWait(WMStartScanExCallback* prm)
{
	WMBssDesc*  info;
	int         i, j;

	if (MemUsb->stack) {
		if (MemUsb->callback)  MemUsb->callback(MemUsb->stack);
		return;
	}

	// 親機情報格納バッファのキャッシュ破棄
	DC_InvalidateRange(MemUsb->scanBuf, sizeof(MemUsb->scanBuf));

	for (i = 0; i < prm->bssDescCount; ++ i) {
		info = prm->bssDesc[i];
		// SSID の確認
		if (memcmp(info->ssid, USBAP_SSID, 8))  continue;
		if (! (info->ssid[9] & 0x01))  continue;
		// 接続許可の確認
		for (j = 0; j < AP_NUM; ++ j) {
			if (memcmp(info->bssid, &MemUsb->ap[j].bssid, WM_SIZE_BSSID)) {
				continue;
			}
			if (! MemUsb->ap[j].admit) {
				if (MemUsb->callback)  MemUsb->callback(USBAP_FOUND);
				else                   MemUsb->stack = USBAP_FOUND;
				return;
			}
			break;
		}
	}
}

//-----------------------------------------------------------------------------
// 機能 : 初回検索タスク
// 引数 : task  - 
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskFirst(TASK task, void* work)
{
	#pragma  unused(work)

	OSTick  tick = OS_GetTick();
	int     i;
	bool    admit, not;

	if (tick < (MemUsb->start + SCAN_TIME))  return;

	admit = not = false;
	for (i = 0; i < AP_NUM; ++ i) {
		if (! memcmp(&MemUsb->ap[i].bssid, ESSID_EMPTY, WM_SIZE_BSSID)) {
			continue;
		}
		if (MemUsb->ap[i].admit)  admit = true;
		else                      not   = true;
	}

	if (admit && not) {
		if (MemUsb->callback)  MemUsb->callback(USBAP_BOTH);
	}
	else if (admit) {
		if (MemUsb->callback)  MemUsb->callback(USBAP_FOUND);
	}
	else if (! not){
		if (MemUsb->callback)  MemUsb->callback(USBAP_NOT_FOUND);
	}

	MemUsb->task = NULL;
	MemUsb->wait = true;
	DWCi_TSKlDelete(TSK_MAIN, task);
}
