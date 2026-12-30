/*****************************************************************************/
/*                                                                           */
/*  ユーザ情報移行                                                           */
/*      move.c                                                               */
/*          ver. 1.2                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[2] 2005.09.08 18:48
	終了関数の仕様変更に対応

	[1] 2005.09.07 22:13
	終了フラグを追加

	[0] 2005.08.31 14:53
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"
#include  "dwc_moveid.h"
#include  "dwc_mov_lang.h"

//=============================================================================
// 定数
//=============================================================================
// マルチブート情報
static DWC_MOV_DATA  MOVDATA = {
	"dwc:/move/child.srl",     // プログラムバイナリファイルパス
	NULL,                      // ゲーム名
	NULL,                      // ゲーム文字列
	"dwc:/move/banner.char",   // アイコンキャラクタデータファイルパス
	"dwc:/move/banner.plt",    // アイコンパレットデータファイルパス
	0x00000159,                // GGID
	0,                         // 使用言語
};

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 構造体
//=============================================================================
// メモリ
typedef struct  tagMEMMOV {
	DWCi_MOV_WORK  work;               // MOV ライブラリ使用メモリ
	MBUserInfo     user;               // 子機情報
	MOVCALLBACK    callback;           // コールバック関数
	TASK           task;               // タスクハンドラ
	bool           error;              // エラーフラグ
	bool           end;                // 終了フラグ
}  MEMMOV;

//=============================================================================
// 変数
//=============================================================================
static MEMMOV*  MemMov;                // メモリ

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// 終了タスク
static void  taskEnd(TASK task, void* work);
// フレームワークタスク
static void  taskFramework(TASK task, void* work);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : ユーザ情報移行初期化
// 引数 : callback  - コールバック関数
// 返値 :
//*****************************************************************************
void  DWCi_MOVlInit(MOVCALLBACK callback)
{
	DWC_MOV_DATA  dat;

	// メモリ確保
	MemMov = DWCi_HEAPlAllocEx(sizeof(MEMMOV), 32);
	MemMov->callback = callback;
	MemMov->error    = false;
	MemMov->end      = false;

	// 初期化
	dat = MOVDATA;
	dat.pgame_name = (wchar_t*)DWCi_MSGlGet(MsgCmn, MSG_DLP_001);
	dat.pgame_inst = (wchar_t*)DWCi_MSGlGet(MsgCmn, MSG_DLP_002);
	dat.language   = (u8)kDWCi_Language();
	DWCi_MOVInit(&MemMov->work, &dat);
	if (! DWCi_MOVStartAdmitChild()) {
		OS_Panic("fail : DWCi_MOVStartAdmitChild\n");
	}

	MemMov->task = DWCi_TSKlForm(TSK_MAIN, taskFramework, NULL, 120);
}

//*****************************************************************************
// 機能 : ユーザ情報移行終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_MOVlEnd()
{
	DWCi_TSKlForm(TSK_MAIN, taskEnd, NULL, 120);
}

//-----------------------------------------------------------------------------
// 機能 : 終了タスク
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskEnd(TASK task, void* work)
{
	#pragma  unused(work)

	if (! DWCi_MOVFinalize())  return;
	MemMov->end = true;
	DWCi_TSKlDelete(TSK_MAIN, task);
}

//*****************************************************************************
// 機能 : ユーザ情報移行終了が終了したか？
// 引数 :
// 返値 :
//*****************************************************************************
bool  DWCi_MOVlIsEnd()
{
	return  (bool)(MemMov  ? false : true);
}

//*****************************************************************************
// 機能 : ユーザ情報移行コールバック関数変更
// 引数 : callback  - コールバック関数
// 返値 :
//*****************************************************************************
void  DWCi_MOVlChangeCallback(MOVCALLBACK callback)
{
	MemMov->callback = callback;
}

//*****************************************************************************
// 機能 : ユーザ情報移行子機受け入れ
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_MOVlAdmitChild()
{
	DWCi_MOVStartDownloadandBootChild();
}

//*****************************************************************************
// 機能 : ユーザ情報移行子機情報を取得
// 引数 :
// 返値 : MBUserInfo*  - 子機情報
//*****************************************************************************
const MBUserInfo*  DWCi_MOVlGetChild()
{
	return  &MemMov->user;
}

//-----------------------------------------------------------------------------
// 機能 : フレームワークタスク
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskFramework(TASK task, void* work)
{
	#pragma  unused(work)

	u8  state;
	u8  change;

	DWCi_MOVFramework();

	if ((MemMov->error) && (! MemMov->end)) {
		if (MemMov->callback)  MemMov->callback(MOV_STATE_ACCEPT);
		return;
	}

	DWCi_MOVGetStatus(&state, &change);
	switch (state) {
		case  DWCi_MOV_STT_NEUTRAL :
		case  DWCi_MOV_STT_WAIT_CHILD :
			break;
		// 子機が接続
		case  DWCi_MOV_STT_HAVE_CHILD :
			if (! change)  break;
			MI_CpuCopy16(DWCi_GetChildInfo(), &MemMov->user
				       , sizeof(MBUserInfo));
			if (MemMov->callback)  MemMov->callback(MOV_STATE_ACCEPT);
			else                   MemMov->error = true;
			break;
		// 子機によるキャンセル
		case  DWCi_MOV_STT_HAVE_CHILD_CNCL_BY_CHILD :
			if (! change)  break;
			if (MemMov->callback)  MemMov->callback(MOV_STATE_WAIT);
			else                   MemMov->error = true;
			break;
		case  DWCi_MOV_STT_DLANDBOOT :
		case  DWCi_MOV_STT_DLANDBOOTDONE :
			break;
		// 子機によるキャンセル
		case  DWCi_MOV_STT_DL_CNCL_BY_CLD_A :
		case  DWCi_MOV_STT_MOVE_STOP_BY_CHILD_A :
			if (! change)  break;
			if (MemMov->callback)  MemMov->callback(MOV_STATE_DISCONNECT);
			else                   MemMov->error = true;
			break;
		// フラッシュエラー
		case  DWCi_MOV_STT_MOVE_FLSHWR_ERR_A :
		// 通信エラー
		case  DWCi_MOV_STT_TUUSHIN_ERROR_A :
			if (! change)  break;
			if (MemMov->callback)  MemMov->callback(MOV_STATE_ERROR);
			else                   MemMov->error = true;
			break;
		// ユーザ移行完了
		case  DWCi_MOV_STT_ALL_FINISHED :
			if (! change)  break;
			if (MemMov->callback)  MemMov->callback(MOV_STATE_COMPLETE);
			else                   MemMov->error = true;
			break;
		// 終了処理完了
		case  DWCi_MOV_STT_FINALIZE_A :
			DWCi_TSKlDelete(TSK_MAIN, task);
			// メモリ解放
			DWCi_HEAPlFree(MemMov);
			break;
	}
}
