/*****************************************************************************/
/*                                                                           */
/*  初期化シーン                                                             */
/*      sceneInit.c                                                          */
/*          ver. 1.8                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[8] 2005.09.14 21:52
	フェードインの間隔を変更

	[7] 2005.09.13 15:44
	コメント初期化を追加

	[6] 2005.09.12 15:11
	ファイル名変更

	[5] 2005.09.10 11:42
	フェード処理を変更

	[4] 2005.09.08 17:49
	ファイル名処理を変更

	[3] 2005.09.06 18:54
	ファイル名変更

	[2] 2005.09.05 17:59
	ファイル名変更

	[1] 2005.09.02 16:42
	最初の画面のスクリーンを変更

	[0] 2005.08.12 13:32
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// メッセージファイル名
static const char*  MSG_FILE[] =
{
	"msg/jap.bmg.l",           // 日本語
	"msg/eng.bmg.l",           // 英語
	"msg/fre.bmg.l",           // フランス語
	"msg/ger.bmg.l",           // ドイツ語
	"msg/ita.bmg.l",           // イタリア語
	"msg/spa.bmg.l",           // スペイン語
	"msg/kor.bmg.l",
};

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 変数
//=============================================================================
MSG  MsgCmn;                   // 共通メッセージ

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// フェードイン
static void  procFade();
// フェードイン待ち
static void  procWait();

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 初期化シーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneInit()
{
	char*  n;

	// 設定初期化
	DWCi_SETTIGNlInit();

	// メッセージ初期化
	DWCi_MSGlInit();

	// フォーカス初期化
	DWCi_FOCUSlInit();

	// 見出し初期化
	DWCi_HLlInit();

	// コメント初期化
	DWCi_COMMENTlInit();

	// メッセージファイル読み込み
	if (   (DWCi_Language() == DWC_LANGUAGE_ENGLISH)
		&& (DWCi_Flag(DWC_UTIL_FLAG1_USA)))
	{
		MsgCmn = DWCi_MSGlRead("msg/usa.bmg.l");
	}
	else {
		MsgCmn = DWCi_MSGlRead(MSG_FILE[DWCi_Language()]);
	}

	// セル情報ファイル読み込み
	n = DWCi_Char("char/jtMain.nce.l");
	DWCi_CEINlRead(LCD_TOP   , n);
	n = DWCi_Char("char/jbMain.nce.l");
	DWCi_CEINlRead(LCD_BOTTOM, n);

	// リソース読み込み
	DWCi_CMNlLoadResource("char/jtBgMain.ncg.l" , GXS_LoadBG1Char);
	DWCi_CMNlLoadResource("char/jtBgMain.ncl.l" , GXS_LoadBGPltt);
	DWCi_CMNlLoadResource("char/jtObjMain.ncg.l", GXS_LoadOBJ);
	DWCi_CMNlLoadResource("char/xtObjMain.ncl.l", GXS_LoadOBJPltt);
	DWCi_CMNlLoadResource("char/jbBgStep1.ncg.l", GX_LoadBG2Char);
	DWCi_CMNlLoadResource("char/jbBgStep1.ncl.l", GX_LoadBGPltt);
	DWCi_CMNlLoadResource("char/jbObjMain.ncg.l", GX_LoadOBJ);
	DWCi_CMNlLoadResource("char/ybObjMain.ncl.l", GX_LoadOBJPltt);
	switch (DWCi_Entry()) {
		case  DWC_UTIL_FLAG0_TOP :
			DWCi_CMNlLoadResource("char/jtTop.nsc.l"  , GXS_LoadBG1Scr);
			break;
		case  DWC_UTIL_FLAG0_SETTING :
			DWCi_CMNlLoadResource("char/jtStep1.nsc.l", GXS_LoadBG1Scr);
			break;
	}

	G2S_SetBG1Priority(3);
	G2_SetBG1Priority (3);
	G2_SetBG1Priority (3);
	DWCi_GXlVisible(LCD_TOP   , GX_PLANEMASK_BG1);
	DWCi_GXlVisible(LCD_BOTTOM, GX_PLANEMASK_BG1);

	DWCi_ChangeScene(procFade);
}

//----------------------------------------------------------------------------
// 機能 : フェードイン
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procFade()
{
	DWCi_EFFlFade(EFF_FADE_WHITE_IN, LCD_TOP   , GX_BLEND_PLANEMASK_BG1, 20);
	DWCi_EFFlFade(EFF_FADE_WHITE_IN, LCD_BOTTOM, GX_BLEND_PLANEMASK_BG1, 20);

	DWCi_ChangeScene(procWait);
}

//-----------------------------------------------------------------------------
// 機能 : フェードイン待ち
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procWait()
{
	if (DWCi_EFFlCheck(LCD_TOP) || DWCi_EFFlCheck(LCD_BOTTOM))  return;

	switch (DWCi_Entry()) {
		case  DWC_UTIL_FLAG0_TOP :
			DWCi_SetParam(NULL, PRM_BTN_START);
			DWCi_ChangeScene(DWCi_SceneMenu);
			break;
		case  DWC_UTIL_FLAG0_SETTING :
			DWCi_SetParam(PRM_STEP_START, PRM_BTN_START);
			DWCi_ChangeScene(DWCi_SceneSetSelectAp);
			break;
	}
}
