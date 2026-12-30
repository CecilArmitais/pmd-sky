/*****************************************************************************/
/*                                                                           */
/*  設定-アドレスの編集シーン                                                */
/*      sceneSetEditAddress.c                                                */
/*          ver. 1.4                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[4] 2005.09.10 11:41
	フェード処理を変更

	[3] 2005.09.07 13:08
	リピート音の問題に対応

	[2] 2005.09.06 18:49
	ファイル名変更

	[1] 2005.09.03 17:25
	リストシーンへのパラメータを削除

	[0] 2005.08.23 13:47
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
	49, 61, 73, 90, 102, 114, 131, 143, 155, 172, 184, 196,
};
// 入力 Y 座標
#define  Y_IPT    40

// 入力サイズ
static const SIZE  S_IPT = { 11, 16 };

//=============================================================================
// 定義
//=============================================================================
// 入力最大数
#define  INPUT_MAX      12

//=============================================================================
// 構造体
//=============================================================================
// メモリ
typedef struct  tagMEMSSEA {
	FNTCANV  canv;                     // キャンバス
	OBJ      caret;                    // キャレット
	char     address[INPUT_MAX];       // アドレス
	u8       pos;                      // キャレット位置
	u8       choose;                   // 選択
}  MEMSSEA;

//=============================================================================
// 変数
//=============================================================================
static MEMSSEA*  MemSsea;      // メモリ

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
// オクテットの値がオーバーするか？
static bool  isOver(int val);
// 画面描画
static void  draw();
// シーン終了処理
static void  endScene ();
static void  endScene1();
static void  endScene2();
static void  endScene3();
// アドレス描画
static void  drawAddress();
// キャレット表示
static void  dispCaret();
// ウィンドウシーン
static void  procWin ();
static void  procWin1();
// アドレスを整える
static void  arrangeAddress();
// 入力内容が正しいか？
static bool  isCorrect();
// エラー表示シーン
static void  procError ();
static void  procError1();

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 設定-アドレスの編集シーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneSetEditAddress()
{
	void  (* FUNC[])(char*) =
	{
		DWCi_SETTINGlGetIp, DWCi_SETTINGlGetNetMask, DWCi_SETTINGlGetGateway,
		DWCi_SETTINGlGetDnsP, DWCi_SETTINGlGetDnsS,
	};
	const u8  MSG[] = 
	{
		MSG_SET_092, MSG_SET_093, MSG_SET_094, MSG_SET_095, MSG_SET_096,
	};

	int  prm;

	// メモリ確保
	MemSsea = DWCi_HEAPlAllocEx(sizeof(MEMSSEA), 4);
	// 変数初期化
	DWCi_GetParam2(&prm, NULL);
	FUNC[prm](MemSsea->address);
	if (memcmp(MemSsea->address, "  0", 3)) {
		MemSsea->pos = 3;
	}
	else {
		MI_CpuClear8(MemSsea->address, 12);
		MemSsea->pos = 0;
	}

	// グラフィック初期化
	initGraphics();
	// 見出し読み込み
	DWCi_HLlLoad(HL_IP + prm);
	// コメント表示
	DWCi_COMMENTlDisp(MSG[prm]);
	// ステップ開始
	DWCi_CMNlStep(STEP_3);
	// BG フォントキャンバス作成
	MemSsea->canv = DWCi_FNTlFormBg(LCD_BOTTOM);
	// キャレット初期化
	MemSsea->caret = DWCi_CEINlSetExObj(LCD_BOTTOM, CELL_B_KB_CARET);
	DWCi_OBJlSetPriority(MemSsea->caret, 3);
	dispCaret();

	drawAddress();

	DWCi_ChangeScene(procInit);
}
//-----------------------------------------------------------------------------
// 機能 : グラフィック初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initGraphics()
{
	DWCi_CMNlLoadResource("char/ybObjKb.ncl.l"    , GX_LoadOBJPltt);
	DWCi_CMNlLoadResource("char/jbBgStep3.ncg.l"  , GX_LoadBG2Char);
	DWCi_CMNlLoadResource("char/ybBgStep3.ncl.l"  , GX_LoadBGPltt);
	DWCi_CMNlLoadResource("char/xb4EditAddr.nsc.l", GX_LoadBG2Scr);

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

	// キーボード初期化
	DWCi_KB10lInit();
	DWCi_SNDlPlay(NCS_SE_DWCU_KEYBOARD_APPEAR);
	if (! MemSsea->pos) {
		DWCi_KB10lSetErase(false);
		DWCi_KB10lSetShift(false);
	}
	else {
		if (isOver(26))  DWCi_KB10lSetInput(false);
		DWCi_KB10lSetShift(false);
	}

	DWCi_ChangeScene(procInit2);
}
//-----------------------------------------------------------------------------
// 機能 : 初期化 2
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procInit2()
{
	if (DWCi_KB10lGet() == KB10_NOT_INIT)  return;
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
	int    chr;
	int    p;
	char*  adr;

	// キーボード
	switch (chr = DWCi_KB10lGet()) {
		// 入力無し
		case  KB10_NONE :
			return;
		// ←
		case  KB10_L :
			if ((! MemSsea->pos) && (MemSsea->address[2] == '\0')) {
				break;
			}
			DWCi_SNDlPlay(NCS_SE_BACKSPACE_REL);
			if (MemSsea->address[MemSsea->pos * 3 + 2] == '\0') {
				-- MemSsea->pos;
			}
			MI_CpuClear8(&MemSsea->address[MemSsea->pos * 3], 3);
			if ((! MemSsea->pos) && (MemSsea->address[2] == '\0')) {
				DWCi_KB10lSetErase(false);
			}
			DWCi_KB10lSetInput(true);
			DWCi_KB10lSetShift(false);
			break;
		// →
		case  KB10_R :
			if (   (MemSsea->pos >= 3)
				|| ((MemSsea->address[MemSsea->pos * 3 + 2]) == '\0'))
			{
				break;
			}
			DWCi_SNDlPlay(NCS_SE_KEYINPUT_REL);
			++ MemSsea->pos;
			DWCi_KB10lSetShift(false);
			break;
		// キャンセル
		case  KB10_CANCEL :
			MemSsea->choose = 0;
			DWCi_SNDlPlay(NCS_SE_MENU_CANCEL);
			DWCi_ChangeScene(endScene);
			return;
		// 入力完了
		case  KB10_OK :
			if (isCorrect()) {
				DWCi_SNDlPlay(NCS_SE_MENU_DECIDE);
				MemSsea->choose = 1;
			}
			else {
				MemSsea->choose = 2;
				DWCi_SNDlPlay(NCS_SE_SEND_ERROR);
			}
			MemSsea->pos = 3;
			DWCi_OBJlSetEffect(MemSsea->caret, GX_OAM_EFFECT_NODISPLAY, 0);
			dispCaret();
			arrangeAddress();
			DWCi_ChangeScene(endScene);
			return;
		// 10キー
		default :
			if ((MemSsea->pos == 3) && (isOver(26))) {
				break;
			}
			DWCi_SNDlPlay(NCS_SE_KEYINPUT_REL);
			adr = MemSsea->address;
			p   = MemSsea->pos * 3;
			if (adr[p + 2] == '\0') {
				adr[p + 2] = (char)chr;
			}
			else if (adr[p + 1] == '\0') {
				adr[p + 1] = adr[p + 2];
				adr[p + 2] = (char)chr;
				if ((isOver(26)) && (MemSsea->pos < 3))  ++ MemSsea->pos;
			}
			else {
				adr[p + 0] = adr[p + 1];
				adr[p + 1] = adr[p + 2];
				adr[p + 2] = (char)chr;
				if (MemSsea->pos < 3)  ++ MemSsea->pos;
			}
			DWCi_KB10lSetErase(true);
			if (MemSsea->pos < 3)  DWCi_KB10lSetShift(true);
			else                   DWCi_KB10lSetShift(false);
			if ((MemSsea->pos == 3) && (isOver(26))) {
				DWCi_KB10lSetInput(false);
			}
			break;
	}

	drawAddress();
	dispCaret();
}
//-----------------------------------------------------------------------------
// 機能 : オクテットの値がオーバーするか？
// 引数 : val   - 閾地
// 返値 : bool  - true : する / false : しない
//-----------------------------------------------------------------------------
static bool  isOver(int val)
{
	char*  c = &MemSsea->address[MemSsea->pos * 3];
	char   buf[4];
	int    v;
	int    i;

	if ((c[0] != '\0') && (c[0] != ' '))  return  true;
	MI_CpuCopy8(c, buf, 3);
	buf[3] = '\0';
	for (i = 0; i < 3; ++ i) {
		if (buf[i] != '\0')  break;
		buf[i] = ' ';
	}
	v = atoi(buf);
	return  (bool)((v >= val) ?  true : false);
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
	DWCi_KB10lEnd();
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
	if (DWCi_KB10lIsInit())  return;

	if (! MemSsea->choose) {
		DWCi_ChangeScene(endScene3);
		return;
	}
	if (MemSsea->choose == 2) {
		DWCi_WINlInit(MSG_EMSG_029_01, WIN_TYPE_KB_YES1, true);
		DWCi_ChangeScene(procError);
		return;
	}
	
	DWCi_WINlInit(MSG_SET_101, WIN_TYPE_KB, true);
	DWCi_ChangeScene(procWin);
}
//-----------------------------------------------------------------------------
// 機能 : シーン終了処理 3
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  endScene3()
{
	int  prm;

	// コメント消去
	DWCi_COMMENTlDelete();
	// キャレット消去
	DWCi_OBJlDelete(MemSsea->caret);
	// BG フォントキャンバス消去
	DWCi_FNTlDeleteBgLcd(LCD_BOTTOM);

	DWCi_CMNlLoadResource("char/ybObjMain.ncl.l", GX_LoadOBJPltt);
	DWCi_GXlInvisible(LCD_TOP   , (GX_PLANEMASK_BG0));
	DWCi_GXlInvisible(LCD_BOTTOM
		            , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2| GX_PLANEMASK_OBJ);

	DWCi_GetParam2(&prm, NULL);
	if (prm >= EDIT_DNSP)  prm += 1;
	DWCi_SetParam (PRM_STEP_CHANGE, PRM_BTN_START);
	DWCi_SetParam2(0, (prm + SSL_CLM_IP));
	DWCi_ChangeScene(DWCi_SceneSetList);

	// メモリ解放
	DWCi_HEAPlFree(MemSsea);
}

//-----------------------------------------------------------------------------
// 機能 : アドレス描画
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  drawAddress()
{
	AREA      a = { 0, (Y_IPT + 1), S_IPT.x, S_IPT.y };
	int       i;
	wchar_t   buf[2];

	DWCi_FNTlClear(MemSsea->canv, FNT_NULL);

	buf[1] = L'\0';
	for (i = 0; i < INPUT_MAX; ++ i) {
		buf[0] = MemSsea->address[i];
		a.l    = X_IPT[i];
		DWCi_FNTlDrawRectA(MemSsea->canv, &a, FNT_BLACK, FNT_FLAG_MIDDLE, buf);
	}
	DWCi_FNTlRenewBg(MemSsea->canv);
}

//-----------------------------------------------------------------------------
// 機能 : キャレット表示
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  dispCaret()
{
	int  x = MemSsea->pos;

	if (x > 3)  x = 3;
	DWCi_OBJlSetPosition(MemSsea->caret, X_IPT[x * 3 + 2], Y_IPT);
}

//-----------------------------------------------------------------------------
// 機能 : ウィンドウシーン
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procWin()
{
	switch (MemSsea->choose = (u8)DWCi_WINlGet()) {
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
	void  (* FUNC[])(const char*) =
	{
		DWCi_SETTINGlSetIp, DWCi_SETTINGlSetNetMask, DWCi_SETTINGlSetGateway,
        DWCi_SETTINGlSetDnsP, DWCi_SETTINGlSetDnsS, 
	};

	int  prm;

	if (DWCi_WINlIsInit())  return;

	if (MemSsea->choose == WIN_NO) {
		DWCi_OBJlSetEffect(MemSsea->caret, GX_OAM_EFFECT_NONE, 0);
		DWCi_ChangeScene(procInit1);
		return;
	}

	DWCi_GetParam2(&prm, NULL);
	FUNC[prm](MemSsea->address);
	DWCi_ChangeScene(endScene3);
}

//-----------------------------------------------------------------------------
// 機能 : アドレスを整える
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  arrangeAddress()
{
	char*  c;
	int    i, j;

	for (i = 0; i < 4; ++ i) {
		c = &MemSsea->address[i * 3];
		for (j = 0; j < 3; ++ j) {
			if ((c[j] != '0') && (c[j] != ' ') && (c[j] != '\0'))  break;
			c[j] = (char)((j == 2) ?  '0' : ' ');
		}
	}
	drawAddress();
}

//-----------------------------------------------------------------------------
// 機能 : 入力内容が正しいか？
// 引数 :
// 返値 : bool  - true : 正しい / false : 正しくない
//-----------------------------------------------------------------------------
static bool  isCorrect()
{
	const char  VAL[] = "255";

	char*  c;
	int    prm;
	int    i, j;
	u8     buf[4];
	bool   b;

	// 255 を超えないか？
	for (i = 0; i < 4; ++ i) {
		c = &MemSsea->address[i * 3];
		if (c[0] == ' ')  continue;
		for (j = 0; j < 3; ++ j) {
			if (c[j] > VAL[j])  return  false;
			if (c[j] < VAL[j])  break;
		}
	}
	DWCi_SETTINGlConvAddress(MemSsea->address, buf);

	DWCi_GetParam2(&prm, NULL);
	if (prm == EDIT_NETMASK) {
		b = false;
		for (i = 0; i < 4; ++ i) {
			for (j = 0; j < 8; ++ j) {
				if (b) {
					if (buf[i] & (1 << (7 - j)))  return  false;
				}
				else {
					if (! (buf[i] & (1 << (7 - j))))  b = true;
				}
			}
		}
		return  true;
	}

	return  (bool)DWC_BACKUPlCheckAddress(buf);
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
	DWCi_OBJlSetEffect(MemSsea->caret, GX_OAM_EFFECT_NONE, 0);
	DWCi_ChangeScene(procInit1);
}