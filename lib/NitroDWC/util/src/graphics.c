/*****************************************************************************/
/*                                                                           */
/*  描画関数                                                                 */
/*      graphics.c                                                           */
/*          ver. 0.0                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[0] 2005.06.27 18:17
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  <nitro.h>
#include  <stdbool.h>
#include  "archive.h"
#include  "define.h"
#include  "foundation.h"
#include  "graphics.h"

//=============================================================================
// 定数
//=============================================================================

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 変数
//=============================================================================

//=============================================================================
// プロトタイプ宣言
//=============================================================================

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 指定表示面を可視に
// 引数 : lcd     - LCD
//        plane   - 表示面
// 返値 :
//*****************************************************************************
void  DWCi_GXlVisible(int lcd, int plane)
{
	int  pl;

	if (lcd == LCD_TOP) {
		pl = GXS_GetVisiblePlane() | plane;
		GXS_SetVisiblePlane (pl);
	}
	else {
		pl = GX_GetVisiblePlane() | plane;
		GX_SetVisiblePlane (pl);
	}
}

//*****************************************************************************
// 機能 : 指定表示面を不可視に
// 引数 : lcd     - LCD
//        plane   - 表示面
// 返値 :
//*****************************************************************************
void  DWCi_GXlInvisible(int lcd, int plane)
{
	int  pl;

	if (lcd == LCD_TOP) {
		pl = GXS_GetVisiblePlane() & (~plane);
		GXS_SetVisiblePlane (pl);
	}
	else {
		pl = GX_GetVisiblePlane() & (~plane);
		GX_SetVisiblePlane (pl);
	}

}

//*****************************************************************************
// 機能 : ウィンドウの位置を設定
// 引数 : lcd  - LCD
//        wnd  - ウィンドウ
//        r    - 矩形
// 返値 :
//*****************************************************************************
void  DWCi_GXlSetWndPosition(int lcd, int wnd, const RECT* r)
{
	if (lcd == LCD_TOP) {
		if (wnd == WINDOW_0)  G2S_SetWnd0Position(r->l, r->t, r->r, r->b);
		else                  G2S_SetWnd1Position(r->l, r->t, r->r, r->b);
	}
	else {
		if (wnd == WINDOW_0)  G2_SetWnd0Position (r->l, r->t, r->r, r->b);
		else                  G2_SetWnd1Position (r->l, r->t, r->r, r->b);
	}
}

//*****************************************************************************
// 機能 : ウィンドウ面設定
// 引数 : lcd     - LCD
//        wnd     - ウィンドウ
//        plane   - 面
//        effect  - カラー特殊効果の有無
// 返値 :
//*****************************************************************************
void  DWCi_GXlSetWndPlane(int lcd, int wnd, int plane, bool effect)
{
	switch (wnd) {
		case  WINDOW_0 :
			if (lcd == LCD_TOP)  G2S_SetWnd0InsidePlane(plane, effect);
			else                 G2_SetWnd0InsidePlane (plane, effect);
			break;
		case  WINDOW_1 :
			if (lcd == LCD_TOP)  G2S_SetWnd1InsidePlane(plane, effect);
			else                 G2_SetWnd1InsidePlane (plane, effect);
			break;
		case  WINDOW_OBJ :
			if (lcd == LCD_TOP)  G2S_SetWndOBJInsidePlane(plane, effect);
			else                 G2_SetWndOBJInsidePlane (plane, effect);
			break;
		case  WINDOW_OUT :
			if (lcd == LCD_TOP)  G2S_SetWndOutsidePlane(plane, effect);
			else                 G2_SetWndOutsidePlane (plane, effect);
			break;
	}
}
