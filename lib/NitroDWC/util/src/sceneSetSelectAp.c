/*****************************************************************************/
/*                                                                           */
/*  設定-接続先選択                                                          */
/*      sceneSetSelectAp.c                                                   */
/*          ver. 1.8                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[8] 2005.09.26 17:54
	押せない場合ボタンを戻す処理を追加

	[7] 2005.09.12 16:24
	キー入力を変更

	[6] 2005.09.10 11:39
	フェード処理を変更

	[5] 2005.09.09 20:05
	終了時にボタンを効かなくするよう変更

	[4] 2005.09.08 17:48
	ファイル名処理を変更

	[3] 2005.09.06 13:28
	USB-AP への移行処理を変更

	[2] 2005.09.05 10:35
	ボタン処理を変更

	[1] 2005.09.02 17:22
	グラフィック変更

	[0] 2005.08.12 17:58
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
	{   8,  32,  84,  86 },    // 接続先 1
	{  90,  32, 166,  86 },    // 接続先 2
	{ 172,  32, 248,  86 },    // 接続先 3
	{   8, 120, 248, 160 },    // 任天堂 USB-AP
	{   8,  84,  84, 112 },    // 設定クリア 1
	{  90,  84, 166, 112 },    // 設定クリア 2
	{ 172,  84, 248, 112 },    // 設定クリア 3
};

// フォーカス座標
static const RECT  R_FOCUS[] =
{
	{   6,  30,  70,  72 },    // 接続先 1
	{  88,  30, 152,  72 },    // 接続先 2
	{ 170,  30, 234,  72 },    // 接続先 3
	{   6, 118, 234, 146 },    // 任天堂 USB-AP
	{   9,  84,  67, 112 },    // 設定クリア 1
	{  91,  84, 149, 112 },    // 設定クリア 2
	{ 173,  84, 231, 112 },    // 設定クリア 3
};

// セル位置
static const COORD  C_CELL[] =
{
	{   8, 48 },               // 接続先 1
	{  90, 48 },               // 接続先 2
	{ 172, 48 },               // 接続先 3
	{  12, 88 },               // 設定クリア 1
	{  94, 88 },               // 設定クリア 2
	{ 176, 88 },               // 設定クリア 3
};

// セル番号
static const u8  CN_SET[] =
{
	CELL_B_SET_DONE, CELL_B_SET_AOSS, CELL_B_SET_RAKU, CELL_B_SETTING_NONE
};

// 文字位置
static const s8  MSG_IDX[] = { 3, 45, 39, 29, 50, 48, 6 };

//=============================================================================
// 定義
//=============================================================================
// エリア名
enum {
	AREA_SET1,                 // 接続先 1
	AREA_SET2,                 // 接続先 2
	AREA_SET3,                 // 接続先 3
	AREA_USB,                  // 任天堂 USB-AP
	AREA_CLEAR1,               // 設定クリア 1
	AREA_CLEAR2,               // 設定クリア 2
	AREA_CLEAR3,               // 設定クリア 3
};

//=============================================================================
// 構造体
//=============================================================================
// メモリ
typedef struct  tagMEMSSSA {
	FLE   pllt;                // パレットファイル
	CELL  cell[3];             // セル
	CELL  clear[3];            // 設定クリア不可セル
	u8    focusLast;           // フォーカス前回位置
	u8    choose;              // 選択
}  MEMSSSA;

//=============================================================================
// 変数
//=============================================================================
static MEMSSSA*  MemSssa;      // メモリ
static u8        FocusPos;     // カーソル位置

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// グラフィック初期化
static void  initGraphics();
// OBJ 初期化
static void  initObj();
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
// フォーカス描画
static void  dispFocus();
// フォーカス移動
static void  moveFocus(int dir);
// 設定クリア押しボタン描画
static void  dispPushClear();
// 消去シーン
static void  procErase ();
static void  procErase1();
// 押下ボタン表示
static void  dispPush();

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 設定-接続先選択シーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneSetSelectAp()
{
	// メモリ確保
	MemSssa = DWCi_HEAPlAllocEx(sizeof(MEMSSSA), 4);

	// 変数初期化
	MemSssa->choose = 0;
	// グラフィック初期化
	initGraphics();
	// 見出し読み込み
	DWCi_HLlLoad(HL_AP);
	// コメント表示
	DWCi_COMMENTlDisp(MSG_SET_071);
	// ステップ開始
	DWCi_CMNlStep(STEP_1);

	initObj();
	dispFocus();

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

	DWCi_CMNlLoadResource("char/ybObjWay.ncl.l" , GX_LoadOBJPltt);
	DWCi_CMNlLoadResource("char/jbBgStep1.ncg.l", GX_LoadBG2Char);
	DWCi_CMNlLoadResource("char/jbBgStep1.ncl.l", GX_LoadBGPltt);
	DWCi_CMNlLoadResource("char/jb2Ap.nsc.l"    , GX_LoadBG2Scr);
	n = DWCi_Char(PLLT);
	MemSssa->pllt = DWCi_ARClRead(n, NULL);

	DWCi_GXlVisible(LCD_TOP, GX_PLANEMASK_OBJ);
	G2S_SetBG0Priority(3);
	G2S_SetBG1Priority(3);
	G2_SetBG1Priority (3);
	G2_SetBG2Priority (3);
}
//-----------------------------------------------------------------------------
// 機能 : OBJ 初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initObj()
{
	int   type;
	int   idx;
	int   i;

	for (i = 0; i < 3; ++ i) {
		if ((type = DWCi_SETTINGlGetSetType(i)) == DWC_SETTYPE_NOT) {
			type = 3;
		}
		else {
			MemSssa->clear[i] = DWCi_CEINlSetExCell(LCD_BOTTOM, CELL_B_CLEAR
			                                      , true);
			idx = i + 3;
			DWCi_CELLlSetPosition(MemSssa->clear[i], -1
				                , C_CELL[idx].x, C_CELL[idx].y);
			DWCi_CELLlSetPriority(MemSssa->clear[i], -1, 3);
		}
		MemSssa->cell[i] = DWCi_CEINlSetExCell(LCD_BOTTOM, CN_SET[type], true);
		DWCi_CELLlSetPosition(MemSssa->cell[i], -1
				    , C_CELL[i].x, C_CELL[i].y);
		DWCi_CELLlSetPriority(MemSssa->cell[i], -1, 3);
	}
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
	if (DWCi_BTNlGet()  == BTN_NOT_INIT)  return;
	if (DWCi_STEPlGet() == STEP_INIT   )  return;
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
		dispFocus();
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
	int  idx;

	switch (DWCi_BTNlGet()) {
		default :
			return;
		// 戻る
		case  BTN_RETURN :
			switch (DWCi_Entry()) {
				case  DWC_UTIL_FLAG0_TOP :
					DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
					MemSssa->choose = 2;
					break;
				case  DWC_UTIL_FLAG0_SETTING :
					DWCi_BTNlDisable();
					DWCi_ChangeScene(DWCi_SceneEnd);
					return;
			}
			break;
		// 決定
		case  BTN_OK :
			MemSssa->choose = 1;
			if (FocusPos >= AREA_CLEAR1) {
				idx = FocusPos - AREA_CLEAR1;
				if (DWCi_SETTINGlGetSetType(idx) == DWC_SETTYPE_NOT) {
					DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
					DWCi_BTNlSetForce(BTN_NONE);
					return;
				}
				DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
				DWCi_WINlInitEx(MSG_SET_099, WIN_TYPE_YESNO, true
					          , MSG_IDX[DWCi_Language()], (idx + 1));
				dispPushClear();
				DWCi_BTNlDisable();
				DWCi_ChangeScene(procErase);
				return;
			}
			else if (FocusPos <= AREA_SET3) {
				DWCi_SETTINGlSetSetting(FocusPos);
			}
			DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
			dispPush();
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
	// ステップ終了
	if (MemSssa->choose == 2)  DWCi_STEPlEnd();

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
	if (MemSssa->choose == 1) {
		if (   (FocusPos == AREA_USB)
			|| (DWCi_SETTIGNlGet()->ap.setType != DWC_SETTYPE_NOT))
		{
			DWCi_BTNlEnd();
		}
	}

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
	int  i;

	if (DWCi_EFFlCheck(LCD_TOP) || DWCi_EFFlCheck(LCD_BOTTOM))  return;
	if (! DWCi_STEPlIsEnd()) return;
	if (! DWCi_BTNlIsEnd())  return;

	// セル消去
	for (i = 0; i < ARRAY_NUM(MemSssa->cell); ++ i) {
		if (! MemSssa->cell[i])  continue;
		DWCi_CELLlDelete(MemSssa->cell[i]);
	}
	for (i = 0; i < ARRAY_NUM(MemSssa->clear); ++ i) {
		if (! MemSssa->clear[i])  continue;
		DWCi_CELLlDelete(MemSssa->clear[i]);
	}

	// フォーカス消去
	DWCi_FOCUSlDelete();
	// コメント消去
	DWCi_COMMENTlDelete();
	// パレット破棄
	DWCi_ARClRelease(MemSssa->pllt);

	DWCi_CMNlLoadResource("char/ybObjMain.ncl.l", GX_LoadOBJPltt);
	DWCi_GXlInvisible(LCD_TOP   , (GX_PLANEMASK_BG0));
	DWCi_GXlInvisible(LCD_BOTTOM, (GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ));

	if (MemSssa->choose == 2) {
		DWCi_SetParam(NULL, PRM_BTN_NONE);
		DWCi_ChangeScene(DWCi_SceneMenu);
		goto  _end;
	}

	switch (FocusPos) {
		case  AREA_SET1 :
		case  AREA_SET2 :
		case  AREA_SET3 :
			DWCi_SetParam(PRM_STEP_CHANGE, PRM_BTN_NONE);
			if (DWCi_SETTIGNlGet()->ap.setType == DWC_SETTYPE_NOT) {
				DWCi_ChangeScene(DWCi_SceneSetSelectWay);
			}
			else {
				DWCi_SetParam2(0, SSL_CLM_SSID);
				DWCi_SetListReturn(SSL_RET_AP);
				DWCi_ChangeScene(DWCi_SceneSetList);
			}
			break;
		case  AREA_USB :
			DWCi_SetParam(PRM_STEP_CHANGE, PRM_BTN_START);
			DWCi_ChangeScene(DWCi_SceneSetUsbReady);
			break;
	}

_end :
	// メモリ解放
	DWCi_HEAPlFree(MemSssa);
}

//-----------------------------------------------------------------------------
// 機能 : フォーカス描画
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  dispFocus()
{
	if (FocusPos < AREA_CLEAR1) {
		DWCi_FOCUSlDisp4(R_FOCUS[FocusPos].l, R_FOCUS[FocusPos].r
					   , R_FOCUS[FocusPos].t, R_FOCUS[FocusPos].b);
	}
	else {
		DWCi_FOCUSlDisp(FOCUS_KIND_BUTTON   , R_FOCUS[FocusPos].l
			          , R_FOCUS[FocusPos].r , R_FOCUS[FocusPos].t);
	}
}

//-----------------------------------------------------------------------------
// 機能 : フォーカス移動
// 引数 : dir  - 方向
// 返値 :
//-----------------------------------------------------------------------------
static void  moveFocus(int dir)
{
	int   clear;
	bool  move = true;

	switch (FocusPos) {
		case  AREA_SET1 :
			MemSssa->focusLast = AREA_SET1;
			if      (dir == LEFT  )  FocusPos = AREA_SET3;
			else if (dir == RIGHT )  FocusPos = AREA_SET2;
			else if (dir == TOP   )  FocusPos = AREA_USB;
			else                     FocusPos = AREA_CLEAR1;
			break;
		case  AREA_SET2 :
			MemSssa->focusLast = AREA_SET2;
			if      (dir == LEFT  )  FocusPos = AREA_SET1;
			else if (dir == RIGHT )  FocusPos = AREA_SET3;
			else if (dir == TOP   )  FocusPos = AREA_USB;
			else                     FocusPos = AREA_CLEAR2;
			break;
		case  AREA_SET3 :
			MemSssa->focusLast = AREA_SET3;
			if      (dir == LEFT  )  FocusPos = AREA_SET2;
			else if (dir == RIGHT )  FocusPos = AREA_SET1;
			else if (dir == TOP   )  FocusPos = AREA_USB;
			else                     FocusPos = AREA_CLEAR3;
			break;
		case  AREA_USB :
			clear = MemSssa->focusLast + (AREA_CLEAR1 - AREA_SET1);
			if      (dir == TOP   )  FocusPos = (u8)clear;
			else if (dir == BOTTOM)  FocusPos = MemSssa->focusLast;
			else                     move              = false;
			break;
		case  AREA_CLEAR1 :
			MemSssa->focusLast = AREA_SET1;
			if      (dir == LEFT  )  FocusPos = AREA_CLEAR3;
			else if (dir == RIGHT )  FocusPos = AREA_CLEAR2;
			else if (dir == TOP   )  FocusPos = AREA_SET1;
			else                     FocusPos = AREA_USB;
			break;
		case  AREA_CLEAR2 :
			MemSssa->focusLast = AREA_SET2;
			if      (dir == LEFT  )  FocusPos = AREA_CLEAR1;
			else if (dir == RIGHT )  FocusPos = AREA_CLEAR3;
			else if (dir == TOP   )  FocusPos = AREA_SET2;
			else                     FocusPos = AREA_USB;
			break;
		case  AREA_CLEAR3 :
			MemSssa->focusLast = AREA_SET3;
			if      (dir == LEFT  )  FocusPos = AREA_CLEAR2;
			else if (dir == RIGHT )  FocusPos = AREA_CLEAR1;
			else if (dir == TOP   )  FocusPos = AREA_SET3;
			else                     FocusPos = AREA_USB;
			break;
	}

	if (! move)  return;

	DWCi_SNDlPlay(NCS_SE_MENU_CURSOR);
	dispFocus();
}

//-----------------------------------------------------------------------------
// 機能 : 設定クリア押しボタン描画
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  dispPushClear()
{
	int  fp = FocusPos - AREA_CLEAR1;
	int  ix = fp + 3;

	DWCi_CEINlSetCell(LCD_BOTTOM, CELL_B_SET_CLEAR_P, MemSssa->clear[fp]);
	DWCi_CELLlSetPosition(MemSssa->clear[fp], -1
		                , C_CELL[ix].x, C_CELL[ix].y);
	DWCi_CELLlSetPriority(MemSssa->clear[fp], -1, 3);
}

//-----------------------------------------------------------------------------
// 機能 : 消去シーン
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procErase()
{
	int  ix = FocusPos - AREA_CLEAR1;
	int  p;

	switch (DWCi_WINlGet()) {
		case  WIN_YES : 
			DWCi_SNDlPlay(NCS_SE_MENU_CH_DECIDE);
			// 内蔵バックアップメモリページ消去
			DWCi_SETTINGlErasePage(ix);

			DWCi_CEINlSetCell(LCD_BOTTOM, CN_SET[3], MemSssa->cell[ix]);
			DWCi_CELLlSetPosition(MemSssa->cell[ix], -1
				                , C_CELL[ix].x, C_CELL[ix].y);
			DWCi_CELLlSetPriority(MemSssa->cell[ix], -1, 3);
			DWCi_CELLlDelete(MemSssa->clear[ix]);
			MemSssa->clear[ix] = NULL;
			break;
		case  WIN_NO : 
			DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
			DWCi_CEINlSetCell(LCD_BOTTOM, CELL_B_CLEAR, MemSssa->clear[ix]);
			p = ix + 3;
			DWCi_CELLlSetPosition(MemSssa->clear[ix], -1
				                , C_CELL[p].x, C_CELL[p].y);
			DWCi_CELLlSetPriority(MemSssa->clear[ix], -1, 3);
			break;
		default : 
			return;
	}

	DWCi_WINlEnd();
	DWCi_ChangeScene(procErase1);
}

//-----------------------------------------------------------------------------
// 機能 : 消去シーン 1
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procErase1()
{
	if (DWCi_WINlIsInit())  return;

	DWCi_BTNlEnable();
	DWCi_ChangeScene(procScene);
}

//-----------------------------------------------------------------------------
// 機能 : 押下ボタン表示
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  dispPush()
{
	const u8  PALETTE [] = {  3, 4,  5, 7 };
	const u8  OBJ_PLTT[] = { 10, 9, 11, 6 };

	int  type;

	if (FocusPos > AREA_USB)  return;
	DWCi_SCREENlCopyPalette(MemSssa->pllt, PALETTE[FocusPos]
	                      , PALETTE[FocusPos]);

	if (FocusPos == AREA_USB)  return;
	type = DWCi_SETTINGlGetSetType(FocusPos);
	if (type > DWC_SETTYPE_RAKURAKU)  type = 3;
	DWCi_CELLlSetPalette(MemSssa->cell[FocusPos], -1
		               , GX_OAM_MODE_NORMAL, OBJ_PLTT[type]);
}
