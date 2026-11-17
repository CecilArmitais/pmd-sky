/*****************************************************************************/
/*                                                                           */
/*  ウィンドウ表示                                                           */
/*      window.c                                                             */
/*          ver. 1.3                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[3] 2005.09.12 16:43
	キーボードウィンドウのボタンを変更

	[2] 2005.09.09 20:01
	小さいウィンドウのボタンを変更

	[1] 2005.09.02 22:33
	小さいウィンドウを追加

	[0] 2005.08.16 19:40
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// 背景の輝度
#define  BRIGHTNESS    -12

// 移動速度
#define  SPEED          12

// ボタン押下後のウェイト時間
#define  WAIT            8

// ウィンドウが消えるまでの時間
#define  WAITE_FRAME    (60 * 2)

// ウィンドウ内文字位置
static const COORD  C_CHAR = { 8, 8 };

// ウィンドウ 1 の位置
static const RECT  R_WIN1 = { 4, 29, 252, 68 };

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 構造体
//=============================================================================
// メモリ
typedef struct  tagMEMWIN {
	CELL     cellWin;          // ウィンドウセル
	CELL     cellChar;         // 文字セル
	CELL     button[2];        // ボタンセル
	FNTCANV  canv;             // フォントキャンバス
	TASK     task;             // タスク
	u16      countWait;        // ウェイト用カウンタ
	s8       count;            // カウンタ
	s8       input;            // 入力
	u8       type;             // ウィンドウタイプ
	u8       wait;             // ウェイトカウンタ
	bool     dark;             // 暗くするか？
}  MEMWIN;

//=============================================================================
// 変数
//=============================================================================
static MEMWIN*  MemWin;        // メモリ

//=============================================================================
// データ
//=============================================================================
// ウィンドウセルインデックス
static const u8  CELL_WINDOW[] =
{
	CELL_B_WINDOW, CELL_B_WINDOW, CELL_B_KB_WINDOW, CELL_B_KB_WINDOW,
	CELL_B_WINDOW2, CELL_B_WINDOW1, 
};
// ウィンドウ位置
static const COORD  C_WIN[]  =
{
	{  11,  39 }, {  11,  39 }, {  4,  76 }, {  4,  76 }, {  4,  84 },
	{  11,  39 }
};
// ボタン数
static const u8  BUTTON_NUM[] = { 2, 1, 2, 1, 2, 0, };
// ボタンセルインデックス
static const u8  CELL_BUTTON[][2] =
{
	{ CELL_B_WBUTTON_NO, CELL_B_WBUTTON_YES },
	{ CELL_B_WBUTTON_YESOK },
	{ CELL_B_BUTTON_NO, CELL_B_BUTTON_YES },
	{ CELL_B_BUTTON_YESOK },
	{ CELL_B_BUTTON_NO, CELL_B_BUTTON_YES },
};
// ボタン位置
static const COORD  C_BUTTON[][2] = {
	{ { 16, 132 }, { 132, 132 } },
	{ { 16, 132 }, { 132, 132 } },
	{ {  9, 167 }, { 131, 167 } },
	{ {  9, 167 }, { 131, 167 } },
	{ {  9, 167 }, { 131, 167 } },
};
// ボタン位置テーブル
static const u8  POS_TBL[][2] =
{
	{ 0, 1, },
	{ 1, },
	{ 0, 1, },
	{ 1, },
	{ 0, 1, },
};
// ボタンサイズ
static const SIZE   S_BUTTON[] ={
	{ 108, 16 },
	{ 108, 16 },
	{ 120, 16 },
	{ 120, 16 },
	{ 120, 16 },
};

// ボタンキー入力 (A / B)
static const s8  IPT_KEY[][2] =
{
	{ WIN_YES , WIN_NO, },
	{ WIN_YES1, WIN_NONE },
	{ WIN_YES , WIN_NO, },
	{ WIN_YES1, WIN_NONE },
	{ WIN_YES , WIN_NO, },
};

// ウィンドウサイズ
static const SIZE   S_WIN[] =
{
	{ 234, 114 }, { 234, 114 }, { 248, 112 }, { 248, 112 }, { 100, 112 },
	{ 234, 114 },
};
// 文字エリアサイズ
static const SIZE   S_CHAR[] =
{
	{ 216,  80 }, { 216,  80 }, { 230,  79 }, { 230,  79 }, { 230,  72 },
	{ 218,  92 },
};

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// V ブランクタスク
static void  taskV(TASK task, void* work);
// 移動タスク
static void  taskMove(TASK task, void* work);
// メインタスク
static void  taskMain(TASK task, void* work);
// メインタスク (WIN_TYPE_NORMAL)
static void  taskMain1(TASK task, void* work);
// 表示
static void  disp(int y);
// セル表示
static void  dispCell(CELL cell, int y);
// ボタン押下表示
static void  pushButton(int idx);
// 終了タスク
static void  taskEnd (TASK task, void* work);
static void  taskEnd1(TASK task, void* work);
static void  taskEnd2(TASK task, void* work);
static void  taskEnd3(TASK task, void* work);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : ウィンドウ初期化
// 引数 : msg   - 表示メッセージ
//        type  - ウィンドウタイプ
//        dark  - 暗くするか？
//        n     - 文字位置
//        num   - 数字
// 返値 :
//*****************************************************************************
void  DWCi_WINlInitEx(int msg, int type, bool dark, int n, int num)
{
	const bool  EFF[] = { true, true, false, false, true, true, };

	const wchar_t*  ms = DWCi_MSGlGetEx(MsgCmn, msg, n, num);
	int             obj;
	int             i;

	// メモリ確保
	MemWin = DWCi_HEAPlAllocEx(sizeof(MEMWIN), 4);

	MemWin->type  = (u8)type;
	MemWin->input = WIN_NOT_INIT;
	MemWin->dark  = dark;

	// フェード処理
	G2_SetBlendBrightness(GX_PLANE_EVERY, 0);

	// ウィンドウセル
	MemWin->cellWin = DWCi_CEINlSetExCell(LCD_BOTTOM, CELL_WINDOW[type]
	                                    , false);
	DWCi_CELLlSetPosition(MemWin->cellWin, -1, SCR_W, 0);
	DWCi_CELLlSetPriority(MemWin->cellWin, -1, 0);

	// ボタン
	for (i = 0; i < BUTTON_NUM[type]; ++ i) {
		MemWin->button[i] = DWCi_CEINlSetExCell(LCD_BOTTOM
			                                  , CELL_BUTTON[type][i], false);
		DWCi_CELLlSetPosition(MemWin->button[i], -1, SCR_W, 0);
		DWCi_CELLlSetPriority(MemWin->button[i], -1, 0);
	}

	// キャンバス
	MemWin->canv     = DWCi_FNTlForm (LCD_BOTTOM, 32, 12, true, &obj);
	MemWin->cellChar = DWCi_CELLlForm(LCD_BOTTOM, obj, false);
	DWCi_FNTlDrawRect(MemWin->canv, 0, 0, S_CHAR[type].x, S_CHAR[type].y
			        , FNT_BLACK, DWCi_CMNlFontFlag(), ms);
	DWCi_FNTlDisp(MemWin->canv, SCR_W, 0, MemWin->cellChar, 0);

	// ウィンドウ設定
	DWCi_GXlSetWndPlane(LCD_BOTTOM, WINDOW_0, GX_PLANE_EVERY, false);
	DWCi_GXlSetWndPlane(LCD_BOTTOM, WINDOW_1, GX_PLANE_EVERY
		              , EFF[MemWin->type]);
	DWCi_GXlSetWndPlane(LCD_BOTTOM, WINDOW_OUT, GX_PLANE_EVERY, true);
	DWCi_GXlSetWndPosition(LCD_BOTTOM, WINDOW_1, &R_WIN1);
	disp(SCR_H);
	GX_SetVisibleWnd(GX_WNDMASK_W0 | GX_WNDMASK_W1);

	// タスク生成
	if (dark) {
		MemWin->task = DWCi_TSKlForm(TSK_VBLANK, taskV, NULL, 120);
		return;
	}
	MemWin->task = DWCi_TSKlForm(TSK_VBLANK, taskMove, NULL, 120);
}

//*****************************************************************************
// 機能 : ウィンドウ終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_WINlEnd()
{
	// タスク終了
	DWCi_TSKlDelete(TSK_MAIN, MemWin->task);
	// タスク生成
	MemWin->task = DWCi_TSKlForm(TSK_VBLANK, taskEnd, NULL, 120);
}

//*****************************************************************************
// 機能 : ウィンドウボタン入力を取得
// 引数 :
// 返値 : int  - ウィンドウボタン入力インデックス
//*****************************************************************************
int  DWCi_WINlGet()
{
	return  MemWin->input;
}

//*****************************************************************************
// 機能 : ウィンドウが初期化されているか？
// 引数 :
// 返値 : bool  - true : されている / false : されていない
//*****************************************************************************
bool  DWCi_WINlIsInit()
{
	return  (bool)(MemWin ?  true : false);
}

//-----------------------------------------------------------------------------
// 機能 : V ブランクタスク
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskV(TASK task, void* work)
{
	#pragma  unused(work)

	G2_ChangeBlendBrightness(-- MemWin->count);
	if (MemWin->count > BRIGHTNESS)  return;

	DWCi_TSKlChangeFunc(task, taskMove);
}

//-----------------------------------------------------------------------------
// 機能 : 移動タスク
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskMove(TASK task, void* work)
{
	#pragma  unused(work)

	int  x, y;

	DWCi_CELLlGetPosition(MemWin->cellWin, 0, &x, &y);
	y -= SPEED;
	if (y > C_WIN[MemWin->type].y) {
		disp(y);
		return;
	}
	disp(C_WIN[MemWin->type].y);

	// タスク生成
	if (MemWin->type == WIN_TYPE_NORMAL) {
		MemWin->task = DWCi_TSKlForm(TSK_MAIN, taskMain1, NULL, 120);
	}
	else {
		MemWin->task = DWCi_TSKlForm(TSK_MAIN, taskMain, NULL, 120);
	}
	DWCi_TSKlDelete(TSK_VBLANK, task);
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
	int   i;

	// タッチパネル
	for (i = 0; i < BUTTON_NUM[MemWin->type]; ++ i) {
		DWCi_Coord2Rect(&C_BUTTON[MemWin->type][POS_TBL[MemWin->type][i]]
		              , &S_BUTTON[MemWin->type], &r);
		if (! DWCi_TPlCheckTrigger(&r))  continue;
		MemWin->input = (s8)i;
		break;
	}

	// キー
	if (DWCi_IPTlCheckTrigger(PAD_BUTTON_A)) {
		MemWin->input = IPT_KEY[MemWin->type][0];
	}
	if (DWCi_IPTlCheckTrigger(PAD_BUTTON_B)) {
		MemWin->input = IPT_KEY[MemWin->type][1];
	}

	for (i = 0; i < BUTTON_NUM[MemWin->type]; ++ i) {
		if (MemWin->input != i)  continue;
		pushButton(i);
		return;
	}

	MemWin->input = (s8)WIN_NONE;
}

//=============================================================================
// 機能 : メインタスク (WIN_TYPE_NORMAL)
// 引数 : task  -
//        work  -
// 返値 :
//=============================================================================
static void  taskMain1(TASK task, void* work)
{
	#pragma  unused(work)

	MemWin->input = (s8)WIN_NONE;
	if ((++ MemWin->countWait) < WAITE_FRAME)  return;

	// タスク終了
	DWCi_TSKlDelete(TSK_MAIN, task);
	// タスク生成
	MemWin->task = DWCi_TSKlForm(TSK_VBLANK, taskEnd, NULL, 120);
}

//-----------------------------------------------------------------------------
// 機能 : 表示
// 引数 : y  - Y 座標
// 返値 :
//-----------------------------------------------------------------------------
static void  disp(int y)
{
	RECT  r;
	int   y0, y1;
	int   i;

	DWCi_CELLlSetPosition(MemWin->cellWin , -1, C_WIN[MemWin->type].x, y);
	DWCi_CELLlSetPosition(MemWin->cellChar, -1
		                , (C_WIN[MemWin->type].x + C_CHAR.x), (y + C_CHAR.y));
	dispCell(MemWin->cellWin , y);
	dispCell(MemWin->cellChar, y);
	for (i = 0; i < BUTTON_NUM[MemWin->type]; ++ i) {
		y0 = y + C_BUTTON[MemWin->type][POS_TBL[MemWin->type][i]].y
		       - C_WIN[MemWin->type].y;
		DWCi_CELLlSetPosition(MemWin->button[i], -1
			, C_BUTTON[MemWin->type][POS_TBL[MemWin->type][i]].x, y0);
		dispCell(MemWin->button[i], y);
	}

	// ウィンドウ
	y0 = y & 0xFF;
	if (y0 >= SCR_H)  y0 = y1 = 0;
	else              y1 = y0 + S_WIN[MemWin->type].y;
	if (y1 >  SCR_H)  y1 = SCR_H;
	DWCi_InputRect(C_WIN[MemWin->type].x, y0
		         , (C_WIN[MemWin->type].x + S_WIN[MemWin->type].x), y1, &r);
	DWCi_GXlSetWndPosition(LCD_BOTTOM, WINDOW_0, &r);
}
//-----------------------------------------------------------------------------
// 機能 : セル表示
// 引数 : cell  - セル
//        y     - Y 座標
// 返値 :
//-----------------------------------------------------------------------------
static void  dispCell(CELL cell, int y)
{
	GXOamEffect  eff;
	int          num = DWCi_CELLlGetObjNum(cell);
	int          x, cy;
	int          i;

	for (i = 0; i < num; ++ i) {
		DWCi_CELLlGetPosition(cell, i, &x, &cy);
		if ((cy >= y) && (cy < SCR_H))  eff = GX_OAM_EFFECT_NONE;
		else                            eff = GX_OAM_EFFECT_NODISPLAY;
		DWCi_CELLlSetEffect(cell, i, eff, 0);
	}
}

//-----------------------------------------------------------------------------
// 機能 : ボタン押下表示
// 引数 : idx  - ボタンインデックス
// 返値 :
//-----------------------------------------------------------------------------
static void  pushButton(int idx)
{
	DWCi_CEINlSet(LCD_BOTTOM, (CELL_BUTTON[MemWin->type][idx] + 1)
		        , DWCi_CELLlGetObj(MemWin->button[idx], 0));
	DWCi_CELLlSetPosition(MemWin->button[idx], -1
		, C_BUTTON[MemWin->type][POS_TBL[MemWin->type][idx]].x
		, C_BUTTON[MemWin->type][POS_TBL[MemWin->type][idx]].y);
	DWCi_CELLlSetPriority(MemWin->button[idx], -1, 0);
}

//=============================================================================
// 機能 : 終了タスク
// 引数 : task  -
//        work  -
// 返値 :
//=============================================================================
static void  taskEnd(TASK task, void* work)
{
	#pragma  unused(work)

	if ((++ MemWin->wait) < WAIT)  return;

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

	int  x, y;

	DWCi_CELLlGetPosition(MemWin->cellWin, 0, &x, &y);
	disp(y += SPEED);
	if (y < SCR_H)  return;

	if (MemWin->dark)  DWCi_TSKlChangeFunc(task, taskEnd2);
	else               DWCi_TSKlChangeFunc(task, taskEnd3);
}

//-----------------------------------------------------------------------------
// 機能 : 終了タスク 2
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskEnd2(TASK task, void* work)
{
	#pragma  unused(work)

	G2_ChangeBlendBrightness(++ MemWin->count);
	if (MemWin->count < 0)  return;
	DWCi_TSKlChangeFunc(task, taskEnd3);
}
//-----------------------------------------------------------------------------
// 機能 : 終了タスク 3
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskEnd3(TASK task, void* work)
{
	#pragma  unused(work)

	int  i;

	GX_SetVisibleWnd(GX_WNDMASK_NONE);

	// セル消去
	DWCi_CELLlDelete(MemWin->cellWin);
	DWCi_CELLlDelete(MemWin->cellChar);
	for (i = 0; i < BUTTON_NUM[MemWin->type]; ++ i) {
		if (! MemWin->button[i])  continue;
		DWCi_CELLlDelete(MemWin->button[i]);
	}
	// キャンバス消去
	DWCi_FNTlDelete(MemWin->canv);

	// タスク終了
	DWCi_TSKlDelete(TSK_VBLANK, task);
	// メモリ解放
	DWCi_HEAPlFree(MemWin);
}
