/*****************************************************************************/
/*                                                                           */
/*  オプション-本体情報シーン                                                */
/*      sceneOptInfo.c                                                       */
/*          ver. 1.3                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[3] 2005.09.10 11:37
	フェード処理を変更

	[2] 2005.09.05 11:00
	ボタン処理を変更

	[1] 2005.09.03 18:18
	Wi-Fi コネクション ID の表示を変更

	[0] 2005.08.22 19:54
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// MAC アドレス表示座標
static const AREA  A_MAC = { 8,  64, 240, 28 };
// Wi-Fi コネクション ID 表示座標
static const AREA  A_ID  = { 8, 120, 240, 28};

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 変数
//=============================================================================

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// グラフィック初期化
static void  initGraphics();
// ユーザ情報を描画
static void  drawInfo();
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

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : オプション-本体情報シーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneOptInfo()
{
	// グラフィック初期化
	initGraphics();
	// 見出し読み込み
	DWCi_HLlLoad(HL_INFO);
	// コメント表示
	DWCi_COMMENTlDisp(MSG_SET_085);
	// ユーザ情報を描画
	drawInfo();

	DWCi_ChangeScene(procInit);
}
//-----------------------------------------------------------------------------
// 機能 : グラフィック初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initGraphics()
{
	DWCi_CMNlLoadResource("char/jb5Info.nsc.l", GX_LoadBG2Scr);

	G2S_SetBG0Priority(3);
	G2S_SetBG1Priority(3);
	G2_SetBG0Priority (3);
	G2_SetBG1Priority (3);
	G2_SetBG2Priority (3);
}
//-----------------------------------------------------------------------------
// 機能 : ユーザ情報を描画
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  drawInfo()
{
	DWCWiFiInfo  info;
	FNTCANV      canv;
	u64          id;
	int          tmp[4];
	int          i;
	wchar_t      buf[20];
	char         str[20];
	u8           mac[6];

	canv = DWCi_FNTlFormBg(LCD_BOTTOM);

	// MAC アドレス
	OS_GetMacAddress(mac);
	OS_SNPrintf(str, ARRAY_NUM(str), "%02X-%02X-%02X-%02X-%02X-%02X"
		   , mac[0], mac[1], mac[2], mac[3], mac[4], mac[5]);
	DWCi_STRlConvertStringAsciiToUnicode(buf, str, ARRAY_NUM(str));
	DWCi_FNTlDrawRectA(canv,& A_MAC, FNT_BLACK, FNT_FLAG_MIDDLE, buf);

	// Wi-Fi コネクション ID
	DWCi_BM_GetWiFiInfo(&info);
	if ((id = info.attestedUserId)) {
		tmp[3] = (int)((id % 10) * 1000);
		id    /= 10;
		for (i = 0; i < 3; ++ i) {
			tmp[2 - i] = (int)(id % 10000);
			id        /= 10000;
		}
		OS_SNPrintf(str, ARRAY_NUM(str), "%04d-%04d-%04d-%04d"
			, tmp[0], tmp[1], tmp[2], tmp[3]);
		DWCi_STRlConvertStringAsciiToUnicode(buf, str, ARRAY_NUM(str));
	}
	else {
		OS_SNPrintf(str, ARRAY_NUM(str), "-------------------");
		DWCi_STRlConvertStringAsciiToUnicode(buf, str, ARRAY_NUM(str));
	}
	DWCi_FNTlDrawRectA(canv, &A_ID, FNT_BLACK, FNT_FLAG_MIDDLE, buf);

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
		DWCi_BTNlSet(BTN_RETURN);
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
		case  BTN_RETURN:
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
	if (DWCi_EFFlCheck(LCD_TOP) || DWCi_EFFlCheck(LCD_BOTTOM))  return;
	if (! DWCi_BTNlIsEnd())  return;

	// メッセージ描画消去
	DWCi_FNTlDeleteBgLcd(LCD_BOTTOM);

	// コメント消去
	DWCi_COMMENTlDelete();
	DWCi_GXlInvisible(LCD_TOP, (GX_PLANEMASK_BG0));
	DWCi_GXlInvisible(LCD_BOTTOM
		            , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ);

	DWCi_SetParam(NULL, PRM_BTN_START);
	DWCi_ChangeScene(DWCi_SceneOptMenu);
}
