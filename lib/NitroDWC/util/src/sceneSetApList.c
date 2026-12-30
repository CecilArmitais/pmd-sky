/*****************************************************************************/
/*                                                                           */
/*  設定-アクセスポイントリスト                                              */
/*      sceneSetApList.c                                                     */
/*          ver. 1.7                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[7] 2005.09.12 09:17
	スクロールバーのバグを修正

	[6] 2005.09.10 11:41
	フェード処理を変更

	[5] 2005.09.08 09:48
	表示フォントを変更

	[4] 2005.09.07 14:26
	strlen を変更

	[3] 2005.09.06 10:48
	スクロールバーのサウンドを変更

	[2] 2005.09.05 10:40
	ボタン処理を変更

	[1] 2005.09.02 10:50
	WEPキーの有無表示のアイコンを追加
	グラフィック変更

	[0] 2005.08.13 16:46
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// コンパイル設定
//=============================================================================
// アクセスポイント情報にダミーを使用
//#define  CS_DEBUG_AP

//=============================================================================
// 定数
//=============================================================================
// スクロール間隔
#define  SCROLL_INTERVAL    4
// 描画フレーム間隔
#define  DISP_INTERVAL      4

// タッチ領域
static const RECT  R_TOUCH[] =
{
	{   7,  50, 208,  76 },    // 欄 0
	{   7,  78, 208, 104 },    // 欄 1
	{   7, 106, 208, 132 },    // 欄 2
	{   7, 134, 208, 160 },    // 欄 3
	{ 133,  27, 253,  44 },    // 再検索ボタン
};

// フォーカス座標
static const RECT  R_FOCUS[] =
{
	{   4,  46, 219,  63 },    // 欄 0
	{   4,  74, 219,  91 },    // 欄 1
	{   4, 102, 219, 119 },    // 欄 2
	{   4, 130, 219, 147 },    // 欄 3
	{ 130,  24, 240,  44 },    // 再検索ボタン
};

// WEP キー X 座標
#define  WEP_X      179
// 電波強度 X 座標
#define  LEVEL_X    210

// セルインデックス
static const u8  CELL_LV[] =
{
	CELL_B_LEVEL0, CELL_B_LEVEL1, CELL_B_LEVEL2, CELL_B_LEVEL3
};
static const u8  CELL_WEP[] = { CELL_B_WEP_N, CELL_B_WEP, CELL_B_WEP_S };

#ifdef  CS_DEBUG_AP
extern  APINFO  AP_INFO[];
#endif         // CS_DEBUG_AP

//=============================================================================
// 定義
//=============================================================================
// ウィンドウまでのオフセット
#define  OFS_WINDOW    50
// セルの高さ
#define  H_CELL        28

// フォーカス位置
enum {
	FCS_0,                     // 欄 0
	FCS_1,                     // 欄 1
	FCS_2,                     // 欄 2
	FCS_3,                     // 欄 3
	FCS_SEARCH,                // 再検索ボタン
};

//=============================================================================
// 構造体
//=============================================================================
// メモリ
typedef struct  tagMEMSSAL {
	APINFO*  info;             // アクセスポイント情報
	FLE      back;             // 背景スクリーンファイル
	FLE      pltt;             // 押下スクリーンファイル
	FNTCANV  canv;             // フォント表示キャンバス
	OBJ      objWep[5];        // WEP キー表示 OBJ
	OBJ      objLevel[5];      // リンク強度表示 OBJ
	TASK     task;             // タスクハンドラ
	TASK     taskV;            // V ブランクタスクハンドラ
	u16      distScroll;       // 画面移動距離
	u16      nameWep[3];       // WEP キーキャラクタネーム
	u16      nameLv[4];        // リンク強度キャラクタネーム
	s8       push;             // 押された位置
	u8       apNum;            // アクセスポイント数
	u8       apIdx;            // アクセスポイントインデックス
	u8       distBar;          // バーの移動距離
	u8       choose;           // 選択
	u8       disp;             // 描画間隔カウンタ
	bool     renew;            // ウィンドウ移動フラグ
	bool     scroll;           // スクロールバー移動中
	bool     sound[2];         // サウンドフラグ
}  MEMSSAL;

//=============================================================================
// 変数
//=============================================================================
static MEMSSAL*  MemSsal;      // メモリ
static u16       Pos;          // ウィンドウ表示位置
static u8        Focus;        // フォーカス位置

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// グラフィック初期化
static void  initGraphics();
// スクロールバー初期化
static void  initScrollBar();
// キャラクタネーム取得
static void  getCharName();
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
// アクセスポイント情報描画
static void  drawApInfo();
// アクセスポイント情報を 1つ描画
static void  drawAp(int ap, int column);
// アクセスポイント情報 OBJ 描画
static void  drapApObj(int ap, int column);
// オフセットを設定
static void  setOffset();
// ウィンドウ上昇タスク
static void  taskUp(TASK task, void* work);
// ウィンドウ下降タスク
static void  taskDown(TASK task, void* work);
// V ブランク中タスク
static void  taskVBlank(TASK task, void* work);
// フォーカス描画
static void  dispFocus();
// フォーカス移動
static void  moveFocus(int dir);
// 上へスクロール
static void  scrollUp();
// 下へスクロール
static void  scrollDown();
// ボタン押下表示
static void  dispPushButton();
// エラー表示シーン
static void  procError ();
static void  procError1();

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 設定-アクセスポイントリストシーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneSetApList()
{
	int  prm;

	// メモリ確保
	MemSsal = DWCi_HEAPlAllocEx(sizeof(MEMSSAL), 4);
	DWCi_GetParam2(&prm, NULL);
	if (prm == SSAL_SERACH) {
		Pos = Focus = 0;
	}

	// 変数初期化
	MemSsal->apNum = (u8)DWCi_SEARCHlGetApInfo(&MemSsal->info);

	#ifdef  CS_DEBUG_AP
	{
		MemSsal->info  = AP_INFO;
		MemSsal->apNum = 20;
	}
	#endif  // CS_DEBUG_AP

	// グラフィック初期化
	initGraphics();
	// 見出し読み込み
	DWCi_HLlLoadSet();
	// コメント表示
	DWCi_COMMENTlDisp(MSG_SET_076);
	// ステップ開始
	DWCi_CMNlStep(STEP_3);
	// スクロールバー初期化
	initScrollBar();
	// キャラクタネーム取得
	getCharName();
	// BG フォントキャンバス作成
	MemSsal->canv = DWCi_FNTlFormBg(LCD_BOTTOM);

	// V ブランクタスクの設定
	MemSsal->taskV = DWCi_TSKlForm(TSK_VBLANK, taskVBlank, NULL, 110);

	drawApInfo();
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
	const char  SCR_BACK [] = "char/xb4ApListBack.nsc.l";
	const char  PLLT_PUSH[] = "char/ybBgStep31.ncl.l";

	char*  n;

	DWCi_CMNlLoadResource("char/jb4ApList.nsc.l", GX_LoadBG3Scr);
	n = DWCi_Char(SCR_BACK);
	MemSsal->back = DWCi_ARClRead(n, NULL);
	DWCi_SCREENlInit(MemSsal->back);
	DWCi_SCREENlRenew();

	n = DWCi_Char(PLLT_PUSH);
	MemSsal->pltt = DWCi_ARClRead(n, NULL);

	G2S_SetBG0Priority(3);
	G2S_SetBG1Priority(3);
	G2_SetBG0Priority (3);
	G2_SetBG1Priority (2);
	G2_SetBG2Priority (3);
	G2_SetBG3Priority (2);
}
//-----------------------------------------------------------------------------
// 機能 : スクロールバー初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initScrollBar()
{
	int  kind;
	int  pos = 0;

	MemSsal->distScroll = (u16)((MemSsal->apNum - 4) * H_CELL);
	if (MemSsal->apNum <= 4) {
		kind = SB_KIND_84;
		MemSsal->distBar =  0;
	}
	else if (MemSsal->apNum <= 8) {
		kind = SB_KIND_54;
		MemSsal->distBar = 31;
	}
	else {
		kind = SB_KIND_30;
		MemSsal->distBar = 55;
	}
	if (kind != SB_KIND_84) {
		pos = FX_DivS32((Pos * MemSsal->distBar), MemSsal->distScroll);
	}
	DWCi_SBlInit(kind, 85, 236, 63, pos);
}

//-----------------------------------------------------------------------------
// 機能 : キャラクタネーム取得
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  getCharName()
{
	int  num = MemSsal->apNum;
	int  i;

	if (num > 5)  num = 5;
	for (i = 0; i < num; ++ i) {
		MemSsal->objWep  [i] = DWCi_CEINlSetExObj(LCD_BOTTOM, CELL_WEP[0]);
		MemSsal->objLevel[i] = DWCi_CEINlSetExObj(LCD_BOTTOM, CELL_LV [0]);
	}

	for (i = 0; i < ARRAY_NUM(CELL_WEP); ++ i) {
		DWCi_CEINlSet(LCD_BOTTOM, CELL_WEP[i], MemSsal->objWep[0]);
		MemSsal->nameWep[i] = (u16)DWCi_OBJlGetName(MemSsal->objWep[0]);
	}
	for (i = 0; i < ARRAY_NUM(CELL_LV); ++ i) {
		DWCi_CEINlSet(LCD_BOTTOM, CELL_LV[i], MemSsal->objLevel[0]);
		MemSsal->nameLv[i] = (u16)DWCi_OBJlGetName(MemSsal->objLevel[0]);
	}

	for (i = 0; i < num; ++ i) {
		DWCi_OBJlSetPriority(MemSsal->objWep  [i], 3);
		DWCi_OBJlSetPriority(MemSsal->objLevel[i], 3);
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
	DWCi_EFFlFade(EFF_FADE_WHITE_IN
		        , LCD_BOTTOM
		        , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_BG3
				| GX_PLANEMASK_OBJ
				, CMN_FADE_FRAME);
	DWCi_GXlVisible(LCD_TOP, GX_PLANEMASK_BG0);
	DWCi_GXlVisible(LCD_BOTTOM
		          , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_BG3
				  | GX_PLANEMASK_OBJ);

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

	if (MemSsal->task  )  return;
	if (MemSsal->scroll)  return;

	// タッチパネル
	if (DWCi_TPlCheckTrigger(&DWCi_R_SCR)) {
		MemSsal->push = -1;
		for (i = 0; i < ARRAY_NUM(R_TOUCH); ++ i) {
			if (! DWCi_TPlCheckTrigger(&R_TOUCH[i]))  continue;
			if (i < 4) {
				MemSsal->push = (s8)i;
				break;
			}
			DWCi_BTNlSet(BTN_OK);
			Focus = (u8)i;
			dispFocus();
			return;
		}
	}
	if (DWCi_TPlCheckRelease(&DWCi_R_SCR)) {
		for (i = 0; i < 4; ++ i) {
			if (! DWCi_TPlCheckRelease(&R_TOUCH[i]))  continue;
			if (MemSsal->push != i)  break;
			if (i >= MemSsal->apNum) {
				DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
				break;
			}
			DWCi_BTNlSet(BTN_OK);
			Focus = (u8)i;
			dispFocus();
			return;
		}
	}

	// キー
	if (DWCi_IPTlCheckTrigger(PAD_BUTTON_A)) {
		DWCi_BTNlSet(BTN_OK);
		DWCi_SBlDisable();
	}
	else if (DWCi_IPTlCheckTrigger(PAD_BUTTON_B)) {
		DWCi_BTNlSet(BTN_RETURN);
	}
	else if (DWCi_IPTlCheckRepeat(PAD_BUTTON_L)) {
		scrollDown();
	}
	else if (DWCi_IPTlCheckRelease(PAD_BUTTON_L)) {
		MemSsal->sound[1] = false;
	}
	else if (DWCi_IPTlCheckRepeat(PAD_BUTTON_R)) {
		scrollUp();
	}
	else if (DWCi_IPTlCheckRelease(PAD_BUTTON_R)) {
		MemSsal->sound[1] = false;
	}
	else if (DWCi_IPTlCheckRepeat(PAD_KEY_UP)) {
		moveFocus(TOP);
	}
	else if (DWCi_IPTlCheckRelease(PAD_KEY_UP)) {
		MemSsal->sound[1] = false;
	}
	else if (DWCi_IPTlCheckRepeat(PAD_KEY_DOWN)) {
		moveFocus(BOTTOM);
	}
	else if (DWCi_IPTlCheckRelease(PAD_KEY_DOWN)) {
		MemSsal->sound[1] = false;
	}
}

//=============================================================================
// 機能 : 画面描画
// 引数 :
// 返値 :
//=============================================================================
static void  draw()
{
	int  def;

	if (MemSsal->task)  return;

	if (MemSsal->disp)  -- MemSsal->disp;
	// スクロールバー
	switch (DWCi_SBlGetState()) {
		case  SB_ST_TOUCH :
			MemSsal->scroll = true;
			DWCi_BTNlDisable();
			break;
		case  SB_ST_MOVE :
			if (MemSsal->disp)  break;
			DWCi_FOCUSlDelete();
			Pos = (u16)FX_DivS32((DWCi_SBlGet() * MemSsal->distScroll)
				               , MemSsal->distBar);
			drawApInfo();
			MemSsal->disp = DISP_INTERVAL;
			break;
		case  SB_ST_RELEASE :
			MemSsal->scroll = false;
			DWCi_BTNlEnable();
			Pos = (u16)FX_DivS32((DWCi_SBlGet() * MemSsal->distScroll)
				               , MemSsal->distBar);
			DWCi_SNDlPlay(NCS_SE_SCROLL);
			drawApInfo();
			if ((def = FX_ModS32(Pos, H_CELL)) == 0) {
				dispFocus();
				break;
			}
			else if (def < (H_CELL / 2)) {
				MemSsal->task = DWCi_TSKlForm(TSK_MAIN, taskUp, NULL, 120);
			}
			else {
				MemSsal->task = DWCi_TSKlForm(TSK_MAIN, taskDown, NULL, 120);
			}
			break;
		case  SB_ST_UP :
			if (Pos == 0) {
				if (! MemSsal->sound[0]) {
					DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
					MemSsal->sound[0] = true;
				}
				break;
			}
			DWCi_SNDlPlay(NCS_SE_SCROLL);
			MemSsal->task = DWCi_TSKlForm(TSK_MAIN, taskUp, NULL, 120);
			break;
		case  SB_ST_DONW :
			if (   (MemSsal->apNum <= 4)
				|| (Pos == MemSsal->distScroll))
			{
				if (! MemSsal->sound[0]) {
					DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
					MemSsal->sound[0] = true;
				}
				break;
			}
			DWCi_SNDlPlay(NCS_SE_SCROLL);
			MemSsal->task = DWCi_TSKlForm(TSK_MAIN, taskDown, NULL, 120);
			break;
		case  SB_ST_UP_U   :
		case  SB_ST_DONW_U :
			MemSsal->sound[0] = false;
			break;
	}
}

//=============================================================================
// 機能 : ボタン入力処理
// 引数 :
// 返値 :
//=============================================================================
static void  button()
{
	int  idx;

	if (MemSsal->task  )  return;
	if (MemSsal->scroll)  return;

	switch (DWCi_BTNlGet()) {
		default :
			return;
		// 戻る
		case  BTN_RETURN :
			DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
			break;
		//  決定
		case  BTN_OK:
			if (Focus == FCS_SEARCH) {
				MemSsal->choose = 1;
				DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
				dispPushButton();
			}
			else {
				idx = FX_DivS32(Pos, H_CELL) + Focus;
				if (MemSsal->info[idx].wep == SEARCH_WEP_OTHER) {
					DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
					DWCi_SBlDisable();
					DWCi_BTNlDisable();
					DWCi_WINlInit(MSG_EMSG_048, WIN_TYPE_YES1, true);
					DWCi_ChangeScene(procError);
					return;
				}
				MemSsal->choose = 1;
				MemSsal->apIdx  = (u8)idx;
				DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
			}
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
	if (MemSsal->choose)  DWCi_BTNlEnd();
	else                  DWCi_BTNlDisable();

	// フェードアウト
	DWCi_EFFlFade(EFF_FADE_WHITE_OUT, LCD_TOP, GX_PLANEMASK_BG0
		        , CMN_FADE_FRAME);
	DWCi_EFFlFade(EFF_FADE_WHITE_OUT
		        , LCD_BOTTOM
		        , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_BG3
				| GX_PLANEMASK_OBJ
				, CMN_FADE_FRAME);

	DWCi_ChangeScene(endScene2);
}
//-----------------------------------------------------------------------------
// 機能 : シーン終了処理 1
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  endScene2()
{
	int  i;

	if (DWCi_EFFlCheck(LCD_TOP) || DWCi_EFFlCheck(LCD_BOTTOM))  return;
	if (! DWCi_BTNlIsEnd())  return;

	// V ブランクタスク終了
	DWCi_TSKlDeleteEx(TSK_VBLANK, MemSsal->taskV);
	// OBJ 消去
	for (i = 0; i < 5; ++ i) {
		if (MemSsal->objWep  [i])  DWCi_OBJlDelete(MemSsal->objWep  [i]);
		if (MemSsal->objLevel[i])  DWCi_OBJlDelete(MemSsal->objLevel[i]);
	}
	// BG フォントキャンバス消去
	DWCi_FNTlDeleteBg(MemSsal->canv);
	// スクロールバー終了
	DWCi_SBlEnd();
	// フォーカス消去
	DWCi_FOCUSlDelete();
	// コメント消去
	DWCi_COMMENTlDelete();
	// スクリーンデータ終了
	DWCi_SCREENlEnd();
	DWCi_ARClRelease(MemSsal->back);
	// パレット破棄
	DWCi_ARClRelease(MemSsal->pltt);

	DWCi_GXlInvisible(LCD_TOP, GX_PLANEMASK_BG0);
	DWCi_GXlInvisible(LCD_BOTTOM
		            , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_BG3
				    | GX_PLANEMASK_OBJ);
	G2_SetBG0Offset(0, 0);
	G2_SetBG2Offset(0, 0);

	// キャンセル
	if (! MemSsal->choose) {
		DWCi_SEARCHlEnd();
		DWCi_SETTINGlClearSetting();
		DWCi_SetParam(PRM_STEP_CHANGE, PRM_BTN_NONE);
		DWCi_ChangeScene(DWCi_SceneSetSelectWay);
		goto  _end;
	}

	// 再検索
	if (Focus == FCS_SEARCH) {
		DWCi_SEARCHlEnd();
		DWCi_SetParam(PRM_STEP_NONE, PRM_BTN_START);
		DWCi_ChangeScene(DWCi_SceneSetSearch);
		goto  _end;
	}

	// アクセスポイント決定
	DWCi_SETTINGlSetSsid((char*)MemSsal->info[MemSsal->apIdx].ssid);
	DWCi_SetParam(PRM_STEP_NONE, 0);
	if (MemSsal->info[MemSsal->apIdx].wep) {
		DWCi_SetParam (PRM_STEP_NONE, SSTC_PRM3_WAY);
		DWCi_SetParam2(EDIT_WEP, EDIT_SEARCH);
		DWCi_ChangeScene(DWCi_SceneSetEdit32);
	}
	else {
		DWCi_SetParam(PRM_STEP_NONE, SSTC_PRM3_WAY);
		DWCi_SetParam2(NULL, SSTC_PRM3_WAY);
		DWCi_ChangeScene(DWCi_SceneSetTestConfirm);
	}

	// メモリ解放
_end :
	DWCi_HEAPlFree(MemSsal);
}


//-----------------------------------------------------------------------------
// 機能 : アクセスポイント情報描画
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  drawApInfo()
{
	int  idx = FX_DivS32(Pos, H_CELL);
	int  num = MemSsal->apNum;
	int  n;
	int  i;

	DWCi_FNTlClear(MemSsal->canv, FNT_NULL);
	if (num > 5)  num = 5;

	for (i = 0, n = idx; i < num; ++ i, ++ n) {
		drawAp(n, i);
	}
	for (i = 0, n = idx; i < num; ++ i, ++ n) {
		drapApObj(n, i);
	}
	DWCi_FNTlRenewBg(MemSsal->canv);
	setOffset();
}
//-----------------------------------------------------------------------------
// 機能 : アクセスポイント情報を 1つ描画
// 引数 : ap      - アクセスポイントのインデックス
//        column  - 描画先の欄
// 返値 :
//-----------------------------------------------------------------------------
static void  drawAp(int ap, int column)
{
	int      len = DWCi_STRlNLen((char*)MemSsal->info[ap].ssid, 32);
	int      y   = column * H_CELL;
	int      n;
	int      i;
	wchar_t  buf[17];

	if (ap >= MemSsal->apNum)  return;
	if (len <= 16)  y += 6;

	MI_CpuClear8(buf, sizeof(buf));
	n = (len <= 16) ?  len : 16;
	for (i = 0; i < n; ++ i)  buf[i] = MemSsal->info[ap].ssid[i];
	DWCi_FNTlDrawStringEx(MemSsal->canv, 10, y, FNT_BLACK, 10, buf, FNT_S);
	if (len <= 16)  return;

	MI_CpuClear8(buf, sizeof(buf));
	y += 12;
	n  = len - 16;
	for (i = 0; i < n; ++ i)  buf[i] = MemSsal->info[ap].ssid[i + 16];
	DWCi_FNTlDrawStringEx(MemSsal->canv, 10, y, FNT_BLACK, 10, buf, FNT_S);
}

//-----------------------------------------------------------------------------
// 機能 : アクセスポイント情報 OBJ 描画
// 引数 : ap      - アクセスポイントのインデックス
//        column  - 描画先の欄
// 返値 :
//-----------------------------------------------------------------------------
static void  drapApObj(int ap, int column)
{
	if (ap >= MemSsal->apNum)  return;

	// WEP キー
	DWCi_OBJlSetName(MemSsal->objWep[column]
	               , MemSsal->nameWep[MemSsal->info[ap].wep]);

	// リンク強度
	DWCi_OBJlSetName(MemSsal->objLevel[column]
	               , MemSsal->nameLv[MemSsal->info[ap].level]);
}

//-----------------------------------------------------------------------------
// 機能 : オフセットを設定
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  setOffset()
{
	int  y   = (OFS_WINDOW + 4) - FX_ModS32(Pos, H_CELL);
	int  num = MemSsal->apNum;
	int  i;

	if (num > 5)  num = 5;
	for (i = 0; i < num; ++ i, y += H_CELL) {
		DWCi_OBJlSetPosition(MemSsal->objWep  [i], WEP_X  , (y - 2));
		DWCi_OBJlSetPosition(MemSsal->objLevel[i], LEVEL_X, (y + 1));
	}
	MemSsal->renew = true;
}

//-----------------------------------------------------------------------------
// 機能 : ウィンドウ上昇タスク
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskUp(TASK task, void* work)
{
	#pragma  unused(task)
	#pragma  unused(work)

	int  def;
	int  pos;

	DWCi_SBlDisable();
	DWCi_FOCUSlDelete();
	if (Pos > SCROLL_INTERVAL)  Pos -= SCROLL_INTERVAL;
	else                        Pos  = 0;
	def = FX_ModS32(Pos, H_CELL);
	if (def == (H_CELL - SCROLL_INTERVAL)) {
		drawApInfo();
		return;
	}
	else {
		if (def > (H_CELL - SCROLL_INTERVAL)) {
			Pos += (H_CELL - def);
			def  = 0;
		}
		setOffset();
	}
	if (def)  return;
	pos = FX_DivS32((Pos * MemSsal->distBar), MemSsal->distScroll);
	DWCi_SBlSet(pos);
	DWCi_SBlEnable();
	dispFocus();
	MemSsal->task = NULL;
	DWCi_TSKlDelete(TSK_MAIN, task);
}

//-----------------------------------------------------------------------------
// 機能 : ウィンドウ下降タスク
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskDown(TASK task, void* work)
{
	#pragma  unused(task)
	#pragma  unused(work)

	int  def;
	int  pos;

	DWCi_SBlDisable();
	DWCi_FOCUSlDelete();
	Pos += SCROLL_INTERVAL;
	def = FX_ModS32(Pos, H_CELL);
	if (def >= SCROLL_INTERVAL) {
		setOffset();
		return;
	}
	Pos -= def;
	drawApInfo();
	pos = FX_DivS32((Pos * MemSsal->distBar), MemSsal->distScroll);
	DWCi_SBlSet(pos);
	DWCi_SBlEnable();
	dispFocus();
	MemSsal->task = NULL;
	DWCi_TSKlDelete(TSK_MAIN, task);
}

//-----------------------------------------------------------------------------
// 機能 : V ブランク中タスク
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskVBlank(TASK task, void* work)
{
	#pragma  unused(task)
	#pragma  unused(work)

	int  ost;

	if (! MemSsal->renew)  return;

	ost = FX_ModS32(Pos, H_CELL) - OFS_WINDOW;
	G2_SetBG0Offset(0, ost);
	G2_SetBG2Offset(0, ost);
	MemSsal->renew = false;
}

//-----------------------------------------------------------------------------
// 機能 : フォーカス描画
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  dispFocus()
{
	int  kind;

	if (Focus < FCS_SEARCH)  kind = FOCUS_KIND_OPTION;
	else                     kind = FOCUS_KIND_RECT;
	DWCi_FOCUSlDisp(kind, R_FOCUS[Focus].l, R_FOCUS[Focus].r
		          , R_FOCUS[Focus].t);
}

//-----------------------------------------------------------------------------
// 機能 : フォーカス移動
// 引数 : dir  - 方向
// 返値 :
//-----------------------------------------------------------------------------
static void  moveFocus(int dir)
{
	bool  move = true;

	switch (Focus) {
		case  FCS_0 :
			if (dir == TOP) {
				if (Pos == 0) {
					Focus = FCS_SEARCH;
				}
				else {
					DWCi_SNDlPlay(NCS_SE_SCROLL);
					MemSsal->task = DWCi_TSKlForm(TSK_MAIN, taskUp, NULL, 120);
					return;
				}
			}
			else {
				if (MemSsal->apNum > 1) ++ Focus;
				else                    move = false;
			}
			break;
		case  FCS_1 :
		case  FCS_2 :
			if (dir == TOP) {
				-- Focus;
			}
			else {
				if (MemSsal->apNum > (Focus + 1)) ++ Focus;
				else                              move = false;
			}
			break;
		case  FCS_3 :
			if (dir == TOP) {
				-- Focus;
				break;
			}
			scrollDown();
			return;
		case  FCS_SEARCH :
			if (dir == TOP) {
				move = false;
				break;
			}
			else {
				Pos   = 0;
				Focus = FCS_0;
				drawApInfo();
				DWCi_SBlSet(0);
			}
			break;
	}

	if (! move) {
		if (! MemSsal->sound[1]) {
			DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			MemSsal->sound[1] = true;
		}
		return;
	}
	DWCi_SNDlPlay(NCS_SE_MENU_CURSOR);
	dispFocus();
}

//-----------------------------------------------------------------------------
// 機能 : 上へスクロール
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  scrollUp()
{
	if (Pos == 0) {
		if (! MemSsal->sound[1]) {
			DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			MemSsal->sound[1] = true;
		}
		return;
	}
	DWCi_SNDlPlay(NCS_SE_SCROLL);
	MemSsal->task = DWCi_TSKlForm(TSK_MAIN, taskUp, NULL, 120);
}
//-----------------------------------------------------------------------------
// 機能 : 下へスクロール
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  scrollDown()
{
	if (   (Pos == MemSsal->distScroll)
		|| (MemSsal->apNum <= 4))
	{
		if (! MemSsal->sound[1]) {
			DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			MemSsal->sound[1] = true;
		}
		return;
	}
	DWCi_SNDlPlay(NCS_SE_SCROLL);
	MemSsal->task = DWCi_TSKlForm(TSK_MAIN, taskDown, NULL, 120);
}

//-----------------------------------------------------------------------------
// 機能 : ボタン押下表示
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  dispPushButton()
{
	const u8  PALETTE[] = { 2 };

	DWCi_SCREENlCopyPalette(MemSsal->pltt, PALETTE[0], PALETTE[0]);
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
	DWCi_BTNlEnable();
	DWCi_SBlEnable();
	DWCi_ChangeScene(procScene);
}

///////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////
//                                                                           //
//  ダミーデータ                                                             //
//                                                                           //
///////////////////////////////////////////////////////////////////////////////
#ifdef  CS_DEBUG_AP
static APINFO  AP_INFO[] =
{
	//  0
	{
		"0123456789012345678901234567890",
		{ 1, },
		3,
		SEARCH_WEP_NO,
	},
	//  1
	{
		"WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW",
		{ 1, },
		2,
		SEARCH_WEP_YES,
	},
	//  2
	{
		"0~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~",
		{ 1, },
		1,
		SEARCH_WEP_OTHER,
	},
	//  3
	{
		"oosaka",
		{ 1, },
		0,
		SEARCH_WEP_NO,
	},
	//  4
	{
		"nagano",
		{ 1, },
		3,
		SEARCH_WEP_YES,
	},
	//  5
	{
		"ibaraki",
		{ 1, },
		2,
		SEARCH_WEP_YES,
	},
	//  6
	{
		"saitama",
		{ 1, },
		1,
		SEARCH_WEP_NO,
	},
	//  7
	{
		"tokyo",
		{ 1, },
		0,
		SEARCH_WEP_OTHER,
	},
	//  8
	{
		"chiba",
		{ 1, },
		3,
		SEARCH_WEP_NO,
	},
	//  9
	{
		"fukushima",
		{ 1, },
		1,
		SEARCH_WEP_YES,
	},
	// 10
	{
		"99999999998888888888",
		{ 1, },
		3,
		SEARCH_WEP_OTHER,
	},
	// 11
	{
		"aomori",
		{ 1, },
		2,
		SEARCH_WEP_NO,
	},
	// 12
	{
		"hokkaido",
		{ 1, },
		1,
		SEARCH_WEP_YES,
	},
	// 13
	{
		"akita",
		{ 1, },
		0,
		SEARCH_WEP_NO,
	},
	// 14
	{
		"miyagi",
		{ 1, },
		3,
		SEARCH_WEP_OTHER,
	},
	// 15
	{
		"kumamoto",
		{ 1, },
		2,
		SEARCH_WEP_YES,
	},
	// 16
	{
		"fukuoka",
		{ 1, },
		1,
		SEARCH_WEP_NO,
	},
	// 17
	{
		"yamaguchi",
		{ 1, },
		0,
		SEARCH_WEP_OTHER,
	},
	// 18
	{
		"shimane",
		{ 1, },
		3,
		SEARCH_WEP_YES,
	},
	// 19
	{
		"gifu",
		{ 1, },
		1,
		SEARCH_WEP_NO,
	},
};
#endif         // CS_DEBUG_AP
