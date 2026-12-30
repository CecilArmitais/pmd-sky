/*****************************************************************************/
/*                                                                           */
/*  オプション-ユーザ情報移動 子機接続待ち                                   */
/*      sceneOptMovWait.c                                                    */
/*          ver. 1.5                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[5] 2005.09.13 18:24
	入力処理を変更

	[4] 2005.09.12 17:48
	ユーザ情報移行を終了待ちするよう変更

	[3] 2005.09.10 11:35
	フェード処理を変更

	[2] 2005.09.06 13:19
	蓋が閉まったときの処理を追加

	[1] 2005.09.05 11:05
	ボタン処理を変更

	[0] 2005.08.25 15:41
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
// ユーザ情報移行コールバック関数
static void  cbMov(int state);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : オプション-ユーザ情報移動 子機接続待ちシーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneOptMovWait()
{
	// ユーザ情報移行初期化
	DWCi_MOVlInit(cbMov);

	// 変数初期化
	Choose = 0;
	// グラフィック初期化
	initGraphics();
	// メッセージ描画
	DWCi_CMNlMsgDraw(MSG_OPT_014);
	// アニメーション初期化
	DWCi_ANIMElInit();

	DWCi_SNDlPlay(NCS_SE_DWCU_SETUP);

	DWCi_ChangeScene(procInit);
}
//-----------------------------------------------------------------------------
// 機能 : グラフィック初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initGraphics()
{
	DWCi_CMNlLoadResource("char/yb5Multi.nsc.l", GX_LoadBG2Scr);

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
	switch (DWCi_BTNlGet()) {
		// キャンセル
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
	if (! Choose) {
		// ユーザ情報移行終了
		DWCi_MOVlEnd();
	}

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
	if ((! Choose) && (! DWCi_MOVlIsEnd()))  return;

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
	if ((! Choose) && (! DWCi_MOVlIsEnd()))  return;

	// アニメーション終了
	DWCi_ANIMElEnd();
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

	if (Choose == 2) {
		DWCi_SetParam(NULL, PRM_BTN_START);
		DWCi_ChangeScene(DWCi_SceneOptMovFailure);
		return;
	}

	DWCi_SetParam(NULL, PRM_BTN_START);
	DWCi_ChangeScene(DWCi_SceneOptMovUser);
}

//-----------------------------------------------------------------------------
// 機能 : ユーザ情報移行コールバック関数
// 引数 : state - 状態
// 返値 :
//-----------------------------------------------------------------------------
static void  cbMov(int state)
{
	DWCi_SNDlStop();
	if (state == MOV_STATE_ACCEPT) {
		Choose = 1;
		DWCi_SNDlPlay(NCS_SE_DWCU_SETUP_FINISH);
	}
	else {
		Choose = 2;
		DWCi_SNDlPlay(NCS_SE_DWCU_SEARCH_ERROR);
	}

	DWCi_MOVlChangeCallback(NULL);
	DWCi_ChangeScene(endScene);
}
