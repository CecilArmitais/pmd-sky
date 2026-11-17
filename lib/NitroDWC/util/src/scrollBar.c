/*****************************************************************************/
/*                                                                           */
/*  スクロールバー                                                           */
/*      scrollBar.c                                                          */
/*          ver. 1.3                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[3] 2005.09.06 10:07
	スクロールバーのサウンドを追加

	[2] 2005.09.05 11:33
	動かない場合でも入力を変えるよう変更

	[1] 2005.09.03 18:35
	色の変更をしないようにした

	[0] 2005.08.13 17:40
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// バーのドラッグからはずれた判断する X 座標距離
#define  DEF_RELEASE    30

// サウンド
#define  PITCH_WIDTH    (128 * 4)
#define  PITCH_SPD_MAX         6
#define  VOL_SPD_MAX           6

//=============================================================================
// 定義
//=============================================================================
// バーの幅
#define  W_BAR       12
// ボタンの高さ
#define  H_BUTTON    13

// インデックス
enum {
	IDX_NONE,          // なし
	IDX_BAR,           // スクロールバー
	IDX_BUTTON_U,      // ボタン上
	IDX_BUTTON_D,      // ボタン下
	IDX_SCROLL,        // スクロール領域
};

//=============================================================================
// データ
//=============================================================================
// バーの長さ
static const u8  BAR_LENGTH[] = { 85, 54, 30, };

// セルインデックス
static const u8  CELL_BAR[] = { CELL_B_BAR_L, CELL_B_BAR_M, CELL_B_BAR_S };

// ボタンの位置差
static const s8  POS_DIF[] = { -13, 1 };

//=============================================================================
// 構造体
//=============================================================================
// メモリ
typedef struct  tagMEMSB {
	CELL   cell;                // スクロールバーセル
	OBJ    obj[2];              // ボタン OBJ
	TASK   task;                // タスクハンドラ
	COORD  coord;               // スクロールバー座標原点
	COORD  cTouch;              // タッチ座標
	u8     tochPos;             // タッチ時の位置
	u8     max;                 // Y 最大値
	u8     pos;                 // 位置
	u8     kind;                // スクロールバーの種類
	u8     last;                // 前回の押された場所
	u8     state;               // 状態
	bool   disable;             // 動作不可フラグ
}  MEMSB;

//=============================================================================
// 変数
//=============================================================================
static MEMSB*  MemSb;          // メモリ

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// メインタスク
static void  taskMain(TASK task, void* work);
// バーを移動
static void  moveBar();
// バーをステップ移動
static void  stepBar(int idx);
// サウンド
static void  playSound(int pos);
// バーの設定
static void  setBar();
// タッチ入力処理を確認
static int  isTrigger();
// タッチを確認
static int  isTouch();
// タッチ領域の計算
static void  calcRect(int idx, RECT* r);
// バー表示
static void  disp(int pos);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : スクロールバー初期化
// 引数 : kind  - スクロールバーの種類
//        max   - Y 最大値
//        x, y  - 座標
//        pos   - 初期位置
// 返値 :
//*****************************************************************************
void  DWCi_SBlInit(int kind, int max, int x, int y, int pos)
{
	int  cy;

	// メモリ確保
	MemSb = DWCi_HEAPlAllocEx(sizeof(MEMSB), 4);

	// 変数初期化
	MemSb->kind = (u8)kind;
	MemSb->max  = (u8)max;
	MemSb->pos  = (u8)pos;
	DWCi_InputCoord(x, y, &MemSb->coord);

	// スクロールバー初期化
	MemSb->cell = DWCi_CEINlSetExCell(LCD_BOTTOM, CELL_BAR[kind], true);
	cy = y + pos;
	DWCi_CELLlSetPosition(MemSb->cell, -1, x, cy);
	DWCi_CELLlSetPriority(MemSb->cell, -1, 1);

	// タスク初期化
	MemSb->task = DWCi_TSKlForm(TSK_MAIN, taskMain, NULL, 128);
}

//*****************************************************************************
// 機能 : スクロールバー終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SBlEnd()
{
	// タスク終了
	DWCi_TSKlDeleteEx(TSK_MAIN, MemSb->task);
	// OBJ 削除
	DWCi_CELLlDelete(MemSb->cell);
	// メモリ解放
	DWCi_HEAPlFree(MemSb);
}

//*****************************************************************************
// 機能 : スクロールバー位置取得
// 引数 :
// 返値 :
//*****************************************************************************
int  DWCi_SBlGet()
{
	return  MemSb->pos;
}

//*****************************************************************************
// 機能 : スクロールバー状態取得
// 引数 :
// 返値 :
//*****************************************************************************
int  DWCi_SBlGetState()
{
	return  MemSb->state;
}

//*****************************************************************************
// 機能 : スクロールバー位置設定
// 引数 : pos  - 設定位置
// 返値 :
//*****************************************************************************
void  DWCi_SBlSet(int pos)
{
	disp(pos);
}

//*****************************************************************************
// 機能 : スクロールバー動作可
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SBlEnable()
{
	MemSb->disable = false;
}

//*****************************************************************************
// 機能 : スクロールバー動作不可
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SBlDisable()
{
	MemSb->disable = true;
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

	MemSb->state = SB_ST_NONE;
	switch (MemSb->last) {
		case  IDX_NONE :
			if (MemSb->disable)  break;
			switch (isTrigger()) {
				case  IDX_BAR :
					if (MemSb->kind == SB_KIND_84)  break;
					DWCi_SNDlPlay(NCS_SE_DWCU_SCROLL_BAR);
					DWCi_SNDlSetVolume(0);
					MemSb->state = SB_ST_TOUCH;
					DWCi_TPlGet(&MemSb->cTouch);
					MemSb->tochPos = MemSb->pos;
					MemSb->last    = IDX_BAR;
					break;
				case  IDX_BUTTON_U :
					stepBar(IDX_BUTTON_U);
					break;
				case  IDX_BUTTON_D :
					stepBar(IDX_BUTTON_D);
					break;
				case  IDX_SCROLL :
					setBar();
					break;
			}
			break;
		case  IDX_BAR :
			moveBar();
			break;
		case  IDX_BUTTON_U :
			if (isTouch(IDX_BUTTON_U) != IDX_BUTTON_U) {
				MemSb->state = SB_ST_UP_U;
				MemSb->last  = IDX_NONE;
				break;
			}
			if (isTrigger() == IDX_BUTTON_U)  stepBar(IDX_BUTTON_U);
			break;
		case  IDX_BUTTON_D :
			if (isTouch(IDX_BUTTON_D) != IDX_BUTTON_D) {
				MemSb->state = SB_ST_DONW_U;
				MemSb->last  = IDX_NONE;
				break;
			}
			if (isTrigger() == IDX_BUTTON_D)  stepBar(IDX_BUTTON_D);
			break;
	}
}

//-----------------------------------------------------------------------------
// 機能 : バーを移動
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  moveBar()
{
	COORD  c;
	int    pos;
	int    s;

	// タッチパネル離れのチェック
	if (! DWCi_TPlCheck(&DWCi_R_SCR))  goto  _release;

	DWCi_TPlGet(&c);

	// X 座標のチェック
	if (c.x < (MemSb->coord.x - DEF_RELEASE))  goto  _release;

	// バー移動
	pos = MemSb->tochPos + (c.y - MemSb->cTouch.y);
	if      (pos <  0                                           )  pos = 0;
	else if (pos >= (s = (MemSb->max - BAR_LENGTH[MemSb->kind])))  pos = s;
	playSound(pos);
	disp(pos);
	MemSb->state = SB_ST_MOVE;
	return;

_release :
	DWCi_SNDlStop();
	MemSb->last  = IDX_NONE;
	MemSb->state = SB_ST_RELEASE;
}
//-----------------------------------------------------------------------------
// 機能 : サウンド
// 引数 : pos  - 移動先位置
// 返値 :
//-----------------------------------------------------------------------------
static void  playSound(int pos)
{
	int  dif = MATH_ABS(MemSb->pos - pos);
	int  vol;
	int  pit;

	if      (dif < 2)            vol = 0;
	else if (dif < VOL_SPD_MAX)  vol = FX_DivS32(127, (VOL_SPD_MAX - dif));
	else                         vol = 127;
	DWCi_SNDlSetVolume(vol);

	if (dif < 2) {
		pit = - (PITCH_WIDTH >> 1);
	}
	else if (dif < PITCH_SPD_MAX) {
		pit =   FX_DivS32(PITCH_WIDTH, (PITCH_SPD_MAX - dif))
			  - (PITCH_WIDTH >> 1);
	}
	else {
		pit = PITCH_WIDTH >> 1;
	}
	DWCi_SNDlSetPitch(0xFFFF, pit);
}

//-----------------------------------------------------------------------------
// 機能 : バーをステップ移動
// 引数 : idx  - インデックス
// 返値 :
//-----------------------------------------------------------------------------
static void  stepBar(int idx)
{
	MemSb->last  = (u8)idx;
	MemSb->state = (u8)((idx == IDX_BUTTON_U) ?  SB_ST_UP : SB_ST_DONW);
}

//-----------------------------------------------------------------------------
// 機能 : バーの設定
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  setBar()
{
	COORD  c;
	int    pos;
	int    s;

	DWCi_TPlGet(&c);
	pos = c.y - MemSb->coord.y - (BAR_LENGTH[MemSb->kind] / 2);
	if      (pos <  0                                           )  pos = 0;
	else if (pos >= (s = (MemSb->max - BAR_LENGTH[MemSb->kind])))  pos = s;
	disp(pos);
	MemSb->state = SB_ST_RELEASE;
}

//-----------------------------------------------------------------------------
// 機能 : タッチ入力処理を確認
// 引数 :
// 返値 : int  - インデックス
//-----------------------------------------------------------------------------
static int  isTrigger()
{
    RECT  r;
	int   idx;

	// バー
	calcRect(IDX_BAR, &r);
	if (DWCi_TPlCheckRepeat(&r))  return  IDX_BAR;

	// ボタン
	for (idx = IDX_BUTTON_U; idx <= IDX_BUTTON_D; ++ idx) {
		calcRect(idx, &r);
		if (DWCi_TPlCheckRepeat(&r))  return  idx;
	}

	// スクロール領域
	calcRect(IDX_SCROLL, &r);
	if (DWCi_TPlCheckTrigger(&r))  return  IDX_SCROLL;

	return  IDX_NONE;
}

//-----------------------------------------------------------------------------
// 機能 : タッチを確認
// 引数 :
// 返値 : int  - インデックス
//-----------------------------------------------------------------------------
static int  isTouch()
{
    RECT  r;
	int   idx;

	// ボタン
	for (idx = IDX_BUTTON_U; idx <= IDX_BUTTON_D; ++ idx) {
		calcRect(idx, &r);
		if (DWCi_TPlCheck(&r))  return  idx;
	}

	return  IDX_NONE;
}

//-----------------------------------------------------------------------------
// 機能 : タッチ領域の計算
// 引数 : idx  - インデックス
//        r    - 矩形         <<-- 返値
// 返値 :
//-----------------------------------------------------------------------------
static void  calcRect(int idx, RECT* r)
{
	r->l = (u16)(MemSb->coord.x);
	r->r = (u16)(r->l + W_BAR);

	switch (idx) {
		case  IDX_BAR :
			r->t = (u16)(MemSb->coord.y + MemSb->pos);
			r->b = (u16)(r->t + BAR_LENGTH[MemSb->kind]);
			break;
		case  IDX_BUTTON_U :
			r->t = (u16)(MemSb->coord.y - H_BUTTON);
			r->b = MemSb->coord.y;
			break;
		case  IDX_BUTTON_D :
			r->t = (u16)(MemSb->coord.y + MemSb->max);
			r->b = (u16)(r->t + H_BUTTON);
			break;
		case  IDX_SCROLL :
			r->t = MemSb->coord.y;
			r->b = (u16)(r->t + MemSb->max);
			break;
	}
}

//-----------------------------------------------------------------------------
// 機能 : バー表示
// 引数 : pos  - ポジション
// 返値 :
//-----------------------------------------------------------------------------
static void  disp(int pos)
{
	int  y = pos + MemSb->coord.y;

	DWCi_CELLlSetPosition(MemSb->cell, -1, MemSb->coord.x, y);
	MemSb->pos = (u8)pos;
}
