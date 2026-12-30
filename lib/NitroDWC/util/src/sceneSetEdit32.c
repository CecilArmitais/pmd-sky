/*****************************************************************************/
/*                                                                           */
/*  設定- 32 文字の編集シーン                                                */
/*      sceneSetEdit32.c                                                     */
/*          ver. 1.6                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[6] 2005.09.10 11:41
	フェード処理を変更

	[5] 2005.09.08 20:55
	WEP キーの正誤判断を強化

	[4] 2005.09.07 14:28
	strlen を変更

	[3] 2005.09.07 13:51
	リピート音の問題に対応

	[2] 2005.09.06 18:50
	ファイル名変更

	[1] 2005.09.03 17:25
	リストシーンへのパラメータを削除

	[0] 2005.08.24 02:04
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"

//=============================================================================
// 定数
//=============================================================================
// 入力 X 座標
static const u8  X_IPT[] =
{
	8, 23, 38, 53, 68, 83, 98, 113, 128, 143, 158, 173, 188, 203, 218, 233,
};
// 入力 Y 座標
static const u8  Y_IPT[] = { 32, 49 };

// 入力サイズ
static const SIZE  S_IPT = { 14, 16 };

//=============================================================================
// 定義
//=============================================================================
// 入力最大数
#define  INPUT_MAX      32

//=============================================================================
// 構造体
//=============================================================================
// メモリ
typedef struct  tagMEMSSE {
	FNTCANV  canv;                     // 入力キャンバス
	OBJ      caret;                    // キャレット
	char     ssid[INPUT_MAX + 1];      // SSID 入力バッファ
	u8       pos;                      // キャレット位置
	u8       choose;                   // 選択
}  MEMSSE;

//=============================================================================
// 変数
//=============================================================================
static MEMSSE*  MemSse;                // メモリ

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// グラフィック初期化
static void  initGraphics();
// シーン初期化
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
static void  endScene3();
// SSID 描画
static void  drawSsid();
// キャレット表示
static void  dispCaret();
// ウィンドウシーン
static void  procWin ();
static void  procWin1();
// 入力内容が正しいか？
static bool  isCorrect();
// エラー表示シーン
static void  procError ();
static void  procError1();

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 設定- 32 文字の編集シーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneSetEdit32()
{
	const u8  MSG[] =  { MSG_SET_091, MSG_SET_090, };

	int  prm, sce;

	// メモリ確保
	MemSse = DWCi_HEAPlAllocEx(sizeof(MEMSSE), 4);
	// 変数初期化
	DWCi_GetParam2(&prm, &sce);
	if (prm == EDIT_SSID) {
		DWCi_SETTINGlGetSsid(MemSse->ssid);
		MemSse->pos = (u8)DWCi_STRlNLen(MemSse->ssid, 32);
	}

	// グラフィック初期化
	initGraphics();
	// 見出し読み込み
	DWCi_HLlLoad(HL_SSID + prm);
	// コメント表示
	if (sce == EDIT_SEARCH)  DWCi_COMMENTlDisp(MSG_SET_077);
	else                     DWCi_COMMENTlDisp(MSG[prm]);
	// ステップ開始
	DWCi_CMNlStep(STEP_3);
	// BG フォントキャンバス作成
	MemSse->canv = DWCi_FNTlFormBg(LCD_BOTTOM);
	// キャレット初期化
	MemSse->caret = DWCi_CEINlSetExObj(LCD_BOTTOM, CELL_B_KB_CARET_L);
	DWCi_OBJlSetPriority(MemSse->caret, 3);
	dispCaret();

	drawSsid();

	DWCi_ChangeScene(procInit);
}
//-----------------------------------------------------------------------------
// 機能 : グラフィック初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initGraphics()
{
	DWCi_CMNlLoadResource("char/ybObjKb.ncl.l"  , GX_LoadOBJPltt);
	DWCi_CMNlLoadResource("char/jbBgStep3.ncg.l", GX_LoadBG2Char);
	DWCi_CMNlLoadResource("char/ybBgStep3.ncl.l", GX_LoadBGPltt);
	DWCi_CMNlLoadResource("char/xb4Edit.nsc.l"  , GX_LoadBG2Scr);

	G2S_SetBG0Priority(3);
	G2S_SetBG1Priority(3);
	G2_SetBG0Priority (2);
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
		        , (GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ)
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

	// キーボード初期化
	DWCi_KBlInit();
	DWCi_SNDlPlay(NCS_SE_DWCU_KEYBOARD_APPEAR);
	if (! MemSse->pos           )  DWCi_KBlSetErase(false);
	if (MemSse->pos == INPUT_MAX)  DWCi_KBlSetInput(false);

	DWCi_ChangeScene(procInit2);
}
//-----------------------------------------------------------------------------
// 機能 : 初期化 2
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procInit2()
{
	if (DWCi_KBlGet() == KB_NOT_INIT)  return;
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
	int  chr;

	// キーボード
	switch (chr = DWCi_KBlGet()) {
		// 入力無し
		case  KB_NONE :
			break;
		// ←
		case  KB_L:
			if (! MemSse->pos)  break;
			DWCi_SNDlPlay(NCS_SE_BACKSPACE_REL);
			-- MemSse->pos;
			MemSse->ssid[MemSse->pos] = '\0';
			if (! MemSse->pos)  DWCi_KBlSetErase(false);
			DWCi_KBlSetInput(true);
			break;
		// キャンセル
		case  KB_CANCEL :
			DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
			MemSse->choose = 0;
			DWCi_ChangeScene(endScene);
			return;
		// 入力完了
		case  KB_OK :
			if (isCorrect()) {
				DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
				MemSse->choose = 1;
			}
			else {
				MemSse->choose = 2;
				DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			}
			DWCi_OBJlSetEffect(MemSse->caret, GX_OAM_EFFECT_NODISPLAY, 0);
			DWCi_ChangeScene(endScene);
			return;
		// スペース
		case  KB_SPACE :
		default :
			if (MemSse->pos == INPUT_MAX)  break;
			DWCi_SNDlPlay(NCS_SE_KEYINPUT_REL);
			MemSse->ssid[MemSse->pos] = (char)chr;
			++ MemSse->pos;
			DWCi_KBlSetErase(true);
			if (MemSse->pos == INPUT_MAX)  DWCi_KBlSetInput(false);
			break;
	}

	drawSsid();
	dispCaret();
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

	// ソフトキーボード終了
	DWCi_KBlEnd();
	DWCi_SNDlPlay(NCS_SE_DWCU_KEYBOARD_VANISH);

	DWCi_ChangeScene(endScene2);
}
//-----------------------------------------------------------------------------
// 機能 : シーン終了処理 2
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  endScene2()
{
	const int  MSG[] = { MSG_SET_101, MSG_SET_102 };

	int  sce;

	if (DWCi_KBlIsInit())  return;

	if (! MemSse->choose) {
		DWCi_ChangeScene(endScene3);
		return;
	}
	if (MemSse->choose == 2) {
		DWCi_WINlInit(MSG_EMSG_029_01, WIN_TYPE_KB_YES1, true);
		DWCi_ChangeScene(procError);
		return;
	}
		
	DWCi_GetParam2(NULL, &sce);
	DWCi_WINlInit(MSG[sce], WIN_TYPE_KB, true);
	DWCi_ChangeScene(procWin);
}
//-----------------------------------------------------------------------------
// 機能 : シーン終了処理 3
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  endScene3()
{
	int  p, s;

	// コメント消去
	DWCi_COMMENTlDelete();
	// キャレット消去
	DWCi_OBJlDelete(MemSse->caret);
	// BG フォントキャンバス消去
	DWCi_FNTlDeleteBgLcd(LCD_BOTTOM);

	DWCi_CMNlLoadResource("char/ybObjMain.ncl.l", GX_LoadOBJPltt);
	DWCi_GXlInvisible(LCD_TOP   , (GX_PLANEMASK_BG0));
	DWCi_GXlInvisible(LCD_BOTTOM
		            , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2| GX_PLANEMASK_OBJ);

	DWCi_GetParam2(&p, &s);
	if (s == EDIT_LIST) {
		DWCi_SetParam (PRM_STEP_CHANGE, PRM_BTN_START);
		DWCi_SetParam2(0, p);
		DWCi_ChangeScene(DWCi_SceneSetList);
	}
	else if (! MemSse->choose) {
		DWCi_SetParam (PRM_STEP_NONE, PRM_BTN_START);
		DWCi_SetParam2(SSAL_EDIT32, 0);
		DWCi_ChangeScene(DWCi_SceneSetApList);
	}
	else {
		DWCi_SetParam (PRM_STEP_NONE, NULL);
		DWCi_SetParam2(NULL, SSTC_PRM3_WAY);
		DWCi_ChangeScene(DWCi_SceneSetTestConfirm);
	}

	// メモリ解放
	DWCi_HEAPlFree(MemSse);
}

//-----------------------------------------------------------------------------
// 機能 : SSID 描画
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  drawSsid()
{
	AREA     a = { 0, Y_IPT[0], S_IPT.x, S_IPT.y };
	int      x;
	int      i;
	wchar_t  buf[2];

	DWCi_FNTlClear(MemSse->canv, FNT_NULL);

	buf[1] = L'\0';
	for (i = 0, x = 0; i < INPUT_MAX; ++ i, ++ x) {
		if (i == (INPUT_MAX / 2)) {
			a.t = Y_IPT[1];
			x   = 0;
		}
		if (MemSse->ssid[i] == ' ')  buf[0] = KB_SPACE;
		else                         buf[0] = MemSse->ssid[i];
		a.l    = X_IPT[x];
		DWCi_FNTlDrawRectA(MemSse->canv, &a, FNT_BLACK, FNT_FLAG_MIDDLE, buf);
	}
	DWCi_FNTlRenewBg(MemSse->canv);
}

//-----------------------------------------------------------------------------
// 機能 : キャレット表示
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  dispCaret()
{
	int  x = MemSse->pos & 0x0F;
	int  y = MemSse->pos >> 4;

	if (MemSse->pos >= INPUT_MAX)  x = 15, y = 1;
	DWCi_OBJlSetPosition(MemSse->caret, X_IPT[x], Y_IPT[y]);
}

//-----------------------------------------------------------------------------
// 機能 : ウィンドウシーン
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procWin()
{
	switch (MemSse->choose = (u8)DWCi_WINlGet()) {
		case  WIN_NO :
			DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
			break;
		case  WIN_YES :
			DWCi_SNDlPlay(NCS_SE_MENU_CH_DECIDE);
			break;
		default :
			return;
	}
	DWCi_WINlEnd();
	DWCi_ChangeScene(procWin1);
}

//-----------------------------------------------------------------------------
// 機能 : ウィンドウシーン 1
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procWin1()
{
	void  (* FUNC[])(const char*) = {
		DWCi_SETTINGlSetSsid, DWCi_SETTINGlSetWep,
	};

	if (DWCi_WINlIsInit())  return;

	int  prm;

	if (MemSse->choose == WIN_NO) {
		DWCi_OBJlSetEffect(MemSse->caret, GX_OAM_EFFECT_NONE, 0);
		DWCi_ChangeScene(procInit1);
		return;
	}

	DWCi_GetParam2(&prm, NULL);
	FUNC[prm](MemSse->ssid);
	DWCi_ChangeScene(endScene3);
}

//-----------------------------------------------------------------------------
// 機能 : 入力内容が正しいか？
// 引数 :
// 返値 : bool  - true : 正しい / false : 正しくない
//-----------------------------------------------------------------------------
static bool  isCorrect()
{
	int   prm, sce;
	int   i;
	int   len;
	char  c;

	DWCi_GetParam2(&prm, &sce);
	if (sce == EDIT_SEARCH)  DWCi_COMMENTlDisp(MSG_SET_077);


	DWCi_GetParam2(&prm, &sce);
	if (prm == EDIT_SSID) {
		return  (bool)(MemSse->ssid[0]  ? true : false);
	}
	if ((sce == EDIT_SEARCH) && (! MemSse->ssid[0]))  return  false;

	switch (len = DWCi_STRlNLen(MemSse->ssid, 32)) {
		case   0 :
		case   5 :
		case  13 :
		case  16 :
			return  true;
		case  10 :
		case  26 :
		case  32 :
			for (i = 0; i < len; ++ i) {
				c = MemSse->ssid[i];
				if (! (((c >= '0') && (c <= '9'))
					|| ((c >= 'A') && (c <= 'F'))
					|| ((c >= 'a') && (c <= 'f'))))
				{
					return  false;
				}
			}
			return  true;
	}
	return  false;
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
	DWCi_OBJlSetEffect(MemSse->caret, GX_OAM_EFFECT_NONE, 0);
	DWCi_ChangeScene(procInit1);
}