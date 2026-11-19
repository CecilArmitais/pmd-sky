/*****************************************************************************/
/*                                                                           */
/*  設定-らくらく無線スタートボタンシーン1                                   */
/*      sceneSetRakuButton1.c                                                */
/*          ver. 1.5                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[5] 2005.09.13 18:25
	入力処理を変更

	[4] 2005.09.10 11:40
	フェード処理を変更

	[3] 2005.09.06 13:19
	蓋が閉まったときの処理を追加

	[2] 2005.09.05 10:52
	ボタン処理を変更

	[1] 2005.09.03 14:20
	アニメーション色を変更

	[0] 2005.08.22 15:30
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
// らくらく無線スタート状態チェック
static void  checkRaku();
// エラー表示シーン
static void  procError ();
static void  procError1();

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 設定-らくらく無線スタートボタンシーン 1
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneSetRakuButton1()
{
	// 変数初期化
	Choose = 0;
	// グラフィック初期化
	initGraphics();
	// 見出し読み込み
	DWCi_HLlLoadSet();
	// メッセージ描画
	DWCi_CMNlMsgDraw(MSG_SET_047);
	// アニメーション初期化
	DWCi_ANIMElInitEx(ANIME_ORANGE);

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
	DWCi_EFFlFade(EFF_FADE_WHITE_IN, LCD_BOTTOM
		        , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ
				, CMN_FADE_FRAME);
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
	if (DWCi_EFFlCheck(LCD_BOTTOM))  return;

	// ボタン初期化
	DWCi_CMNlButton(BTN_KIND_CANCEL);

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
	OS_Sleep(10);

	// らくらく無線スタート状態チェック
	checkRaku();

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
	if (DWCi_IPTlCheckTrigger(PAD_BUTTON_B)) {
		DWCi_BTNlSet(BTN_CANCEL);
	}
	// 蓋
	else if (DWCi_IsFold()) {
		DWCi_BTNlSet(BTN_CANCEL);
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
	// ボタン
	switch (DWCi_BTNlGet()) {
		case  BTN_CANCEL :
			DWCi_SNDlStop();
			DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
			DWCi_ChangeScene(endScene);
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

	// アニメーション終了
	DWCi_ANIMElEnd();
	// メッセージ描画消去
	DWCi_CMNlMsgDelete();

	if (! Choose) {
		// コメント消去
		DWCi_COMMENTlDelete();
		DWCi_GXlInvisible(LCD_TOP, (GX_PLANEMASK_BG0));
	}

	// らくらく無線スタート終了
	DWCi_RAKUlEnd();
	if (! Choose) {
		DWCi_SetParam(PRM_STEP_CHANGE, PRM_BTN_START);
		DWCi_ChangeScene(DWCi_SceneSetSelectWay);
		return;
	}

	DWCi_SetParam(PRM_STEP_NONE, PRM_BTN_NONE);
	DWCi_ChangeScene(DWCi_SceneSetRakuComplete);
}

//-----------------------------------------------------------------------------
// 機能 : らくらく無線スタート状態チェック
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  checkRaku()
{
	switch (DWCi_RAKUlGetState()) {
		case  RAKU_STATE_FINISHED :
			Choose = 1;
			DWCi_SNDlStop();
			// らくらく無線スタート結果を設定
			DWCi_RAKUlSetResult();
			DWCi_ChangeScene(endScene);
			break;
		case  RAKU_STATE_ERROR :
			Choose = 0;
			DWCi_SNDlStop();
			DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			DWCi_WINlInit(MSG_EMSG_047, WIN_TYPE_YES1, true);
			DWCi_BTNlDisable();
			DWCi_ChangeScene(procError);
			break;
		case  RAKU_STATE_NOT_WEP :
			Choose = 0;
			DWCi_SNDlStop();
			DWCi_SNDlPlay(NCS_SE_DWCU_SEARCH_ERROR);
			DWCi_WINlInit(MSG_EMSG_048, WIN_TYPE_YES1, true);
			DWCi_BTNlDisable();
			DWCi_ChangeScene(procError);
			break;
	}
}
//-----------------------------------------------------------------------------
// 機能 : エラー表示シーン
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procError()
{
	if (DWCi_WINlGet() != WIN_YES1)  return;
	DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
	DWCi_WINlEnd();

	DWCi_ChangeScene(procError1);
}
//-----------------------------------------------------------------------------
// 機能 : エラー表示シーン 1
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procError1()
{
	if (DWCi_WINlIsInit())  return;
	DWCi_ChangeScene(endScene);
}
