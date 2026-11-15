/*****************************************************************************/
/*                                                                           */
/*  フォント表示 ヘッダファイル                                              */
/*      font.h                                                               */
/*          ver. 1.1                                                         */
/*                                                                           */
/*****************************************************************************/
#ifndef  FONT_H
#define  FONT_H

//=============================================================================
// インクルード
//=============================================================================
#include  "foundation.h"
#include  "obj.h"

//=============================================================================
// 定義
//=============================================================================
// キャンバスハンドラ
typedef  void*    FNTCANV;

// フォント
enum  tagFONT {
	FNT_M,             // M
	FNT_S,             // S
};

// フォントカラー
enum  tagFONTCOLOR {
	FNT_NULL,          // 透明
	FNT_WHITE,         // 白
	FNT_BLACK,         // 黒
	FNT_GRAY,          // 灰色
	FNT_RED,           // 赤
	FNT_GREEN,         // 緑
	FNT_BLUE,          // 青
	FNT_YELLOW,        // 黄色
	FNT_PURPLE,        // 紫
	FNT_L_BLUE,        // 水色
	FNT_RED_D,         // 暗赤
	FNT_GREEN_D,       // 暗緑
	FNT_BLUE_D,        // 暗青
	FNT_YELLOW_D,      // 暗黄色
	FNT_PURPLE_D,      // 暗紫
	FNT_L_BLUE_D,      // 暗水色
};

//-----------------------------------------------------------------------------
// フォントフラグ
//-----------------------------------------------------------------------------
// 標準
#define  FNT_FLAG_DEFAULT     \
	( NNS_G2D_VERTICALORIGIN_TOP | NNS_G2D_HORIZONTALORIGIN_LEFT              \
    | NNS_G2D_HORIZONTALALIGN_LEFT)
// センタリング
#define  FNT_FLAG_CENTER_H    \
	( NNS_G2D_VERTICALORIGIN_TOP | NNS_G2D_HORIZONTALORIGIN_CENTER            \
    | NNS_G2D_HORIZONTALALIGN_CENTER)
// 左
#define  FNT_FLAG_LEFT        \
	(NNS_G2D_HORIZONTALALIGN_LEFT | NNS_G2D_VERTICALALIGN_MIDDLE)
// 中央
#define  FNT_FLAG_MIDDLE      \
	(NNS_G2D_HORIZONTALALIGN_CENTER | NNS_G2D_VERTICALALIGN_MIDDLE)

//=============================================================================
// 関数
//=============================================================================
//-----------------------------------------------------------------------------
// 機能 : フォント表示初期化
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
void  DWCi_FNTlInit();

//-----------------------------------------------------------------------------
// 機能 : フォント終了
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
void  DWCi_FNTlEnd();

//-----------------------------------------------------------------------------
// 機能 : フォントキャンバス作成
// 引数 : lcd      - LCD
//        width    - 幅
//        height   - 高さ
//        head     - 先頭から割り当てるか？
//        obj      - 必要な OBJ 数          <<-- 返値
//        font     - フォントインデックス
// 返値 : FNTCANV  - キャンバスハンドラ
//-----------------------------------------------------------------------------
FNTCANV  DWCi_FNTlFormEx(int lcd, int width, int height, bool head, int* obj
					   , int font);

inline FNTCANV  DWCi_FNTlForm(int lcd, int width, int height, bool head
							, int* obj)
{
	return  DWCi_FNTlFormEx(lcd, width, height, head, obj, FNT_M);
}

//-----------------------------------------------------------------------------
// 機能 : フォントキャンバス削除
// 引数 : canvas  - キャンバスハンドラ
// 返値 :
//-----------------------------------------------------------------------------
void  DWCi_FNTlDelete(FNTCANV canvas);

//-----------------------------------------------------------------------------
// 機能 : BG フォントキャンバス作成
// 引数 : lcd      - LCD
//        font     - フォントインデックス
// 返値 : FNTCANV  - キャンバスハンドラ
//-----------------------------------------------------------------------------
FNTCANV  DWCi_FNTlFormBgEx(int lcd, int font);

inline FNTCANV  DWCi_FNTlFormBg(int lcd)
{
	return  DWCi_FNTlFormBgEx(lcd, FNT_M);
}

//-----------------------------------------------------------------------------
// 機能 : BG フォントキャンバス消去
// 引数 : canvas  - キャンバスハンドラ
// 返値 :
//-----------------------------------------------------------------------------
void  DWCi_FNTlDeleteBg(FNTCANV canvas);

//-----------------------------------------------------------------------------
// 機能 : BG フォントキャンバス消去
// 引数 : lcd  - LCD
// 返値 :
//-----------------------------------------------------------------------------
void  DWCi_FNTlDeleteBgLcd(int lcd);

