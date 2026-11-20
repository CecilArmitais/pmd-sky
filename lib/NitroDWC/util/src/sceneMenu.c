/*****************************************************************************/
/*                                                                           */
/*  メニューシーン                                                           */
/*      sceneMenu.c                                                          */
/*          ver. 1.7                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[7] 2005.09.20 11:11
	スタンドアローン時にキャンセルを押してもサウンドを鳴らさないよう変更

	[6] 2005.09.12 16:51
	キー入力を変更

	[5] 2005.09.10 11:42
	フェード処理を変更

	[4] 2005.09.08 17:48
	ファイル名処理を変更

	[3] 2005.09.06 18:21
	ファイル名変更

	[2] 2005.09.05 10:35
	ボタン処理を変更

	[1] 2005.09.02 16:46
	グラフィック変更

	[0] 2005.08.12 13:40
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// タッチ領域
static const RECT  R_TOUCH[] =
{
	{   8,  32, 172, 160 },    // 接続先設定
//	{   4, 100, 176, 160 },    // Init ダウンロード
	{ 180,  32, 248, 160 },    // オプション
};

// フォーカス座標
static const RECT  R_FOCUS[] =
{
	{   6,  30, 158, 146 },    // 接続先設定
//	{   1,  97, 163, 147 },    // Init ダウンロード
	{ 178,  30, 234, 146 },    // オプション
};

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 構造体
//=============================================================================

//=============================================================================
// 変数
//=============================================================================
static FLE  Palette;           // パレットファイル
static u8   FocusPos;          // フォーカス位置

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// 初期化
static void  procInit ();
static void  procInit1();
static void  procInit2();
// グラフィック初期化
static void  initGraphics();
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
// フォーカス移動
static void  moveFocus(int dir);
// ボタン押下表示
static void  dispPushButton();

//=============================================================================
// マクロ
//=============================================================================
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// 機能 : フォーカス表示
// 引数 :
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
#define  DISP_FUCUS()                                                         \
{                                                                             \
	DWCi_FOCUSlDisp4(R_FOCUS[FocusPos].l, R_FOCUS[FocusPos].r                 \
				   , R_FOCUS[FocusPos].t, R_FOCUS[FocusPos].b);               \
}

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : メニューシーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneMenu()
{
	// グラフィック初期化
	initGraphics();
	// 見出し読み込み
	DWCi_HLlLoad(HL_WIFI);
	// コメント表示
	DWCi_COMMENTlDisp(MSG_SET_070);
	// ステップ変更
	DWCi_STEPlChangeScr(STEP_TOP);

	DISP_FUCUS();

	DWCi_ChangeScene(procInit);
}
//-----------------------------------------------------------------------------
// 機能 : グラフィック初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initGraphics()
{
	const char  PLLT[] = "char/ybBgStep11.ncl.l";

	char*  n;

	DWCi_CMNlLoadResource("char/jbBgStep1.ncg.l", GX_LoadBG2Char);
	DWCi_CMNlLoadResource("char/jbBgStep1.ncl.l", GX_LoadBGPltt);
	DWCi_CMNlLoadResource("char/jb2Menu.nsc.l"  , GX_LoadBG2Scr);
	n = DWCi_Char(PLLT);
	Palette = DWCi_ARClRead(n, NULL);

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
	DWCi_EFFlFade(EFF_FADE_WHITE_IN, LCD_TOP, GX_PLANEMASK_BG0
		        , CMN_FADE_FRAME);
	DWCi_EFFlFade(EFF_FADE_WHITE_IN, LCD_BOTTOM
		        , (GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ), CMN_FADE_FRAME);
	DWCi_GXlVisible(LCD_TOP   , (GX_PLANEMASK_BG0));
	DWCi_GXlVisible(LCD_BOTTOM, (GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ));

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
	DWCi_CMNlButton(BTN_KIND_OKRETURN);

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
	int  i;

	// タッチパネル
	for (i = 0; i < ARRAY_NUM(R_TOUCH); ++ i) {
		if (! DWCi_TPlCheckTrigger(&R_TOUCH[i]))  continue;
		DWCi_BTNlSet(BTN_OK);
		FocusPos = (u8)i;
		DISP_FUCUS();
		return;
	}

	// キー
	if (DWCi_IPTlCheckTrigger(PAD_BUTTON_A)) {
		DWCi_BTNlSet(BTN_OK);
	}
	else if (DWCi_IPTlCheckTrigger(PAD_BUTTON_B)) {
		DWCi_BTNlSet(BTN_RETURN);
	}

	else if (DWCi_IPTlCheckRepeat(PAD_KEY_UP)) {
		moveFocus(TOP);
	}
	else if (DWCi_IPTlCheckRepeat(PAD_KEY_DOWN)) {
		moveFocus(BOTTOM);
	}
	else if (DWCi_IPTlCheckRepeat(PAD_KEY_LEFT)) {
		moveFocus(LEFT);
	}
	else if (DWCi_IPTlCheckRepeat(PAD_KEY_RIGHT)) {
		moveFocus(RIGHT);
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
		// 戻る
		case  BTN_RETURN :
			#ifdef  CS_ALONE
			{
				break;
			}
			#endif
			DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
			DWCi_ChangeScene(DWCi_SceneEnd);
			break;
		// 決定
		case  BTN_OK :
			DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
			dispPushButton();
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

	// フェードアウト
	DWCi_EFFlFade(EFF_FADE_WHITE_OUT, LCD_TOP, GX_PLANEMASK_BG0
		        , CMN_FADE_FRAME);
	DWCi_EFFlFade(EFF_FADE_WHITE_OUT, LCD_BOTTOM
		        , (GX_PLANEMASK_BG1 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ), CMN_FADE_FRAME);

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

	// フォーカス消去
	DWCi_FOCUSlDelete();
	// コメント消去
	DWCi_COMMENTlDelete();
	// パレットデータ破棄
	DWCi_ARClRelease(Palette);

	DWCi_GXlInvisible(LCD_TOP   , (GX_PLANEMASK_BG0));
	DWCi_GXlInvisible(LCD_BOTTOM, (GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ));

	switch (FocusPos) {
		case  0 :
			DWCi_SetParam(PRM_STEP_START, PRM_BTN_NONE);
			DWCi_ChangeScene(DWCi_SceneSetSelectAp);
			break;
		case  1 :
			DWCi_SetParam(NULL, PRM_BTN_NONE);
			DWCi_ChangeScene(DWCi_SceneOptMenu);
			break;
	}
}

//-----------------------------------------------------------------------------
// 機能 : フォーカス移動
// 引数 : dir  - 方向
// 返値 :
//-----------------------------------------------------------------------------
static void  moveFocus(int dir)
{
	if ((dir == TOP) || (dir == BOTTOM)) {
		return;
	}

	FocusPos ^= 1;
	DWCi_SNDlPlay(NCS_SE_MENU_CURSOR);
	DISP_FUCUS();
}

//-----------------------------------------------------------------------------
// 機能 : ボタン押下表示
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  dispPushButton()
{
	const u8  PALETTE[] = { 1, 2 };

	DWCi_SCREENlCopyPalette(Palette, PALETTE[FocusPos], PALETTE[FocusPos]);
}
