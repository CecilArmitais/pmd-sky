/*****************************************************************************/
/*                                                                           */
/*  画面効果                                                                 */
/*      effect.c                                                             */
/*          ver. 1.1                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[1] 2005.09.10 10:39
	フェードの仕様変更

	[0] 2005.08.09 14:28
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  <nitro.h>
#include  <stdbool.h>
#include  "define.h"
#include  "effect.h"
#include  "graphics.h"
#include  "heap.h"
#include  "task.h"

//=============================================================================
// 定数
//=============================================================================

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 構造体
//=============================================================================
// 画面効果パラメータ
typedef struct  tagEFFPRM {
	TASK  task;                // タスクハンドラ
	s16   conut;               // カウンタ
	u16   frame;               // 総フレーム数
	u8    kind;                // 種類
	bool  flag;                // 画面効果フラグ
}  EFFPRM;

// メモリ
typedef struct  tagMEMEFFECT {
	EFFPRM  param[2];          // 画面効果パラメータ
}  MEMEFFECT;

//=============================================================================
// 変数
//=============================================================================
static MEMEFFECT*  MemEffect;  // メモリ

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// フェードタスク
static void  taskFade(TASK task, void* work);
// ウェイトタスク
static void  taskWait(TASK task, void* work);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 画面効果初期化
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_EFFlInit()
{
	MemEffect = DWCi_HEAPlAllocEx(sizeof(MEMEFFECT), 4);

	G2_SetBlendBrightness (GX_PLANE_ALL, 16);
	G2S_SetBlendBrightness(GX_PLANE_ALL, 16);
}

//*****************************************************************************
// 機能 : 画面効果終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_EFFlEnd()
{
	DWCi_HEAPlFree(MemEffect);
}

//*****************************************************************************
// 機能 : 画面効果処理中かどうかの確認
// 引数 : lcd   - 確認する LCD
// 返値 : bool  - true : 処理中 / false : 未処理
//*****************************************************************************
bool  DWCi_EFFlCheck(int lcd)
{
	EFFPRM*  prm;

	if (lcd == LCD_TOP)  prm = &MemEffect->param[0];
	else                 prm = &MemEffect->param[1];

	return  prm->flag;
}

//*****************************************************************************
// 機能 : フェード処理
// 引数 : kind   - フェードの種類
//        lcd    - 処理を行う LCD
//        plane  - 対象平面
//        frame  - フェード処理をする総フレーム数
// 返値 : bool   - true : 成功 / false : 失敗
//*****************************************************************************
bool  DWCi_EFFlFade(int kind, int lcd, int plane, int frame)
{
	const s8  BRIGHT[] = { -16, 0, 16, 0 };

	EFFPRM*  prm;

	if (lcd == LCD_TOP)  prm = &MemEffect->param[0];
	else                 prm = &MemEffect->param[1];

	if (prm->flag)  return  false;

	if (lcd == LCD_TOP)  G2S_SetBlendBrightness(plane, BRIGHT[kind]);
	else                 G2_SetBlendBrightness (plane, BRIGHT[kind]);

	prm->task  = DWCi_TSKlForm(TSK_VBLANK, taskFade, prm, 200);
	prm->conut = 0;
	prm->kind  = (u8)kind;
	prm->frame = (u16)frame;
	prm->flag  = true;

	return  true;
}
//-----------------------------------------------------------------------------
// 機能 : フェードタスク
// 引数 : task  -
//        work  - 画面効果パラメータ
// 返値 :
//-----------------------------------------------------------------------------
static void  taskFade(TASK task, void* work)
{
	const u8  TABLE [] = { 0x11, 0x10, 0x01, 0x00 };
	const s8  BRIGHT[] = { 0, -16, 0, 16 };

	EFFPRM*  prm   = (EFFPRM*)work;
	int      value = FX_DivS32(((++ prm->conut) * 16), prm->frame);

	if (TABLE[prm->kind] & 0x01)  value = 16 - value;
	if (TABLE[prm->kind] & 0x10)  value = - value;

	if (prm == &MemEffect->param[0])  G2S_ChangeBlendBrightness(value);
	else                              G2_ChangeBlendBrightness (value);

	if (prm->conut < prm->frame)  return;

	if (prm == &MemEffect->param[0]) {
		G2S_ChangeBlendBrightness(BRIGHT[prm->kind]);
	}
	else {
		G2_ChangeBlendBrightness (BRIGHT[prm->kind]);
	}

	// 効果終了
	prm->flag = false;
	DWCi_TSKlDelete(TSK_VBLANK, task);
}

//*****************************************************************************
// 機能 : ウェイト処理
// 引数 : frame  - ウェイト処理をするフレーム数
// 返値 : bool   - true : 成功 / false : 失敗
//*****************************************************************************
bool  DWCi_EFFlWait(int frame)
{
	EFFPRM*  prm = &MemEffect->param[0];

	if (prm->flag)  return  false;

	prm->task  = DWCi_TSKlForm(TSK_VBLANK, taskWait, prm, 200);
	prm->conut = 0;
	prm->frame = (u16)frame;
	prm->flag  = true;

	return  true;
}
//-----------------------------------------------------------------------------
// 機能 : ウェイトタスク
// 引数 : task  -
//        work  - 画面効果パラメータ
// 返値 :
//-----------------------------------------------------------------------------
static void  taskWait(TASK task, void* work)
{
	EFFPRM*  prm   = (EFFPRM*)work;

	if ((++ prm->conut) < prm->frame)  return;

	prm->flag = false;
	DWCi_TSKlDelete(TSK_VBLANK, task);
}
