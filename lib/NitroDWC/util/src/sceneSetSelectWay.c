/*****************************************************************************/
/*                                                                           */
/*  設定-接続方法選択                                                        */
/*      sceneSetSelectWay.c                                                  */
/*          ver. 1.6                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[6] 2005.09.12 16:48
	キー入力を変更

	[5] 2005.09.10 11:39
	フェード処理を変更

	[4] 2005.09.08 17:48
	ファイル名処理を変更

	[3] 2005.09.06 18:22
	ファイル名変更

	[2] 2005.09.05 10:35
	ボタン処理を変更

	[1] 2005.09.02 18:04
	グラフィック変更
	らくらく無線スタートの有無に対応

	[0] 2005.08.13 13:07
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
static const RECT  R_TOUCH[][4] =
{
	// らくらく無線スタートなし
	{
		{   8,  32, 248,  92 },        // 検索
		{   8, 100, 126, 160 },        // AOSS
		{   0,   0,   0,   0 },        // らくらく無線スタート
		{ 131, 100, 248, 160 },        // 手動
	},
	// らくらく無線スタートあり
	{
		{   8,  32, 248,  92 },        // 検索
		{   8, 100, 100, 160 },        // AOSS
		{ 104, 100, 196, 160 },        // らくらく無線スタート
		{ 200, 100, 248, 160 },        // 手動
	},
};

// フォーカス座標
static const RECT  R_FOCUS[][4] =
{
	// らくらく無線スタートなし
	{
		{   6,  30, 234,  78 },        // 検索
		{   6,  98, 112, 146 },        // AOSS
		{   0,   0,   0,   0 },        // らくらく無線スタート
		{ 128,  98, 234, 146 },        // 手動
	},
	// らくらく無線スタートあり
	{
		{   6,  30, 234,  78 },        // 検索
		{   6,  98,  86, 146 },        // AOSS
		{ 102,  98, 182, 146 },        // らくらく無線スタート
		{ 198,  98, 234, 146 },        // 手動
	},
};

// 文字位置
static const s8  MSG_IDX[] = { 3, -1, -1, -1, -1, -1, 6 };

//=============================================================================
// 定義
//=============================================================================
// エリア名
enum {
	AREA_SEARCH,               // 検索
	AREA_AOSS,                 // AOSS
	AREA_RAKU,                 // らくらく無線スタート
	AREA_MANUAL,               // 手動
};

//=============================================================================
// 変数
//=============================================================================
static FLE  Palette;           // パレットファイル
static s8   FocusPos;          // フォーカス位置
static s8   FocusLast;         // フォーカス前回位置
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
// 押下ボタン表示
static void  dispPush();

//=============================================================================
// マクロ
//=============================================================================
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// 機能 : らくらく無線スタートフラグ
// 引数 :
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
#define  RAKU_FLAG                                                            \
	DWCi_Flag(DWC_UTIL_FLAG1_RAKU)

//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// 機能 : フォーカス表示
// 引数 :
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
#define  DISP_FUCUS()                                                         \
{                                                                             \
	DWCi_FOCUSlDisp4(R_FOCUS[RAKU_FLAG][FocusPos].l                           \
                   , R_FOCUS[RAKU_FLAG][FocusPos].r                           \
				   , R_FOCUS[RAKU_FLAG][FocusPos].t                           \
				   , R_FOCUS[RAKU_FLAG][FocusPos].b);                         \
}

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 設定-接続方法選択シーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneSetSelectWay()
{
	const SETTINGINFO*  info = DWCi_SETTIGNlGet();

	// 変数初期化
	Choose = 0;
	if (! FocusLast)  FocusLast = AREA_AOSS;
	if (DWCi_Language() != DWC_LANGUAGE_JAPANESE) {
		if (FocusPos  == AREA_RAKU)  FocusPos  = AREA_SEARCH;
		if (FocusLast == AREA_RAKU)  FocusLast = AREA_AOSS;
	}
	// グラフィック初期化
	initGraphics();
	// 見出し読み込み
	DWCi_HLlLoadSet();
	// コメント表示
	DWCi_COMMENTlDispEx(MSG_SET_074, MSG_IDX[DWCi_Language()]
	                  , (info->idx + 1));
	// ステップ開始
	DWCi_CMNlStep(STEP_2);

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
	const char  PLLT[] = "char/ybBgStep21.ncl.l";

	char*  n;

	DWCi_CMNlLoadResource("char/jbBgStep2.ncg.l", GX_LoadBG2Char);
	DWCi_CMNlLoadResource("char/ybBgStep2.ncl.l", GX_LoadBGPltt);
	DWCi_CMNlLoadResource("char/jb3Way.nsc.l"   , GX_LoadBG2Scr);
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
	for (i = 0; i < ARRAY_NUM(R_TOUCH[0]); ++ i) {
		if (! DWCi_TPlCheckTrigger(&R_TOUCH[RAKU_FLAG][i]))  continue;
		DWCi_BTNlSet(BTN_OK);
		FocusPos = (s8)i;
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
		default :
			return;
		// 戻る
		case  BTN_RETURN :
			DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
			break;
		// 決定
		case  BTN_OK :
			DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
			dispPush();
			Choose = 1;
			break;
	}
	DWCi_ChangeScene(endScene);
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
	if (Choose)  DWCi_BTNlEnd();
	// フェードアウト
	DWCi_EFFlFade(EFF_FADE_WHITE_OUT, LCD_TOP, GX_PLANEMASK_BG0
		        , CMN_FADE_FRAME);
	DWCi_EFFlFade(EFF_FADE_WHITE_OUT, LCD_BOTTOM
		        , (GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ), CMN_FADE_FRAME);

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

	// フォーカス消去
	DWCi_FOCUSlDelete();
	// コメント消去
	DWCi_COMMENTlDelete();
	// パレット破棄
	DWCi_ARClRelease(Palette);

	DWCi_GXlInvisible(LCD_TOP   , (GX_PLANEMASK_BG0));
	DWCi_GXlInvisible(LCD_BOTTOM, (GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ));

	if (! Choose) {
		DWCi_SetParam(PRM_STEP_CHANGE, PRM_BTN_NONE);
		DWCi_ChangeScene(DWCi_SceneSetSelectAp);
		return;
	}

	switch (FocusPos)  {
		case  AREA_SEARCH :
			DWCi_SetParam(PRM_STEP_CHANGE, PRM_BTN_START);
			DWCi_ChangeScene(DWCi_SceneSetSearch);
			break;
		case  AREA_AOSS :
			DWCi_SetParam(PRM_STEP_CHANGE, PRM_BTN_START);
			DWCi_ChangeScene(DWCi_SceneSetAossButton);
			break;
		case  AREA_RAKU :
			DWCi_SetParam(PRM_STEP_CHANGE, PRM_BTN_START);
			DWCi_ChangeScene(DWCi_SceneSetRakuReady);
			break;
		case  AREA_MANUAL :
			DWCi_SetParam (PRM_STEP_CHANGE, NULL);
			DWCi_SetParam2(0, SSL_CLM_SSID);
			DWCi_SetListReturn(SSL_RET_WAY);
			DWCi_ChangeScene(DWCi_SceneSetList);
			break;
	}
}

//-----------------------------------------------------------------------------
// 機能 : フォーカス移動
// 引数 : dir  - 方向
// 返値 :
//-----------------------------------------------------------------------------
static const s8  MOVE_TBL[][4][4] =
{
	// らくらく無線スタートなし
	{
		// L,  T,  R,  B
		{ -1, -2, -1, -2 },        // 検索
		{  3,  0,  3,  0 },        // AOSS
		{ -1, -1, -1, -1 },        // らくらく無線スタート
		{  1,  0,  1,  0 },        // 手動
	},
	// らくらく無線スタートあり
	{
		// L,  T,  R,  B
		{ -1, -2, -1, -2 },        // 検索
		{  3,  0,  2,  0 },        // AOSS
		{  1,  0,  3,  0 },        // らくらく無線スタート
		{  2,  0,  1,  0 },        // 手動
	},
};

static void  moveFocus(int dir)
{
	s8  prev = FocusPos;
	s8  next = MOVE_TBL[RAKU_FLAG][prev][dir];

	if (next == -1)  return;
	if (next ==  0)  FocusLast = prev;
	if (next == -2)  FocusPos  = FocusLast;
	else             FocusPos  = next;

	DWCi_SNDlPlay(NCS_SE_MENU_CURSOR);
	DISP_FUCUS();
}

//-----------------------------------------------------------------------------
// 機能 : 押下ボタン表示
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  dispPush()
{
	const u8  PALETTE[] = { 1, 2, 3, 4 };

	DWCi_SCREENlCopyPalette(Palette, PALETTE[FocusPos], PALETTE[FocusPos]);
}