//-----------------------------------------------------------------------------
// 機能 : フォント描画
// 引数 : canvas  - キャンバス
//        x, y    - 座標
//        color   - 色
//        flag    - 描画フラグ
//        txt     - 文字列
// 返値 :
//-----------------------------------------------------------------------------
void  DWCi_FNTlDraw(FNTCANV canvas, int x, int y, int color, u32 flag
				  , const wchar_t* txt);

//-----------------------------------------------------------------------------
// 機能 : フォントキャラクタ表示
//        x, y    - 座標
//        color   - 色
//        chr     - 文字
//        font    - フォントインデックス
// 返値 :
//-----------------------------------------------------------------------------
void  DWCi_FNTlDrawCharEx(FNTCANV canvas, int x, int y, int color, wchar_t chr
					  , int font);

inline void  DWCi_FNTlDrawChar(FNTCANV canvas, int x, int y, int color
							 , wchar_t chr)
{
	DWCi_FNTlDrawCharEx(canvas, x, y, color, chr, FNT_M);
}

//-----------------------------------------------------------------------------
// 機能 : フォント文字列表示
// 引数 : canvas    - キャンバス
//        x, y      - 座標
//        color     - 色
//        interval  - 描画間隔
//        txt       - 文字列
//        font      - フォントインデックス
// 返値 :
//-----------------------------------------------------------------------------
void  DWCi_FNTlDrawStringEx(FNTCANV canvas, int x, int y, int color
						  , int interval, const wchar_t* txt, int font);

inline void  DWCi_FNTlDrawString(FNTCANV canvas, int x, int y, int color
							   , int interval, const wchar_t* txt)
{
	DWCi_FNTlDrawStringEx(canvas, x, y, color, interval, txt, FNT_M);
}

//-----------------------------------------------------------------------------
// 機能 : フォント矩形範囲内に描画
// 引数 : canvas  - キャンバス
//        x, y    - 矩形左上座標
//        w, h    - 矩形幅, 高さ
//        color   - 色
//        flag    - 描画フラグ
//        txt     - 文字列
// 返値 :
//-----------------------------------------------------------------------------
void  DWCi_FNTlDrawRect(FNTCANV canvas, int x, int y, int w, int h, int color
					  , u32 flag, const wchar_t* txt);

inline void  DWCi_FNTlDrawRectA(FNTCANV canvas, const AREA* a, int color
							  , u32 flag, const wchar_t* txt)
{
	DWCi_FNTlDrawRect(canvas, a->l, a->t, a->w, a->h, color, flag, txt);
}

inline void  DWCi_FNTlDrawRectR(FNTCANV canvas, const RECT* r, int color
							  , u32 flag, const wchar_t* txt)
{
	DWCi_FNTlDrawRect(canvas, r->l, r->t, (r->r - r->l), (r->b - r->t)
		            , color, flag, txt);
}

//-----------------------------------------------------------------------------
// 機能 : フォントクリア
// 引数 : canvas  - キャンバス
//        color  - 色
// 返値 :
//-----------------------------------------------------------------------------
void  DWCi_FNTlClear(FNTCANV canvas, int color);

//-----------------------------------------------------------------------------
// 機能 : フォント矩形クリア
// 引数 : canvas  - キャンバス
//        x, y    - 矩形左上座標
//        w, h    - 矩形幅, 高さ
//        color  - 色
// 返値 :
//-----------------------------------------------------------------------------
void  DWCi_FNTlClearArea(FNTCANV canvas, int x, int y, int w, int h
					   , int color);

//-----------------------------------------------------------------------------
// 機能 : フォントキャンバス表示
// 引数 : canvas  - キャンバスハンドラ
//        x, y    - 表示座標
//        cell    - セル
//        prio    - 表示優先順位
// 返値 :
//-----------------------------------------------------------------------------
void  DWCi_FNTlDisp(FNTCANV canvas, int x, int y, CELL cell, int prio);

//-----------------------------------------------------------------------------
// 機能 : フォントキャンバス非表示
// 引数 : cell  - セル
// 返値 :
//-----------------------------------------------------------------------------
inline void  DWCi_FNTlDispOff(CELL cell)
{
	DWCi_CELLlSetEffect(cell, -1, GX_OAM_EFFECT_NODISPLAY, 0);
}

//-----------------------------------------------------------------------------
// 機能 : BG フォントキャンバス更新
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
void  DWCi_FNTlRenewBg(FNTCANV canvas);

//-----------------------------------------------------------------------------
// 機能 : 文字列の幅を取得
// 引数 :
// 返値 : int  - 幅サイズ
//-----------------------------------------------------------------------------
int  DWCi_FNTlCalcWidth(FNTCANV canvas, const wchar_t* txt);


#endif         // FONT_H
