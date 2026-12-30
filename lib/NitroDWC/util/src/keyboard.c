/*****************************************************************************/
/*                                                                           */
/*  ソフトキーボード                                                         */
/*      keyboard.c                                                           */
/*          ver. 1.5                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[6] 2005.09.20 10:57
	キー入力で Shift が解除できないバグを修正

	[4] 2005.09.12 16:58
	Shift の処理を変更

	[3] 2005.09.07 13:45
	タッチオンも返すよう変更

	[2] 2005.09.06 11:26
	スペースキーの色が変わらないバグを修正

	[1] 2005.09.03 20:00
	変更タッチオフしないよう変更

	[0] 2005.08.24 02:47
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
// キーの数
#define  KEY_NUM        47
// 特殊キーの数
#define  SKEY_NUM        4
// ボタン数
#define  BTN_NUM         2
// キーボードライン数
#define  LINE_NUM        5
// キーボードページ数
#define  PAGE_NUM        3
// キャンバス数
#define  CANV_NUM        4

// キー
enum {
	IX_1,              // 1
	IX_2,              // 2
	IX_3,              // 3
	IX_4,              // 4
	IX_5,              // 5
	IX_6,              // 6
	IX_7,              // 7
	IX_8,              // 8
	IX_9,              // 9
	IX_0,              // 0
	IX_MINUS,          // -
	IX_EQUAL,          // =
	IX_Q,              // q
	IX_W,              // w
	IX_E,              // e
	IX_R,              // r
	IX_T,              // t
	IX_Y,              // y
	IX_U,              // u
	IX_I,              // i
	IX_O,              // o
	IX_P,              // p
	IX_L_BRACKET,      // [
	IX_R_BRACKET,      // ]
	IX_A,              // a
	IX_S,              // s
	IX_D,              // d
	IX_F,              // f
	IX_G,              // g
	IX_H,              // h
	IX_J,              // j
	IX_K,              // k
	IX_L,              // l
	IX_SEMICOLOMN,     // ;
	IX_APOSTROPHE,     // '
	IX_ACCENT,         // `
	IX_Z,              // z
	IX_X,              // x
	IX_C,              // c
	IX_V,              // v
	IX_B,              // b
	IX_N,              // n
	IX_M,              // m
	IX_COMMA,          // ,
	IX_PERIOD,         // .
	IX_BACKSLASH,      // /
	IX_SLASH,          // \_
	IX_CAPS,           // CAPS
	IX_SHIFT,          // SHIFT
	IX_SPACE,          // SPACE
	IX_LEFT,           // ←
	IX_CANCEL,         // キャンセル
	IX_OK,             // 入力完了
};

// ページ
enum {
	PAGE_NORMAL,       // 通常
	PAGE_SHIFT,        // SHIFT
	PAGE_CAPS,         // CAPS
};

//=============================================================================
// データ
//=============================================================================
// キーボート座標
static const COORD  C_KEY[] =
{
	{   4,  81 }, {  22,  81 }, {  40,  81 }, {  58,  81 }, {  76,  81 },
	{  94,  81 }, { 112,  81 }, { 130,  81 }, { 148,  81 }, { 166,  81 },
	{ 184,  81 }, { 202,  81 },
	{  32, 103 }, {  50, 103 }, {  68, 103 }, {  86, 103 }, { 104, 103 },
	{ 122, 103 }, { 140, 103 }, { 158, 103 }, { 176, 103 }, { 194, 103 },
	{ 212, 103 }, { 230, 103 },
	{  37, 125 }, {  55, 125 }, {  73, 125 }, {  91, 125 }, { 109, 125 },
	{ 127, 125 }, { 145, 125 }, { 163, 125 }, { 181, 125 }, { 199, 125 },
	{ 217, 125 }, { 235, 125 },
	{  45, 147 }, {  63, 147 }, {  81, 147 }, {  99, 147 }, { 117, 147 },
	{ 135, 147 }, { 153, 147 }, { 171, 147 }, { 189, 147 }, { 207, 147 },
	{ 225, 147 },
};
// 特殊キー座標
static const COORD  C_SKEY[] = 
{
	{ 4, 103 }, { 4, 125 }, { 4, 147 }, { 220, 81 }, 
};
// ボタン座標
static const COORD  C_BTN[] = { { 4, 170 }, { 132, 170 } };
// キーの X 座標差
#define  DIF_KEY    18

// キーサイズ
static const SIZE  S_KEY  = {  17, 18 };
// 特殊キーサイズ
static const SIZE  S_SKEY[] =
{
	{ 27, 18 }, { 32, 18 }, { 40, 18 }, { 32, 18 },
};
// ボタンサイズ
static const SIZE  S_BTN  = { 120, 18 };

// 特殊キーセル番号
static const u8  CN_SKEY[] =
{
	CELL_B_KB_CAPS, CELL_B_KB_SHIFT, CELL_B_KB_SPACE, CELL_B_KB_L
};
// ボタンセル番号
static const u8  CN_BTN[]  = { CELL_B_KB_CANCEL, CELL_B_KB_OK };

// キーボード文字
static const wchar_t*  KEY_CHR[] =
{
	L"1234567890-="
	L"qwertyuiop[]"
	L"asdfghjkl;'`"
	L"zxcvbnm,./\\ ",

	L"!@#$%^&*()_+"
	L"QWERTYUIOP{}"
	L"ASDFGHJKL:\"~"
	L"ZXCVBNM<>?| ",

	L"1234567890-="
	L"QWERTYUIOP[]"
	L"ASDFGHJKL;'`"
	L"ZXCVBNM,./\\ ",
};
// キーボード出力
static const char*  KEY_OUT[] =
{
	"1234567890-=qwertyuiop[]asdfghjkl;'`zxcvbnm,./\\",
	"!@#$%^&*()_+QWERTYUIOP{}ASDFGHJKL:\"~ZXCVBNM<>?|",
	"1234567890-=QWERTYUIOP[]ASDFGHJKL;'`ZXCVBNM,./\\",
};
static const char  SKEY_OUT[] = "\xFF\xFF \x80";
static const char  BTN_OUT [] = "\x82\x83";

// キャンバスサイズ
static const SIZE  S_CANV = { 28, 2 };

// キーカラー
static const u8  CL_KEY[] = { 2, 3 };
// ボタンカラー
static const u8  CL_BTN[] = { 4, 5 };

// フォーカス座標
static const COORD  C_FOCUS[] =
{
	{   2,  79 }, {  20,  79 }, {  38,  79 }, {  56,  79 }, {  74,  79 },
	{  92,  79 }, { 110,  79 }, { 128,  79 }, { 146,  79 }, { 164,  79 },
	{ 182,  79 }, { 200,  79 },
	{  30, 101 }, {  48, 101 }, {  66, 101 }, {  84, 101 }, { 102, 101 },
	{ 120, 101 }, { 138, 101 }, { 156, 101 }, { 174, 101 }, { 192, 101 },
	{ 210, 101 }, { 228, 101 },
	{  35, 123 }, {  53, 123 }, {  71, 123 }, {  89, 123 }, { 107, 123 },
	{ 125, 123 }, { 143, 123 }, { 161, 123 }, { 179, 123 }, { 197, 123 },
	{ 215, 123 }, { 233, 123 },
	{  43, 145 }, {  61, 145 }, {  79, 145 }, {  97, 145 }, { 115, 145 },
	{ 133, 145 }, { 151, 145 }, { 169, 145 }, { 187, 145 }, { 205, 145 },
	{ 223, 145 },
	{   2, 101 }, {   2, 123 }, {   2, 145 }, { 218,  79 }, 
	{   2, 168 }, { 130, 168 },
};

//=============================================================================
// 構造体
//=============================================================================
// メモリ
typedef struct  tagMEMKB {
	FNTCANV  canv    [PAGE_NUM][CANV_NUM];
	                                   // フォントキャンバス
	OBJ      key     [KEY_NUM];        // キー背景 OBJ
	OBJ      skey    [SKEY_NUM];       // 特殊キー OBJ
	CELL     button  [BTN_NUM];        // ボタンセル
	CELL     cellCanv[CANV_NUM];       // フォントキャンバス用セル
	CELL     cellFocus;                // フォーカスセル
	TASK     task;                     // タスクハンドラ
	char     input;                    // 入力された文字
	u8       page;                     // 表示中のページ
	s8       push;                     // 押された位置
	s8       touchLast;                // 前回のタッチ
	s8       focusLast;                // フォーカス前回位置
	s8       focus;                    // フォーカス位置
	u8       repeat;                   // リピートカウンタ
	bool     eraseFlag;                // 消去フラグ
	bool     inputFlag;                // 入力フラグ
	bool     sound;                    // サウンドフラグ
}  MEMKB;

//=============================================================================
// 変数
//=============================================================================
static MEMKB*  MemKb;                  // メモリ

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
// CAPS 押下処理
static void  pushCaps();
// SHIFT 押下処理
static void  pushShift();
// タッチパネル処理
static void  touch();
// 背景色交換処理
static void  exchangeBack(int idx);
// キー処理
static void  key();
// キーボード表示
static void  disp(int page, int line, int y);
// ページ変更
static void  changePage(int page);
// 背景色変更
static void  changeColor(int idx, bool push);
// フォーカス表示
static void  dispFocus();
// フォーカス移動
static void  moveFocus(int dir);
// ライン毎のキー数を取得
static int  getKeyNumEveryLine(int page, int line);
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
// 機能 : ソフトキーボード初期化
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_KBlInit()
{
	AREA      a = { 0, 0, S_KEY.x, S_KEY.y };
	int       num;
	int       ix;
	int       i, j, k;
	wchar_t   buf[2];

	// メモリ確保
	MemKb = DWCi_HEAPlAllocEx(sizeof(MEMKB), 4);
	// 変数初期化
	MemKb->input     = KB_NOT_INIT;
	MemKb->focus     = IX_1;
	MemKb->eraseFlag = true;
	MemKb->inputFlag = true;

	// OBJ 初期化
	for (i = 0; i < KEY_NUM; ++ i) {
		MemKb->key[i] = DWCi_CEINlSetExObj(LCD_BOTTOM, CELL_B_KB_KEY);
		DWCi_OBJlSetEffect  (MemKb->key[i], GX_OAM_EFFECT_NODISPLAY, 0);
		DWCi_OBJlSetPriority(MemKb->key[i], 3);
	}
	for (i = 0; i < SKEY_NUM; ++ i) {
		MemKb->skey[i] = DWCi_CEINlSetExObj(LCD_BOTTOM, CN_SKEY[i]);
		DWCi_OBJlSetEffect  (MemKb->skey[i], GX_OAM_EFFECT_NODISPLAY, 0);
		DWCi_OBJlSetPriority(MemKb->skey[i], 3);
	}
	for (i = 0; i < BTN_NUM; ++ i) {
		MemKb->button[i] = DWCi_CEINlSetExCell(LCD_BOTTOM, CN_BTN[i], true);
		DWCi_CELLlSetEffect(MemKb->button[i], -1, GX_OAM_EFFECT_NODISPLAY, 0);
		DWCi_CELLlSetPriority(MemKb->button[i], -1, 3);
	}

	// キャンバス初期化
	buf[1] = L'\0';
	for (i = 0; i < PAGE_NUM; ++ i) {
		for (j = 0; j < CANV_NUM; ++ j) {
			MemKb->canv[i][j] = DWCi_FNTlForm(LCD_BOTTOM, S_CANV.x, S_CANV.y
				                            , false, &num);
			ix  = j * 12;
			for (k = 0, a.l = 0; k < 12; ++ k, ++ ix, a.l += DIF_KEY) {
				buf[0] = KEY_CHR[i][ix];
				DWCi_FNTlDrawRectA(MemKb->canv[i][j], &a, FNT_BLACK
								, FNT_FLAG_MIDDLE, buf);
			}
			if (i)  continue;
			MemKb->cellCanv[j] = DWCi_CELLlForm(LCD_BOTTOM, num, true);
		}
	}

	// フォーカス初期化
	MemKb->cellFocus = DWCi_CEINlSetExCell(LCD_BOTTOM, CELL_B_KB_CSR_KEY
		                                   , true);
	DWCi_CELLlSetEffect  (MemKb->cellFocus, -1, GX_OAM_EFFECT_NODISPLAY, 0);
	DWCi_CELLlSetPriority(MemKb->cellFocus, -1, 2);

	// タスク生成
	MemKb->task = DWCi_TSKlForm(TSK_MAIN, taskStart0, NULL, 120);
	disp(MemKb->page, 0, SCR_H);
}

//*****************************************************************************
// 機能 : ソフトキーボード終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_KBlEnd()
{
	// フォーカス消去
	DWCi_CELLlDelete(MemKb->cellFocus);

	DWCi_TSKlChangeFunc(MemKb->task, taskEnd0);
}

//*****************************************************************************
// 機能 : ソフトキーボード入力を取得
// 引数 :
// 返値 : int  - 入力文字
//*****************************************************************************
int  DWCi_KBlGet()
{
	return  MemKb->input;
}

//*****************************************************************************
// 機能 : 消去フラグ
// 引数 : enable  - true : 許可 / false : 不許可
// 返値 :
//*****************************************************************************
void  DWCi_KBlSetErase(bool enable)
{
	MemKb->eraseFlag = enable;
}

//*****************************************************************************
// 機能 : 入力フラグ
// 引数 : enable  - true : 許可 / false : 不許可
// 返値 :
//*****************************************************************************
void  DWCi_KBlSetInput(bool enable)
{
	MemKb->inputFlag = enable;
}

//*****************************************************************************
// 機能 : キーボードが初期化されているか？
// 引数 :
// 返値 : bool  - true : されている / false : されていない
//*****************************************************************************
bool  DWCi_KBlIsInit()
{
	return  (bool)(MemKb ?  true : false);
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
		DWCi_OBJlGetPosition(MemKb->key[_idx * 12], &x, &y);                  \
		if ((y -= SPEED) > C_KEY[_idx * 12].y) {                              \
			disp(MemKb->page, _idx, y);                                       \
			return;                                                           \
		}                                                                     \
		disp(MemKb->page, _idx, C_KEY[_idx * 12].y);                          \
		disp(MemKb->page, (_idx + 1), SCR_H);                                 \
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

	DWCi_CELLlGetPosition(MemKb->button[0], 0, &x, &y);
	if ((y -= SPEED) > C_BTN[0].y) {
		disp(MemKb->page, 4, y);
		return;
	}
	disp(MemKb->page, 4, C_BTN[0].y);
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
static SKEY_TOUCH_SND[] = 
{
	NCS_SE_KEYINPUT_EX, NCS_SE_KEYINPUT_EX, NCS_SE_KEYINPUT, NCS_SE_BACKSPACE
};

static void  touchTriger()
{
	RECT  r;
	int   i;

	if (! DWCi_TPlCheckTrigger(&DWCi_R_SCR))  return;
	MemKb->push  = -1;

	// キー
	for (i = 0; i < KEY_NUM; ++ i) {
		DWCi_Coord2Rect(&C_KEY[i], &S_KEY, &r);
		if (! DWCi_TPlCheckTrigger(&r))  continue;
		if (! MemKb->inputFlag) {
			DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			return;
		}
		DWCi_SNDlPlay(NCS_SE_KEYINPUT);
		MemKb->push = (s8)i;
		return;
	}
	// 特殊キー
	for (i = 0; i < SKEY_NUM; ++ i) {
		DWCi_Coord2Rect(&C_SKEY[i], &S_SKEY[i], &r);
		if (! DWCi_TPlCheckTrigger(&r))  continue;
		if (   ((i == 3) && (! MemKb->eraseFlag))
			|| ((i == 2) && (! MemKb->inputFlag)))
		{
			DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			return;
		}
		DWCi_SNDlPlay(SKEY_TOUCH_SND[i]);
		MemKb->push = (s8)(i + KEY_NUM);
		return;
	}
	// ボタン
	for (i = 0; i < BTN_NUM; ++ i) {
		DWCi_Coord2Rect(&C_BTN[i], &S_BTN, &r);
		if (! DWCi_TPlCheckTrigger(&r))  continue;
		DWCi_SNDlPlay(NCS_SE_KEYINPUT);
		MemKb->push = (s8)(i + KEY_NUM + SKEY_NUM);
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

	MemKb->input = KB_NONE;
	if (! DWCi_TPlCheckRelease(&DWCi_R_SCR))  return;

	// キー
	for (i = 0; i < KEY_NUM; ++ i) {
		DWCi_Coord2Rect(&C_KEY[i], &S_KEY, &r);
		if (! DWCi_TPlCheckRelease(&r))  continue;
		if (MemKb->push != i)  return;
		MemKb->input = KEY_OUT[MemKb->page][i];
		if (MemKb->page == PAGE_SHIFT)  changePage(PAGE_NORMAL);
		MemKb->focus = (s8)i;
		dispFocus();
		return;
	}
	// 特殊キー
	for (i = 2; i < SKEY_NUM; ++ i) {
		DWCi_Coord2Rect(&C_SKEY[i], &S_SKEY[i], &r);
		if (! DWCi_TPlCheckRelease(&r))  continue;
		if (MemKb->push != (i + KEY_NUM))  return;
		MemKb->input = SKEY_OUT[i];
		if (MemKb->page == PAGE_SHIFT)  changePage(PAGE_NORMAL);
		MemKb->focus = (s8)(i + KEY_NUM);
		dispFocus();
		return;
	}
	// ボタン
	for (i = 0; i < BTN_NUM; ++ i) {
		DWCi_Coord2Rect(&C_BTN[i], &S_BTN, &r);
		if (! DWCi_TPlCheckRelease(&r))  continue;
		if (MemKb->push != (i + KEY_NUM + SKEY_NUM))  return;
		MemKb->input = BTN_OUT[i];
		MemKb->focus = (s8)(i + KEY_NUM + SKEY_NUM);
		dispFocus();
		return;
	}

	// ページ切り替え
	DWCi_Coord2Rect(&C_SKEY[0], &S_SKEY[0], &r);
	if (DWCi_TPlCheckRelease(&r)) {
		if (MemKb->push != IX_CAPS)  return;
		pushCaps();
		MemKb->focus = IX_CAPS;
		dispFocus();
		return;
	}
	DWCi_Coord2Rect(&C_SKEY[1], &S_SKEY[1], &r);
	if (DWCi_TPlCheckRelease(&r)) {
		if (MemKb->push != IX_SHIFT)  return;
		pushShift();
		MemKb->focus = IX_SHIFT;
		dispFocus();
	}
}

//-----------------------------------------------------------------------------
// 機能 : CAPS 押下処理
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  pushCaps()
{
	int  p;

	if (MemKb->page == PAGE_CAPS)  p = PAGE_NORMAL;
	else                           p = PAGE_CAPS;
	changePage(p);
	DWCi_SNDlPlay(NCS_SE_KEYINPUT_EX_REL);
}

//-----------------------------------------------------------------------------
// 機能 : SHIFT 押下処理
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  pushShift()
{
	int  p;

	if (MemKb->page == PAGE_SHIFT)  p = PAGE_NORMAL;
	else                            p = PAGE_SHIFT;
	changePage(p);
	DWCi_SNDlPlay(NCS_SE_KEYINPUT_EX_REL);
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
		if (MemKb->push != i)  goto  _none;
		exchangeBack(i);
		goto  _end;
	}
	// 特殊キー
	for (i = 2; i < SKEY_NUM; ++ i) {
		DWCi_Coord2Rect(&C_SKEY[i], &S_SKEY[i], &r);
		if (! DWCi_TPlCheck(&r))  continue;
		if (MemKb->push != (i + KEY_NUM))  goto  _none;
		exchangeBack(i + KEY_NUM);
		if (i != 3)  return;
		if ((++ MemKb->repeat) < REPEAT_FIRST)  return;
		if (! MemKb->eraseFlag) {
			DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			MemKb->push = -1;
			return;
		}
		MemKb->input   = KB_L;
		MemKb->repeat -= REPEAT_INTERVAL;
		return;
	}
	// ボタン
	for (i = 0; i < BTN_NUM; ++ i) {
		DWCi_Coord2Rect(&C_BTN[i], &S_BTN, &r);
		if (! DWCi_TPlCheck(&r))  continue;
		if (MemKb->push != (i + KEY_NUM + SKEY_NUM))  goto  _none;
		exchangeBack(i + KEY_NUM + SKEY_NUM);
		goto  _end;
	}

_none :
	exchangeBack(-1);
_end :
	MemKb->repeat = 0;
}
//-----------------------------------------------------------------------------
// 機能 : 背景色交換処理
// 引数 : idx  - キーのインデックス
// 返値 :
//-----------------------------------------------------------------------------
static void  exchangeBack(int idx)
{
	if (idx == MemKb->touchLast)  return;
	changeColor(idx             , true);
	changeColor(MemKb->touchLast, false);
	MemKb->touchLast = (s8)idx;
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
		ix = MemKb->focus;
		if (ix < KEY_NUM) {
			if (! MemKb->inputFlag) {
				DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
				return;
			}
			MemKb->input = KEY_OUT[MemKb->page][ix];
			if (MemKb->page == PAGE_SHIFT)  changePage(PAGE_NORMAL);
			return;
		}
		ix -= KEY_NUM;
		if (ix < SKEY_NUM) {
			switch (ix) {
				case  0 :
					pushCaps();
					return;
				case  1 :
					pushShift();
					return;
				case  2 :
					if (! MemKb->inputFlag) {
						DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
						return;
					}
					break;
				case  3 :
					if (! MemKb->eraseFlag) {
						DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
						return;
					}
					break;
			}
			if (MemKb->page == PAGE_SHIFT)  changePage(PAGE_NORMAL);
			MemKb->input = SKEY_OUT[ix];
			return;
		}
		ix -= SKEY_NUM;
		MemKb->input = BTN_OUT[ix];
	}
	if (DWCi_IPTlCheckRepeat(PAD_BUTTON_B)) {
		if (! MemKb->eraseFlag) {
			if (! MemKb->sound) {
				DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
				MemKb->sound = true;
			}
			return;
		}
		MemKb->input = KB_L;
	}
	else if (DWCi_IPTlCheckRelease(PAD_BUTTON_B)) {
		MemKb->sound = false;
	}
	if (DWCi_IPTlCheckTrigger(PAD_BUTTON_X)) {
		pushCaps();
	}
	if (DWCi_IPTlCheckTrigger(PAD_BUTTON_Y)) {
		pushShift();
	}
}

//-----------------------------------------------------------------------------
// 機能 : キーボード表示
// 引数 : page  - ページ
//        line  - ライン
//        y     - Y 座標
// 返値 :
//-----------------------------------------------------------------------------
static void  disp(int page, int line, int y)
{
	const u8  N_KEY [] = { 12, 12, 12, 11, 0 };
	const u8  N_SKEY[] = {  1,  1,  1,  1, 0 };
	const u8  N_BTN [] = {  0,  0,  0,  0, 2 };

	int  ix;
	int  i;

	// キー背景表示
	ix = line * 12;
	for (i = 0; i < N_KEY[line]; ++ i, ++ ix) {
		DWCi_OBJlSetEffect  (MemKb->key[ix], GX_OAM_EFFECT_NONE, 0);
		DWCi_OBJlSetPosition(MemKb->key[ix], C_KEY[ix].x, y);
	}
	// キー表示
	if (line < 4) {
		DWCi_FNTlDisp(MemKb->canv[page][line], C_KEY[line * 12].x, y
			        , MemKb->cellCanv[line], 2);
	}
	// 特殊キー表示
	ix = RING_PREV(line, 4);
	for (i = 0; i < N_SKEY[line]; ++ i) {
		DWCi_OBJlSetEffect  (MemKb->skey[ix], GX_OAM_EFFECT_NONE, 0);
		DWCi_OBJlSetPosition(MemKb->skey[ix], C_SKEY[ix].x, y);
	}
	// ボタン表示
	for (i = 0; i < N_BTN[line]; ++ i) {
		DWCi_CELLlSetEffect  (MemKb->button[i], -1, GX_OAM_EFFECT_NONE, 0);
		DWCi_CELLlSetPosition(MemKb->button[i], -1, C_BTN[i].x, y);
	}
}

//-----------------------------------------------------------------------------
// 機能 : ページ変更
// 引数 : page  - ページ
// 返値 :
//-----------------------------------------------------------------------------
static void  changePage(int page)
{
	int   i;
	bool  c = false;
	bool  s = false;;

	MemKb->page = (u8)page;
	for (i = 0; i < CANV_NUM; ++ i)  disp(page, i, C_KEY[i * 12].y);

	if      (page == PAGE_CAPS )  c = true;
	else if (page == PAGE_SHIFT)  s = true;
	changeColor(IX_CAPS , c);
	changeColor(IX_SHIFT, s);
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
		DWCi_OBJlSetPalette(MemKb->key[idx], GX_OAM_MODE_NORMAL
			              , CL_KEY[push]);
		return;
	}
	idx -= KEY_NUM;
	if (idx < SKEY_NUM) {
		DWCi_OBJlSetPalette(MemKb->skey[idx], GX_OAM_MODE_NORMAL
			              , CL_KEY[push]);
		return;
	}
	idx -= SKEY_NUM;
	DWCi_CELLlSetPalette(MemKb->button[idx], -1, GX_OAM_MODE_NORMAL
		               , CL_BTN[push]);
}

//-----------------------------------------------------------------------------
// 機能 : フォーカス表示
// 引数 : idx  - インデックス
// 返値 :
//-----------------------------------------------------------------------------
static void  dispFocus()
{
	int  type;

	switch (MemKb->focus) {
		case  IX_CAPS   :  type = CELL_B_KB_CSR_CAPS ;  break;
		case  IX_SHIFT  :  type = CELL_B_KB_CSR_SHIFT;  break;
		case  IX_SPACE  :  type = CELL_B_KB_CSR_SPACE;  break;
		case  IX_LEFT   :  type = CELL_B_KB_CSR_SHIFT;  break;
		case  IX_CANCEL :
		case  IX_OK     :  type = CELL_B_KB_CSR_BTN  ;  break;
		default         :  type = CELL_B_KB_CSR_KEY  ;  break;
	}
	DWCi_CEINlSetCell(LCD_BOTTOM, type, MemKb->cellFocus);
	DWCi_CELLlSetPriority(MemKb->cellFocus, -1, 2);
	DWCi_CELLlSetPosition(MemKb->cellFocus, -1
			            , C_FOCUS[MemKb->focus].x
						, C_FOCUS[MemKb->focus].y);
}

//-----------------------------------------------------------------------------
// 機能 : フォーカス移動
// 引数 : dir  - 移動方向
// 返値 :
//-----------------------------------------------------------------------------
static const s8  MOVE_TBL[][4] =
{
	// L,  T,  R,  B
	{ 50, 51,  1, 47 },        // 1
	{  0, 51,  2, 12 },        // 2
	{  1, 51,  3, 13 },        // 3
	{  2, 51,  4, 14 },        // 4
	{  3, 51,  5, 15 },        // 5
	{  4, 51,  6, 16 },        // 6
	{  5, 52,  7, 17 },        // 7
	{  6, 52,  8, 18 },        // 8
	{  7, 52,  9, 19 },        // 9
	{  8, 52, 10, 20 },        // 0
	{  9, 52, 11, 21 },        // -
	{ 10, 52, 50, 22 },        // =
	{ 47,  1, 13, 24 },        // q
	{ 12,  2, 14, 25 },        // w
	{ 13,  3, 15, 26 },        // e
	{ 14,  4, 16, 27 },        // r
	{ 15,  5, 17, 28 },        // t
	{ 16,  6, 18, 29 },        // y
	{ 17,  7, 19, 30 },        // u
	{ 18,  8, 20, 31 },        // i
	{ 19,  9, 21, 32 },        // o
	{ 20, 10, 22, 33 },        // p
	{ 21, 11, 23, 34 },        // [
	{ 22, 50, 47, 35 },        // ]
	{ 48, 12, 25, 36 },        // a
	{ 24, 13, 26, 37 },        // s
	{ 25, 14, 27, 38 },        // d
	{ 26, 15, 28, 39 },        // f
	{ 27, 16, 29, 40 },        // g
	{ 28, 17, 30, 41 },        // h
	{ 29, 18, 31, 42 },        // j
	{ 30, 19, 32, 43 },        // k
	{ 31, 20, 33, 44 },        // l
	{ 32, 21, 34, 45 },        // ;
	{ 33, 22, 35, 46 },        // '
	{ 34, 23, 48, 46 },        // `
	{ 49, 24, 37, 51 },        // z
	{ 36, 25, 38, 51 },        // x
	{ 37, 26, 39, 51 },        // c
	{ 38, 27, 40, 51 },        // v
	{ 39, 28, 41, 51 },        // b
	{ 40, 29, 42, 52 },        // n
	{ 41, 30, 43, 52 },        // m
	{ 42, 31, 44, 52 },        // ,
	{ 43, 32, 45, 52 },        // .
	{ 44, 33, 46, 52 },        // /
	{ 45, -1, 49, 52 },        // \_
	{ 23,  0, 12, 48 },        // CAPS
	{ 35, 47, 24, 49 },        // SHIFT
	{ 46, 48, 36, 51 },        // SPACE
	{ 11, 52,  0, 23 },        // ←
	{ 52, -2, 52, -4 },        // キャンセル
	{ 51, -3, 51, -5 },        // 入力完了
};

static void  moveFocus(int dir)
{
	s8  focus = MemKb->focus;
	
	MemKb->focus = MOVE_TBL[focus][dir];

	if ((MemKb->focus == 46) && (dir == BOTTOM)) {
		MemKb->focusLast = focus;
	}
	else if ((MemKb->focus == 51) && ((dir == TOP) || (dir == BOTTOM))) {
		MemKb->focusLast = focus;
	}
	else if ((MemKb->focus == 52) && ((dir == TOP) || (dir == BOTTOM))) {
		if (focus != 46)  MemKb->focusLast = focus;
	}

	else if (MemKb->focus == -1) {
		if ((MemKb->focusLast == 35) || (MemKb->focusLast == 50)) {
			MemKb->focus = 35;
		}
		else {
			MemKb->focus = 34;
		}
	}
	else if (MemKb->focus == -2) {
		switch (MemKb->focusLast) {
			case   0 :
			case  49 :  MemKb->focus = 49;  break;
			case   1 :
			case  36 :  MemKb->focus = 36;  break;
			case   3 :
			case  38 :  MemKb->focus = 38;  break;
			case   4 :
			case  39 :  MemKb->focus = 39;  break;
			case   5 :
			case  40 :  MemKb->focus = 40;  break;
			default  :  MemKb->focus = 37;
		}
	}
	else if (MemKb->focus == -3) {
		switch (MemKb->focusLast) {
			case   6 :
			case  41 :  MemKb->focus = 41;  break;
			case   7 :
			case  42 :  MemKb->focus = 42;  break;
			case   9 :
			case  44 :  MemKb->focus = 44;  break;
			case  10 :
			case  45 :  MemKb->focus = 45;  break;
			case  11 :
			case  34 :
			case  35 :
			case  50 :  MemKb->focus = 46;  break;
			default  :  MemKb->focus = 43;
		}
	}
	else if (MemKb->focus == -4) {
		switch (MemKb->focusLast) {
			case   0 :
			case  49 :  MemKb->focus =  0;  break;
			case   1 :
			case  36 :  MemKb->focus =  1;  break;
			case   3 :
			case  38 :  MemKb->focus =  3;  break;
			case   4 :
			case  39 :  MemKb->focus =  4;  break;
			case   5 :
			case  40 :  MemKb->focus =  5;  break;
			default  :  MemKb->focus =  2;
		}
	}
	else if (MemKb->focus == -5) {
		switch (MemKb->focusLast) {
			case   6 :
			case  41 :  MemKb->focus =  6;  break;
			case   7 :
			case  42 :  MemKb->focus =  7;  break;
			case   9 :
			case  44 :  MemKb->focus =  9;  break;
			case  10 :
			case  45 :  MemKb->focus = 10;  break;
			case  11 :
			case  34 :  MemKb->focus = 11;  break;
			case  35 :
			case  50 :  MemKb->focus = 50;  break;
			default  :  MemKb->focus =  8;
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
		if (! _idx)  obj = DWCi_CELLlGetObj(MemKb->button[0], 0);             \
		else         obj = MemKb->key[l * 12];                                \
		DWCi_OBJlGetPosition(obj, &x, &y);                                    \
		disp(MemKb->page, l, (y += SPEED));                                   \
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

	int  i, j;

	// タスク終了
	DWCi_TSKlDelete(TSK_MAIN, task);
	// キャンバス消去
	for (i = 0; i < PAGE_NUM; ++ i) {
		for (j = 0; j < CANV_NUM; ++ j) {
			DWCi_FNTlDelete(MemKb->canv[i][j]);
			if (i)  continue;
			DWCi_CELLlDelete(MemKb->cellCanv[j]);
		}
	}
	// ボタン消去
	for (i = 0; i < BTN_NUM; ++ i) {
		DWCi_CELLlDelete(MemKb->button[i]);
	}
	// 特殊キー消去
	for (i = 0; i < SKEY_NUM; ++ i) {
		DWCi_OBJlDelete(MemKb->skey[i]);
	}
	// キー背景消去
	for (i = 0; i < KEY_NUM; ++ i) {
		DWCi_OBJlDelete(MemKb->key[i]);
	}
	// メモリ解放
	DWCi_HEAPlFree(MemKb);
}
