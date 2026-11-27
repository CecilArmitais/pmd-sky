/*****************************************************************************/
/*                                                                           */
/*  10キーボード                                                             */
/*      keyboard10.c                                                         */
/*          ver. 1.4                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[4] 2005.09.12 17:07
	タッチ色のバグを修正

	[3] 2005.09.07 11:46
	タッチオンも返すよう変更

	[2] 2005.09.05 19:17
	位置修正

	[1] 2005.09.03 18:45
	変更タッチオフしないよう変更

	[0] 2005.08.23 16:55
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// キーボード移動スピード
#define  SPEED              12
// キーリピート初期間隔
#define  REPEAT_FIRST       40
// キーリピート間隔
#define  REPEAT_INTERVAL     7

//=============================================================================
// 定義
//=============================================================================
// キー数
#define  KEY_NUM        10
// 特殊キー数
#define  SKEY_NUM        2
// ボタン数
#define  BTN_NUM         2
// キーボードライン数
#define  KEY_LINE_NUM    5
// キャンバス数
#define  CANV_NUM        4

// キー
enum {
	IX_7,              // 7
	IX_8,              // 8
	IX_9,              // 9
	IX_4,              // 4
	IX_5,              // 5
	IX_6,              // 6
	IX_1,              // 1
	IX_2,              // 2
	IX_3,              // 3
	IX_0,              // 0
	IX_L,              // ←
	IX_R,              // →
	IX_CANCEL,         // キャンセル
	IX_OK,             // 入力完了
};

//=============================================================================
// データ
//=============================================================================
// キー座標
static const COORD  C_KEY[] =
{
	{  82,  76 }, { 114,  76 }, { 146,  76 }, {  82,  99 }, { 114,  99 },
	{ 146,  99 }, {  82, 122 }, { 114, 122 }, { 146, 122 }, {  82, 145 },
};
// 特殊キー座標
static const COORD  C_SKEY[] = { { 114, 145 }, { 146, 145 } };
// ボタン座標
static const COORD  C_BTN [] = { {   4, 170 }, { 132, 170 } };
// キーの X 座標差
#define  DIF_KEY    32

// キーサイズ
static const SIZE  S_KEY  = {  28, 20 };
// 特殊キーサイズ
static const SIZE  S_SKEY = {  28, 20 };
// ボタンサイズ
static const SIZE  S_BTN  = { 120, 18 };

// 特殊キーセル番号
static const u8  CN_SKEY[] = { CELL_B_KB_10L, CELL_B_KB_10R };
// ボタンセル番号
static const u8  CN_BTN[]  = { CELL_B_KB_CANCEL, CELL_B_KB_OK };

// キーボード文字
static const wchar_t  KEY_CHR[] = L"7894561230  ";
// キーボード出力
static const char     KEY_OUT [] = "7894561230";
static const char     SKEY_OUT[] = "\x10\x11";
static const char     BTN_OUT [] = "\x12\x13";

// キャンバスサイズ
static const SIZE  S_CANV = { 12, 4 };

// キーカラー
static const u8  CL_KEY[] = { 2, 3 };
// ボタンカラー
static const u8  CL_BTN[] = { 4, 5 };

// フォーカス座標
static const COORD  C_FOCUS[] =
{
	{  80,  74 }, { 112,  74 }, { 144,  74 }, 
	{  80,  97 }, { 112,  97 }, { 144,  97 }, 
	{  80, 120 }, { 112, 120 }, { 144, 120 }, 
	{  80, 143 }, { 112, 143 }, { 144, 143 }, 
	{   2, 168 }, { 130, 168 },
};

//=============================================================================
// 構造体
//=============================================================================
// メモリ
typedef struct  tagMEMKB10 {
	FNTCANV  canv    [CANV_NUM];       // フォントキャンバス
	OBJ      key     [KEY_NUM];        // キー背景 OBJ
	OBJ      skey    [SKEY_NUM];       // 特殊キー OBJ
	CELL     button  [BTN_NUM];        // ボタンセル
	CELL     cellCanv[CANV_NUM];       // フォントキャンバス用セル
	CELL     cellFocus;                // フォーカスセル
	TASK     task;                     // タスクハンドラ
	char     input;                    // 入力された文字
	s8       push;                     // 押された位置
	s8       touchLast;                // 前回のタッチ
	s8       focus;                    // フォーカス位置
	s8       focusLast;                // フォーカス前回位置
	u8       repeat;                   // リピートカウンタ
	bool     eraseFlag;                // 消去フラグ
	bool     inputFlag;                // 入力フラグ
	bool     shiftFlag;                // 移動フラグ
	bool     sound;                    // サウンドフラグ
}  MEMKB10;

//=============================================================================
// 変数
//=============================================================================
static MEMKB10*  MemKb10;              // メモリ

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// スタートタスク
static void  taskStart0(TASK task, void* work);
static void  taskStart1(TASK task, void* work);
static void  taskStart2(TASK task, void* work);
static void  taskStart3(TASK task, void* work);
static void  taskStart4(TASK task, void* work);
// メインタスク
static void  taskMain(TASK task, void* work);
// タッチパネルトリガ処理
static void  touchTriger();
// タッチパネル離れ処理
static void  touchRelease();
// タッチパネル処理
static void  touch();
// 背景色交換処理
static void  exchangeBack(int idx);
// キー処理
static void  key();
// キーボード表示
static void  disp(int line, int y);
// 背景色変更
static void  changeColor(int idx, bool push);
// フォーカス表示
static void  dispFocus();
// フォーカス移動
static void  moveFocus(int dir);
// 終了タスク
static void  taskEnd0(TASK task, void* work);
static void  taskEnd1(TASK task, void* work);
static void  taskEnd2(TASK task, void* work);
static void  taskEnd3(TASK task, void* work);
static void  taskEnd4(TASK task, void* work);
static void  taskEnd5(TASK task, void* work);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : ソフトキーボード10初期化
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_KB10lInit()
{
	AREA      a = { 0, 1, S_KEY.x, S_KEY.y };
	int       num;
	int       ix;
	int       i, j;
	wchar_t   buf[2];

	// メモリ確保
	MemKb10 = DWCi_HEAPlAllocEx(sizeof(MEMKB10), 4);
	// 変数初期化
	MemKb10->input     = KB10_NOT_INIT;
	MemKb10->focus     = IX_7;
	MemKb10->eraseFlag = true;
	MemKb10->inputFlag = true;
	MemKb10->shiftFlag = true;

	// OBJ 初期化
	for (i = 0; i < KEY_NUM; ++ i) {
		MemKb10->key[i] = DWCi_CEINlSetExObj(LCD_BOTTOM, CELL_B_KB_10);
		DWCi_OBJlSetEffect  (MemKb10->key[i], GX_OAM_EFFECT_NODISPLAY, 0);
		DWCi_OBJlSetPriority(MemKb10->key[i], 3);
	}
	for (i = 0; i < SKEY_NUM; ++ i) {
		MemKb10->skey[i] = DWCi_CEINlSetExObj(LCD_BOTTOM, CN_SKEY[i]);
		DWCi_OBJlSetEffect  (MemKb10->skey[i], GX_OAM_EFFECT_NODISPLAY, 0);
		DWCi_OBJlSetPriority(MemKb10->skey[i], 3);
	}
	for (i = 0; i < BTN_NUM; ++ i) {
		MemKb10->button[i] = DWCi_CEINlSetExCell(LCD_BOTTOM, CN_BTN[i], true);
		DWCi_CELLlSetEffect(MemKb10->button[i], -1
			              , GX_OAM_EFFECT_NODISPLAY, 0);
		DWCi_CELLlSetPriority(MemKb10->button[i], -1, 3);
	}

	// キャンバス初期化
	buf[1] = L'\0';
	for (i = 0; i < CANV_NUM; ++ i) {
		MemKb10->canv[i] = DWCi_FNTlForm(LCD_BOTTOM, S_CANV.x, S_CANV.y
			                           , false, &num);
		ix  = i * 3;
		for (j = 0, a.l = 0; j < 3; ++ j, ++ ix, a.l += DIF_KEY) {
			buf[0] = KEY_CHR[ix];
			DWCi_FNTlDrawRectA(MemKb10->canv[i], &a, FNT_BLACK
				             , FNT_FLAG_MIDDLE, buf);
		}
		MemKb10->cellCanv[i] = DWCi_CELLlForm(LCD_BOTTOM, num, false);
	}

	// フォーカス初期化
	MemKb10->cellFocus = DWCi_CEINlSetExCell(LCD_BOTTOM, CELL_B_KB_CSR_10
		                                   , true);
	DWCi_CELLlSetEffect  (MemKb10->cellFocus, -1, GX_OAM_EFFECT_NODISPLAY, 0);
	DWCi_CELLlSetPriority(MemKb10->cellFocus, -1, 2);

	// タスク生成
	MemKb10->task = DWCi_TSKlForm(TSK_MAIN, taskStart0, NULL, 120);
	disp(0, SCR_H);
}

//*****************************************************************************
// 機能 : ソフトキーボード10終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_KB10lEnd()
{
	// フォーカス消去
	DWCi_CELLlDelete(MemKb10->cellFocus);

	DWCi_TSKlChangeFunc(MemKb10->task, taskEnd0);
}

//*****************************************************************************
// 機能 : ソフトキーボード10入力を取得
// 引数 :
// 返値 : int  - 入力文字
//*****************************************************************************
int  DWCi_KB10lGet()
{
	return  MemKb10->input;
}

//*****************************************************************************
// 機能 : 消去フラグ
// 引数 : enable  - true : 許可 / false : 不許可
// 返値 :
//*****************************************************************************
void  DWCi_KB10lSetErase(bool enable)
{
	MemKb10->eraseFlag = enable;
}

//*****************************************************************************
// 機能 : 入力フラグ
// 引数 : enable  - true : 許可 / false : 不許可
// 返値 :
//*****************************************************************************
void  DWCi_KB10lSetInput(bool enable)
{
	MemKb10->inputFlag = enable;
}

//*****************************************************************************
// 機能 : 移動フラグ
// 引数 : enable  - true : 許可 / false : 不許可
// 返値 :
//*****************************************************************************
void  DWCi_KB10lSetShift(bool enable)
{
	MemKb10->shiftFlag = enable;
}

//*****************************************************************************
// 機能 : キーボード10が初期化されているか？
// 引数 :
// 返値 : bool  - true : されている / false : されていない
//*****************************************************************************
bool  DWCi_KB10lIsInit()
{
	return  (bool)(MemKb10 ?  true : false);
}

//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// 機能 : スタートタスク
// 引数 : _idx  - インデックス
//        _n    - 次のインデックス
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
#define  TASK_START(_idx, _n)                                                 \
	static void  taskStart##_idx(TASK task, void* work)                       \
	{                                                                         \
		int  x, y;                                                            \
                                                                              \
		(void)work;                                                           \
		DWCi_OBJlGetPosition(MemKb10->key[_idx * 3], &x, &y);                 \
		if ((y -= SPEED) > C_KEY[_idx * 3].y) {                               \
			disp(_idx, y);                                                    \
			return;                                                           \
		}                                                                     \
		disp(_idx, C_KEY[_idx * 3].y);                                        \
		disp((_idx + 1), SCR_H);                                              \
		DWCi_TSKlChangeFunc(task, taskStart##_n);                             \
	}

TASK_START(0, 1)
TASK_START(1, 2)
TASK_START(2, 3)
TASK_START(3, 4)

//-----------------------------------------------------------------------------
// 機能 : スタートタスク 4
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskStart4(TASK task, void* work)
{
	#pragma  unused(work)

	int  x, y;

	DWCi_CELLlGetPosition(MemKb10->button[0], 0, &x, &y);
	if ((y -= SPEED) > C_BTN[0].y) {
		disp(4, y);
		return;
	}
	disp(4, C_BTN[0].y);
	dispFocus();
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

	// タッチパネルトリガ処理
	touchTriger();
	// タッチパネル離れ処理
	touchRelease();
	// タッチパネル処理
	touch();
	// キー処理
	key();
}
//-----------------------------------------------------------------------------
// 機能 : タッチパネルトリガ処理
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  touchTriger()
{
	RECT  r;
	int   i;

	if (! DWCi_TPlCheckTrigger(&DWCi_R_SCR))  return;
	MemKb10->push  = -1;

	// キー
	for (i = 0; i < KEY_NUM; ++ i) {
		DWCi_Coord2Rect(&C_KEY[i], &S_KEY, &r);
		if (! DWCi_TPlCheckTrigger(&r))  continue;
		if (! MemKb10->inputFlag) {
			DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			return;
		}
		DWCi_SNDlPlay(NCS_SE_KEYINPUT);
		MemKb10->push = (s8)i;
		return;
	}
	// 特殊キー
	for (i = 0; i < SKEY_NUM; ++ i) {
		DWCi_Coord2Rect(&C_SKEY[i], &S_SKEY, &r);
		if (! DWCi_TPlCheckTrigger(&r))  continue;
		if (   ((i == 0) && (! MemKb10->eraseFlag))
			|| ((i == 1) && (! MemKb10->shiftFlag)))
		{
			DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			return;
		}
		DWCi_SNDlPlay(NCS_SE_KEYINPUT);
		MemKb10->push = (s8)(i + KEY_NUM);
		return;
	}
	// ボタン
	for (i = 0; i < BTN_NUM; ++ i) {
		DWCi_Coord2Rect(&C_BTN[i], &S_BTN, &r);
		if (! DWCi_TPlCheckTrigger(&r))  continue;
		DWCi_SNDlPlay(NCS_SE_KEYINPUT);
		MemKb10->push = (s8)(i + KEY_NUM + SKEY_NUM);
		return;
	}
}
//-----------------------------------------------------------------------------
// 機能 : タッチパネル離れ処理
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  touchRelease()
{
	RECT  r;
	int   i;

	MemKb10->input = KB10_NONE;
	if (! DWCi_TPlCheckRelease(&DWCi_R_SCR))  return;

	// キー
	for (i = 0; i < KEY_NUM; ++ i) {
		DWCi_Coord2Rect(&C_KEY[i], &S_KEY, &r);
		if (! DWCi_TPlCheckRelease(&r))  continue;
		if (MemKb10->push != i)  return;
		MemKb10->input = KEY_OUT[i];
		MemKb10->focus = (s8)i;
		dispFocus();
		return;
	}
	// 特殊キー
	for (i = 0; i < SKEY_NUM; ++ i) {
		DWCi_Coord2Rect(&C_SKEY[i], &S_SKEY, &r);
		if (! DWCi_TPlCheckRelease(&r))  continue;
		if (MemKb10->push != (i + KEY_NUM))  return;
		MemKb10->input = SKEY_OUT[i];
		MemKb10->focus = (s8)(i + KEY_NUM);
		dispFocus();
		return;
	}
	// ボタン
	for (i = 0; i < BTN_NUM; ++ i) {
		DWCi_Coord2Rect(&C_BTN[i], &S_BTN, &r);
		if (! DWCi_TPlCheckRelease(&r))  continue;
		if (MemKb10->push != (i + KEY_NUM + SKEY_NUM))  return;
		MemKb10->input = BTN_OUT[i];
		MemKb10->focus = (s8)(i + KEY_NUM + SKEY_NUM);
		dispFocus();
		return;
	}
}

//-----------------------------------------------------------------------------
// 機能 : タッチパネル処理
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  touch()
{
	RECT  r;
	int   i;

	if (! DWCi_TPlCheck(&DWCi_R_SCR))  goto  _none;

	// キー
	for (i = 0; i < KEY_NUM; ++ i) {
		DWCi_Coord2Rect(&C_KEY[i], &S_KEY, &r);
		if (! DWCi_TPlCheck(&r))  continue;
		if (MemKb10->push != i)  goto  _none;
		exchangeBack(i);
		goto  _end;
	}
	// 特殊キー
	for (i = 0; i < SKEY_NUM; ++ i) {
		DWCi_Coord2Rect(&C_SKEY[i], &S_SKEY, &r);
		if (! DWCi_TPlCheck(&r))  continue;
		if (MemKb10->push != (i + KEY_NUM))  goto  _none;
		exchangeBack(i + KEY_NUM);
		if (i != 0)  goto  _end;
		if ((++ MemKb10->repeat) < REPEAT_FIRST)  return;
		if (! MemKb10->eraseFlag) {
			DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			MemKb10->push = -1;
			return;
		}
		MemKb10->input   = KB10_L;
		MemKb10->repeat -= REPEAT_INTERVAL;
		return;
	}
	// ボタン
	for (i = 0; i < BTN_NUM; ++ i) {
		DWCi_Coord2Rect(&C_BTN[i], &S_BTN, &r);
		if (! DWCi_TPlCheck(&r))  continue;
		if (MemKb10->push != (i + KEY_NUM + SKEY_NUM))  goto  _none;
		exchangeBack(i + KEY_NUM + SKEY_NUM);
		goto  _end;
	}

_none :
	exchangeBack(-1);
_end :
	MemKb10->repeat = 0;
}
//-----------------------------------------------------------------------------
// 機能 : 背景色交換処理
// 引数 : idx  - キーのインデックス
// 返値 :
//-----------------------------------------------------------------------------
static void  exchangeBack(int idx)
{
	if (idx == MemKb10->touchLast)  return;
	changeColor(idx               , true);
	changeColor(MemKb10->touchLast, false);
	MemKb10->touchLast = (s8)idx;
}

//-----------------------------------------------------------------------------
// 機能 : キー処理
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  key()
{
	int  ix;

	if (DWCi_IPTlCheckRepeat(PAD_KEY_LEFT))   moveFocus(LEFT);
	if (DWCi_IPTlCheckRepeat(PAD_KEY_UP))     moveFocus(TOP);
	if (DWCi_IPTlCheckRepeat(PAD_KEY_RIGHT))  moveFocus(RIGHT);
	if (DWCi_IPTlCheckRepeat(PAD_KEY_DOWN))   moveFocus(BOTTOM);

	if (DWCi_IPTlCheckTrigger(PAD_BUTTON_A)) {
		ix = MemKb10->focus;
		if (ix < KEY_NUM) {
			if (MemKb10->inputFlag)  MemKb10->input = KEY_OUT[ix];
			else                     DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			return;
		}
		ix -= KEY_NUM;
		if (ix < SKEY_NUM) {
			if (   ((ix == 0) && (! MemKb10->eraseFlag))
				|| ((ix == 1) && (! MemKb10->shiftFlag)))
			{
				DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			}
			else {
				MemKb10->input = SKEY_OUT[ix];
			}
			return;
		}
		ix -= SKEY_NUM;
		MemKb10->input = BTN_OUT[ix];
	}
	if (DWCi_IPTlCheckRepeat(PAD_BUTTON_B)) {
		if (! MemKb10->eraseFlag) {
			if (! MemKb10->sound) {
				DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
				MemKb10->sound = true;
			}
			return;
		}
		MemKb10->input = KB10_L;
	}
	else if (DWCi_IPTlCheckRelease(PAD_BUTTON_B)) {
		MemKb10->sound = false;
	}
}

//-----------------------------------------------------------------------------
// 機能 : キーボード表示
// 引数 : line  - ライン
//        y     - Y 座標
// 返値 :
//-----------------------------------------------------------------------------
static void  disp(int line, int y)
{
	const u8  N_KEY [] = { 3, 3, 3, 1, 0 };
	const u8  N_SKEY[] = { 0, 0, 0, 2, 0 };
	const u8  N_BTN [] = { 0, 0, 0, 0, 2 };

	int  ix;
	int  i;

	// キー背景表示
	ix = line * 3;
	for (i = 0; i < N_KEY[line]; ++ i, ++ ix) {
		DWCi_OBJlSetEffect  (MemKb10->key[ix], GX_OAM_EFFECT_NONE, 0);
		DWCi_OBJlSetPosition(MemKb10->key[ix], C_KEY[ix].x, y);
	}
	// キー表示
	if (line < 4) {
		DWCi_FNTlDisp(MemKb10->canv[line], C_KEY[line * 3].x, y
			        , MemKb10->cellCanv[line], 2);
	}
	// 特殊キー表示
	for (i = 0; i < N_SKEY[line]; ++ i) {
		DWCi_OBJlSetEffect  (MemKb10->skey[i], GX_OAM_EFFECT_NONE, 0);
		DWCi_OBJlSetPosition(MemKb10->skey[i], C_SKEY[i].x, y);
	}
	// ボタン表示
	for (i = 0; i < N_BTN[line]; ++ i) {
		DWCi_CELLlSetEffect  (MemKb10->button[i], -1, GX_OAM_EFFECT_NONE, 0);
		DWCi_CELLlSetPosition(MemKb10->button[i], -1, C_BTN[i].x, y);
	}
}

//-----------------------------------------------------------------------------
// 機能 : 背景色変更
// 引数 : idx   - キーのインデックス
//        push  - 押されているか？
// 返値 :
//-----------------------------------------------------------------------------
static void  changeColor(int idx, bool push)
{
	if (idx < 0)  return;
	if (idx < KEY_NUM) {
		DWCi_OBJlSetPalette(MemKb10->key[idx], GX_OAM_MODE_NORMAL
			              , CL_KEY[push]);
		return;
	}
	idx -= KEY_NUM;
	if (idx < SKEY_NUM) {
		DWCi_OBJlSetPalette(MemKb10->skey[idx], GX_OAM_MODE_NORMAL
			              , CL_KEY[push]);
		return;
	}
	idx -= SKEY_NUM;
	DWCi_CELLlSetPalette(MemKb10->button[idx], -1, GX_OAM_MODE_NORMAL
		               , CL_BTN[push]);
}

//-----------------------------------------------------------------------------
// 機能 : フォーカス表示
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  dispFocus()
{
	int  type;

	if (MemKb10->focus <= IX_R)  type = CELL_B_KB_CSR_10;
	else                         type = CELL_B_KB_CSR_BTN;

	DWCi_CEINlSetCell(LCD_BOTTOM, type, MemKb10->cellFocus);
	DWCi_CELLlSetPriority(MemKb10->cellFocus, -1, 2);
	DWCi_CELLlSetPosition(MemKb10->cellFocus, -1
			            , C_FOCUS[MemKb10->focus].x
						, C_FOCUS[MemKb10->focus].y);
}

//-----------------------------------------------------------------------------
// 機能 : フォーカス移動
// 引数 : dir  - 移動方向
// 返値 :
//-----------------------------------------------------------------------------
static const s8  MOVE_TBL[][4] =
{
	// L,  T,  R,  B
	{  2, 12,  1,  3 },        // 7
	{  0, 13,  2,  4 },        // 8
	{  1, 13,  0,  5 },        // 9
	{  5,  0,  4,  6 },        // 4
	{  3,  1,  5,  7 },        // 5
	{  4,  2,  3,  8 },        // 6
	{  8,  3,  7,  9 },        // 1
	{  6,  4,  8, 10 },        // 2
	{  7,  5,  6, 11 },        // 3
	{ 11,  6, 10, 12 },        // 0
	{  9,  7, 11, 13 },        // ←
	{ 10,  8,  9, 13 },        // →
	{ 13,  9, 13,  0 },        // キャンセル
	{ 12, -1, 12, -2 },        // 入力完了
};

static void  moveFocus(int dir)
{
	s8  focus = MemKb10->focus;
	
	MemKb10->focus = MOVE_TBL[focus][dir];
	if (   (MemKb10->focus == 13)
		&& ((dir == TOP) || (dir == BOTTOM))) {
		MemKb10->focusLast = focus;
	}
	else if (MemKb10->focus == -1) {
		if ((MemKb10->focusLast == 1) || (MemKb10->focusLast == 10)) {
			MemKb10->focus = 10;
		}
		else {
			MemKb10->focus = 11;
		}
	}
	else if (MemKb10->focus == -2) {
		if ((MemKb10->focusLast == 1) || (MemKb10->focusLast == 10)) {
			MemKb10->focus = 1;
		}
		else {
			MemKb10->focus = 2;
		}
	}
	dispFocus();
	DWCi_SNDlPlay(NCS_SE_MENU_CURSOR);
}

//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// 機能 : 終了タスク
// 引数 : _idx  - インデックス
//        _n    - 次のインデックス
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
#define  TASK_END(_idx, _n)                                                   \
	static void  taskEnd##_idx(TASK task, void* work)                         \
	{                                                                         \
		OBJ  obj;                                                             \
		int  l = 4 - _idx;                                                    \
		int  x, y;                                                            \
                                                                              \
		(void)work;                                                           \
		if (! _idx)  obj = DWCi_CELLlGetObj(MemKb10->button[0], 0);           \
		else         obj = MemKb10->key[l * 3];                               \
		DWCi_OBJlGetPosition(obj, &x, &y);                                    \
		disp(l, (y += SPEED));                                                \
		if (y < SCR_H)  return;                                               \
		DWCi_TSKlChangeFunc(task, taskEnd##_n);                               \
	}

TASK_END(0, 1)
TASK_END(1, 2)
TASK_END(2, 3)
TASK_END(3, 4)
TASK_END(4, 5)

//-----------------------------------------------------------------------------
// 機能 : 終了タスク 5
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskEnd5(TASK task, void* work)
{
	#pragma  unused(work)

	int  i;

	// タスク終了
	DWCi_TSKlDelete(TSK_MAIN, task);
	// キャンバス消去
	for (i = 0; i < CANV_NUM; ++ i) {
		DWCi_CELLlDelete(MemKb10->cellCanv[i]);
		DWCi_FNTlDelete (MemKb10->canv    [i]);
	}
	// ボタン消去
	for (i = 0; i < BTN_NUM; ++ i) {
		DWCi_CELLlDelete(MemKb10->button[i]);
	}
	// 特殊キー消去
	for (i = 0; i < SKEY_NUM; ++ i) {
		DWCi_OBJlDelete(MemKb10->skey[i]);
	}
	// キー背景消去
	for (i = 0; i < KEY_NUM; ++ i) {
		DWCi_OBJlDelete(MemKb10->key[i]);
	}
	// メモリ解放
	DWCi_HEAPlFree(MemKb10);
}
