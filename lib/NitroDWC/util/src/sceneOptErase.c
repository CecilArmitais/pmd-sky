/*****************************************************************************/
/*                                                                           */
/*  オプション-設定情報消去シーン                                            */
/*      sceneOptErase.c                                                      */
/*          ver. 1.3                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[3] 2005.09.10 11:38
	フェード処理を変更

	[2] 2005.09.06 18:53
	ファイル名変更

	[1] 2005.09.05 10:58
	ボタン処理を変更

	[0] 2005.08.22 20:42
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 変数
//=============================================================================
static u8  Choose;                     // 選択

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// グラフィック初期化
static void  initGraphics();
// 初期化
static void  procInit ();
static void  procInit1();
static void  procInit2();
// シーン処理
static void  procScene();
// 入力処理
static void  input();
// 画面描画
static void  draw();
// ボタン入力処理
static void  button();
// シーン終了処理
static void  endScene ();
static void  endScene1();
static void  endScene2();
// 確認シーン
static void  procConfirm ();
static void  procConfirm1();

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : オプション-設定情報消去シーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneOptErase()
{
	// 変数初期化
	Choose = 0;
	// グラフィック初期化
	initGraphics();
	// 見出し読み込み
	DWCi_HLlLoad(HL_ERASE);
	// コメント表示
	DWCi_COMMENTlDisp(MSG_SET_088);
	// メッセージ描画
	DWCi_CMNlMsgDraw(MSG_OPT_006);

	DWCi_ChangeScene(procInit);
}
//-----------------------------------------------------------------------------
// 機能 : グラフィック初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initGraphics()
{
	DWCi_CMNlLoadResource("char/yb5Multi.nsc.l" , GX_LoadBG2Scr);

	G2S_SetBG0Priority(3);
	G2S_SetBG1Priority(3);
	G2_SetBG0Priority (3);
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
	DWCi_EFFlFade(EFF_FADE_WHITE_IN, LCD_TOP, GX_PLANEMASK_BG0
		        , CMN_FADE_FRAME);
	DWCi_EFFlFade(EFF_FADE_WHITE_IN, LCD_BOTTOM
		        , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ
				, CMN_FADE_FRAME);
	DWCi_GXlVisible(LCD_TOP   , (GX_PLANEMASK_BG0));
	DWCi_GXlVisible(LCD_BOTTOM
		          , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ);

	DWCi_ChangeScene(procInit1);
}
//-----------------------------------------------------------------------------
// 機能 : 初期化 1
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procInit1()
{
	if (DWCi_EFFlCheck(LCD_TOP) || DWCi_EFFlCheck(LCD_BOTTOM))  return;

	// ボタン初期化
	DWCi_CMNlButton(BTN_KIND_YESNO);

	DWCi_ChangeScene(procInit2);
}
//-----------------------------------------------------------------------------
// 機能 : 初期化 2
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procInit2()
{
	if (DWCi_BTNlGet() == BTN_NOT_INIT)  return;
	DWCi_BTNlEnable();

	DWCi_ChangeScene(procScene);
}

//=============================================================================
// 機能 : シーン処理
// 引数 :
// 返値 :
//=============================================================================
static void  procScene()
{
	input();
	draw();
	button();
}
//=============================================================================
// 機能 : 入力処理
// 引数 :
// 返値 :
//=============================================================================
static void  input()
{
	// キー
	if (DWCi_IPTlCheckTrigger(PAD_BUTTON_A)) {
		DWCi_BTNlSet(BTN_YES);
	}
	if (DWCi_IPTlCheckTrigger(PAD_BUTTON_B)) {
		DWCi_BTNlSet(BTN_NO);
	}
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
// 機能 : ボタン入力処理
// 引数 :
// 返値 :
//=============================================================================
static void  button()
{
	switch (DWCi_BTNlGet()) {
		default :
			return;
		// いいえ
		case  BTN_NO :
			DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
			DWCi_ChangeScene(endScene);
			break;
		// はい
		case  BTN_YES :
			DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
			DWCi_WINlInit(MSG_OPT_007, WIN_TYPE_YESNO, true);
			DWCi_BTNlDisable();
			DWCi_ChangeScene(procConfirm);
			break;
	}
}

//=============================================================================
// 機能 : シーン終了処理
// 引数 :
// 返値 :
//=============================================================================
static void  endScene()
{
	DWCi_BTNlDisable();
	DWCi_EFFlWait(CMN_WAIT_FRAME);
	DWCi_ChangeScene(endScene1);
}
//-----------------------------------------------------------------------------
// 機能 : シーン終了処理 1
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  endScene1()
{
	if (DWCi_EFFlCheck(LCD_TOP))  return;

	// ボタン終了
	DWCi_BTNlEnd();
	// フェードアウト
	if (! Choose) {
		DWCi_EFFlFade(EFF_FADE_WHITE_OUT, LCD_TOP, GX_PLANEMASK_BG0
			        , CMN_FADE_FRAME);
	}
	DWCi_EFFlFade(EFF_FADE_WHITE_OUT, LCD_BOTTOM
		        , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ
				, CMN_FADE_FRAME);

	DWCi_ChangeScene(endScene2);
}
//-----------------------------------------------------------------------------
// 機能 : シーン終了処理 2
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  endScene2()
{
	if (DWCi_EFFlCheck(LCD_BOTTOM))  return;
	if ((! Choose) && DWCi_EFFlCheck(LCD_TOP))  return;
	if (! DWCi_BTNlIsEnd())  return;

	// メッセージ描画消去
	DWCi_CMNlMsgDelete();

	if (! Choose) {
		// コメント消去
		DWCi_COMMENTlDelete();
		DWCi_GXlInvisible(LCD_TOP, (GX_PLANEMASK_BG0));
	}

	DWCi_GXlInvisible(LCD_BOTTOM
		            , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ);

	if (! Choose) {
		DWCi_SetParam(NULL, PRM_BTN_START);
		DWCi_ChangeScene(DWCi_SceneOptMenu);
		return;
	}

	DWCi_SetParam(NULL, PRM_BTN_START);
	DWCi_ChangeScene(DWCi_SceneOptErase1);
}

//-----------------------------------------------------------------------------
// 機能 : 確認シーン
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procConfirm()
{
	switch (DWCi_WINlGet()) {
		case  WIN_YES :
			DWCi_SNDlPlay(NCS_SE_MENU_CH_DECIDE);
			Choose = 1;
			break;
		case  WIN_NO : 
			DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
			break;
		default : 
			return;
	}

	DWCi_WINlEnd();
	DWCi_ChangeScene(procConfirm1);
}
//-----------------------------------------------------------------------------
// 機能 : 確認シーン 1
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procConfirm1()
{
	if (DWCi_WINlIsInit())  return;
	DWCi_ChangeScene(endScene);
}
