/*****************************************************************************/
/*                                                                           */
/*  AOSS                                                                     */
/*      libAoss.c                                                            */
/*          ver. 1.3                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[3] 2005.09.27 10:15
	AOSS 終了関数にて引数でセーブするか否かを選択できるように

	[2] 2005.09.12 21:45
	ライブラリ仕様変更に対応

	[1] 2005.09.06 17:08
	成功フラグを追加

	[0] 2005.09.01 17:53
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"
#include  "aoss.h"
#include  "aosslink.h"
#include  "wlla.h"

//=============================================================================
// 定数
//=============================================================================
// 製品名
static const char  NAME[] = "NINTENDO-DS";
// AOSS パラメータ
#define  SCAN_RETRY_TIMES        1     // スキャンリトライ数
#define  SCAN_RETRY_INTERVAL    -1     // スキャンリトライ間隔時間 (mS)
#define  COMM_RETRY_TIMES        1     // 通信リトライ数
#define  COMM_RETRY_INTERVAL    -1     // 通信リトライ間隔時間 (mS)
#define  SELECT_INTERVAL        -1     // パケット送信後受信待機時間 (mS)

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 変数
//=============================================================================
static AOSS_INFO*  AossInfo;           // AOSS パラメータ
static vu8         Success;            // 成功フラグ

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// AOSS メモリ確保
static void*  aossAlloc(u32 size);
// AOSS メモリ解放
static void  aossFree(void *ptr);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : AOSS 初期化
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_AOSSlInit()
{
	PRODUCT_INFO  pi;

	// メモリ確保
	AossInfo = DWCi_HEAPlAllocEx(sizeof(AOSS_INFO), 4);
	Success  = 0;

	MI_CpuClear16(&pi, sizeof(PRODUCT_INFO));
	pi.dataType = ST_ASCII;
	pi.dataLen  = sizeof(NAME);
	MI_CpuCopy8(NAME, pi.productName, sizeof(NAME));

	AossInfo->supportSecurity    = BIT_WEP_40 | BIT_WEP_104;
	AossInfo->productInfo        = pi;
	AossInfo->retryCount_Scan    = SCAN_RETRY_TIMES;
	AossInfo->retryInterval_Scan = SCAN_RETRY_INTERVAL;
	AossInfo->retryCount_Comu    = COMM_RETRY_TIMES;
	AossInfo->retryInterval_Comu = COMM_RETRY_INTERVAL;
	AossInfo->selectInterval     = SELECT_INTERVAL;
	OS_GetMacAddress((u8*)AossInfo->macAddress);

	if (AOSSi_InitLocal(aossAlloc, aossFree) != WLLA_OK) {
		OS_Panic("fail : AOSSi_InitLocal\n");
	}
}

//*****************************************************************************
// 機能 : AOSS 終了
// 引数 : save  - true : セーブする / false : セーブしない
// 返値 :
//*****************************************************************************
void  DWCi_AOSSlEnd(bool save)
{
	AOSSi_EndLocal();

	// 情報をセット
	if ((save) && (! AossInfo->aossResult) && (Success == 1)) {
		DWCi_SETTINGlSetAoss(&AossInfo->secureInfo);
	}

	// メモリ解放
	DWCi_HEAPlFree(AossInfo);
}

//*****************************************************************************
// 機能 : AOSS 開始
// 引数 :
// 返値 : int  - AOSS 開始関数の結果
//*****************************************************************************
int  DWCi_AOSSlStart()
{
	if (AOSSi_Init(AossInfo) == WLLA_OK) {
		Success = 1;
		return  AOSS_RESULT_SUCCESS;
	}

	if (   (AossInfo->aossResult == 0x01)
		|| (AossInfo->aossResult == 0x03)
		|| (AossInfo->aossResult == 0x04)
		|| (AossInfo->aossResult == 0x05))
	{
		return  AOSS_RESULT_RETRY;
	}
	return  AOSS_RESULT_FAILURE;
}

//-----------------------------------------------------------------------------
// 機能 : AOSS メモリ確保
// 引数 : size   -
// 返値 : void*  -
//-----------------------------------------------------------------------------
static void*  aossAlloc(u32 size)
{
	return  DWCi_HEAPlAllocEx((u32)size, 32);
}

//-----------------------------------------------------------------------------
// 機能 : AOSS メモリ解放
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  aossFree(void *ptr)
{
	DWCi_HEAPlFree2(ptr);
}
