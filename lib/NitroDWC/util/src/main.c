/*****************************************************************************/
/*                                                                           */
/*  DWC ユーティリティ メイン                                                */
/*      main.c                                                               */
/*          ver. 1.5                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[5] 2005.09.15 19:50
	LED 点滅処理を追加

	[4] 2005.09.14 20:56
	終了処理の順を変更

	[3] 2005.09.12 22:20
	デバッグ出力に対応

	[2] 2005.09.06 13:13
	蓋の開閉を監視

	[1] 2005.09.02 18:21
	フラグ取得関数を追加

	[0] 2005.08.12 13:43
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"
#include  "dwc_mov_lang.h"

//=============================================================================
// 設定
//=============================================================================
// 初期シーン
#define  FIRST_SCENE    DWCi_SceneInit

//=============================================================================
// 定数
//=============================================================================
// ファイルシステムの使用する DMA チャンネル
#define  FS_DMA    FS_DMA_NOT_USE

// パラメータ
#define  LANG      DWC_LANGUAGE_JAPANESE
#define  FLAG      DWC_UTILITY_TOP_MENU_FOR_JPN

//=============================================================================
// 構造体
//=============================================================================
// パラメータフォーマット
typedef struct  tagPARAMFMT {
	u32  entry :  4;           // エントリポイント
	u32  flag  : 28;           // フラグ
}  PARAMFMT;

//=============================================================================
// 変数
//=============================================================================
static u8         HeapMem[DWC_UTILITY_WORK_SIZE] ATTRIBUTE_ALIGN(32);
                                       // ヒープメモリ
static FUNCSCENE  CurrentScene;        // 現在のシーン
static void*      Param[4];            // パラメータ
static PARAMFMT   ParamFmt;            // 引数パラメータ
static u8         Language;            // 選択言語
static bool       EndFlag;             // 終了フラグ

// ヒープメモリ
#ifndef  CS_ALONE
static void*  Heap;
#else          // CS_ALONE
static u8     Heap[DWC_UTILITY_WORK_SIZE] ATTRIBUTE_ALIGN(32);
#endif         // CS_ALONE

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// パラメータチェック
static bool  checkParam(int lang, int param);
// ゲーム初期化
static void  initGame();
// グラフィック初期化
static void  initGraph();
// 終了処理
static void  procEnd();

extern const char*  DWC_Auth_GetCustomNas(void);
extern void         DWC_Auth_SetCustomNas(const char* nasaddr);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : メイン関数
// 引数 :
// 返値 :
//*****************************************************************************
#ifndef  CS_ALONE
int  DWC_StartUtility(void* work, int language, int param)
#else          // CS_ALONE
void  NitroMain()
#endif         // CS_ALONE
{
	const char*  nas;

	// パラメータチェック
	#ifndef  CS_ALONE
	{
		Heap = work;
		if (! checkParam(language, param))  return  DWC_UTIL_RESULT_FAILED;
	}
	#else          // CS_ALONE
	{
		checkParam(LANG, FLAG);
	}
	#endif         // CS_ALONE

	nas = DWC_Auth_GetCustomNas();
	DWC_Auth_SetCustomNas("https://nas.nintendowifi.net/ac");

	// 変数初期化
	EndFlag = false;
	// ゲーム初期化
	initGame();
	// グラフィック初期化
	initGraph();
	// サウンド初期化
	DWCi_SNDlInit();
	// 初期シーンをセット
	DWCi_ChangeScene(FIRST_SCENE);

	// メインループ
	while (true) {
		// 入力読み込み
		DWCi_IPTlRead();
		// シーン実行
		CurrentScene();
		// タスク実行関数
		DWCi_TSKlAct(TSK_MAIN);
		// 蓋の開閉を監視
		DWCi_IPTlCheckFold();
		// ワイヤレス通信用 LED 点滅設定
		DWCi_SetLedWireless();
		// V ブランク割り込み待ち
//		OS_WaitIrq(true, OS_IE_V_BLANK);
		SVC_WaitVBlankIntr();
		// 終了チェック
		if (EndFlag)  break;
	}

	// 終了処理
	procEnd();
	DWC_Auth_SetCustomNas(nas);

	#ifndef  CS_ALONE
	{
		return  DWC_UTIL_RESULT_SUCCESS;
	}
	#endif         // CS_ALONE
}

//*****************************************************************************
// 機能 : 設定ユーティリティ開始
//          ワークメモリを内部で確保します
// 引数 : language  - アプリケーションで使用している言語
//        param     - 以下から選択してください
//                        DWC_UTILITY_TOP_MENU_EXCEPT_JPN
//                        DWC_UTILITY_SETTING_EXCEPT_JPN
//                        DWC_UTILITY_TOP_MENU_FOR_JPN
//                        DWC_UTILITY_SETTING_FOR_JPN
// 返値 : int       - 0        : 正常終了
//                    それ以外 : 引数エラー
//*****************************************************************************
int  DWC_StartUtilityEx(int language, int param)
{
	return  DWC_StartUtility(HeapMem, language, param);
}

//-----------------------------------------------------------------------------
// 機能 : パラメータチェック
// 引数 : lang   - 使用言語
//        param  - パラメータ
// 返値 : bool   - true : OK / false : エラー
//-----------------------------------------------------------------------------
static bool  checkParam(int lang, int param)
{
	Language         = (u8)lang;
	*(int*)&ParamFmt = param;

	// 使用言語チェック
	if ((lang < DWC_LANGUAGE_JAPANESE) || (lang > DWC_LANGUAGE_HANGUL)) {
		return  false;
	}
	// エントリポイントチェック
	if (ParamFmt.entry > DWC_UTIL_FLAG0_SETTING)  return  false;

	if (ParamFmt.flag & DWC_UTIL_FLAG1_USA)  return  false;

	// らくらく無線スタートチェック
	if (   (lang != DWC_LANGUAGE_JAPANESE)
		&& (ParamFmt.flag & DWC_UTIL_FLAG1_RAKU))
	{
		return  false;
	}
	if (   (lang == DWC_LANGUAGE_JAPANESE)
		&& (! (ParamFmt.flag & DWC_UTIL_FLAG1_RAKU)))
	{
		return  false;
	}

	return  true;
}

//-----------------------------------------------------------------------------
// 機能 : ゲーム初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initGame()
{
	void*  work;

	// 割り込み, 表示停止
	OS_DisableIrq();
	GX_DispOff();
	GXS_DispOff();

	#ifdef  CS_ALONE
	{
		OS_Init();
		GX_Init();
		if (! OS_IsTickAvailable() )  OS_InitTick();
		if (! OS_IsAlarmAvailable())  OS_InitAlarm();
	}
	#endif     // CS_ALONE

	if (! OS_IsTickAvailable() )  OS_Panic("false : OS_IsTickAvailable()\n");
	if (! OS_IsAlarmAvailable())  OS_Panic("false : OS_IsAlarmAvailable()\n");

	GX_VBlankIntr(FALSE);
	FX_Init();
	FS_Init(FS_DMA);
	TP_Init();
	RTC_Init();
	GX_DispOff();
	GXS_DispOff();

	// VRAM クリア
	DWCi_ClearVram();
	// ヒープ初期化
	DWCi_HEAPlInit(Heap);
	// 割り込み初期化
	DWCi_ITRlIntr();
	// タスク初期化
	DWCi_TSKlInit();
	// アーカイブ初期化
	DWCi_ARClInit();
	// 入力初期化
	DWCi_IPTlInit();
	// 画面効果初期化
	DWCi_EFFlInit();

	SO_Init();

	// バックアップメモリ初期化
	work = DWCi_HEAPlAllocEx(DWC_BM_INIT_WORK_SIZE, 32);
	DWC_BM_Init(work);
	DWCi_HEAPlFree(work);

	#ifdef  CS_ALONE
	{
		DWC_SetReportLevel(  0
//			               | DWC_REPORTFLAG_AUTH
//			               | DWC_REPORTFLAG_AC
//						   | DWC_REPORTFLAG_BM
						   | DWC_REPORTFLAG_UTIL);
	}
	#endif     // CS_ALONE
}

//-----------------------------------------------------------------------------
// 機能 : グラフィック初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initGraph()
{
	GX_VBlankIntr(FALSE);
	// メイン 2D グラフィックエンジン設定
	GX_SetBankForBG (GX_VRAM_BG_128_A);
	GX_SetBankForOBJ(GX_VRAM_OBJ_128_B);
	GX_SetGraphicsMode(GX_DISPMODE_GRAPHICS
		             , GX_BGMODE_0
					 , GX_BG0_AS_2D);
	GX_SetVisiblePlane(GX_BLEND_PLANEMASK_NONE);
	GX_SetVisibleWnd(GX_WNDMASK_NONE);
	GX_SetMasterBrightness(0);
	GX_SetOBJVRamModeChar(GX_OBJVRAMMODE_CHAR_1D_128K);
	G2_BG0Mosaic(FALSE);
	G2_BG1Mosaic(FALSE);
	G2_BG2Mosaic(FALSE);
	G2_BG3Mosaic(FALSE);
	G2_SetBG0Offset(0, 0);
	G2_SetBG1Offset(0, 0);
	G2_SetBG2Offset(0, 0);
	G2_SetBG3Offset(0, 0);
	G2_SetBlendBrightness(GX_PLANE_ALL, 16);

	// サブ 2D グラフィックエンジン設定
	GX_SetBankForSubBG (GX_VRAM_SUB_BG_32_H);
	GX_SetBankForSubOBJ(GX_VRAM_SUB_OBJ_16_I);
	GXS_SetGraphicsMode(GX_BGMODE_0);
	GXS_SetVisiblePlane(GX_BLEND_PLANEMASK_NONE);
	GXS_SetVisibleWnd(GX_WNDMASK_NONE);
	GXS_SetMasterBrightness(0);
	GXS_SetOBJVRamModeChar(GX_OBJVRAMMODE_CHAR_1D_32K);
	G2S_BG0Mosaic(FALSE);
	G2S_BG1Mosaic(FALSE);
	G2S_BG2Mosaic(FALSE);
	G2S_BG3Mosaic(FALSE);
	G2S_SetBG0Offset(0, 0);
	G2S_SetBG1Offset(0, 0);
	G2S_SetBG2Offset(0, 0);
	G2S_SetBG3Offset(0, 0);
	G2S_SetBlendBrightness(GX_PLANE_ALL, 16);

	// VRAM の設定
	G2_SetBG0Control     (GX_BG_SCRSIZE_TEXT_256x256
		                , GX_BG_COLORMODE_16
				        , GX_BG_SCRBASE_0x6000
				        , GX_BG_CHARBASE_0x00000
				        , GX_BG_EXTPLTT_01);
	G2_SetBG1Control     (GX_BG_SCRSIZE_TEXT_256x256
		                , GX_BG_COLORMODE_16
				        , GX_BG_SCRBASE_0x6800
				        , GX_BG_CHARBASE_0x08000
				        , GX_BG_EXTPLTT_01);
	G2_SetBG2ControlText (GX_BG_SCRSIZE_TEXT_256x256
		                , GX_BG_COLORMODE_16
				        , GX_BG_SCRBASE_0x7000
				        , GX_BG_CHARBASE_0x10000);
	G2_SetBG3ControlText (GX_BG_SCRSIZE_TEXT_256x256
		                , GX_BG_COLORMODE_16
				        , GX_BG_SCRBASE_0x7800
				        , GX_BG_CHARBASE_0x10000);

	G2S_SetBG0Control    (GX_BG_SCRSIZE_TEXT_256x256
		                , GX_BG_COLORMODE_16
				        , GX_BG_SCRBASE_0x6000
				        , GX_BG_CHARBASE_0x00000
				        , GX_BG_EXTPLTT_01);
	G2S_SetBG1Control    (GX_BG_SCRSIZE_TEXT_256x256
		                , GX_BG_COLORMODE_16
				        , GX_BG_SCRBASE_0x6800
				        , GX_BG_CHARBASE_0x00000
				        , GX_BG_EXTPLTT_01);
	G2S_SetBG2ControlText(GX_BG_SCRSIZE_TEXT_256x256
		                , GX_BG_COLORMODE_16
				        , GX_BG_SCRBASE_0x7000
				        , GX_BG_CHARBASE_0x00000);
	G2S_SetBG3ControlText(GX_BG_SCRSIZE_TEXT_256x256
		                , GX_BG_COLORMODE_16
				        , GX_BG_SCRBASE_0x7800
				        , GX_BG_CHARBASE_0x00000);

	GX_SetBGScrOffset(GX_BGSCROFFSET_0x00000);
	GX_SetBGCharOffset(GX_BGCHAROFFSET_0x00000);

	// LCD 出力先の割り当て
	GX_SetDispSelect(GX_DISP_SELECT_SUB_MAIN);

	// フォント表示初期化
	DWCi_FNTlInit();
	// OBJ 初期化
	DWCi_OBJlInit();
	// OBJ 用 VRAM 初期化
	DWCi_OVRlInit();
	// セル初期化
	DWCi_CELLlInit();

	GX_DispOn();
	GXS_DispOn();
	GX_VBlankIntr(TRUE);
}

//-----------------------------------------------------------------------------
// 機能 : 終了処理
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  procEnd()
{
	GX_DispOff();
	GXS_DispOff();
	// 通常時 LED 点滅設定
	DWCi_SetLedNormal();
	// 入力終了
	DWCi_IPTlEnd();
	// 割り込み終了
	DWCi_ITRlEnd();
	// サウンド終了
	DWCi_SNDlEnd();
	// セル終了
	DWCi_CELLlEnd();
	// OBJ 終了
	DWCi_OBJlEnd();
	// フォント終了
	DWCi_FNTlEnd();
	// 画面効果終了
	DWCi_EFFlEnd();
	// アーカイブ終了
	DWCi_ARClEnd();
	// タスク終了
	DWCi_TSKlEnd();
	// ヒープ終了
	DWCi_HEAPlEnd();
	// VRAM 修復
	DWCi_RepairVram();
}

//*****************************************************************************
// 機能 : シーン変更
// 引数 : scene  - シーン関数
// 返値 :
//*****************************************************************************
void  DWCi_ChangeScene(FUNCSCENE scene)
{
	CurrentScene = scene;
}

//*****************************************************************************
// 機能 : パラメータセット
// 引数 : param0, param1  - パラメータ
// 返値 :
//*****************************************************************************
void  DWCi_SetParam_(PARAM param0, PARAM param1)
{
	Param[0] = param0;
	Param[1] = param1;
}
//*****************************************************************************
// 機能 : パラメータ取得
// 引数 : param0, param1  - パラメータ  <<-- 返値
// 返値 :
//*****************************************************************************
void  DWCi_GetParam_(PARAM* param0, PARAM* param1)
{
	if (param0)  *param0 = Param[0];
	if (param1)  *param1 = Param[1];
}
//*****************************************************************************
// 機能 : パラメータセット 2
// 引数 : param2, param3  - パラメータ
// 返値 :
//*****************************************************************************
void  DWCi_SetParam2_(PARAM param2, PARAM param3)
{
	Param[2] = param2;
	Param[3] = param3;
}
//*****************************************************************************
// 機能 : パラメータ取得 2
// 引数 : param2, param3  - パラメータ  <<-- 返値
// 返値 :
//*****************************************************************************
void  DWCi_GetParam2_(PARAM* param2, PARAM* param3)
{
	if (param2)  *param2 = Param[2];
	if (param3)  *param3 = Param[3];
}

//*****************************************************************************
// 機能 : 言語取得
// 引数 :
// 返値 : int  - 言語
//*****************************************************************************
int  DWCi_Language()
{
	return  Language;
}

//*****************************************************************************
// 機能 : エントリポイント取得
// 引数 :
// 返値 : int  - エントリポイント
//*****************************************************************************
int  DWCi_Entry()
{
	return  (int)ParamFmt.entry;
}

//*****************************************************************************
// 機能 : フラグの有無
// 引数 : flag  - フラグ
// 返値 : bool  - true 有り / false : 無し
//*****************************************************************************
bool  DWCi_Flag(u32 flag)
{
	return  (bool)((ParamFmt.flag & flag) ?  true : false);
}

//*****************************************************************************
// 機能 : ユーティリティ終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_EndUtility()
{
	EndFlag = true;
}

u8  kDWCi_Language()
{
	if (Language == DWC_LANGUAGE_HANGUL)  return  0x38;
	if (   (Language == DWC_LANGUAGE_ENGLISH)
		&& (! (ParamFmt.flag & DWC_UTIL_FLAG1_USA)))
	{
		return  DWC_MOV_LANG_UK_ENGLISH;
	}
	return  Language + DWC_MOV_LANG_JAPANESE;
}
