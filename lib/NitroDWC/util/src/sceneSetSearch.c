/*****************************************************************************/
/*                                                                           */
/*  設定-アクセスポイントを検索                                              */
/*      sceneSetSearch.c                                                     */
/*          ver. 1.5                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[5] 2005.09.10 11:39
	フェード処理を変更

	[4] 2005.09.07 20:41
	キャンセル時の設定をクリア

	[3] 2005.09.06 18:49
	ファイル名変更

	[2] 2005.09.05 10:37
	ボタン処理を変更

	[1] 2005.09.03 14:22
	エラー処理を追加

	[0] 2005.08.13 14:27
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// 検索フレーム数
#define  SEARCH_FRAME    (60 * 5)

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 変数
//=============================================================================
static u16  Count;             // カウンタ
static u8   Choose;            // 選択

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
// 終了？
static void  isEnd();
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
// エラー表示シーン
static void  procError ();
static void  procError1();

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 設定-アクセスポイントを検索シーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneSetSearch()
{
	// 変数初期化
	Count  = 0;
	Choose = 0;
	// グラフィック初期化
	initGraphics();
	// コメント表示
	DWCi_COMMENTlDisp(MSG_SET_075);
	// 見出し読み込み
	DWCi_HLlLoadSet();
	// ステップ開始
	DWCi_CMNlStep(STEP_3);
	// メッセージ描画
	DWCi_CMNlMsgDraw(MSG_SET_075);
	// アニメーション初期化
	DWCi_ANIMElInit();

	// アクセスポイント検索開始
	DWCi_SEARCHlInit();
	DWCi_SEARCHlBegin();

	DWCi_SNDlPlay(NCS_SE_DWCU_SEARCH);

	DWCi_ChangeScene(procInit);
}
//-----------------------------------------------------------------------------
// 機能 : グラフィック初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initGraphics()
{
	DWCi_CMNlLoadResource("char/jbBgStep3.ncg.l", GX_LoadBG2Char);
	DWCi_CMNlLoadResource("char/ybBgStep3.ncl.l", GX_LoadBGPltt);
	DWCi_CMNlLoadResource("char/xb4Multi.nsc.l" , GX_LoadBG2Scr);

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
	input();
	draw();
	button();
	isEnd();
}

//-----------------------------------------------------------------------------
// 機能 : 終了？
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  isEnd()
{
	APINFO*  info;
	int      num;
	int      i;

	if ((++ Count) < SEARCH_FRAME)  return;
	DWCi_SNDlStop();

	num = DWCi_SEARCHlGetApInfo(&info);
	if (! num) {
		Choose = 2;
		DWCi_WINlInit(MSG_EMSG_049, WIN_TYPE_YES1, true);
		DWCi_SNDlPlay(NCS_SE_DWCU_SEARCH_ERROR);
		DWCi_BTNlDisable();
		DWCi_ChangeScene(procError);
		return;
	}

	for (i = 0; i < num; ++ i) {
		if (info[i].wep != SEARCH_WEP_OTHER)  break;
	}
	if (i == num) {
		Choose = 3;
		DWCi_WINlInit(MSG_EMSG_048, WIN_TYPE_YES1, true);
		DWCi_SNDlPlay(NCS_SE_DWCU_SEARCH_ERROR);
		DWCi_BTNlDisable();
		DWCi_ChangeScene(procError);
		return;
	}

	Choose = 1;
	DWCi_SNDlPlay(NCS_SE_DWCU_SEARCH_FINISH);
	DWCi_ChangeScene(endScene);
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
		DWCi_SNDlStop();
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
	DWCi_EFFlFade(EFF_FADE_WHITE_OUT, LCD_TOP, GX_PLANEMASK_BG0
		        , CMN_FADE_FRAME);
	DWCi_EFFlFade(EFF_FADE_WHITE_OUT, LCD_BOTTOM
		        , (GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ)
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
	if (DWCi_EFFlCheck(LCD_TOP) || DWCi_EFFlCheck(LCD_BOTTOM))  return;
	if (! DWCi_BTNlIsEnd())  return;

	// アクセスポイント検索停止
	while (! DWCi_SEARCHlStop())  ;
	// アニメーション終了
	DWCi_ANIMElEnd();
	// メッセージ描画消去
	DWCi_CMNlMsgDelete();
	// コメント消去
	DWCi_COMMENTlDelete();

	DWCi_GXlInvisible(LCD_TOP   , (GX_PLANEMASK_BG0));
	DWCi_GXlInvisible(LCD_BOTTOM
		            , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ);

	if (Choose != 1) {
		DWCi_SEARCHlEnd();
		DWCi_SETTINGlClearSetting();
		DWCi_SetParam(PRM_STEP_CHANGE, PRM_BTN_START);
		DWCi_ChangeScene(DWCi_SceneSetSelectWay);
		return;
	}

	DWCi_SetParam (PRM_STEP_NONE, PRM_BTN_START);
	DWCi_SetParam2(SSAL_SERACH, 0);
	DWCi_ChangeScene(DWCi_SceneSetApList);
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
