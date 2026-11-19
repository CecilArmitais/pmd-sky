/*****************************************************************************/
/*                                                                           */
/*  オプション-ユーザ情報移動 子機ユーザ確認                                 */
/*      sceneOptMovUser.c                                                    */
/*          ver. 1.4                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[4] 2005.09.13 11:28
	コメントを終了するよう変更

	[3] 2005.09.10 11:35
	フェード処理を変更

	[2] 2005.09.05 22:13
	シーケンス変更

	[1] 2005.09.02 22:33
	グラフィック変更

	[0] 2005.08.25 16:17
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// ユーザ名表示領域
static const RECT  R_USER = { 8, 53, 248, 81 };

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 変数
//=============================================================================
static u8    Choose;                   // 選択
static bool  Error;                    // エラーフラグ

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
// 機能 : オプション-ユーザ情報移動 子機ユーザ確認シーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneOptMovUser()
{
	const MBUserInfo*  info = DWCi_MOVlGetChild();
	FNTCANV            canv = DWCi_FNTlFormBg(LCD_BOTTOM);
	wchar_t            buf[11];

	// 変数初期化
	Choose = 0;
	Error  = false;
	// グラフィック初期化
	initGraphics();
	// メッセージ描画
	MI_CpuClear16(buf, sizeof(buf));
	MI_CpuCopy16(info->name, buf, (u32)(info->nameLength * 2));
	DWCi_FNTlDrawRectR(canv, &R_USER, FNT_BLACK, FNT_FLAG_MIDDLE, buf);
	DWCi_FNTlRenewBg(canv);

	// ユーザ情報移行コールバック関数変更
	DWCi_MOVlChangeCallback(cbMov);

	// ウィンドウ初期化
	DWCi_WINlInit(MSG_OPT_015, WIN_TYPE_MINI, false);
	DWCi_ChangeScene(procInit);
}
//-----------------------------------------------------------------------------
// 機能 : グラフィック初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initGraphics()
{
	DWCi_CMNlLoadResource("char/jb5Move.nsc.l", GX_LoadBG2Scr);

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

	DWCi_ChangeScene(procInit2);
}
//-----------------------------------------------------------------------------
// 機能 : 初期化 2
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procInit2()
{
	if (DWCi_WINlGet() == WIN_NOT_INIT)  return;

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

	switch (DWCi_WINlGet()) {
		case  WIN_NO :
			Choose = 0;
			DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
			break;
		case  WIN_YES :
			Choose = 1;
			DWCi_SNDlPlay(NCS_SE_MENU_CH_DECIDE);
			break;
		default :
			return;
	}
	// ユーザ情報移行子機への命令
	DWCi_MOVlChangeCallback(NULL);

	DWCi_WINlEnd();
	DWCi_ChangeScene(endScene);
}
//=============================================================================
// 機能 : 入力処理
// 引数 :
// 返値 :
//=============================================================================
static void  input()
{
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
	// ウィンドウ終了
	if (DWCi_WINlIsInit())  return;

	// フェードアウト
	if (! Choose) {
		DWCi_EFFlFade(EFF_FADE_WHITE_OUT, LCD_TOP, GX_PLANEMASK_BG0
			        , CMN_FADE_FRAME);
	}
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
	if (DWCi_EFFlCheck(LCD_TOP) || DWCi_EFFlCheck(LCD_BOTTOM))  return;

	if ((! Error) && (Choose == 1))  DWCi_MOVlAdmitChild();
	else                             DWCi_MOVlEnd();
	DWCi_ChangeScene(endScene2);
}
//-----------------------------------------------------------------------------
// 機能 : シーン終了処理 2
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  endScene2()
{
	if (((Error) || (! Choose)) && (! DWCi_MOVlIsEnd()))  return;

	// メッセージ描画消去
	DWCi_CMNlMsgDelete();

	DWCi_GXlInvisible(LCD_BOTTOM
		            , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ);

	if (! Choose) {
		// コメント消去
		DWCi_COMMENTlDelete();
		DWCi_GXlInvisible(LCD_TOP, GX_PLANEMASK_BG0);
	}


	DWCi_SetParam(NULL, PRM_BTN_START);
	if (Error) {
		DWCi_ChangeScene(DWCi_SceneOptMovFailure);
		return;
	}

	if (! Choose) {
		DWCi_GXlInvisible(LCD_TOP, (GX_PLANEMASK_BG0));
		DWCi_ChangeScene(DWCi_SceneOptMenu);
		return;
	}

	DWCi_ChangeScene(DWCi_SceneOptMovComm);
}

//-----------------------------------------------------------------------------
// 機能 : ユーザ情報移行コールバック関数
// 引数 : state - 状態
// 返値 :
//-----------------------------------------------------------------------------
static void  cbMov(int state)
{
	#pragma  unused(state)

	Error = true;
}
