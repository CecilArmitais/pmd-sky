/*****************************************************************************/
/*                                                                           */
/*  ステップ表示                                                             */
/*      step.c                                                               */
/*          ver. 1.2                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[2] 2005.09.08 17:47
	ファイル名処理を変更

	[1] 2005.09.02 16:42
	トップメニューステップを追加

	[0] 2005.08.12 21:30
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// 移動スピード
#define  SPEED    8

// セル表示位置
static const COORD  C_POS[] =
{
	{  32, 33 },
	{  80, 48 },
	{ 104, 33 },
	{ 152, 48 },
	{ 176, 33 },
};

// スクリーンファイル名
static const char*  FILE_NAME[] =
{
	"char/jtStep1.nsc.l",
	"char/jtStep2.nsc.l",
	"char/jtStep3.nsc.l",
	"char/jtOption.nsc.l",
	"char/jtTop.nsc.l",
};

//=============================================================================
// 定義
//=============================================================================
// セルの数
#define  CELL_NUM        5
// セルの幅
#define  H_CELL         42
// スクリーンデータサイズ
#define  S_SCREEN    0x600

//=============================================================================
// 構造体
//=============================================================================
// メモリ
typedef struct  tagMEMSTEP {
	CELL  cell[CELL_NUM];      // セル
	TASK  task;                // タスク
	bool  end;                 // 終了フラグ
}  MEMSTEP;

//=============================================================================
// 変数
//=============================================================================
static MEMSTEP*  MemStep;      // メモリ
static FLE       File;         // スクリーンファイル

//=============================================================================
// データ
//=============================================================================
// セルインデックス
static const u8  CELL_IDX[][CELL_NUM] =
{
	{ CELL_U_SETP1ON , CELL_U_ARROW, CELL_U_SETP2OFF
	, CELL_U_ARROW   , CELL_U_SETP3OFF },
	{ CELL_U_SETP1OFF, CELL_U_ARROW, CELL_U_SETP2ON
	, CELL_U_ARROW   , CELL_U_SETP3OFF },
	{ CELL_U_SETP1OFF, CELL_U_ARROW, CELL_U_SETP2OFF
	, CELL_U_ARROW   , CELL_U_SETP3ON  },
};

// セルパレット番号
static const u8  PL_CELL[][CELL_NUM] =
{
	{ 2, 1, 3, 1, 3 },
	{ 5, 1, 4, 1, 5 },
	{ 7, 1, 7, 1, 6 },
};

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// 開始タスク
static void  taskBegin0(TASK task, void* work);
static void  taskBegin1(TASK task, void* work);
static void  taskBegin2(TASK task, void* work);
static void  taskBegin3(TASK task, void* work);
static void  taskBegin4(TASK task, void* work);
static void  taskBegin5(TASK task, void* work);
// 終了タスク
static void  taskEnd0(TASK task, void* work);
static void  taskEnd1(TASK task, void* work);
static void  taskEnd2(TASK task, void* work);
static void  taskEnd3(TASK task, void* work);
static void  taskEnd4(TASK task, void* work);
// スクリーン変更タスク
static void  taskChange(TASK task, void* work);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : ステップ開始
// 引数 : step  - 表示するステップ
// 返値 :
//*****************************************************************************
void  DWCi_STEPlBegin(int step)
{
	int  i;

	// メモリ確保
	MemStep = DWCi_HEAPlAllocEx(sizeof(MEMSTEP), 4);

	// セル初期化
	for (i = 0; i < CELL_NUM; ++ i) {
		MemStep->cell[i] = DWCi_CEINlSetExCell(LCD_TOP, CELL_IDX[step][i]
		                                     , true);
		DWCi_CELLlSetPriority(MemStep->cell[i], -1, 0);
		DWCi_CELLlSetPosition(MemStep->cell[i], -1, - H_CELL, C_POS[i].y);
		DWCi_CELLlSetPalette (MemStep->cell[i], -1, GX_OAM_MODE_NORMAL
			                , PL_CELL[step][i]);
	}

	// タスク生成
	MemStep->task = DWCi_TSKlForm(TSK_MAIN, taskBegin0, NULL, 120);

	// スクリーン変更
	DWCi_STEPlChangeScr(step);

	DWCi_SNDlPlay(NCS_SE_DWCU_STEP);
}

//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// 機能 : 開始タスク
// 引数 : _seq   - シーケンス番号
//        _proc  - 次のプロセス
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
#define  TASK_BEGIN(_seq, _proc)                                              \
	static void  taskBegin ## _seq(TASK task, void* work)                     \
	{                                                                         \
		int  x, y;                                                            \
		int  i;                                                               \
		                                                                      \
		(void)work;                                                           \
                                                                              \
		DWCi_CELLlGetPosition(MemStep->cell[_seq], 0, &x, &y);                \
		x += SPEED;                                                           \
		if ((x < C_POS[_seq].x) || (x > SCR_W)) {                             \
			for (i = _seq; i < CELL_NUM; ++ i) {                              \
				DWCi_CELLlSetPosition(MemStep->cell[i], -1, x, C_POS[i].y);   \
			}                                                                 \
			return;                                                           \
		}                                                                     \
		x = C_POS[_seq].x;                                                    \
		for (i = _seq; i < CELL_NUM; ++ i) {                                  \
			DWCi_CELLlSetPosition(MemStep->cell[i], -1, x, C_POS[i].y);       \
		}                                                                     \
		DWCi_TSKlChangeFunc(task, _proc);                                     \
	}

//-----------------------------------------------------------------------------
// 機能 : 開始タスク
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
TASK_BEGIN(0, taskBegin1)
TASK_BEGIN(1, taskBegin2)
TASK_BEGIN(2, taskBegin3)
TASK_BEGIN(3, taskBegin4)
TASK_BEGIN(4, taskBegin5)

//-----------------------------------------------------------------------------
// 機能 : 開始タスク 5
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskBegin5(TASK task, void* work)
{
	#pragma  unused(work)

	DWCi_TSKlDelete(TSK_MAIN, task);
	MemStep->task = NULL;
}

//*****************************************************************************
// 機能 : ステップ終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_STEPlEnd()
{
	MemStep->end  = true;
	// タスク生成
	MemStep->task = DWCi_TSKlForm(TSK_MAIN, taskEnd0, NULL, 120);
}

//*****************************************************************************
// 機能 : ステップ変更
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_STEPlChange(int step)
{
	int  i;

	for (i = 0; i < CELL_NUM; i += 2) {
		DWCi_CEINlSetCell(LCD_TOP, CELL_IDX[step][i], MemStep->cell[i]);
		DWCi_CELLlSetPriority(MemStep->cell[i], -1, 0);
		DWCi_CELLlSetPosition(MemStep->cell[i], -1, C_POS[i].x, C_POS[i].y);
		DWCi_CELLlSetPalette (MemStep->cell[i], -1, GX_OAM_MODE_NORMAL
			                , PL_CELL[step][i]);
	}
	// スクリーン変更
	DWCi_STEPlChangeScr(step);
}

//*****************************************************************************
// 機能 : ステップ状態取得
// 引数 :
// 返値 :
//*****************************************************************************
int  DWCi_STEPlGet()
{
	return  (MemStep->task  ? STEP_INIT : STEP_NORMAL);
}

//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// 機能 : 終了タスク
// 引数 : _seq   - シーケンス番号
//        _proc  - 次のプロセス
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
#define  TASK_END(_seq, _proc)                                                \
	static void  taskEnd ## _seq(TASK task, void* work)                       \
	{                                                                         \
		int  idx = CELL_NUM - _seq - 1;                                       \
		int  x, y;                                                            \
		int  i;                                                               \
		                                                                      \
		(void)work;                                                           \
                                                                              \
		DWCi_CELLlGetPosition(MemStep->cell[idx], 0, &x, &y);                 \
		x -= SPEED;                                                           \
		if (x > C_POS[idx - 1].x) {                                           \
			for (i = idx; i < CELL_NUM; ++ i) {                               \
				DWCi_CELLlSetPosition(MemStep->cell[i], -1, x, C_POS[i].y);   \
			}                                                                 \
			return;                                                           \
		}                                                                     \
		x = C_POS[idx - 1].x;                                                 \
		for (i = idx; i < CELL_NUM; ++ i) {                                   \
			DWCi_CELLlSetPosition(MemStep->cell[i], -1, x, C_POS[i].y);       \
		}                                                                     \
		DWCi_TSKlChangeFunc(task, _proc);                                     \
	}

//-----------------------------------------------------------------------------
// 機能 : 終了タスク
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
TASK_END(0, taskEnd1)
TASK_END(1, taskEnd2)
TASK_END(2, taskEnd3)
TASK_END(3, taskEnd4)

//-----------------------------------------------------------------------------
// 機能 : 終了タスク 4
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskEnd4(TASK task, void* work)
{
	#pragma  unused(work)

	int  x, y;
	int  i;

	DWCi_CELLlGetPosition(MemStep->cell[0], 0, &x, &y);
	x -= SPEED;
	for (i = 0; i < CELL_NUM; ++ i) {
		DWCi_CELLlSetPosition(MemStep->cell[i], -1, x, C_POS[i].y);
	}
	if ((x > OBJ_MAX_X - H_CELL) || (x < SCR_W))  return;

	// タスク終了
	DWCi_TSKlDelete(TSK_MAIN, task);

	// セル消去
	for (i = 0; i < CELL_NUM; ++ i) {
		DWCi_CELLlDelete(MemStep->cell[i]);
	}

	// メモリ解放
	DWCi_HEAPlFree(MemStep);
}

//*****************************************************************************
// 機能 : ステップが終了しているか
// 引数 :
// 返値 : bool  - true : している / false : していない
//*****************************************************************************
bool  DWCi_STEPlIsEnd()
{
	if (! MemStep     )  return  true;
	if (! MemStep->end)  return  true;
	return  false;
}

//*****************************************************************************
// 機能 : スクリーン変更
// 引数 : step  - 変更するステップ
// 返値 :
//*****************************************************************************
void  DWCi_STEPlChangeScr(int step)
{
	char*  n;

	n = DWCi_Char(FILE_NAME[step]);
	File = DWCi_ARClRead(n, NULL);
	DWCi_TSKlForm(TSK_VBLANK, taskChange, NULL, 120);
}

//-----------------------------------------------------------------------------
// 機能 : スクリーン変更タスク
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskChange(TASK task, void* work)
{
	#pragma  unused(work)

	DC_FlushRange(File, S_SCREEN);
	GXS_LoadBG1Scr(File, 0, S_SCREEN);
	DWCi_ARClRelease(File);
	DWCi_TSKlDelete(TSK_VBLANK, task);
}
