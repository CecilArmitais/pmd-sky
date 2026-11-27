/*****************************************************************************/
/*                                                                           */
/*  入力                                                                     */
/*      input.c                                                              */
/*          ver. 1.3                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[3] 2005.09.12 19:55
	オートサンプリング時の方法を修正

	[2] 2005.09.09 10:59
	オートサンプリング時のバグを修正

	[1] 2005.09.03 21:40
	キーリピート間隔を変更

	[0] 2005.06.07 14:54
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  <nitro.h>
#include  <stdbool.h>
#include  "define.h"
#include  "foundation.h"
#include  "heap.h"
#include  "input.h"

//=============================================================================
// 定数
//=============================================================================
#define  REPEAT_FIRST       40         // キーリピート初期間隔
#define  REPEAT_INTERVAL     7         // キーリピート間隔
#define  TOUCH_VCOUNT        0         // オートサンプリングベース V カウント値
#define  TOUCH_FREQUENCE     4         // 1 フレームのサンプリング回数
#define  TOUCH_BUF_NUM      (TOUCH_FREQUENCE + 1)

//=============================================================================
// 定義
//=============================================================================
#define  KEY_NUM    14                 // キーの数

//=============================================================================
// 構造体
//=============================================================================
// タッチパネル入力
typedef struct  tagTOUCH {
	u8  input   : 1;   // 入力
	u8  trigger : 1;   // トリガー入力
	u8  repeat  : 1;   // リピート入力
	u8  release : 1;   // キー離れ
}  TOUCH;

// メモリ
typedef struct  tagMEMINPUT {
	TPData  samplingBuf[TOUCH_BUF_NUM];// オートサンプリング値格納バッファ
	COORD   cTouch;                    // タッチパネル座標
	COORD   cTouchLast;                // 前回のタッチパネル座標
	u16     input;                     // 入力
	u16     trigger;                   // トリガー入力
	u16     repeat;                    // リピート入力
	u16     release;                   // キー離れ
	TOUCH   touch;                     // タッチパネル入力
}  MEMINPUT;
//=============================================================================
// 変数
//=============================================================================
static MEMINPUT*  MemInput;            // メモリ

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// キー読み込み
static void  readKey();
// タッチパネル読み込み
static void  readTouch();

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 入力初期化
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_IPTlInit()
{
	TPCalibrateParam  cp;
	u32               rs;

	// メモリ確保
	MemInput = DWCi_HEAPlAllocEx(sizeof(MEMINPUT), 4);

	// キャリブレーションパラメータ設定
	if (! TP_GetUserInfo(&cp))  OS_Panic("error : TP_GetUserInfo\n");
	TP_SetCalibrateParam(&cp);

	// オートサンプリング開始
	rs = TP_RequestAutoSamplingStart(TOUCH_VCOUNT, TOUCH_FREQUENCE
		                           , MemInput->samplingBuf, TOUCH_BUF_NUM);
	if (rs)  OS_Panic("error : TP_RequestAutoSamplingStart\n");

	DWCi_IPTlRead();
}

//*****************************************************************************
// 機能 : 入力終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_IPTlEnd()
{
	// タッチパネルオートサンプリングの停止
	while (TP_RequestAutoSamplingStop())  ;
	DWCi_HEAPlFree(MemInput);
}

//*****************************************************************************
// 機能 : 入力読み込み
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_IPTlRead()
{
	// キー読み込み
	readKey();
	// タッチパネル読み込み
	readTouch();
}
//-----------------------------------------------------------------------------
// 機能 : キー読み込み
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  readKey()
{
	static u8  count[KEY_NUM];         // キーリピート用カウンタ

	u16*  input = (u16*)&MemInput->input;
	int   i;
	u16   key   = PAD_Read();
	u16   bit;

	MemInput->trigger = (u16)(key    & (key ^ *input));
	MemInput->release = (u16)(*input & (key ^ *input));
	MemInput->input   = key;
	MemInput->repeat  = MemInput->trigger;

	for (i = 0; i < KEY_NUM; ++ i) {
		if (! (key & (bit = (u16)(PAD_BUTTON_A << i)))) {
			count[i] = 0;
			continue;
		}
		++ count[i];
		if (count[i] == REPEAT_FIRST) {
			MemInput->repeat |= bit;
			continue;
		}
		if (count[i] == (REPEAT_FIRST + REPEAT_INTERVAL)) {
			MemInput->repeat |= bit;
			count[i] = REPEAT_FIRST;
		}
	}
}
//-----------------------------------------------------------------------------
// 機能 : タッチパネル読み込み
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  readTouch()
{
	static u8  count;          // リピート用カウンタ

    TPData  p;
	int     idx;
	int     lastIdx;
	int     i;
	bool    last  = (bool)MemInput->touch.input;
	bool    touch = false;

	lastIdx              = TP_GetLatestIndexInAuto();
	MemInput->cTouchLast = MemInput->cTouch;

	for (i = 0, idx = lastIdx;
		 i < TOUCH_FREQUENCE;
		 ++ i, idx = RING_PREV(idx, TOUCH_BUF_NUM))
	{
		if (MemInput->samplingBuf[idx].touch != TP_TOUCH_ON)  continue;
		if (MemInput->samplingBuf[idx].validity != TP_VALIDITY_VALID) {
			continue;
		}
		touch = true;
		TP_GetCalibratedPoint(&p, &MemInput->samplingBuf[idx]);
		DWCi_InputCoord(p.x, p.y, &MemInput->cTouch);
		break;
	}

	MemInput->touch.trigger = touch & (touch ^ last);
	MemInput->touch.release = last  & (touch ^ last);
	MemInput->touch.input   = touch;
	MemInput->touch.repeat  = MemInput->touch.trigger;

	if (! touch) {
		count = 0;
		return;
	}
	++ count;
	if (count == REPEAT_FIRST) {
		MemInput->touch.repeat = true;
	}
	else if (count == (REPEAT_FIRST + REPEAT_INTERVAL)) {
		MemInput->touch.repeat = true;
		count = REPEAT_FIRST;
	}
}

//*****************************************************************************
// 機能 : 入力チェック
// 引数 : input  - キー
// 返値 : bool   - true : 入力あり / false : なし
//*****************************************************************************
#define  CHECK_KEY(name, type)                                                \
	bool  name(u16 input)                                                     \
	{                                                                         \
		if (PAD_DetectFold())  return  false;                                 \
		if ((type & input) == input)  return  true;                           \
		return  false;                                                        \
	}                                                                         \

CHECK_KEY(DWCi_IPTlCheck       , MemInput->input)
CHECK_KEY(DWCi_IPTlCheckTrigger, MemInput->trigger)
CHECK_KEY(DWCi_IPTlCheckRepeat , MemInput->repeat)
CHECK_KEY(DWCi_IPTlCheckRelease, MemInput->release)

//*****************************************************************************
// 機能 : タッチパネル入力チェック
// 引数 : const RECT*  r  - 判定領域
// 返値 : bool  - true : 入力あり / false : なし
//*****************************************************************************
#define  CHECK_TOUCH(name, type)                                              \
	bool  name(const RECT* r)                                                 \
	{                                                                         \
		if (PAD_DetectFold())  return  false;                                 \
		if (! type         )  return  false;                                  \
		if (r->l > MemInput->cTouch.x)  return  false;                        \
		if (r->r < MemInput->cTouch.x)  return  false;                        \
		if (r->t > MemInput->cTouch.y)  return  false;                        \
		if (r->b < MemInput->cTouch.y)  return  false;                        \
		return  true;                                                         \
	}

CHECK_TOUCH(DWCi_TPlCheck       , MemInput->touch.input)
CHECK_TOUCH(DWCi_TPlCheckTrigger, MemInput->touch.trigger)
CHECK_TOUCH(DWCi_TPlCheckRepeat , MemInput->touch.repeat)
CHECK_TOUCH(DWCi_TPlCheckRelease, MemInput->touch.release)

//*****************************************************************************
// 機能 : タッチパネル入力チェック (領域指定)
// 引数 : const AREA*  a  - 判定領域
// 返値 : bool  - true : 入力あり / false : なし
//*****************************************************************************
#define  CHECK_TOUCH_A(name, func)                                            \
	bool  name(const AREA* a)                                                 \
	{                                                                         \
		if (PAD_DetectFold())  return  false;                                 \
		RECT  r = { a->l, a->t, (u16)(a->l + a->w), (u16)(a->t + a->h) };     \
                                                                              \
		return  func(&r);                                                     \
	}

CHECK_TOUCH_A(DWCi_TPlCheckA       , DWCi_TPlCheck)
CHECK_TOUCH_A(DWCi_TPlCheckATrigger, DWCi_TPlCheckTrigger)
CHECK_TOUCH_A(DWCi_TPlCheckARepeat , DWCi_TPlCheckRepeat)
CHECK_TOUCH_A(DWCi_TPlCheckARelease, DWCi_TPlCheckRelease)

//*****************************************************************************
// 機能 : タッチパネル入力座標取得
// 引数 : COORD*  c  - 座標格納バッファ
// 返値 : bool  - true : 押されている / false : 押されていない
//*****************************************************************************
bool  DWCi_TPlGet(COORD* c)
{
	if (PAD_DetectFold())  return  false;
	if (! MemInput->touch.input) {
		*c = MemInput->cTouchLast;
		return  false;
	}
	*c = MemInput->cTouch;
	return  true;
}

//*****************************************************************************
// 機能 : 蓋の開閉を監視
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_IPTlCheckFold()
{
	static bool  fold = false;

	// 蓋が閉じてるとき
	if (fold) {
		if (PAD_DetectFold())  return;
		if (PM_SetLCDPower(PM_LCD_POWER_ON))  fold = false;
	}
	// 蓋が開いているとき
	else {
		if (! PAD_DetectFold())  return;
		if (PM_SetLCDPower(PM_LCD_POWER_OFF))  fold = true;
	}
}
