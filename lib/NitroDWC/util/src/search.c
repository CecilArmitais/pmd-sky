/*****************************************************************************/
/*                                                                           */
/*  アクセスポイント検索                                                     */
/*      search.c                                                             */
/*          ver. 1.2                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[2] 2005.09.12 14:43
	キャッシュの破棄方法を修正

	[1] 2005.09.02 10:49
	WEPキーの有無を判定するルーチンに追加処理

	[0] 2005.08.13 14:29
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// WM が使用する DMA 番号
#define  DMA_NO              3
// 親機情報格納バッファサイズ
#define  SCAN_BUF_SIZE    1024

// AP 探索数
#define  AP_NUM             20

// スキャン制御情報
static const WMScanExParam  SCAN_PRM =
{
	NULL,                      // 親機情報格納バッファ
	SCAN_BUF_SIZE,             // 親機情報格納バッファサイズ
	0x3FFF,                    // 探索する無線チャンネル
	0,                         // 1 チャンネル探索最大時間 (ms)
	{ 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF },
	                           // 探索対象 BSSID
	WM_SCANTYPE_ACTIVE,        // スキャン種類
	0,                         // SSID の長さ
	{ 0x00, }                  // SSID
};

//=============================================================================
// 定義
//=============================================================================
// 空の ESSID
static const u8  ESSID_EMPTY[] = { 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 };
// プライバシビット
#define  PRIVACY_BIT  0x10
// WPA
static const u8  WPA_BODY[] = { 0x00, 0x50, 0xF2, 0x01 };

#define  WM_GET_ALLOWED_CHANNEL_BEFORE_INIT    0x8000

//=============================================================================
// 構造体
//=============================================================================
// メモリ
typedef struct  tagMEMSEARCH {
	u8             wmBuf[WM_SYSTEM_BUF_SIZE]  ATTRIBUTE_ALIGN(32);
	                                   // WM 用バッファ
	u8             scanBuf[SCAN_BUF_SIZE]  ATTRIBUTE_ALIGN(32);
	                                   // 親機情報格納バッファ
	APINFO         info[AP_NUM];       // アクセスポイント情報
	WMScanExParam  param;              // スキャン制御情報
	WMStatus       status;             // WM ステータス
	bool           end;                // 終了フラグ
}  MEMSEARCH;

//=============================================================================
// 変数
//=============================================================================
static MEMSEARCH*  MemSearch;          // メモリ

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// 親機探索開始
static bool  startScan();
// WM コールバック関数
static void  callback(void* arg);
// アクセスポイント情報更新
static void  renewInfo(WMStartScanExCallback* prm);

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
		WM_ReadStatus(&MemSearch->status);                                    \
		if (MemSearch->status.state == WM_STATE_IDLE)  break;                 \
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
// 機能 : アクセスポイント検索初期化
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SEARCHlInit()
{
	if (MemSearch)  return;

	// メモリ確保
	MemSearch = DWCi_HEAPlAllocEx(sizeof(MEMSEARCH), 32);
}

//*****************************************************************************
// 機能 : アクセスポイント検索終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SEARCHlEnd()
{
	if (! MemSearch)  return;

	while (WM_GetAllowedChannel() != WM_GET_ALLOWED_CHANNEL_BEFORE_INIT)  ;

	// メモリ解放
	DWCi_HEAPlFree(MemSearch);
}

//*****************************************************************************
// 機能 : アクセスポイント検索開始
// 引数 :
// 返値 : bool  - true : 成功 / false : 失敗
//*****************************************************************************
bool  DWCi_SEARCHlBegin()
{
	WMErrCode  rs;

	// アクセスポイント情報クリア
	MI_CpuClear16(MemSearch->info, sizeof(MemSearch->info));

	// WM ライブラリ初期化
	rs = WM_Initialize(MemSearch->wmBuf, callback, DMA_NO);
	if (rs != WM_ERRCODE_OPERATING) {
		DWC_Printf(DWC_REPORTFLAG_UTIL, "fail : WM_Initialize -> %x\n", rs);
		return  false;
	}

	WAIT_IDLE();

	// スキャン制御情報を作成
	MemSearch->param                = SCAN_PRM;
	MemSearch->param.scanBuf        = (WMBssDesc*)MemSearch->scanBuf;
	MemSearch->param.maxChannelTime = WM_GetDispersionScanPeriod();

	if (! startScan())  return  false;
	return  true;
}

//-----------------------------------------------------------------------------
// 機能 : 親機探索開始
// 引数 :
// 返値 : bool  - true : 成功 / false : 失敗
//-----------------------------------------------------------------------------
static bool  startScan()
{
	WMErrCode  rs;

	rs = WM_StartScanEx(callback, &MemSearch->param);
	CHECK_ERR(WM_StartScanEx);
	return  true;
}

//*****************************************************************************
// 機能 : アクセスポイント検索停止
// 引数 :
// 返値 : bool  - true : 成功 / false : 失敗
//*****************************************************************************
bool  DWCi_SEARCHlStop()
{
	WMErrCode  rs;

	MemSearch->end = true;

	WM_ReadStatus(&MemSearch->status);

	switch (MemSearch->status.state) {
		default :
			rs = WM_Reset(callback);
			CHECK_ERR(WM_Reset);
			WAIT_IDLE();
		case  WM_STATE_IDLE :
			rs = WM_End(callback);
			CHECK_ERR(WM_End);
			break;
	}
	return  true;
}

//*****************************************************************************
// 機能 : アクセスポイント情報取得
// 引数 : info  - アクセスポイント情報  <<-- 返値
// 返値 : int   - アクセスポイント数
//*****************************************************************************
int  DWCi_SEARCHlGetApInfo(APINFO** info)
{
	int  num = 0;
	int  i;

	*info = MemSearch->info;
	for (i = 0; i < AP_NUM; ++ i) {
		if (! memcmp((*info)[i].bssid, ESSID_EMPTY, WM_SIZE_BSSID))  continue;
		++ num;
	}
	return  num;
}

//-----------------------------------------------------------------------------
// 機能 : WM コールバック関数
// 引数 : arg  - コールバック構造体
// 返値 :
//-----------------------------------------------------------------------------
static void  callback(void* arg)
{
	WMStartScanExCallback*  prm = arg;

	// 非同期処理の結果をチェック
	if (prm->errcode != WM_ERRCODE_SUCCESS) {
		DWC_Printf(DWC_REPORTFLAG_UTIL, "fail : WM callback -> %x %x %x\n"
			     , prm->errcode, prm->wlCmdID, prm->wlResult);
		return;
	}

	// 終了フラグが ON なら何もしない
	if (MemSearch->end)  return;

	// 親機探索状態でなければリターン
	if (prm->apiid != WM_APIID_START_SCAN_EX)  return;

	switch (prm->state) {
		// 親機を発見
		case  WM_STATECODE_PARENT_FOUND :
			renewInfo(prm);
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
// 機能 : アクセスポイント情報更新
// 引数 : prm  - コールバック構造体
// 返値 :
//-----------------------------------------------------------------------------
static void  renewInfo(WMStartScanExCallback* prm)
{
	APINFO*          info = MemSearch->info;
	WMBssDesc*       desc;
	WMOtherElements  elems;
	int              rs;
	int              i, j, k;

	// 親機情報格納バッファのキャッシュ破棄
	DC_InvalidateRange(MemSearch->scanBuf, sizeof(MemSearch->scanBuf));

	for (i = 0; i < prm->bssDescCount; ++ i) {
		desc = prm->bssDesc[i];
		// ステルスチェック
		if (desc->ssid[0] == '\0')  continue;
		// DS を除外
		if (desc->gameInfoLength)  continue;
		// アクセスポイント情報リストのインデックス
		for (j = 0; j < AP_NUM; ++ j) {
			if (! memcmp(desc->bssid, info[j].bssid, WM_SIZE_BSSID))  break;
		}
		if (j == AP_NUM) {
			for (j = 0; j < AP_NUM; ++ j) {
				rs = memcmp(info[j].bssid, ESSID_EMPTY, WM_SIZE_BSSID);
				if (! rs)  break;
			}
			if (j == AP_NUM)  break;
		}
		// 情報を更新
		MI_CpuCopy8(desc->bssid, info[j].bssid, WM_SIZE_BSSID);
		MI_CpuCopy8(desc->ssid , info[j].ssid , WM_SIZE_SSID);
		info[j].level = prm->linkLevel[i];
		if (! (desc->capaInfo & PRIVACY_BIT)) {
			info[j].wep = SEARCH_WEP_NO;
			continue;
		}
		// WEP キーの判定
		info[j].wep = SEARCH_WEP_YES;
		elems       = WM_GetOtherElements(desc);
		for (k = 0; k < elems.count; ++ k) {
			// 11i の判定
			if (elems.element[k].id == 48) {
				info[j].wep = SEARCH_WEP_OTHER;
				break;
			}
			// WPA の判定
			if (   (elems.element[k].id == 221)
				&& (elems.element[k].length >= 4))
			{
				rs = memcmp(elems.element[k].body, WPA_BODY, sizeof(WPA_BODY));
				if (rs)  continue;
				info[j].wep = SEARCH_WEP_OTHER;
				break;
			}
		}
	}
}
