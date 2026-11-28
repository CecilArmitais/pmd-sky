/*****************************************************************************/
/*                                                                           */
/*  設定-接続テスト                                                          */
/*      sceneSetTest.c                                                       */
/*          ver. 1.5                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[5] 2005.09.12 20:19
	見出し修正

	[4] 2005.09.10 11:39
	フェード処理を変更

	[3] 2005.09.09 11:06
	パワーモードを変更

	[2] 2005.09.06 18:48
	ファイル名変更

	[1] 2005.09.05 17:24
	メッセージ追加

	[0] 2005.08.21 03:42
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"
#include  <ac/dwc_ac.h>

//=============================================================================
// 定数
//=============================================================================

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 変数
//=============================================================================
static u8  Choose;             // 選択
static BOOL  isAcCreated;

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// グラフィック初期化
static void  initGraphics();
// 自動接続関数初期化
static void  initAc();
// 初期化
static void  procInit ();
static void  procInit1();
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
// 自動接続関数タスク
static void  taskAc(TASK task, void* work);
// 自動接続関数用メモリ確保関数
static void*  acAlloc(u32 name, s32 size);
// 自動接続関数用メモリ解放関数
static void  acFree(u32 name, void* ptr, s32 size);

//=============================================================================
// 定数
//=============================================================================
// 自動接続関数用コンフィグ
static const DWCACConfig  AC_CONFIG =
{
	acAlloc,           // メモリ確保関数
	acFree,            // メモリ解放関数
	3,                 // 使用する DMA
	1,                 // パワーモード (1 : ACTIVE / 0 : SAVE)
	{
		0,             // 接続先タイプの指定
		0,             // ネットチェックのスキップ
		               //   (1 : チェック無 / 0 :チェック有）
	}
};

//=============================================================================
// 外部関数
//=============================================================================
// ユーザー設定情報の１～３をDWC_AC_Create後に上書きする
//   Create → Process 間のみ有効
extern void  DWCi_AC_InsertApInfo(int no, DWCApInfo* info);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 設定-接続テストシーン
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SceneSetTest()
{
	int  scene;

	// 変数初期化
	Choose = 0;
	// グラフィック初期化
	initGraphics();
	// コメント表示
	DWCi_GetParam2(NULL, &scene);
	if (scene == SSTC_PRM3_AP)  DWCi_COMMENTlDisp(MSG_SET_073);
	// ステップ開始
	DWCi_CMNlStep(STEP_3);
	// 見出し読み込み
	if (scene == SSTC_PRM3_AP)  DWCi_HLlLoadSet();
	// メッセージ描画
	DWCi_CMNlMsgDraw(MSG_SET_051);
	// アニメーション初期化
	DWCi_ANIMElInit();

	// 自動接続関数初期化
	initAc();
	// 電波アイコン初期化
	DWCi_ICONlInit(ICON_WIFI);


	DWCi_SNDlPlay(NCS_SE_DWCU_TEST);

	DWCi_ChangeScene(procInit);
}
//-----------------------------------------------------------------------------
// 機能 : グラフィック初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initGraphics()
{
	DWCi_CMNlLoadResource("char/jbBgStep3.ncg.l", GX_LoadBG2Char);
	DWCi_CMNlLoadResource("char/ybBgStep3.ncl.l", GX_LoadBGPltt);
	DWCi_CMNlLoadResource("char/xb4Multi.nsc.l" , GX_LoadBG2Scr);

	G2S_SetBG0Priority(3);
	G2S_SetBG1Priority(3);
	G2_SetBG0Priority (3);
	G2_SetBG1Priority (3);
	G2_SetBG2Priority (3);
}
//-----------------------------------------------------------------------------
// 機能 : 自動接続関数初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  initAc()
{
	const SETTINGINFO*  info = DWCi_SETTIGNlGet();
	DWCACConfig         config;
	int                 scene;

	MI_CpuCopy32(&AC_CONFIG, &config, sizeof(DWCACConfig));

	DWCi_GetParam2(NULL, &scene);
	if (scene == SSTC_PRM3_USB) {
		config.option.connectType = 4;
	}
	else {
		config.option.connectType = (u8)(info->idx + 1);
	}
	
	isAcCreated = DWC_AC_Create(&config);
	if (isAcCreated) {
		if (scene == SSTC_PRM3_AP) {
			DWCi_AC_InsertApInfo(info->idx, (DWCApInfo*)&info->ap);
		}
	}

	DWCi_TSKlForm(TSK_MAIN, taskAc, NULL, 120);
}

//=============================================================================
// 機能 : 初期化
// 引数 :
// 返値 :
//=============================================================================
static void  procInit()
{
	int  scene;

	// フェードイン
	DWCi_EFFlFade(EFF_FADE_WHITE_IN, LCD_BOTTOM
		        , (GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ)
				, CMN_FADE_FRAME);
	DWCi_GXlVisible(LCD_BOTTOM
		          , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ);

	DWCi_GetParam2(NULL, &scene);
	if (scene == SSTC_PRM3_AP) {
		DWCi_EFFlFade(EFF_FADE_WHITE_IN, LCD_TOP, GX_PLANEMASK_BG0
			        , CMN_FADE_FRAME);
		DWCi_GXlVisible(LCD_TOP   , (GX_PLANEMASK_BG0));
	}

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
	button();
}

//=============================================================================
// 機能 : 入力処理
// 引数 :
// 返値 :
//=============================================================================
static void  input()
{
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
}

//=============================================================================
// 機能 : シーン終了処理
// 引数 :
// 返値 :
//=============================================================================
static void  endScene()
{
	DWCi_EFFlFade(EFF_FADE_WHITE_OUT, LCD_BOTTOM
		        , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ
				, CMN_FADE_FRAME);

	DWCi_ChangeScene(endScene1);
}

//-----------------------------------------------------------------------------
// 機能 : シーン終了処理 1
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  endScene1()
{
	if (DWCi_EFFlCheck(LCD_BOTTOM))  return;

	DWCi_ChangeScene(endScene2);
}

//-----------------------------------------------------------------------------
// 機能 : シーン終了処理 2
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  endScene2()
{
	DWCMemMap*  map = (DWCMemMap*)DWCi_SETTINGlGetMemMap();

	// 自動接続関数終了
	if (isAcCreated) {
		if (! DWC_AC_Destroy())  return;
	}

	// Wi-Fi ID 取得
	MI_CpuCopy8(DWCi_BACKUPlGetWifi(), map->page[0].wifi, 0x0E);
	MI_CpuCopy8(DWCi_BACKUPlGetWifi(), map->page[1].wifi, 0x0E);

	// アニメーション終了
	DWCi_ANIMElEnd();
	// メッセージ描画消去
	DWCi_CMNlMsgDelete();

	DWCi_GXlInvisible(LCD_BOTTOM
		            , GX_PLANEMASK_BG0 | GX_PLANEMASK_BG2 | GX_PLANEMASK_OBJ);

	if (! Choose) {
		DWCi_SetParam(PRM_STEP_NONE, PRM_BTN_START);
		DWCi_ChangeScene(DWCi_SceneSetError);
		return;
	}

	DWCi_SetParam(PRM_STEP_NONE, PRM_BTN_START);
	DWCi_ChangeScene(DWCi_SceneSetTestCompletet);
}

//-----------------------------------------------------------------------------
// 機能 : 自動接続関数タスク
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskAc(TASK task, void* work)
{
	#pragma  unused(work)

	int  rs;

	if (isAcCreated) {
		rs = DWC_AC_Process();
		if (! rs)  return;
	}

	// 電波アイコン終了
	DWCi_ICONlEnd();

	DWCi_SNDlStop();
	if (isAcCreated && rs > 0) {
		Choose = 1;
		DWCi_SNDlPlay(NCS_SE_DWCU_TEST_FINISH);
	}
	else {
		int  code = isAcCreated ? DWC_AC_GetStatus() : -50199;

		if (code >= DWC_AC_STATE_ERROR_FATAL)  code = -50199;
		DWCi_SetErrorCode(code);
		DWCi_SNDlPlay(NCS_SE_DWCU_SEARCH_ERROR);
	}
	DWCi_ChangeScene(endScene);
	DWCi_TSKlDelete(TSK_MAIN, task);
}

//-----------------------------------------------------------------------------
// 機能 : 自動接続関数用メモリ確保関数
// 引数 : name  -
//        size  -
// 返値 :
//-----------------------------------------------------------------------------
static void*  acAlloc(u32 name, s32 size)
{
	#pragma  unused(name)

	return  DWCi_HEAPlAllocEx((u32)size, 32);
}
//-----------------------------------------------------------------------------
// 機能 : 自動接続関数用メモリ解放関数
// 引数 : name  -
//        ptr   -
//        size  -
// 返値 :
//-----------------------------------------------------------------------------
static void  acFree(u32 name, void* ptr, s32 size)
{
	#pragma  unused(name)
	#pragma  unused(size)

	DWCi_HEAPlFree2(ptr);
}
