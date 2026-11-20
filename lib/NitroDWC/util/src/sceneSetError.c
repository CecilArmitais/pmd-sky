/*****************************************************************************/
/*                                                                           */
/*  設定-エラー                                                              */
/*      sceneSetError.c                                                      */
/*          ver. 1.8                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[8] 2005.09.14 10:07
	エラーコード仕様変更

	[7] 2005.09.12 20:21
	見出し修正

	[6] 2005.09.10 11:41
	フェード処理を変更

	[5] 2005.09.09 14:05
	位置修正

	[4] 2005.09.08 10:02
	フォントを変更

	[3] 2005.09.07 09:42
	エラーメッセージを追加

	[2] 2005.09.05 10:57
	ボタン処理を変更

	[1] 2005.09.03 17:09
	リストシーンへの入る際のパラメータを設定

	[0] 2005.08.29 11:34
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// メッセージ表示エリア
static const AREA   A_MESSAGE = { 13, 60, 230,  94 };
// エラーコード表示座標
static const COORD  C_CODE[] = {
	{ 98, 34 }, { 98, 34 }, { 61, 34 }, { 101, 34 }, { 108, 34 }, { 52, 34 }, { 78, 34 }
};
// フォントテーブル
static const u8  FONT_TBL[] = { FNT_M, FNT_S, FNT_S, FNT_S, FNT_S, FNT_S, FNT_M };

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 変数
//=============================================================================
static int  ErrorCode;         // エラーコード

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// グラフィック初期化
static void  initGraphics();
// メッセージ描画
static void  drawMessage();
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

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 設定-エラーシーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneSetError()
{
	// グラフィック初期化
	initGraphics();
	// メッセージ描画
	drawMessage();

	DWCi_ChangeScene(procInit);
}
//-----------------------------------------------------------------------------
// 機能 : グラフィック初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initGraphics()
{
	DWCi_CMNlLoadResource("char/jb4Error.nsc.l", GX_LoadBG2Scr);

	G2S_SetBG0Priority(3);
	G2S_SetBG1Priority(3);
	G2_SetBG0Priority (3);
	G2_SetBG1Priority (3);
	G2_SetBG2Priority (3);
}
//-----------------------------------------------------------------------------
// 機能 : メッセージ描画
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  drawMessage()
{
	const wchar_t*  msg;
	FNTCANV         canv;
	int             id;
	int             prm;
	wchar_t         buf[8];
	char            str[8];

	#ifdef  CS_DEBUG
	{
		DWC_Printf(DWC_REPORTFLAG_UTIL, "ErrorCode : %d\n", ErrorCode);
	}
	#endif     // CS_DEBUG

	DWCi_GetParam2(NULL, &prm);

	if      (ErrorCode >= -20099)  id = 0;
	else if (ErrorCode >= -20100)  id = MSG_EMSG_005;
	else if (ErrorCode >= -20101)  id = MSG_EMSG_056;
	else if (ErrorCode >= -20107)  id = MSG_EMSG_005;
	else if (ErrorCode >= -20108)  id = MSG_EMSG_055;
	else if (ErrorCode >= -20109)  id = MSG_EMSG_005;
	else if (ErrorCode >= -20110)  id = MSG_EMSG_008;
	else if (ErrorCode >= -20999)  id = MSG_EMSG_005;
	else if (ErrorCode >= -22999)  id = 0;
	else if (ErrorCode >= -23999)  id = MSG_EMSG_056;

	else if (ErrorCode >= -49999)  id = 0;
	else if (ErrorCode >= -50002)  id = MSG_EMSG_035;
	else if (ErrorCode >= -50003)  id = MSG_EMSG_022;
	else if (ErrorCode >= -50098)  id = 0;
	else if (ErrorCode >= -50099) {
		if (prm == SSTC_PRM3_USB)  id = MSG_EMSG_022;
		else                       id = MSG_EMSG_035;
	}
	else if (ErrorCode >= -51098)  id = 0;
	else if (ErrorCode >= -51099) {
		if (prm == SSTC_PRM3_USB)  id = MSG_EMSG_022;
		else                       id = MSG_EMSG_036;
	}
	else if (ErrorCode >= -51102)  id = MSG_EMSG_037;
	else if (ErrorCode >= -51103)  id = MSG_EMSG_022;
	else if (ErrorCode >= -51199)  id = 0;
	else if (ErrorCode >= -51299)  id = MSG_EMSG_058;
	else if (ErrorCode >= -51302)  id = MSG_EMSG_059;
	else if (ErrorCode >= -51303)  id = MSG_EMSG_021;
	else if (ErrorCode >= -51999)  id = 0;
	else if (ErrorCode >= -52002)  id = MSG_EMSG_038;
	else if (ErrorCode >= -52003)  id = MSG_EMSG_060;
	else if (ErrorCode >= -52099)  id = 0;
	else if (ErrorCode >= -52103)  id = MSG_EMSG_041;
	else if (ErrorCode >= -52199)  id = 0;
	else if (ErrorCode >= -52203)  id = MSG_EMSG_041;
	else if (ErrorCode >= -52299)  id = 0;
	else if (ErrorCode >= -52399)  id = MSG_EMSG_005;
	else if (ErrorCode >= -52999)  id = 0;
	else if (ErrorCode >= -53299)  id = MSG_EMSG_005;
	else                           id = 0;

	canv = DWCi_FNTlFormBgEx(LCD_BOTTOM, FONT_TBL[DWCi_Language()]);
	msg  = DWCi_MSGlGet(MsgCmn, id);

	OS_SNPrintf(str, ARRAY_NUM(str), "%d", - ErrorCode);
	DWCi_STRlConvertStringAsciiToUnicode(buf, str, ARRAY_NUM(buf));
	DWCi_FNTlDrawString(canv
		              , C_CODE[DWCi_Language()].x, C_CODE[DWCi_Language()].y
					  , FNT_BLACK, 10, buf);

	if (id) {
		DWCi_FNTlDrawRectA(canv, &A_MESSAGE, FNT_BLACK, DWCi_CMNlFontFlag(), msg);
	}
	DWCi_FNTlRenewBg(canv);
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
	if (DWCi_EFFlCheck(LCD_TOP) || DWCi_EFFlCheck(LCD_BOTTOM))  return;

	// ボタン初期化
	DWCi_CMNlButton(BTN_KIND_NEXT);

	DWCi_ChangeScene(procInit2);
}
//-----------------------------------------------------------------------------
// 機能 : 初期化 2
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procInit2()
{
	if (DWCi_BTNlGet()  == BTN_NOT_INIT)  return;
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
		DWCi_BTNlSet(BTN_NEXT);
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
		// 次へ
		case  BTN_NEXT :
			DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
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
	int  prm;

	if (DWCi_EFFlCheck(LCD_TOP) || DWCi_EFFlCheck(LCD_BOTTOM))  return;
	if (! DWCi_BTNlIsEnd())  return;

	// メッセージ描画消去
	DWCi_FNTlDeleteBgLcd(LCD_BOTTOM);
	// コメント消去
	DWCi_COMMENTlDelete();

	DWCi_GXlInvisible(LCD_TOP   , (GX_PLANEMASK_BG0));
	DWCi_GXlInvisible(LCD_BOTTOM
		            , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ);

	DWCi_GetParam2(NULL, &prm);
	if (prm != SSTC_PRM3_AP) {
		DWCi_SetParam(PRM_STEP_CHANGE, PRM_BTN_START);
		DWCi_ChangeScene(DWCi_SceneSetSelectAp);
		return;
	}
	DWCi_SetParam (PRM_STEP_CHANGE, NULL);
	DWCi_SetParam2(0, SSL_CLM_SSID);
	DWCi_SetListReturn(SSL_RET_AP);
	DWCi_ChangeScene(DWCi_SceneSetList);
}

//*****************************************************************************
// 機能 : エラーコード設定
// 引数 : code  - ErrorCode;
// 返値 :
//*****************************************************************************
void  DWCi_SetErrorCode(int code)
{
	ErrorCode = code;
}
