/*****************************************************************************/
/*                                                                           */
/*  設定- USB アクセスポイント準備シーン 1                                   */
/*      sceneSetUsbReady1.c                                                  */
/*          ver. 1.6                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[6] 2005.09.13 18:25
	入力処理を変更

	[5] 2005.09.10 11:38
	フェード処理を変更

	[4] 2005.09.09 22:56
	見出しを修正

	[3] 2005.09.07 20:16
	シーン移行とキャンセルの衝突を解決

	[2] 2005.09.06 13:19
	蓋が閉まったときの処理を追加

	[1] 2005.09.05 10:53
	ボタン処理を変更

	[0] 2005.08.22 16:45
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
static void  procInit();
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
// 任天堂 USB-AP 設定コールバック関数
static void  cbUsb(int state);
// 見つからない表示シーン
static void  procNotFound ();
static void  procNotFound1();
// 許可・未許可両方見つかった表示シーン
static void  procBoth ();
static void  procBoth1();

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 設定- USB アクセスポイント準備シーン 1
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneSetUsbReady1()
{
	OSOwnerInfo  info;
	wchar_t      buf[11];

	// 変数初期化
	Choose = 0;
	// グラフィック初期化
	initGraphics();
	// 見出し読み込み
	DWCi_HLlLoad(HL_USB);
	// ステップ開始
	DWCi_CMNlStep(STEP_3);
	// ユーザネームメッセージ描画
	OS_GetOwnerInfo(&info);
	MI_CpuClear16(buf, sizeof(buf));
	MI_CpuCopy16(info.nickName, buf, (u32)(info.nickNameLength * 2));
	DWCi_CMNlMsgNameDraw(buf, MSG_SET_039);
	// アニメーション初期化
	DWCi_ANIMElInit();

	// 任天堂 USB-AP 設定開始
	DWCi_USBAPlBegin(cbUsb);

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
	DWCi_CMNlLoadResource("char/jbBgStep3.ncg.l" , GX_LoadBG2Char);
	DWCi_CMNlLoadResource("char/ybBgStep3.ncl.l" , GX_LoadBGPltt);
	DWCi_CMNlLoadResource("char/jb4Usb.nsc.l"    , GX_LoadBG2Scr);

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
		        , (GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ)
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
	DWCi_CMNlButton(BTN_KIND_RETURN);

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
	if (Choose)  return;

	// ボタン
	switch (DWCi_BTNlGet()) {
		case  BTN_CANCEL :
			Choose = 2;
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
	if ((Choose == 2) || (Choose == 3)) {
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
	if ((Choose == 2) && DWCi_EFFlCheck(LCD_TOP))  return;
	if (! DWCi_BTNlIsEnd())  return;

	// 任天堂 USB-AP 設定終了
	DWCi_USBAPlEnd();
	// アニメーション終了
	DWCi_ANIMElEnd();
	// メッセージ描画消去
	DWCi_CMNlMsgDelete();

	if ((Choose == 2) || (Choose == 3)) {
		// コメント消去
		DWCi_COMMENTlDelete();
		DWCi_GXlInvisible(LCD_TOP, (GX_PLANEMASK_BG0));
	}

	DWCi_GXlInvisible(LCD_BOTTOM
		            , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ);

	if (Choose == 2) {
		DWCi_SetParam(PRM_STEP_CHANGE, PRM_BTN_START);
		DWCi_ChangeScene(DWCi_SceneSetSelectAp);
		return;
	}
	else if (Choose == 3) {
		DWCi_SetParam(PRM_STEP_CHANGE, PRM_BTN_START);
		DWCi_ChangeScene(DWCi_SceneSetUsbReady);
		return;
	}

	DWCi_SetParam(PRM_STEP_NONE, PRM_BTN_NONE);
	DWCi_ChangeScene(DWCi_SceneSetUsbComplete);
}

//-----------------------------------------------------------------------------
// 機能 : 任天堂 USB-AP 設定コールバック関数
// 引数 : state  - ステート
// 返値 :
//-----------------------------------------------------------------------------
static void  cbUsb(int state)
{
	if (Choose)  return;

	switch (state) {
		// 見つからない
		case  USBAP_NOT_FOUND :
			Choose = 3;
			DWCi_SNDlStop();
			DWCi_SNDlPlay(NCS_SE_DWCU_SEARCH_ERROR);
			DWCi_WINlInit(MSG_EMSG_051, WIN_TYPE_YES1, true);
			DWCi_BTNlDisable();
			DWCi_ChangeScene(procNotFound);
			break;
		// 見つかった
		case  USBAP_FOUND :
			Choose = 1;
			DWCi_SNDlStop();
			DWCi_ChangeScene(endScene);
			break;
		// 許可・未許可両方見つかった
		case  USBAP_BOTH :
			DWCi_SNDlStop();
			DWCi_USBAPlSetCallback(NULL);
			DWCi_WINlInit(MSG_EMSG_053, WIN_TYPE_YESNO, true);
			DWCi_BTNlDisable();
			DWCi_ChangeScene(procBoth);
			break;
		// エラー
		case  USBAP_ERROR :
			Choose = 2;
			DWCi_SNDlStop();
			DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			DWCi_ChangeScene(endScene);
			break;
	}
}

//-----------------------------------------------------------------------------
// 機能 : 見つからない表示シーン
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procNotFound()
{
	if (DWCi_WINlGet() != WIN_YES1)  return;
	DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
	DWCi_WINlEnd();

	DWCi_ChangeScene(procNotFound1);
}
//-----------------------------------------------------------------------------
// 機能 : 見つからない表示シーン 1
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procNotFound1()
{
	if (DWCi_WINlIsInit())  return;
	DWCi_ChangeScene(endScene);
}

//-----------------------------------------------------------------------------
// 機能 : 許可・未許可両方見つかった表示シーン
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procBoth()
{
	switch (DWCi_WINlGet()) {
		case  WIN_YES :
			Choose = 3;
			DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
			break;
		case  WIN_NO :
			Choose = 1;
			DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
			break;
		default :
			return;
	}
	DWCi_WINlEnd();
	DWCi_ChangeScene(procBoth1);
}
//-----------------------------------------------------------------------------
// 機能 : 許可・未許可両方見つかった表示シーン 1
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procBoth1()
{
	if (DWCi_WINlIsInit())  return;
	if (Choose == 1) {
		DWCi_ChangeScene(endScene);
		return;
	}
	DWCi_SNDlPlay(NCS_SE_DWCU_SETUP);
	DWCi_BTNlEnable();
	Choose = 0;
	DWCi_USBAPlSetCallback(cbUsb);
	DWCi_ChangeScene(procScene);
}
