/*****************************************************************************/
/*                                                                           */
/*  オプション-メニューシーン                                                */
/*      sceneOptMenu.c                                                       */
/*          ver. 1.8                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[8] 2005.09.27 16:57
	押せない場合ボタンを戻す処理を追加

	[7] 2005.09.12 16:52
	キー入力を変更

	[6] 2005.09.10 11:37
	フェード処理を変更

	[5] 2005.09.09 17:31
	DSワイヤレスアイコンを追加

	[4] 2005.09.08 17:48
	ファイル名処理を変更

	[3] 2005.09.06 18:51
	ファイル名変更

	[2] 2005.09.05 14:05
	Wi-Fi ID が無い場合の処理を追加

	[1] 2005.09.02 16:50
	グラフィック変更

	[0] 2005.08.22 18:05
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
	{   8,  36, 248,  68 },    // 本体情報
	{   8,  80, 248, 112 },    // Wi-Fi ユーザー情報の消去
	{   8, 124, 248, 156 },    // Wi-Fi ユーザー情報の移行
};

// フォーカス座標
static const RECT  R_FOCUS[] =
{
	{   6,  34, 234,  54 },    // 検索
	{   6,  78, 234,  98 },    // AOSS
	{   6, 122, 234, 142 },    // Wi-Fi ユーザー情報の移行
};

// パレット番号
static const u8  PALETTE_NUM[] = { 1, 2, 3 };

// アイコン座標
static const COORD  C_ICON = { 224, 132 };

//=============================================================================
// 定義
//=============================================================================
// エリア名
enum {
	AREA_INFO,                 // 本体情報
	AREA_ERASE,                // Wi-Fi ユーザー情報の消去
	AREA_MOVE,                 // Wi-Fi ユーザー情報の移行
};

//=============================================================================
// 変数
//=============================================================================
static FLE  Palette;           // パレットファイル
static OBJ  Icon;              // アイコン
static u8   FocusPos;          // フォーカス位置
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
// 機能 : オプション-メニューシーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneOptMenu()
{
	// 変数初期化
	Choose = 0;
	// グラフィック初期化
	initGraphics();
	// 見出し読み込み
	DWCi_HLlLoad(HL_OPTION);
	// スクリーン変更
	DWCi_STEPlChangeScr(STEP_OPTION);
	// コメント表示
	DWCi_COMMENTlDisp(MSG_SET_083);

	// アイコン表示
	Icon = DWCi_CEINlSetExObj(LCD_BOTTOM, CELL_B_WIRELESS);
	DWCi_OBJlSetPosition(Icon, C_ICON.x, C_ICON.y);
	DWCi_OBJlSetPriority(Icon, 3);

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
	const char  PLLT0[] = "char/ybBgOption.ncl.l";
	const char  PLLT1[] = "char/ybBgOption1.ncl.l";

	u8*          src;
	u8*          dst;
	char*        n;
	DWCWiFiInfo  info;
	FLE          file;
	int          i;

	DWCi_CMNlLoadResource("char/jbBgOption.ncg.l", GX_LoadBG2Char);
	DWCi_CMNlLoadResource("char/jb5OptMenu.nsc.l", GX_LoadBG2Scr);
	n = DWCi_Char(PLLT1);
	Palette = DWCi_ARClRead(n, NULL);

	n = DWCi_Char(PLLT0);
	file = DWCi_ARClRead(n, NULL);
	DWCi_BM_GetWiFiInfo(&info);
	if (! info.attestedUserId) {
		src = (u8*)file + 0xC0;
		dst = (u8*)file + 0x40;
		for (i = 0; i < 2; ++ i, src += 0x20, dst += 0x20) {
			MI_CpuCopy8(src, dst, 0x20);
		}
	}
	DC_FlushRange(file   , 0x200);
	GX_LoadBGPltt(file, 0, 0x200);
	DWCi_ARClRelease(file);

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
	DWCWiFiInfo  info;

	switch (DWCi_BTNlGet()) {
		default :
			return;
		// 戻る
		case  BTN_RETURN :
			DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
			break;
		// 決定
		case  BTN_OK :
			DWCi_BM_GetWiFiInfo(&info);
			if ((FocusPos) && (! info.attestedUserId)) {
				DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
				DWCi_BTNlSetForce(BTN_NONE);
				return;
			}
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

	// アイコン消去
	DWCi_OBJlDelete(Icon);

	// フォーカス消去
	DWCi_FOCUSlDelete();
	// コメント消去
	DWCi_COMMENTlDelete();
	// パレット破棄
	DWCi_ARClRelease(Palette);

	DWCi_GXlInvisible(LCD_TOP   , (GX_PLANEMASK_BG0));
	DWCi_GXlInvisible(LCD_BOTTOM, (GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ));

	if (! Choose) {
		DWCi_SetParam(NULL, PRM_BTN_NONE);
		DWCi_ChangeScene(DWCi_SceneMenu);
		return;
	}

	switch (FocusPos)  {
		case  AREA_INFO:
			DWCi_SetParam(NULL, PRM_BTN_START);
			DWCi_ChangeScene(DWCi_SceneOptInfo);
			break;
		case  AREA_ERASE :
			DWCi_SetParam(NULL, PRM_BTN_START);
			DWCi_ChangeScene(DWCi_SceneOptErase);
			break;
		case  AREA_MOVE :
			DWCi_SetParam(NULL, PRM_BTN_START);
			DWCi_ChangeScene(DWCi_SceneOptMovConfirm1);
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
	if (dir == TOP)  FocusPos = (u8)RING_PREV(FocusPos, 3);
	else             FocusPos = (u8)RING_NEXT(FocusPos, 3);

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

	DWCi_SCREENlCopyPalette(Palette, PALETTE_NUM[FocusPos]
	                      , PALETTE_NUM[FocusPos]);
}
