/*****************************************************************************/
/*                                                                           */
/*  ボタン                                                                   */
/*      button.c                                                             */
/*          ver. 1.7                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[7] 2005.09.26 17:53
	ボタン入力を強制セットする関数を追加

	[6] 2005.09.20 11:06
	キーとタッチの同時入力を不可に

	[5] 2005.09.14 21:15
	ボタンが開始するまでの時間を開ける

	[4] 2005.09.10 16:06
	ボタンが戻るまでのフレーム数を変更

	[3] 2005.09.09 20:04
	はいのみのボタンを変更

	[2] 2005.09.05 10:14
	動作不可フラグを追加

	[1] 2005.09.02 16:43
	接続ボタンを消去

	[0] 2005.08.12 14:58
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
#define  SPEED             4
// ボタン最大数
#define  BUTTON_MAX        2
// ボタンが戻るまでのフレーム数
#define  RELEASE_FRAME    16
// ボタンが開始までの空フレーム数
#define  EMPTY_FRAME       4

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// データ
//=============================================================================
// ボタン数
static  const u8  BUTTON_NUM[] = { 2, 1, 1, 2, 1, 1, 2, };

// ボタンセルインデックス
static const u8  CELL_BUTTON[][BUTTON_MAX] =
{
	{ CELL_B_BUTTON_RETURN, CELL_B_BUTTON_OK },
	{ CELL_B_BUTTON_CANCEL },
	{ CELL_B_BUTTON_RETURN },
	{ CELL_B_BUTTON_NO    , CELL_B_BUTTON_YES },
	{ CELL_B_BUTTON_NEXT },
	{ CELL_B_BUTTON_YESOK },
	{ CELL_B_BUTTON_RETURN, CELL_B_BUTTON_NEXT },
};

// ボタン位置テーブル
static const u8  POS_TBL[][BUTTON_MAX] =
{
	{ 0, 1, },
	{ 0, },
	{ 0, },
	{ 0, 1, },
	{ 1, },
	{ 1, },
	{ 0, 1, },
};

// ボタンサイズ
static const SIZE   S_BUTTON = { 120, 16 };
// ボタン座標
static const COORD  C_BUTTON[] =
{
	{ 8, 172 }, { 132, 172 },
};
// ボタン背景座標
static const COORD  C_BUTTON_BACK = { 0, 168 };

//=============================================================================
// 構造体
//=============================================================================
// メモリ
typedef struct  tagMEMBTN {
	CELL  cellButton[BUTTON_MAX];      // ボタンセル
	CELL  cellBack;                    // 背景セル
	TASK  task;                        // タスクハンドラ
	TASK  release;                     // ボタン戻しタスクハンドラ
	u16   count;                       // カウンタ
	s8    input;                       // 入力
	u8    kind;                        // ボタンの種類
	bool  disable;                     // 動作不可フラグ
	bool  end;                         // 終了フラグ
}  MEMBTN;

//=============================================================================
// 変数
//=============================================================================
static MEMBTN*  MemBtn;                // メモリ

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// ボタン表示
static void  disp(int y);
// スタートタスク
static void  taskStart (TASK task, void* work);
static void  taskStart1(TASK task, void* work);
// メインタスク
static void  taskMain(TASK task, void* work);
// 終了タスク
static void  taskEnd (TASK task, void* work);
static void  taskEnd1(TASK task, void* work);
// 押下ボタン表示
static inline void  dispPush(int idx);
// ボタン戻しタスク
static void  taskRelease(TASK task, void* work);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : ボタン初期化
// 引数 : kind  - ボタンの種類
// 返値 :
//*****************************************************************************
void  DWCi_BTNlInit(int kind)
{
	int  btnNum = BUTTON_NUM[kind];
	int  i;

	// メモリ確保
	MemBtn = DWCi_HEAPlAllocEx(sizeof(MEMBTN), 4);
	// メモリ初期化
	MemBtn->input = BTN_NOT_INIT;
	MemBtn->kind  = (u8)kind;

	// セル初期化
	for (i = 0; i < btnNum; ++ i) {
		MemBtn->cellButton[i] = DWCi_CEINlSetExCell(LCD_BOTTOM
			                                      , CELL_BUTTON[kind][i]
		                                          , true);
		DWCi_CELLlSetPriority(MemBtn->cellButton[i], -1, 1);
	}
	MemBtn->cellBack = DWCi_CEINlSetExCell(LCD_BOTTOM, CELL_B_BUTTON_BACK
		                                 , true);
	DWCi_CELLlSetPriority(MemBtn->cellBack, -1, 1);
	disp(SCR_H);

	// タスク生成
	MemBtn->task = DWCi_TSKlForm(TSK_MAIN, taskStart, NULL, 120);
}

//*****************************************************************************
// 機能 : ボタン終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_BTNlEnd()
{
	MemBtn->end = true;
	DWCi_TSKlChangeFunc(MemBtn->task, taskEnd);
}

//*****************************************************************************
// 機能 : ボタン入力を取得
// 引数 :
// 返値 : int  - ボタン入力インデックス
//*****************************************************************************
int  DWCi_BTNlGet()
{
	return  MemBtn->input;
}

//*****************************************************************************
// 機能 : ボタン入力をセット
// 引数 : idx  - ボタン入力インデックス
// 返値 :
//*****************************************************************************
void  DWCi_BTNlSet(int idx)
{
	if (MemBtn->input != BTN_NONE)  return;
	MemBtn->input = (s8)idx;
}

//*****************************************************************************
// 機能 : ボタン入力を強制セット
// 引数 : idx  - ボタン入力インデックス
// 返値 :
//*****************************************************************************
void  DWCi_BTNlSetForce(int idx)
{
	MemBtn->input = (s8)idx;
}

//*****************************************************************************
// 機能 : ボタンが終了しているか？
// 引数 :
// 返値 : bool  - true : している / false : していない
//*****************************************************************************
bool  DWCi_BTNlIsEnd()
{
	if (! MemBtn     )  return  true;
	if (! MemBtn->end)  return  true;
	return  false;
}

//*****************************************************************************
// 機能 : ボタン動作可
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_BTNlEnable()
{
	MemBtn->disable = false;
}

//*****************************************************************************
// 機能 : ボタン動作不可
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_BTNlDisable()
{
	MemBtn->disable = true;
}

//-----------------------------------------------------------------------------
// 機能 : ボタン表示
// 引数 : y  - Y 座標
// 返値 :
//-----------------------------------------------------------------------------
static void  disp(int y)
{
	int  btnNum = BUTTON_NUM[MemBtn->kind];
	int  cy     = y + C_BUTTON[0].y - C_BUTTON_BACK.y;
	int  i;

	DWCi_CELLlSetPosition(MemBtn->cellBack, -1, C_BUTTON_BACK.x, y);
	for (i = 0; i < btnNum; ++ i) {
		DWCi_CELLlSetPosition(MemBtn->cellButton[i], -1
			                , C_BUTTON[POS_TBL[MemBtn->kind][i]].x, cy);
	}
}

//-----------------------------------------------------------------------------
// 機能 : スタートタスク
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskStart(TASK task, void* work)
{
	#pragma  unused(work)

	int  x, y;

	DWCi_CELLlGetPosition(MemBtn->cellBack, 0, &x, &y);
	disp(y -= SPEED);
	if (y > C_BUTTON_BACK.y)  return;
	disp(C_BUTTON_BACK.y);
	DWCi_TSKlChangeFunc(task, taskStart1);
}

//-----------------------------------------------------------------------------
// 機能 : スタートタスク 1
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskStart1(TASK task, void* work)
{
	#pragma  unused(work)

	MemBtn->input = BTN_NONE;
	if ((++ MemBtn->count) < EMPTY_FRAME)  return;
	MemBtn->count = 0;
	DWCi_TSKlChangeFunc(task, taskMain);
}

//=============================================================================
// 機能 : メインタスク
// 引数 : task  -
//        work  -
// 返値 :
//=============================================================================
static void  taskMain(TASK task, void* work)
{
	#pragma  unused(task)
	#pragma  unused(work)

	RECT  r;
	int   btnNum = BUTTON_NUM[MemBtn->kind];
	int   i;

	if (MemBtn->disable)  goto  _end;

	if (MemBtn->input != BTN_NONE)  return;

	for (i = 0; i < btnNum; ++ i) {
		DWCi_Coord2Rect(&C_BUTTON[POS_TBL[MemBtn->kind][i]], &S_BUTTON, &r);
		if (! DWCi_TPlCheckTrigger(&r))  continue;
		if (MemBtn->release)  break;
		dispPush(i);
		MemBtn->input = (s8)i;
		return;
	}

_end :
	MemBtn->input = BTN_NONE;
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

	int  x, y;

	DWCi_CELLlGetPosition(MemBtn->cellBack, 0, &x, &y);
	disp(y += SPEED);
	if (y < SCR_H)  return;

	DWCi_TSKlChangeFunc(task, taskEnd1);
}
//-----------------------------------------------------------------------------
// 機能 : 終了タスク 1
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskEnd1(TASK task, void* work)
{
	#pragma  unused(work)

	int  i;

	// タスク終了
	DWCi_TSKlDelete(TSK_MAIN, task);
	if (MemBtn->release)  DWCi_TSKlDelete(TSK_MAIN, MemBtn->release);
	
	// セル消去
	for (i = 0; i < BUTTON_MAX; ++ i) {
		if (! MemBtn->cellButton[i])  continue;
		DWCi_CELLlDelete(MemBtn->cellButton[i]);
	}
	DWCi_CELLlDelete(MemBtn->cellBack);
	// メモリ解放
	DWCi_HEAPlFree(MemBtn);
}

//-----------------------------------------------------------------------------
// 機能 : 押下ボタン表示
// 引数 : idx  - ボタン
// 返値 :
//-----------------------------------------------------------------------------
static inline void  dispPush(int idx)
{
	DWCi_CEINlSetCell(LCD_BOTTOM, (CELL_BUTTON[MemBtn->kind][idx] + 1)
	                , MemBtn->cellButton[idx]);
	DWCi_CELLlSetPosition(MemBtn->cellButton[idx], -1
		                , C_BUTTON[POS_TBL[MemBtn->kind][idx]].x
						, C_BUTTON[POS_TBL[MemBtn->kind][idx]].y);
	DWCi_CELLlSetPriority(MemBtn->cellButton[idx], -1, 1);

	MemBtn->release = DWCi_TSKlForm(TSK_MAIN, taskRelease, NULL, 110);
}

//-----------------------------------------------------------------------------
// 機能 : ボタン戻しタスク
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskRelease(TASK task, void* work)
{
	#pragma  unused(work)

	int  btnNum;
	int  i;

	if ((++ MemBtn->count) < RELEASE_FRAME)  return;

	btnNum = BUTTON_NUM[MemBtn->kind];
	for (i = 0; i < btnNum; ++ i) {
		DWCi_CEINlSetCell(LCD_BOTTOM, CELL_BUTTON[MemBtn->kind][i]
		                , MemBtn->cellButton[i]);
		DWCi_CELLlSetPriority(MemBtn->cellButton[i], -1, 1);
	}
	disp(C_BUTTON_BACK.y);

	MemBtn->count = 0;
	MemBtn->input = BTN_NONE;
	if (! MemBtn->release)  return;
	MemBtn->release = NULL;
	DWCi_TSKlDelete(TSK_MAIN, task);
}
