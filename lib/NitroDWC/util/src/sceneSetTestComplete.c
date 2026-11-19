/*****************************************************************************/
/*                                                                           */
/*  設定-接続テスト完了シーン                                                */
/*      sceneSetTestComplete.c                                               */
/*          ver. 1.3                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[3] 2005.09.12 20:18
	見出し修正

	[2] 2005.09.10 11:39
	フェード処理を変更

	[1] 2005.09.08 19:12
	エントリフラグに対応

	[0] 2005.08.21 04:33
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// 待ち時間
#define  WAIT_FRAME    (60 * 3)

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 変数
//=============================================================================
static u8  Count;                      // カウンタ

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// グラフィック初期化
static void  initGraphics();
// 初期化
static void  procInit ();
static void  procInit1();
// シーン処理
static void  procScene();
// 画面描画
static void  draw();
// シーン終了処理
static void  endScene ();
static void  endScene1();
// 待ち
static void  wait();

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 設定-接続テスト完了シーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneSetTestCompletet()
{
	// 変数初期化
	Count  = 0;
	// グラフィック初期化
	initGraphics();
	// メッセージ描画
	DWCi_CMNlMsgDraw(MSG_SET_052);

	DWCi_ChangeScene(procInit);
}
//-----------------------------------------------------------------------------
// 機能 : グラフィック初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initGraphics()
{
	DWCi_CMNlLoadResource("char/xb4Multi.nsc.l", GX_LoadBG2Scr);

	G2S_SetBG0Priority(3);
	G2S_SetBG1Priority(3);
	G2_SetBG1Priority (3);
	G2_SetBG2Priority (3);
}

//=============================================================================
// 機能 : 初期化
// 引数 :
// 返値 :
//=============================================================================
static void  procInit()
{
	// フェードイン
	DWCi_EFFlFade(EFF_FADE_WHITE_IN, LCD_BOTTOM
		        , GX_PLANEMASK_BG0  |GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ
				, CMN_FADE_FRAME);
	DWCi_GXlVisible(LCD_BOTTOM
		          , (GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ));

	DWCi_ChangeScene(procInit1);
}
//-----------------------------------------------------------------------------
// 機能 : 初期化 1
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procInit1()
{
	if (DWCi_EFFlCheck(LCD_BOTTOM))  return;

	DWCi_ChangeScene(procScene);
}

//=============================================================================
// 機能 : シーン処理
// 引数 :
// 返値 :
//=============================================================================
static void  procScene()
{
	// 待ち
	wait();

	draw();
}
//=============================================================================
// 機能 : 画面描画
// 引数 :
// 返値 :
//=============================================================================
static void  draw()
{
}
//=============================================================================
// 機能 : シーン終了処理
// 引数 :
// 返値 :
//=============================================================================
static void  endScene()
{
	int  scene;

	DWCi_GetParam2(NULL, &scene);
	// ステップ終了
	if (scene != SSTC_PRM3_AP)  DWCi_STEPlEnd();
	// フェードアウト
	DWCi_EFFlFade(EFF_FADE_WHITE_OUT, LCD_TOP, GX_PLANEMASK_BG0
		        , CMN_FADE_FRAME);
	DWCi_EFFlFade(EFF_FADE_WHITE_OUT, LCD_BOTTOM
		        , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ
				, CMN_FADE_FRAME);

	DWCi_ChangeScene(endScene1);
}
//-----------------------------------------------------------------------------
// 機能 : シーン終了処理 1
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  endScene1()
{
	int  scene;

	if (DWCi_EFFlCheck(LCD_TOP) || DWCi_EFFlCheck(LCD_BOTTOM))  return;
	if (! DWCi_STEPlIsEnd()) return;

	// メッセージ描画消去
	DWCi_CMNlMsgDelete();
	// コメント消去
	DWCi_COMMENTlDelete();

	DWCi_GXlInvisible(LCD_TOP, (GX_PLANEMASK_BG0));
	DWCi_GXlInvisible(LCD_BOTTOM
		            , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ);

	DWCi_SetParam(PRM_STEP_CHANGE, PRM_BTN_START);
	DWCi_GetParam2(NULL, &scene);
	if (scene == SSTC_PRM3_AP) {
		DWCi_SetParam2(0, SSL_CLM_SSID);
		DWCi_ChangeScene(DWCi_SceneSetList);
	}
	else {
		DWCi_ChangeScene(DWCi_SceneMenu);
	}
}

//-----------------------------------------------------------------------------
// 機能 : 待ち
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  wait()
{
	int  scene;

	if ((++ Count) < WAIT_FRAME)  return;

	DWCi_GetParam2(NULL, &scene);

	switch (DWCi_Entry()) {
		case  DWC_UTIL_FLAG0_TOP :
			break;
		case  DWC_UTIL_FLAG0_SETTING :
			if (scene != SSTC_PRM3_AP) {
				DWCi_ChangeScene(DWCi_SceneEnd);
				return;
			}
			break;
	}
	DWCi_ChangeScene(endScene);
}
