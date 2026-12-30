/*****************************************************************************/
/*                                                                           */
/*  設定-設定内容リスト                                                      */
/*      sceneSetList.c                                                       */
/*          ver. 1.9                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[9] 2005.09.16 15:19
	接続テスト時にネットマスクが入らないバグを修正

	[8] 2005.09.12 16:20
	キー入力を変更

	[7] 2005.09.10 11:40
	フェード処理を変更

	[6] 2005.09.09 22:56
	位置修正

	[5] 2005.09.08 10:34
	アイコン位置を修正

	[4] 2005.09.07 14:28
	strlen を変更

	[3] 2005.09.06 10:48
	スクロールバーのサウンドを変更

	[2] 2005.09.05 12:57
	スクロール処理を変更

	[1] 2005.09.03 16:17
	メッセージ修正

	[0] 2005.08.15 13:01
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// スクロール間隔
#define  SCROLL_INTERVAL    6
// 描画フレーム間隔
#define  DISP_INTERVAL      4

// 押下表示フレーム数
#define  PUSH_FRAME        20

// 編集ボタン領域
static const AREA  A_EDIT   = { 204,  52,  28,  24 };
// するボタン領域
static const AREA  A_YES    = { 192,  52,  44,  24 };
// しないボタン領域
static const AREA  A_NO     = { 143,  52,  44,  24 };
// ボタン領域
static const RECT  R_BUTTON[] =
{
	{ 132,  27, 252,  44 },    // 接続テスト
	{ 132, 172, 252, 189 },    // 設定確定
	{   4, 172, 124, 189 },    // キャンセル
};

// フォーカス座標
static const RECT  R_FOCUS[] =
{
	{ 200,  49, 224,  77 },    // 編集ボタン
	{ 188,  49, 224,  77 },    // するボタン
	{ 139,  49, 175,  77 },    // しないボタン
	{ 130,  24, 238,  44 },    // 接続テスト
	{ 130, 169, 238, 189 },    // 設定確定
	{   2, 169, 110, 189 },    // キャンセル
};

// アイコン X 座標
#define  X_ICON    38

//=============================================================================
// 定義
//=============================================================================
// ウィンドウまでのオフセット
#define  OFS_WINDOW      51
// セルの高さ
#define  H_CELL          29
// スクロールする距離
#define  DIST_SCROLL    145
// バーの移動距離
#define  DIST_BAR        55

// 欄の種類
enum {
	CLM_SSID,                  // SSID
	CLM_WEP,                   // WEP キー
	CLM_IPAUTO,                // IP アドレス自動取得
	CLM_IP,                    // IP アドレス
	CLM_MASK,                  // ネットマスク
	CLM_GATEWAY,               // デフォルトルータ
	CLM_DNSAUTO,               // DNS 自動取得
	CLM_DNSP,                  // プライマリ DNS
	CLM_DNSS,                  // セカンダリ DNS
};
// フォーカス位置
enum {
	FCS_SSID,                  // SSID 編集
	FCS_WEP,                   // WEP キー編集
	FCS_IPAUTO_YES,            // IP アドレス自動取得する
	FCS_IPAUTO_NO,             // IP アドレス自動取得しない
	FCS_IP,                    // IP アドレス編集
	FCS_MASK,                  // ネットマスク編集
	FCS_GATEWAY,               // デフォルトルータ編集
	FCS_DNSAUTO_YES,           // DNS 自動取得する
	FCS_DNSAUTO_NO,            // DNS 自動取得しない
	FCS_DNSP,                  // プライマリ DNS 編集
	FCS_DNSS,                  // セカンダリ DNS 編集
	FCS_TEST,                  // 接続テスト
	FCS_ENTER,                 // 設定確定
	FCS_CANCEL,                // キャンセル
	FCS_NONE,                  //
};

// オブジェの種類
enum {
	OB_EDIT,                   // 編集
	OB_YES_Y,                  // する - 選択
	OB_YES_N,                  // する - 未選択
	OB_NO_Y,                   // しない - 選択
	OB_NO_N,                   // しない - 未選択
};
enum {
	OB_NORMAL,                 // 通常
	OB_PUSH,                   // 押下
	OB_DISABLE,                // 不可
};

//=============================================================================
// 構造体
//=============================================================================
// 押下処理
typedef struct  tagPUSH {
	TASK  task;                // タスクハンドラ
	u8    count[4];            // カウンタ
}  PUSH;

// メモリ
typedef struct  tagMEMSSL {
	PUSH     push;             // 押下処理
	FLE      back;             // 背景スクリーンデータファイル
	FLE      pltt[2];          // 押下スクリーンファイル
	FNTCANV  canv;             // BG 表示キャンバス
	OBJ      obj[7];           // OBJ
	OBJ      icon;             // アイコン
	TASK     task;             // タスクハンドラ
	TASK     taskV;            // V ブランクタスクハンドラ
	u8       choose;           // 選択
	u8       disp;             // 描画間隔カウンタ
	u8       focusLast;        // フォーカス前回位置
	u8       lastDns;          // 前回の DNS 自動取得
	bool     renew;            // ウィンドウ更新フラグ
	bool     scroll;           // スクロールバー移動中
	bool     sound[2];         // サウンドフラグ
}  MEMSSL;

//=============================================================================
// データ
//=============================================================================
// 欄スクリーンの Y 座標オフセット
static const u8  OFS_BACK[] = { 0, 5, 2, 7, 4, 1, 6, 3, 0 };

// 欄スクリーンデータ開始位置
static const u16  BACK_POS[] = { 0, 96, 224, 320, 448, 576, 672, 800, 928 };

// セルインデックス
static const u8  CELL_IDX[][3] =
{
	{ 0          , CELL_B_EDIT_P, CELL_B_EDIT_N },
	{ CELL_B_YES1, CELL_B_YES1_P, CELL_B_YES_N  },
	{ 0          , CELL_B_YES_P , CELL_B_YES_N  },
	{ CELL_B_NO1 , CELL_B_NO1_P , 0             },
	{ 0          , CELL_B_NO_P  , 0             },
};

// 欄からフォーカス位置への変換テーブル
static const u8  CLM2FCS_TBL[] =
{
	FCS_SSID, FCS_WEP, FCS_NONE, FCS_IP, FCS_MASK, FCS_GATEWAY,
	FCS_NONE, FCS_DNSP, FCS_DNSS
};
// フォーカス位置から欄への変換テーブル
static const u8  FCS2CLM_TBL[] =
{
	CLM_SSID, CLM_WEP, CLM_IPAUTO, CLM_IPAUTO, CLM_IP, CLM_MASK, CLM_GATEWAY,
	CLM_DNSAUTO, CLM_DNSAUTO, CLM_DNSP, CLM_DNSS,
};

// 文字位置
static const s8  MSG_IDX[] = { -1, 35, 39, -1, 35, 47, -1 };

//=============================================================================
// 変数
//=============================================================================
static MEMSSL*  MemSsl;        // メモリ
static u16      Pos;           // ウィンドウ表示位置
static u8       RetScene;      // 戻りシーン
static u8       Focus;         // フォーカス位置
static u8       FocusClm;      // フォーカス欄位置

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// グラフィック初期化
static void  initGraphics();
// パラメータ計算
static void  calcParam();
// 初期化
static void  procInit ();
static void  procInit1();
// シーン処理
static void  procScene();
// 入力処理
static void  input();
// ウィンドウ内ボタン入力処理
static bool  inputWinButton();
// ボタン入力処理
static void  pushWinButton(int focus);
// IP 自動取得押下処理
static void  pushIpAuto(bool yes);
// DNS 自動取得押下処理
static void  pushDnsAuto(bool yes);
// 画面描画
static void  draw();
// シーン終了処理
static void  endScene ();
static void  endScene1();
static void  endScene2();
// ウィンドウ内描画
static void  drawWindow();
// 各欄の文字描画
static void  drawColumnChar(int column, int idx);
// 各欄の OBJ 表示
static void  drawColumnObj(int column, int idx);
// ボタンが押せるか
static bool  isEnablePush(int area);
// OBJ 表示
static void  dispObj(int kind, int st, int idx);
// 文字列描画
static void  drawString(const u8* txt, int idx);
// アドレス描画
static void  drawAddress(const u8* addr, int idx);
// オフセットを設定
static void  setOffset();
// ウィンドウ内ボタンが押されたか？
static int  isPush();
// 項目の位置インデックスを計算
static int  calcColumnIdx(int clm);
// 位置インデックスの項目を計算
static int  calcIdxColumn(int idx);
// ウィンドウ上昇タスク
static void  taskUp(TASK task, void* work);
// ウィンドウ下降タスク
static void  taskDown(TASK task, void* work);
// V ブランク中タスク
static void  taskVBlank(TASK task, void* work);
// フォーカス描画
static void  dispFocus();
// フォーカスを適用
static void  applyForcus();
// フォーカスを適用 1
static void  applyForcus1(int focus);
// フォーカス移動
static void  moveFocus(int dir);
// ボタン押下表示
static void  dispPushButton();
// ボタン戻り描画
static inline void  dispReturnButton();
// 押下カウントタスク
static void  taskPushCount(TASK task, void* work);
// はい, いいえボタン押下
static void  pushButtonYesNo();
// 入力内容が正しいか？
static bool  isCorrect();
// エラー表示シーン
static void  procError ();
static void  procError1();

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 設定-設定内容リストシーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneSetList()
{
	const SETTINGINFO*  info = DWCi_SETTIGNlGet();
	int                 i;

	// メモリ確保
	MemSsl = DWCi_HEAPlAllocEx(sizeof(MEMSSL), 4);
	MemSsl->lastDns   = info->dnsAuto;
	MemSsl->focusLast = FCS_ENTER;
	// パラメータ計算
	calcParam();
	// グラフィック初期化
	initGraphics();
	// コメント表示
	if (RetScene == SSL_RET_AP) {
		DWCi_COMMENTlDispEx(MSG_SET_072, MSG_IDX[DWCi_Language()]
		                  , (info->idx + 1));
	}
	else {
		DWCi_COMMENTlDisp(MSG_SET_098);
	}
	// ステップ開始
	DWCi_CMNlStep(STEP_2);
	// 見出し読み込み
	DWCi_HLlLoadList();
	// スクロールバー初期化
	DWCi_SBlInit(SB_KIND_30, 85, 241, 65, (Pos * DIST_BAR / DIST_SCROLL));
	// BG フォントキャンバス作成
	MemSsl->canv = DWCi_FNTlFormBgEx(LCD_BOTTOM, FNT_S);

	// OBJ 初期化
	for (i = 0; i < 7; ++ i) {
		MemSsl->obj[i] = DWCi_CEINlSetExObj(LCD_BOTTOM, CELL_IDX[0][1]);
	}
	switch (info->ap.setType) {
		case  DWC_SETTYPE_AOSS :
			MemSsl->icon = DWCi_CEINlSetExObj(LCD_BOTTOM, CELL_B_ICON_AOSS);
			DWCi_OBJlSetPriority(MemSsl->icon, 3);
			break;
		case  DWC_SETTYPE_RAKURAKU :
			MemSsl->icon = DWCi_CEINlSetExObj(LCD_BOTTOM, CELL_B_ICON_RAKU);
			DWCi_OBJlSetPriority(MemSsl->icon, 3);
			break;
	}

	// V ブランクタスクの設定
	MemSsl->taskV = DWCi_TSKlForm(TSK_VBLANK, taskVBlank, NULL, 110);
	// 押下カウントタスクの設定
	MemSsl->push.task = DWCi_TSKlForm(TSK_MAIN, taskPushCount, NULL, 120);

	drawWindow();
	dispFocus();

	#ifdef  CS_DEBUG
	{
		const DWCApInfo*  info = &DWCi_SETTIGNlGet()->ap;
		const u8*         d    = info->wep[0];

		DWC_Printf(DWC_REPORTFLAG_UTIL
			    , "WEP  : %02X %02X %02X %02X %02X %02X %02X %02X\n"
			      "       %02X %02X %02X %02X %02X %02X %02X %02X\n"
				  "MODE : %d\n"
				, d[ 0], d[ 1], d[ 2], d[ 3], d[ 4], d[ 5], d[ 6], d[ 7]
				, d[ 8], d[ 9], d[10], d[11], d[12], d[13], d[14], d[15]
				, info->wepMode);
	}
	#endif     // CS_DEBUG

	DWCi_ChangeScene(procInit);
}
//-----------------------------------------------------------------------------
// 機能 : グラフィック初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initGraphics()
{
	const char  SCR_BACK [] = "char/jb3ListBack.nsc.l";
	const char  PLLT[]      = "char/ybBgStep2.ncl.l";
	const char  PLLT_PUSH[] = "char/ybBgStep21.ncl.l";

	char*  n;

	G2_SetBG2ControlText(GX_BG_SCRSIZE_TEXT_256x256
		               , GX_BG_COLORMODE_16
				       , GX_BG_SCRBASE_0x7000
				       , GX_BG_CHARBASE_0x18000);

	DWCi_CMNlLoadResource("char/ybObjKb.ncl.l"   , GX_LoadOBJPltt);
	DWCi_CMNlLoadResource("char/jbBgStep2.ncg.l" , GX_LoadBG3Char);
	DWCi_CMNlLoadResource("char/jbBgStep21.ncg.l", GX_LoadBG2Char);
	DWCi_CMNlLoadResource(PLLT                   , GX_LoadBGPltt);
	DWCi_CMNlLoadResource("char/jb3List.nsc.l"   , GX_LoadBG3Scr);

	n = DWCi_Char(SCR_BACK);
	MemSsl->back = DWCi_ARClRead(n, NULL);
	DWCi_SCREENlInit(MemSsl->back);
	DWCi_SCREENlRenew();

	n = DWCi_Char(PLLT);
	MemSsl->pltt[0] = DWCi_ARClRead(n, NULL);
	n = DWCi_Char(PLLT_PUSH);
	MemSsl->pltt[1] = DWCi_ARClRead(n, NULL);

	G2S_SetBG0Priority(3);
	G2S_SetBG1Priority(3);
	G2_SetBG0Priority (3);
	G2_SetBG1Priority (2);
	G2_SetBG2Priority (3);
	G2_SetBG3Priority (2);
}
//-----------------------------------------------------------------------------
// 機能 : パラメータ計算
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  calcParam()
{
	const SETTINGINFO*  info = DWCi_SETTIGNlGet();
	int                 clm;

	DWCi_GetParam2(NULL, &clm);
	if (clm == SSL_CLM_SSID) {
		Pos      = 0;
		Focus    = FCS_SSID;
		FocusClm = 0;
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
}
//=============================================================================
// 機能 : 入力処理
// 引数 :
// 返値 :
//=============================================================================
static void  input()
{
	if (MemSsl->task)    return;
	if (MemSsl->scroll)  return;

	// ウィンドウ内ボタン入力処理
	if (inputWinButton())  return;

	// キー
	if (DWCi_IPTlCheckTrigger(PAD_BUTTON_A)) {
		pushWinButton(Focus);
	}
	else if (DWCi_IPTlCheckTrigger(PAD_BUTTON_B)) {
		DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
		MemSsl->choose = FCS_CANCEL;
		DWCi_ChangeScene(endScene);
	}
	else if (DWCi_IPTlCheckRepeat(PAD_BUTTON_L)) {
		if (Pos == DIST_SCROLL) {
			if (! MemSsl->sound[1]) {
				DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
				MemSsl->sound[1] = true;
			}
			return;
		}
		DWCi_SNDlPlay(NCS_SE_SCROLL);
		MemSsl->task = DWCi_TSKlForm(TSK_MAIN, taskDown, NULL, 120);
	}
	else if (DWCi_IPTlCheckRelease(PAD_BUTTON_L)) {
		MemSsl->sound[1] = false;
	}
	else if (DWCi_IPTlCheckRepeat(PAD_BUTTON_R)) {
		if (Pos == 0) {
			if (! MemSsl->sound[1]) {
				DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
				MemSsl->sound[1] = true;
			}
			return;
		}
		DWCi_SNDlPlay(NCS_SE_SCROLL);
		MemSsl->task = DWCi_TSKlForm(TSK_MAIN, taskUp, NULL, 120);
	}
	else if (DWCi_IPTlCheckRelease(PAD_BUTTON_R)) {
		MemSsl->sound[1] = false;
	}
	else if (DWCi_IPTlCheckRepeat(PAD_KEY_UP)) {
		moveFocus(TOP);
	}
	else if (DWCi_IPTlCheckRelease(PAD_KEY_UP)) {
		MemSsl->sound[1] = false;
	}
	else if (DWCi_IPTlCheckRepeat(PAD_KEY_DOWN)) {
		moveFocus(BOTTOM);
	}
	else if (DWCi_IPTlCheckRelease(PAD_KEY_DOWN)) {
		MemSsl->sound[1] = false;
	}
	else if (DWCi_IPTlCheckRepeat(PAD_KEY_LEFT)) {
		moveFocus(LEFT);
	}
	else if (DWCi_IPTlCheckRepeat(PAD_KEY_RIGHT)) {
		moveFocus(RIGHT);
	}
}
//-----------------------------------------------------------------------------
// 機能 : ウィンドウ内ボタン入力処理
// 引数 :
// 返値 : bool  - true : 押された / false : 押されていない
//-----------------------------------------------------------------------------
static bool  inputWinButton()
{
	const SETTINGINFO*  info = DWCi_SETTIGNlGet();
	int                 area = isPush();

	if (area == FCS_NONE)  return  false;

	if (! isEnablePush(area)) {
		DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
		return  true;
	}
	applyForcus1(area);
	switch (area) {
		case  FCS_IPAUTO_YES :
		case  FCS_IPAUTO_NO :
		case  FCS_DNSAUTO_YES :
		case  FCS_DNSAUTO_NO :
			pushButtonYesNo();
	}
	pushWinButton(area);
	return  true;
}
//-----------------------------------------------------------------------------
// 機能 : ボタン入力処理
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  pushWinButton(int focus)
{
	if (! isEnablePush(focus)) {
		DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
		return;
	}

	switch (focus) {
		case  FCS_IPAUTO_YES :
		case  FCS_IPAUTO_NO  :
			DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
			pushIpAuto((bool)((focus - FCS_IPAUTO_YES) ^ 1));
			return;
		case  FCS_DNSAUTO_YES :
		case  FCS_DNSAUTO_NO  :
			DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
			pushDnsAuto((bool)((focus - FCS_DNSAUTO_YES) ^ 1));
			return;
	}

	MemSsl->choose = (u8)focus;
	if ((focus == FCS_TEST) || (focus == FCS_ENTER)) {
		dispPushButton();
		if (! isCorrect()) {
			DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			DWCi_WINlInit(MSG_EMSG_029_01, WIN_TYPE_YES1, true);
			DWCi_ChangeScene(procError);
			return;
		}
		if (focus == FCS_TEST)  DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
		else                    DWCi_SNDlPlay(NCS_SE_MENU_CH_DECIDE);
	}
	else if (focus == FCS_CANCEL) {
		dispPushButton();
		DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
	}
	else {
		DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
		dispObj(OB_EDIT, OB_PUSH, calcColumnIdx(FCS2CLM_TBL[focus]));
		setOffset();
	}
	DWCi_SBlDisable();
	DWCi_ChangeScene(endScene);
}

//-----------------------------------------------------------------------------
// 機能 : IP 自動取得押下処理
// 引数 : yes  - true : する / false : しない
// 返値 :
//-----------------------------------------------------------------------------
static void  pushIpAuto(bool yes)
{
	const SETTINGINFO*  info = DWCi_SETTIGNlGet();
	bool  dns;

	if (info->ipAuto == yes)  return;

	if (yes) {
		dns = MemSsl->lastDns;
	}
	else {
		MemSsl->lastDns = info->dnsAuto;
		dns             = false;
	}
	DWCi_SETTINGlSetIpAuto (yes);
	DWCi_SETTINGlSetDnsAuto(dns);
	drawWindow();
}
//-----------------------------------------------------------------------------
// 機能 : DNS 自動取得押下処理
// 引数 : yes  - true : する / false : しない
// 返値 :
//-----------------------------------------------------------------------------
static void  pushDnsAuto(bool yes)
{
	const SETTINGINFO*  info = DWCi_SETTIGNlGet();

	if (info->dnsAuto == yes)  return;

	MemSsl->lastDns = yes;
	DWCi_SETTINGlSetDnsAuto(yes);
	drawWindow();
}

//=============================================================================
// 機能 : 画面描画
// 引数 :
// 返値 :
//=============================================================================
static void  draw()
{
	int  def;

	if (MemSsl->task)  return;

	if (MemSsl->disp)  -- MemSsl->disp;
	// スクロールバー
	switch (DWCi_SBlGetState()) {
		case  SB_ST_TOUCH :
			MemSsl->scroll = true;
			break;
		case  SB_ST_MOVE :
			if (MemSsl->disp)  break;
			DWCi_FOCUSlDelete();
			Pos = (u16)(DWCi_SBlGet() * DIST_SCROLL / DIST_BAR);
			drawWindow();
			MemSsl->disp = DISP_INTERVAL;
			break;
		case  SB_ST_RELEASE :
			MemSsl->scroll = false;
			Pos = (u16)(DWCi_SBlGet() * DIST_SCROLL / DIST_BAR);
			DWCi_SNDlPlay(NCS_SE_SCROLL);
			drawWindow();
			if ((def = FX_ModS32(Pos, H_CELL)) == 0) {
				applyForcus();
				break;
			}
			else if (def < 16) {
				MemSsl->task = DWCi_TSKlForm(TSK_MAIN, taskUp, NULL, 120);
			}
			else {
				MemSsl->task = DWCi_TSKlForm(TSK_MAIN, taskDown, NULL, 120);
			}
			break;
		case  SB_ST_UP :
			if (Pos == 0) {
				if (! MemSsl->sound[0]) {
					DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
					MemSsl->sound[0] = true;
				}
				break;
			}
			DWCi_SNDlPlay(NCS_SE_SCROLL);
			MemSsl->task = DWCi_TSKlForm(TSK_MAIN, taskUp, NULL, 120);
			break;
		case  SB_ST_DONW :
			if (Pos == DIST_SCROLL) {
				if (! MemSsl->sound[0]) {
					DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
					MemSsl->sound[0] = true;
				}
				break;
			}
			DWCi_SNDlPlay(NCS_SE_SCROLL);
			MemSsl->task = DWCi_TSKlForm(TSK_MAIN, taskDown, NULL, 120);
			break;
		case  SB_ST_UP_U   :
		case  SB_ST_DONW_U :
			MemSsl->sound[0] = false;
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
	DWCi_SBlDisable();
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
	DWCi_EFFlFade(EFF_FADE_WHITE_OUT
		        , LCD_BOTTOM
		        , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_BG3
				| GX_PLANEMASK_OBJ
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
	SETTINGINFO*  info;
	int           ix;
	int           i;

	if (DWCi_EFFlCheck(LCD_TOP) || DWCi_EFFlCheck(LCD_BOTTOM))  return;

	// 押下カウントタスク終了
	DWCi_TSKlDeleteEx(TSK_MAIN, MemSsl->push.task);
	// V ブランクタスク終了
	DWCi_TSKlDeleteEx(TSK_VBLANK, MemSsl->taskV);
	// OBJ 消去
	for (i = 0; i < 7; ++ i)  DWCi_OBJlDelete(MemSsl->obj[i]);
	if (MemSsl->icon)  DWCi_OBJlDelete(MemSsl->icon);
	// スクロールバー終了
	DWCi_SBlEnd();
	// BG フォントキャンバス消去
	DWCi_FNTlDeleteBgLcd(LCD_BOTTOM);
	// フォーカス消去
	DWCi_FOCUSlDelete();
	// コメント消去
	if (MemSsl->choose != FCS_ENTER)  DWCi_COMMENTlDelete();
	// スクリーンデータ終了
	DWCi_SCREENlEnd();
	DWCi_ARClRelease(MemSsl->back);
	// パレット破棄
	for (i = 0; i < 2; ++ i)  DWCi_ARClRelease(MemSsl->pltt[i]);

	DWCi_CMNlLoadResource("char/ybObjMain.ncl.l", GX_LoadOBJPltt);
	DWCi_GXlInvisible(LCD_TOP, GX_PLANEMASK_BG0);
	DWCi_GXlInvisible(LCD_BOTTOM
		            , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_BG3
				    | GX_PLANEMASK_OBJ);
	G2_SetBG0Offset(0, 0);
	G2_SetBG2Offset(0, 0);
	G2_SetBG2ControlText(GX_BG_SCRSIZE_TEXT_256x256
		               , GX_BG_COLORMODE_16
				       , GX_BG_SCRBASE_0x7000
				       , GX_BG_CHARBASE_0x10000);

	switch (MemSsl->choose) {
		case  FCS_SSID :
		case  FCS_WEP  :
			DWCi_SetParam2(MemSsl->choose, EDIT_LIST);
			DWCi_SetParam(PRM_STEP_CHANGE, NULL);
			DWCi_ChangeScene(DWCi_SceneSetEdit32);
			break;
		case  FCS_IP      :
		case  FCS_MASK    :
		case  FCS_GATEWAY :
		case  FCS_DNSP    :
		case  FCS_DNSS    :
			ix = MemSsl->choose - FCS_IP;
			if (MemSsl->choose >= FCS_DNSP) ix -= 2;
			DWCi_SetParam (PRM_STEP_CHANGE, NULL);
			DWCi_SetParam2(ix, NULL);
			DWCi_ChangeScene(DWCi_SceneSetEditAddress);
			break;
		case  FCS_TEST :
			info = (SETTINGINFO*)DWCi_SETTIGNlGet();
			info->ap.netmask = DWCi_BACKUPlConvMaskCidr(info->netmask);
			if (info->ipAuto) {
				MI_CpuClear8(info->ap.ip     , 0x04);
				MI_CpuClear8(info->ap.gateway, 0x04);
				MI_CpuClear8(info->netmask   , 0x04);
				info->ap.netmask = 0;
			}
			if (info->dnsAuto) {
				MI_CpuClear8(info->ap.dns    , 0x08);
			}
			DWCi_SetParam (PRM_STEP_CHANGE, PRM_BTN_NONE);
			DWCi_SetParam2(NULL, SSTC_PRM3_AP);
			DWCi_ChangeScene(DWCi_SceneSetTest);
			break;
		case  FCS_ENTER :
			DWCi_SetParam(PRM_STEP_NONE, PRM_BTN_NONE);
			DWCi_ChangeScene(DWCi_SceneSetListSave);
			break;
		case  FCS_CANCEL :
			if (RetScene == SSL_RET_AP) {
				DWCi_SetParam(PRM_STEP_CHANGE, PRM_BTN_START);
				DWCi_ChangeScene(DWCi_SceneSetSelectAp);
			}
			else {
				DWCi_SETTINGlClearSetting();
				DWCi_SetParam(PRM_STEP_NONE, PRM_BTN_START);
				DWCi_ChangeScene(DWCi_SceneSetSelectWay);
			}
			break;
	}

	// メモリ解放
	DWCi_HEAPlFree(MemSsl);
}

//-----------------------------------------------------------------------------
// 機能 : ウィンドウ内描画
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  drawWindow()
{
	u16*  src;
	int   cell = FX_DivS32(Pos, H_CELL);
	int   idx;
	int   i;

	DWCi_FNTlClear(MemSsl->canv, FNT_NULL);
	for (i = 0, idx = cell; i < 5; ++ i, ++ idx)  drawColumnChar(idx, i);
	src  = (u16*)MemSsl->back + BACK_POS[cell];
	DWCi_SCREENlCopy(src, 0, 30, 19);
	for (i = 0, idx = cell; i < 5; ++ i, ++ idx)  drawColumnObj(idx, i);

	DWCi_SCREENlRenew();
	DWCi_FNTlRenewBg(MemSsl->canv);
	setOffset();
}

//-----------------------------------------------------------------------------
// 機能 : 各欄の文字描画
// 引数 : column  - 欄
//        idx     - 表示位置インデックス
// 返値 :
//-----------------------------------------------------------------------------
static void  drawColumnChar(int column, int idx)
{
	const SETTINGINFO*  info = DWCi_SETTIGNlGet();
	int                 len;
	u8                  buf[33];

	switch (column) {
		case  CLM_SSID :
			drawString(info->ap.ssid[0], idx);
			break;
		case  CLM_WEP :
			switch (info->ap.wepMode) {
				case  DWC_WEP_MODE_NONE :  return;
				case  DWC_WEP_MODE_40   :  len = 10;  break;
				case  DWC_WEP_MODE_104  :  len = 26;  break;
				case  DWC_WEP_MODE_128  :  len = 32;  break;
			}
			if (info->ap.wepNotation == WEP_NOTATION_ASCII)  len /= 2;
			MI_CpuClear8(buf, sizeof(buf));
			memset(buf, '*', (size_t)len);
			drawString(buf, idx);
			break;
		case  CLM_IPAUTO :
			break;
		case  CLM_IP :
			if (info->ipAuto)  break;
			drawAddress(info->ap.ip, idx);
			break;
		case  CLM_MASK :
			if (info->ipAuto)  break;
			drawAddress(info->netmask, idx);
			break;
		case  CLM_GATEWAY :
			if (info->ipAuto)  break;
			drawAddress(info->ap.gateway, idx);
			break;
		case  CLM_DNSAUTO :
			break;
		case  CLM_DNSP :
			if (info->dnsAuto)  break;
			drawAddress(info->ap.dns[0], idx);
			break;
		case  CLM_DNSS :
			if (info->dnsAuto)  break;
			drawAddress(info->ap.dns[1], idx);
			break;
	}
}

//-----------------------------------------------------------------------------
// 機能 : 各欄の OBJ 表示
// 引数 : column  - 欄
//        idx     - 表示位置インデックス
// 返値 :
//-----------------------------------------------------------------------------
static void  drawColumnObj(int column, int idx)
{
	const SETTINGINFO*  info = DWCi_SETTIGNlGet();
	int                 kind, kind1;
	int                 st, st1;

	switch (column) {
		case  CLM_SSID :
		case  CLM_WEP  :
			kind = OB_EDIT;
			st   = OB_NORMAL;
			if (! isEnablePush(FCS_SSID))  st = OB_DISABLE;
			break;
		case  CLM_IPAUTO :
			st = st1 = OB_NORMAL;
			if (info->ipAuto)  kind = OB_YES_Y, kind1 = OB_NO_N;
			else               kind = OB_YES_N, kind1 = OB_NO_Y;
			if (MemSsl->push.count[0])  st  = OB_PUSH;
			if (MemSsl->push.count[1])  st1 = OB_PUSH;
			dispObj(kind1, st1, idx);
			break;
		case  CLM_IP      :
		case  CLM_MASK    :
		case  CLM_GATEWAY :
			kind = OB_EDIT;
			if (info->ipAuto)  st = OB_DISABLE;
			else               st = OB_NORMAL;
			break;
		case  CLM_DNSAUTO :
			st = st1 = OB_NORMAL;
			if (info->dnsAuto) {
				kind = OB_YES_Y, kind1 = OB_NO_N;
			}
			else {
				if (! info->ipAuto)  st = OB_DISABLE;
				kind = OB_YES_N, kind1 = OB_NO_Y;
			}
			if (MemSsl->push.count[2])  st  = OB_PUSH;
			if (MemSsl->push.count[3])  st1 = OB_PUSH;
			dispObj(kind1, st1, idx);
			break;
		case  CLM_DNSP :
		case  CLM_DNSS :
			kind = OB_EDIT;
			if (info->dnsAuto)  st = OB_DISABLE;
			else                st = OB_NORMAL;
			break;
		default :
			kind = OB_EDIT;
			st   = OB_DISABLE;
	}
	dispObj(kind, st, idx);
}

//-----------------------------------------------------------------------------
// 機能 : ボタンが押せるか
// 引数 : area  - エリア
// 返値 : bool  - true : 押せる / false : 押せない
//-----------------------------------------------------------------------------
static bool  isEnablePush(int area)
{
	const SETTINGINFO*  info = DWCi_SETTIGNlGet();
	bool                rs   = true;

	switch (area) {
		case  FCS_DNSAUTO_YES :
			if (! info->ipAuto)  rs = false;
			break;
		case  FCS_SSID :
		case  FCS_WEP  :
			if (   (info->ap.setType == DWC_SETTYPE_AOSS)
				|| (info->ap.setType == DWC_SETTYPE_RAKURAKU))
			{
				rs = false;
			}
			break;
		case  FCS_IP      :
		case  FCS_MASK    :
		case  FCS_GATEWAY :
			if (info->ipAuto)  rs = false;
			break;
		case  FCS_DNSP :
		case  FCS_DNSS :
			if (info->dnsAuto)  rs = false;
	}
	return  rs;
}

//-----------------------------------------------------------------------------
// 機能 : OBJ 表示
// 引数 : kind  - OBJ 種類
//        st    - 状態
//        idx   - 表示位置インデックス
// 返値 :
//-----------------------------------------------------------------------------
static void  dispObj(int kind, int st, int idx)
{
	const u16  X[] = { A_EDIT.l, A_YES.l, A_YES.l, A_NO.l, A_NO.l };

	OBJ*  ob = &MemSsl->obj[idx];

	if ((kind == OB_YES_Y) || (kind == OB_YES_N)) {
		if (calcIdxColumn(idx) == CLM_IPAUTO)  ob = &MemSsl->obj[5];
		else                                   ob = &MemSsl->obj[6];
	}

	if (CELL_IDX[kind][st]) {
		DWCi_CEINlSet(LCD_BOTTOM, CELL_IDX[kind][st], *ob);
		DWCi_OBJlSetPosition(*ob, X[kind], 0);
		DWCi_OBJlSetPriority(*ob, 3);
	}
	else {
		DWCi_OBJlSetPosition(*ob, SCR_W, 0);
	}
}

//-----------------------------------------------------------------------------
// 機能 : 文字列描画
// 引数 : txt  - 文字列
//        idx  - 表示位置インデックス
// 返値 :
//-----------------------------------------------------------------------------
static void  drawString(const u8* txt, int idx)
{
	int      len;
	int      y;
	int      n;
	int      i;
	wchar_t  buf[17];

	MI_CpuClear8(buf, sizeof(buf));
	len = DWCi_STRlNLen((char*)txt, 32);
	n   = (len <= 16) ?  len : 16;
	for (i = 0; i < n; ++ i) {
		if (txt[i] == ' ')  buf[i] = KB_SPACE;
		else                buf[i] = txt[i];
	}
	y = (idx * H_CELL) + 2;
	if (len <= 16)  y += 5;
	DWCi_FNTlDrawStringEx(MemSsl->canv, 72, y, FNT_BLACK, 8, buf, FNT_S);

	if (len <= 16)  return;
	MI_CpuClear8(buf, sizeof(buf));
	n  = len - 16;
	for (i = 0; i < n; ++ i) {
		if (txt[i + 16] == ' ')  buf[i] = KB_SPACE;
		else                     buf[i] = txt[i + 16];
	}
	y += 12;
	DWCi_FNTlDrawStringEx(MemSsl->canv, 72, y, FNT_BLACK, 8, buf, FNT_S);
}

//-----------------------------------------------------------------------------
// 機能 : アドレス描画
// 引数 : addr  - アドレス
//        idx   - 表示位置インデックス
// 返値 :
//-----------------------------------------------------------------------------
static void  drawAddress(const u8* addr, int idx)
{
	int      y = (idx * H_CELL) + 8;
	wchar_t  buf[16];
	char     str[16];

	OS_SNPrintf(str, ARRAY_NUM(str), "%3d.%3d.%3d.%3d"
		   , addr[0], addr[1], addr[2], addr[3]);
	DWCi_STRlConvertStringAsciiToUnicode(buf, str, ARRAY_NUM(buf));
	DWCi_FNTlDrawStringEx(MemSsl->canv, 95, y, FNT_BLACK, 7, buf, FNT_S);
}

//-----------------------------------------------------------------------------
// 機能 : オフセットを設定
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  setOffset()
{
	int  cell = FX_DivS32(Pos, H_CELL);
	int  dif  = OFS_WINDOW - FX_ModS32(Pos, H_CELL) + 1;
	int  cy;
	int  x, y;
	int  i;

	if (MemSsl->icon) {
		if (cell == CLM_SSID)  x = X_ICON;
		else                   x = SCR_W;
		DWCi_OBJlSetPosition(MemSsl->icon, x, dif);
	}

	for (i = 0, cy = dif; i < 5; ++ i, cy += H_CELL) {
		DWCi_OBJlGetPosition(MemSsl->obj[i], &x, &y);
		DWCi_OBJlSetPosition(MemSsl->obj[i], x, cy);
	}

	if (cell <= 2) {
		cy = dif + ((2 - cell) * H_CELL);
		DWCi_OBJlGetPosition(MemSsl->obj[5], &x, &y);
		DWCi_OBJlSetPosition(MemSsl->obj[5], x, cy);
	}
	else {
		DWCi_OBJlSetPosition(MemSsl->obj[5], SCR_W, 0);
	}

	if ((cell >= 2) && (cell <= 6)) {
		cy = dif + ((6 - cell) * H_CELL);
		DWCi_OBJlGetPosition(MemSsl->obj[6], &x, &y);
		DWCi_OBJlSetPosition(MemSsl->obj[6], x, cy);
	}
	else {
		DWCi_OBJlSetPosition(MemSsl->obj[6], SCR_W, 0);
	}

	MemSsl->renew = true;
}

//-----------------------------------------------------------------------------
// 機能 : ウィンドウ内ボタンが押されたか？
// 引数 :
// 返値 : int  - ボタン
//-----------------------------------------------------------------------------
static int  isPush()
{
	#define  IS_YESNO(_cell, _yes, _no)                                       \
	{                                                                         \
		cell = FX_DivS32(Pos, H_CELL);                                        \
		for (i = 0; i < 4; ++ i, ++ cell) {                                   \
			if (cell != _cell)  continue;                                     \
			a    = A_YES;                                                     \
			a.t += H_CELL * i;                                                \
			if (DWCi_TPlCheckATrigger(&a))  return  _yes;                     \
			a    = A_NO;                                                      \
			a.t += H_CELL * i;                                                \
			if (DWCi_TPlCheckATrigger(&a))  return  _no;                      \
			break;                                                            \
		}                                                                     \
	}

	AREA  a;
	int   cell;
	int   i;

	if (! DWCi_TPlCheckTrigger(&DWCi_R_SCR))  return  FCS_NONE;

	// 編集ボタンのチェック
	cell = FX_DivS32(Pos, H_CELL);
	a    = A_EDIT;
	for (i = 0; i < 4; ++ i, ++ cell, a.t += H_CELL) {
		if ((cell == CLM_IPAUTO) || (cell == CLM_DNSAUTO))  continue;
		if (! DWCi_TPlCheckATrigger(&a))  continue;
		return  CLM2FCS_TBL[cell];
	}

	// IP アドレス自動取得のチェック
	IS_YESNO(CLM_IPAUTO, FCS_IPAUTO_YES, FCS_IPAUTO_NO);

	// DSN 自動取得のチェック
	IS_YESNO(CLM_DNSAUTO, FCS_DNSAUTO_YES, FCS_DNSAUTO_NO);

	// 接続テスト, 設定確定
	for (i = 0; i < 3; ++ i) {
		if (! DWCi_TPlCheckTrigger(&R_BUTTON[i]))  continue;
		return  (FCS_TEST + i);
	}

	return  FCS_NONE;
}

//-----------------------------------------------------------------------------
// 機能 : 項目の位置インデックスを計算
// 引数 : int  - 項目
// 返値 : int  - 位置インデックス
//-----------------------------------------------------------------------------
static int  calcColumnIdx(int clm)
{
	int  c = FX_DivS32(Pos, H_CELL);
	int  i;

	for (i = 0; i < 4; ++ i, ++ c) {
		if (c == clm)  return  i;
	}
	return  -1;
}
//-----------------------------------------------------------------------------
// 機能 : 位置インデックスの項目を計算
// 引数 : int  - 位置インデックス
// 返値 : int  - 項目
//-----------------------------------------------------------------------------
static int  calcIdxColumn(int idx)
{
	int  c = FX_DivS32(Pos, H_CELL);

	return  (c + idx);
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

	DWCi_SBlDisable();
	DWCi_FOCUSlDelete();
	if (Pos > SCROLL_INTERVAL)  Pos -= SCROLL_INTERVAL;
	else                        Pos  = 0;
	def = FX_ModS32(Pos, H_CELL);
	if (def == (H_CELL - SCROLL_INTERVAL)) {
		drawWindow();
		return;
	}
	else {
		if (def > (H_CELL - SCROLL_INTERVAL)) {
			Pos += (H_CELL- def);
			def  = 0;
		}
		setOffset();
	}
	if (def)  return;
	DWCi_SBlSet(Pos * DIST_BAR / DIST_SCROLL);
	DWCi_SBlEnable();
	applyForcus();
	MemSsl->task = NULL;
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

	DWCi_SBlDisable();
	DWCi_FOCUSlDelete();
	Pos += SCROLL_INTERVAL;
	def = FX_ModS32(Pos, H_CELL);
	if (def >= SCROLL_INTERVAL) {
		setOffset();
		return;
	}
	Pos -= def;
	drawWindow();
	DWCi_SBlSet(Pos * DIST_BAR / DIST_SCROLL);
	DWCi_SBlEnable();
	applyForcus();
	MemSsl->task = NULL;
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

	int  cell;
	int  oft;

	if (! MemSsl->renew)  return;

	cell = FX_DivS32(Pos, H_CELL);
	oft  = FX_ModS32(Pos, H_CELL) - OFS_WINDOW;
	G2_SetBG0Offset(0, oft);
	G2_SetBG2Offset(0, (oft + OFS_BACK[cell]));
	MemSsl->renew = false;
}

//-----------------------------------------------------------------------------
// 機能 : フォーカス描画
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  dispFocus()
{
	// フォーカスタイプ
	const u8  TYEP[] = { 0, 0, 1, 2, 0, 0, 0, 1, 2, 0, 0, 3, 4, 5, };

	RECT  r;
	int   type = TYEP[Focus];

	if (type >= 3) {
		DWCi_FOCUSlDisp(FOCUS_KIND_RECT, R_FOCUS[type].l
			          , R_FOCUS[type].r, R_FOCUS[type].t);
		return;
	}

	r    = R_FOCUS[type];
	r.t += FocusClm * H_CELL;
	DWCi_FOCUSlDisp(FOCUS_KIND_LIST, r.l, r.r, r.t);
}
//-----------------------------------------------------------------------------
// 機能 : フォーカスを適用
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  applyForcus()
{
	const SETTINGINFO*  info;
	int                 c;

	if (   (Focus == FCS_TEST  )
		|| (Focus == FCS_ENTER )
		|| (Focus == FCS_CANCEL)) {
		dispFocus();
		return;
	}

	info = DWCi_SETTIGNlGet();
	c    = FX_DivS32(Pos, H_CELL) + FocusClm;
	switch (c) {
		case  CLM_IPAUTO :
			if (info->ipAuto)  Focus = FCS_IPAUTO_YES;
			else               Focus = FCS_IPAUTO_NO;
			break;
		case  CLM_DNSAUTO :
			if (info->dnsAuto)  Focus = FCS_DNSAUTO_YES;
			else                Focus = FCS_DNSAUTO_NO;
			break;
		default :
			Focus = CLM2FCS_TBL[c];
	}
	dispFocus();
}
//-----------------------------------------------------------------------------
// 機能 : フォーカスを適用 1
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  applyForcus1(int focus)
{
	Focus    = (u8)focus;
	FocusClm = (u8)calcColumnIdx(FCS2CLM_TBL[focus]);
	dispFocus();
}

//-----------------------------------------------------------------------------
// 機能 : フォーカス移動
// 引数 : dir  - 方向
// 返値 :
//-----------------------------------------------------------------------------
static void  moveFocus(int dir)
{
	#define  FCS_ON    0
	#define  FCS_OFF   1
	#define  FCS_NOT   2

	const SETTINGINFO*  info = DWCi_SETTIGNlGet();
	int                 move = FCS_ON;
	int                 f    = Focus;

	if (   (f == FCS_DNSAUTO_NO)
		&& (! info->ipAuto)
		&& ((dir == LEFT) || (dir == RIGHT)))
	{
		return;
	}

	switch (f) {
		case  FCS_SSID :
			if      (dir == TOP   )  Focus = FCS_TEST;
			else if (dir == BOTTOM)  ++ FocusClm;
			else                     move = FCS_NOT;
			break;
		case  FCS_DNSS :
			if      (dir == TOP   )  -- FocusClm;
			else if (dir == BOTTOM)  Focus = MemSsl->focusLast;
			else                     move  = FCS_NOT;
			break;
		case  FCS_TEST  :
			if (dir == TOP) {
				if (! MemSsl->sound[1]) {
					DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
					MemSsl->sound[1] = true;
				}
				return;
			}
			if (dir == BOTTOM) {
				Focus    = FCS_SSID;
				FocusClm = 0;
				Pos      = 0;
				drawWindow();
				DWCi_SBlSet(0);
				break;
			}
			move = FCS_NOT;
			break;
		case  FCS_ENTER  :
		case  FCS_CANCEL :
			MemSsl->focusLast = Focus;
			if (dir == TOP) {
				Focus    = FCS_DNSS;
				FocusClm = 3;
				Pos      = DIST_SCROLL;
				drawWindow();
				DWCi_SBlSet(DIST_BAR);
				break;
			}
			if (dir == BOTTOM) {
				if (! MemSsl->sound[1]) {
					DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
					MemSsl->sound[1] = true;
				}
				return;
			}
			if (f == FCS_ENTER)  Focus = FCS_CANCEL;
			else                 Focus = FCS_ENTER;
			break;
		default :
			if (dir == TOP) {
				if (FocusClm) {
					-- FocusClm;
					break;
				}
				DWCi_SNDlPlay(NCS_SE_SCROLL);
				MemSsl->task = DWCi_TSKlForm(TSK_MAIN, taskUp, NULL, 120);
				move = FCS_OFF;
				return;
			}
			if (dir == BOTTOM) {
				if (FocusClm < 3) {
					++ FocusClm;
					break;
				}
				DWCi_SNDlPlay(NCS_SE_SCROLL);
				MemSsl->task = DWCi_TSKlForm(TSK_MAIN, taskDown, NULL, 120);
				move = FCS_OFF;
				return;
			}
			move = FCS_NOT;
			if      (f == FCS_IPAUTO_YES )  Focus = FCS_IPAUTO_NO;
			else if (f == FCS_IPAUTO_NO  )  Focus = FCS_IPAUTO_YES;
			else if (f == FCS_DNSAUTO_YES)  Focus = FCS_DNSAUTO_NO;
			else if (f == FCS_DNSAUTO_NO )  Focus = FCS_DNSAUTO_YES;
			else                            break;
			DWCi_SNDlPlay(NCS_SE_MENU_CURSOR);
			dispFocus();
			break;
	}

	if (move == FCS_NOT)  return;
	DWCi_SNDlPlay(NCS_SE_MENU_CURSOR);

	if (move == FCS_ON)  applyForcus();
}

//-----------------------------------------------------------------------------
// 機能 : ボタン押下表示
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static const u8  PALETTE_NUM[] = { 6, 8, 7 };

static void  dispPushButton()
{

	int  ix = Focus - FCS_TEST;

	DWCi_SCREENlCopyPalette(MemSsl->pltt[1], PALETTE_NUM[ix], PALETTE_NUM[ix]);
}
//-----------------------------------------------------------------------------
// 機能 : ボタン戻り描画
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static inline void  dispReturnButton()
{
	DWCi_SCREENlSetPalette(MemSsl->pltt[0]);
}

//-----------------------------------------------------------------------------
// 機能 : 押下カウントタスク
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskPushCount(TASK task, void* work)
{
	#pragma  unused(task)
	#pragma  unused(work)

	int  i;

	for (i = 0; i < 4; ++ i) {
		if (! MemSsl->push.count[i] )  continue;
		if (-- MemSsl->push.count[i])  continue;;
		drawWindow();
	}
}
//-----------------------------------------------------------------------------
// 機能 : はい, いいえボタン押下
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  pushButtonYesNo()
{
	const u8  FCS[] = {
		FCS_IPAUTO_YES, FCS_IPAUTO_NO, FCS_DNSAUTO_YES, FCS_DNSAUTO_NO
	};

	int  i;

	for (i = 0; i < 4; ++ i) {
		if (Focus != FCS[i])  continue;
		MemSsl->push.count[i] = PUSH_FRAME;
		if (i & 0x01)  MemSsl->push.count[i - 1] = 0;
		else           MemSsl->push.count[i + 1] = 0;
		break;
	}
}

//-----------------------------------------------------------------------------
// 機能 : 入力内容が正しいか？
// 引数 :
// 返値 : bool - true : 正しい / false : 正しくない
//-----------------------------------------------------------------------------
static bool  isCorrect()
{
	const SETTINGINFO*  info = DWCi_SETTIGNlGet();

	if (info->ap.ssid[0][0] == '\0')  return  false;
	if (! info->dnsAuto) {
		if (   (! DWC_BACKUPlCheckAddress(info->ap.dns[0]))
			&& (! DWC_BACKUPlCheckAddress(info->ap.dns[1])))
		{
			return  false;
		}
	}
	if (! info->ipAuto) {
		if (! DWC_BACKUPlCheckAddress(info->ap.ip)          )  return  false;
		if (! DWC_BACKUPlCheckAddress(info->ap.gateway)     )  return  false;
		if (! DWC_BACKUPlCheckIp(info->ap.ip, info->netmask))  return  false;
	}
	return  true;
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
	dispReturnButton();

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
	DWCi_ChangeScene(procScene);
}

//*****************************************************************************
// 機能 : リストシーンから戻るシーンをセット
// 引数 : scene  - 戻るシーン
// 返値 :
//*****************************************************************************
void  DWCi_SetListReturn(int scene)
{
	RetScene = (u8)scene;
}
