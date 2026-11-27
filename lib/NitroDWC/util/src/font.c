/*****************************************************************************/
/*                                                                           */
/*  フォント表示                                                             */
/*      font.c                                                               */
/*          ver. 1.1                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[1] 2005.09.14 11:19
	アサートを追加

	[0] 2005.08.12 16:37
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  <nitro.h>
#include  <nnsys.h>
#include  <stdbool.h>
#include  "project.h"
#include  "define.h"
#include  "archive.h"
#include  "cell.h"
#include  "deque.h"
#include  "font.h"
#include  "graphics.h"
#include  "heap.h"
#include  "objVram.h"
#include  "task.h"

//=============================================================================
// 定数
//=============================================================================
// 使用するパレット番号
#define  PALETTE    15

// 文字間隔
#define  SPACE_H     1         // 文字
#define  SPACE_V     1         // 行

// フォントファイル
#define  FONT_NUM    2
static const char*  FONT_FILE[] = { "msg/lc_m.NFTR.l", "msg/lc_s.NFTR.l", };
static const char*  KONT_FILE[] = { "msg/kc_m.NFTR.l", "msg/lc_s.NFTR.l", };

// キャンバス数
#define  CANVAS_NUM    32

// BG キャンバスサイズ
static const SIZE  S_CANV[] = { { BG_W, BG_H }, { BG_W, 12 } };
// BG キャンバス開始位置
static const u16   START_CHR[] = { 0, 384 };

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 構造体
//=============================================================================
// キャンバス
typedef struct  tagCANVAS {
	NNSG2dCharCanvas  chr;             // CharCanvas
	NNSG2dTextCanvas  text;            // TextCanvas
	union {
		// OBJ 用
		struct {
			OVR       ovram;           // OBJ 用 VRAM
			u16       name;            // 先頭キャラクタネーム
			u8        width;           // キャンバス幅
			u8        height;          // キャンバス高さ
		};
		// BG 用
		struct {
			void*     buf;             // BG  用 VRAM バッファ
			TASK      task;            // タスクハンドラ
		};
	};
}  CANVAS;

// メモリ
typedef struct  tagMEMFONT {
	NNSG2dFont  font[FONT_NUM];        // フォント
	CANVAS      canvas[CANVAS_NUM];    // キャンバス
	CANVAS      bg[2];                 // BG 用キャンバス
	QUEUE       unused;                // 未使用キャンバス
	FLE         file[FONT_NUM];        // フォントファイル
	bool        renew[2];              // BG 用キャンバス更新フラグ
}  MEMFONT;

//=============================================================================
// 変数
//=============================================================================
static MEMFONT*  MemFont;              // メモリ

//=============================================================================
// マクロ
//=============================================================================
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// 機能 : キャンバス VRAM サイズを取得
// 引数 : _lcd  - LCD
//>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
#define  S_VRAM(_lcd)                                                         \
	((u32)(S_CANV[_lcd].x * S_CANV[_lcd].y * 0x20))

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// VRAM にキャラクタデータを転送
static void  taskLoad(TASK task, void* work);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : フォント表示初期化
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_FNTlInit()
{
	int  i;

	// メモリ確保
	MemFont = DWCi_HEAPlAllocEx(sizeof(MEMFONT), 4);

	// 未使用キャンバス初期化
	MemFont->unused = DWCi_QUElFormEx(CANVAS_NUM, MemFont->canvas
		                            , sizeof(CANVAS));

	// フォント読み込み
	if (DWCi_Language() == DWC_LANGUAGE_HANGUL) {
		for (i = 0; i < FONT_NUM; ++ i) {
			MemFont->file[i] = DWCi_ARClRead(KONT_FILE[i], NULL);
			NNS_G2dFontInitUTF16(&MemFont->font[i], MemFont->file[i]);
		}
	}
	else {
		for (i = 0; i < FONT_NUM; ++ i) {
			MemFont->file[i] = DWCi_ARClRead(FONT_FILE[i], NULL);
			NNS_G2dFontInitUTF16(&MemFont->font[i], MemFont->file[i]);
		}
	}
}

//*****************************************************************************
// 機能 : フォント終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_FNTlEnd()
{
	int  i;

	for (i = 0; i < FONT_NUM; ++ i) {
		DWCi_ARClRelease(MemFont->file[i]);
	}
	DWCi_QUElDelete(MemFont->unused);
	DWCi_HEAPlFree(MemFont);
}

//*****************************************************************************
// 機能 : フォントキャンバス作成
// 引数 : lcd      - LCD
//        width    - 幅
//        height   - 高さ
//        head     - 先頭から割り当てるか？
//        obj      - 必要な OBJ 数          <<-- 返値
//        font     - フォントインデックス
// 返値 : FNTCANV  - キャンバスハンドラ
//*****************************************************************************
FNTCANV  DWCi_FNTlFormEx(int lcd, int width, int height, bool head, int* obj
					   , int font)
{
	CANVAS*  cnv = DWCi_QUElPopBack(MemFont->unused);
	u8*      base;
	int      num = width * height;
	int      name;

	SDK_ASSERTMSG(cnv, "fail : DWCi_QUElPopBack\n");

	cnv->width  = (u8)width;
	cnv->height = (u8)height;

	// OBJ 用 VRAM 割り当て
	cnv->ovram  = DWCi_OVRlAlloc(lcd, num, head, &name);
	cnv->name   = (u16)name;
	*obj        = NNS_G2dCalcRequiredOBJ1D(width, height);

	if (lcd == LCD_TOP)  base = (u8*)G2S_GetOBJCharPtr();
	else                 base = (u8*)G2_GetOBJCharPtr ();
	base += name * 0x80;

	NNS_G2dCharCanvasInitForOBJ1D(&cnv->chr, base, width, height
		                        , NNS_G2D_CHARA_COLORMODE_16);
	NNS_G2dCharCanvasClear(&cnv->chr, FNT_NULL);

    // TextCanvas 初期化
	NNS_G2dTextCanvasInit(&cnv->text, &cnv->chr, &MemFont->font[font]
		                , SPACE_H, SPACE_V);

	return  (FNTCANV)cnv;
}

//*****************************************************************************
// 機能 : フォントキャンバス削除
// 引数 : canvas  - キャンバスハンドラ
// 返値 :
//*****************************************************************************
void  DWCi_FNTlDelete(FNTCANV canvas)
{
	CANVAS*  cnv = canvas;

	// OBJ 用 VRAM 解放
	DWCi_OVRlFree(cnv->ovram);

	DWCi_QUElPushBack(MemFont->unused, canvas);
}

//*****************************************************************************
// 機能 : BG フォントキャンバス作成
// 引数 : lcd      - LCD
//        font     - フォントインデックス
// 返値 : FNTCANV  - キャンバスハンドラ
//*****************************************************************************
FNTCANV  DWCi_FNTlFormBgEx(int lcd, int font)
{
	CANVAS*  cv = &MemFont->bg[lcd];
	void*    base;

	SDK_ASSERTMSG((! cv->buf), "fail : DWCi_FNTlFormBgEx\n");

	// メモリ確保
	cv->buf = DWCi_HEAPlAllocEx(S_VRAM(lcd), 32);

	// VRAM の設定
	if (lcd == LCD_TOP) {
		G2S_BG0Mosaic(FALSE);
		G2S_SetBG0Control(GX_BG_SCRSIZE_TEXT_256x256
					    , GX_BG_COLORMODE_16
					    , GX_BG_SCRBASE_0x6000
					    , GX_BG_CHARBASE_0x00000
					    , GX_BG_EXTPLTT_01);
	}
	else {
		G2_BG0Mosaic(FALSE);
		G2_SetBG0Control (GX_BG_SCRSIZE_TEXT_256x256
					    , GX_BG_COLORMODE_16
					    , GX_BG_SCRBASE_0x6000
					    , GX_BG_CHARBASE_0x00000
					    , GX_BG_EXTPLTT_01);
	}

	NNS_G2dCharCanvasInitForBG(&cv->chr, cv->buf, S_CANV[lcd].x, S_CANV[lcd].y
		                     , NNS_G2D_CHARA_COLORMODE_16);
    // TextCanvas 初期化
	NNS_G2dTextCanvasInit(&cv->text, &cv->chr, &MemFont->font[font]
		                , SPACE_H, SPACE_V);
    // スクリーン設定
	base = (lcd == LCD_TOP) ?  G2S_GetBG0ScrPtr() : G2_GetBG0ScrPtr();
	NNS_G2dMapScrToCharText(base, S_CANV[lcd].x, S_CANV[lcd].y, 0, 0
		                  , NNS_G2D_TEXT_BG_WIDTH_256, START_CHR[lcd]
						  , PALETTE);
	// キャンバスクリア
	DWCi_FNTlClear(cv, FNT_NULL);

	// タスク開始
	cv->task = DWCi_TSKlForm(TSK_VBLANK, taskLoad, &MemFont->renew[lcd], 200);

	return  cv;
}

//-----------------------------------------------------------------------------
// 機能 : VRAM にキャラクタデータを転送
// 引数 : task  -
//        work  -
// 返値 :
//-----------------------------------------------------------------------------
static void  taskLoad(TASK task, void* work)
{
	#pragma  unused(task)

	bool*  renew = (bool*)work;

	if (! *renew)  return;

	if (renew == &MemFont->renew[0]) {
		DC_FlushRange  (MemFont->bg[0].buf, S_VRAM(0));
		GX_LoadBG0Char (MemFont->bg[0].buf, (u32)(START_CHR[0] * 0x20)
			          , S_VRAM(0));
	}
	else {
		DC_FlushRange  (MemFont->bg[1].buf, S_VRAM(1));
		GXS_LoadBG0Char(MemFont->bg[1].buf, (u32)(START_CHR[1] * 0x20)
			          , S_VRAM(1));
	}
	*renew = false;
}

//*****************************************************************************
// 機能 : BG フォントキャンバス消去
// 引数 : canvas  - キャンバスハンドラ
// 返値 :
//*****************************************************************************
void  DWCi_FNTlDeleteBg(FNTCANV canvas)
{
	CANVAS*  cnv = canvas;

	// タスク終了
	DWCi_TSKlDeleteEx(TSK_VBLANK, cnv->task);

	// VRAM クリア
	if (cnv == &MemFont->bg[0])  MI_CpuClear16(G2_GetBG0CharPtr(), S_VRAM(0));
	else                         MI_CpuClear16(G2_GetBG0CharPtr(), S_VRAM(1));

	// メモリ解放
	DWCi_HEAPlFree(cnv->buf);
}

//*****************************************************************************
// 機能 : BG フォントキャンバス消去
// 引数 : lcd  - LCD
// 返値 :
//*****************************************************************************
void  DWCi_FNTlDeleteBgLcd(int lcd)
{
	CANVAS*  cnv = &MemFont->bg[lcd];

	DWCi_FNTlDeleteBg(cnv);
}

//*****************************************************************************
// 機能 : フォント描画
// 引数 : canvas  - キャンバス
//        x, y    - 座標
//        color   - 色
//        flag    - 描画フラグ
//        txt     - 文字列
// 返値 :
//*****************************************************************************
void  DWCi_FNTlDraw(FNTCANV canvas, int x, int y, int color, u32 flag
				  , const wchar_t* txt)
{
	CANVAS*  cnv = (CANVAS*)canvas;

	NNS_G2dTextCanvasDrawText(&cnv->text, x, y, color, flag, (NNSG2dChar*)txt);
}

//*****************************************************************************
// 機能 : フォントキャラクタ表示
//        x, y    - 座標
//        color   - 色
//        chr     - 文字
//        font    - フォントインデックス
// 返値 :
//*****************************************************************************
void  DWCi_FNTlDrawCharEx(FNTCANV canvas, int x, int y, int color, wchar_t chr
					  , int font)
{
	CANVAS*  cnv = (CANVAS*)canvas;

	NNS_G2dCharCanvasDrawChar(&cnv->chr, &MemFont->font[font], x, y, color
		                    , chr);
}

//*****************************************************************************
// 機能 : フォント文字列表示
// 引数 : canvas    - キャンバス
//        x, y      - 座標
//        color     - 色
//        interval  - 描画間隔
//        txt       - 文字列
//        font      - フォントインデックス
// 返値 :
//*****************************************************************************
void  DWCi_FNTlDrawStringEx(FNTCANV canvas, int x, int y, int color
						  , int interval, const wchar_t* txt, int font)
{
	int  cx;
	int  w;

	while (*txt != L'\0') {
		w  = NNS_G2dFontGetCharWidth(&MemFont->font[font], *txt);
		cx = (interval - w) >> 1;
		DWCi_FNTlDrawCharEx(canvas, (x + cx), y, color, *txt, font);
		x += interval;
		++ txt;
	}
}

//*****************************************************************************
// 機能 : フォント矩形範囲内に描画
// 引数 : canvas  - キャンバス
//        x, y    - 矩形左上座標
//        w, h    - 矩形幅, 高さ
//        color   - 色
//        flag    - 描画フラグ
//        txt     - 文字列
// 返値 :
//*****************************************************************************
void  DWCi_FNTlDrawRect(FNTCANV canvas, int x, int y, int w, int h, int color
					  , u32 flag, const wchar_t* txt)
{
	CANVAS*  cnv = (CANVAS*)canvas;

	NNS_G2dTextCanvasDrawTextRect(&cnv->text, x, y, w, h, color, flag
		                        , (NNSG2dChar*)txt);
}

//*****************************************************************************
// 機能 : フォントクリア
// 引数 : canvas  - キャンバス
//        color  - 色
// 返値 :
//*****************************************************************************
void  DWCi_FNTlClear(FNTCANV canvas, int color)
{
	CANVAS*  cnv = (CANVAS*)canvas;

	NNS_G2dCharCanvasClear(&cnv->chr, color);
}

//*****************************************************************************
// 機能 : フォント矩形クリア
// 引数 : canvas  - キャンバス
//        x, y    - 矩形左上座標
//        w, h    - 矩形幅, 高さ
//        color  - 色
// 返値 :
//*****************************************************************************
void  DWCi_FNTlClearArea(FNTCANV canvas, int x, int y, int w, int h
					   , int color)
{
	CANVAS*  cnv = (CANVAS*)canvas;

	NNS_G2dCharCanvasClearArea(&cnv->chr, color, x, y, w, h);
}

//*****************************************************************************
// 機能 : フォントキャンバス表示
// 引数 : canvas  - キャンバスハンドラ
//        x, y    - 表示座標
//        cell    - セル
//        prio    - 表示優先順位
// 返値 :
//*****************************************************************************
void  DWCi_FNTlDisp(FNTCANV canvas, int x, int y, CELL cell, int prio)
{
	CANVAS*     cnv = (CANVAS*)canvas;
	GXOamAttr*  oam = DWCi_CELLlGetObj(cell, 0);

	DWCi_CELLlSetEffect  (cell, -1, GX_OAM_EFFECT_NONE, 0);
	DWCi_CELLlSetPalette (cell, -1, GX_OAM_MODE_NORMAL, PALETTE);
	DWCi_CELLlSetPriority(cell, -1, prio);
	NNS_G2dArrangeOBJ1D(oam, cnv->width, cnv->height, x, y
		              , GX_OAM_COLORMODE_16, cnv->name
					  , NNS_G2D_OBJVRAMMODE_128K);
}

//*****************************************************************************
// 機能 : BG フォントキャンバス更新
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_FNTlRenewBg(FNTCANV canvas)
{
	if (canvas == &MemFont->bg[0]) {
		MemFont->renew[0] = true;
	}
	else {
		MemFont->renew[1] = true;
	}
}

//*****************************************************************************
// 機能 : 文字列の幅を取得
// 引数 :
// 返値 : int  - 幅サイズ
//*****************************************************************************
int  DWCi_FNTlCalcWidth(FNTCANV canvas, const wchar_t* txt)
{
	CANVAS*  cnv = (CANVAS*)canvas;

	return  NNS_G2dTextCanvasGetTextWidth(&cnv->text, (NNSG2dChar*)txt);
}
