/*****************************************************************************/
/*                                                                           */
/*  セル                                                                     */
/*      cell.c                                                               */
/*          ver. 1.2                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[2] 2005.09.13 13:14
	デバッグ用処理を追加

	[1] 2005.09.06 16:49
	アサートを追加

	[0] 2005.07.07 09:20
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  <nitro.h>
#include  <stdbool.h>
#include  <base/dwc_report.h>
#include  "define.h"
#include  "cell.h"
#include  "deque.h"
#include  "heap.h"
#include  "list.h"

//=============================================================================
// コンパイル設定
//=============================================================================
//#define  CS_CELL_DEBUG

//=============================================================================
// 定数
//=============================================================================
// セル最大数
#define  CELL_MAX    32

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 構造体
//=============================================================================
// セル情報
typedef struct  tagCELLINFO {
	LISTNODE  node;            // リストノード
	OBJ       obj;             // CELL 先頭 OBJ
	u8        num;             // 構成 OBJ 数
}  CELLINFO;

// セルパラメータ
typedef struct  tagCELLPRM {
	CELLINFO  cell[CELL_MAX];  // セル
	CELLINFO  head;            // 先頭セル
	CELLINFO  tail;            // 末尾セル
	LIST      list;            // リストハンドラ
	QUEUE     unused;          // 未使用セル格納スタック
}  CELLPRM;

// メモリ
typedef struct  tagMEMCELL {
	CELLPRM  c[2];             // セルパラメータ
}  MEMCELL;

//=============================================================================
// 変数
//=============================================================================
static MEMCELL*  MemCell;      // メモリ

//=============================================================================
// プロトタイプ宣言
//=============================================================================

//=============================================================================
// デバッグ用
//=============================================================================
#ifdef  CS_CELL_DEBUG
static u32  ActiveNum[2];
#endif         // CS_CELL_DEBUG

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : セル初期化
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_CELLlInit()
{
	int  idx;
	int  i;

	// メモリ確保
	MemCell = DWCi_HEAPlAllocEx(sizeof(MEMCELL), 4);
	for (i = 0; i < 2; ++ i) {
		// 未使用セル格納スタック初期化
		MemCell->c[i].unused = DWCi_QUElFormEx(CELL_MAX, MemCell->c[i].cell
			                                 , sizeof(CELLINFO));
		// リスト初期化
		MemCell->c[i].list = DWCi_LSTlForm();
		if (! i)  idx = 128 - CELL_OBL_NUM_T;
		else      idx = 128 - CELL_OBL_NUM_B;
		MemCell->c[i].head.obj = DWCi_OBJlGetOam(i, idx);
		MemCell->c[i].tail.obj = (OBJ)((u8*)DWCi_OBJlGetOam(i, 127)
			                           + sizeof(GXOamAttr));
		DWCi_LSTlPushFront(MemCell->c[i].list, &MemCell->c[i].head);
		DWCi_LSTlPushBack (MemCell->c[i].list, &MemCell->c[i].tail);
	}
}

//*****************************************************************************
// 機能 : セル終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_CELLlEnd()
{
	int  i;

	for (i = 0; i < 2; ++ i) {
		// リスト終了
		DWCi_LSTlDelete(MemCell->c[i].list);
		// スタック終了
		DWCi_QUElDelete(MemCell->c[i].unused);
	}

	// メモリ解放
	DWCi_HEAPlFree(MemCell);
}

//*****************************************************************************
// 機能 : セル生成
// 引数 : lcd   - LCD
//        num   - 必要な OBJ 数
//        head  - 先頭から取得するか？
// 返値 : CELL  - セルハンドラ
//*****************************************************************************
CELL  DWCi_CELLlForm(int lcd, int num, bool head)
{
	CELLINFO*   cell = DWCi_QUElPopBack(MemCell->c[lcd].unused);
	CELLINFO*   c;
	CELLINFO*   n;
	GXOamAttr*  obj;
	GXOamAttr*  nobj;
	OSIrqMask   irq;

	SDK_ASSERTMSG(cell, "fail : DWCi_CELLlForm\n");

	// 挿入する位置を決定
	irq = OS_DisableIrqMask(OS_IE_V_BLANK);
	if (head) {
		for (c = &MemCell->c[lcd].head; c != &MemCell->c[lcd].tail; c = n) {
			n    = DWCi_LSTlNext(c);
			obj  = (GXOamAttr*)c->obj + c->num;
			nobj = obj + num;
			if (nobj > n->obj)  continue;
			cell->obj = obj;
			DWCi_LSTlInsert(n, cell);
			break;
		}
		if (c == &MemCell->c[lcd].tail)  OS_Panic("fail : DWCi_CELLlForm\n");
	}
	else {
		for (c = &MemCell->c[lcd].tail; c != &MemCell->c[lcd].head; c = n) {
			n    = DWCi_LSTlPrevious(c);
			obj  = (GXOamAttr*)(c->obj) - num;
			nobj = (GXOamAttr*)(n->obj) + n->num;
			if (obj < nobj)  continue;
			cell->obj = obj;
			DWCi_LSTlInsert(c, cell);
			break;
		}
		if (c == &MemCell->c[lcd].head)  OS_Panic("fail : DWCi_CELLlForm\n");
	}
	OS_EnableIrqMask(irq);

	#ifdef  CS_CELL_DEBUG
	{
		DWC_Printf(DWC_REPORTFLAG_UTIL
			     , "DWCi_CELLlForm   : %d - %02d - %08X - %02d - %d\n"
			     , lcd, (++ ActiveNum[lcd]), cell, num, head);
	}
	#endif     // CS_CELL_DEBUG

	cell->num = (u8)num;

	return  cell;
}

//*****************************************************************************
// 機能 : セル削除
// 引数 : cell  - セルハンドラ
// 返値 :
//*****************************************************************************
void  DWCi_CELLlDelete(CELL cell)
{
	CELLINFO*   c   = cell;
	GXOamAttr*  oam = c->obj;
	int         lcd = LCD_BOTTOM;
	int         i;

	SDK_ASSERTMSG(cell, "fail : DWCi_CELLlDelete\n");

	// セル非表示に
	for (i = 0; i < c->num; ++ i, ++ oam) {
		G2_SetOBJEffect(oam, GX_OAM_EFFECT_NODISPLAY, 0);
	}

	DWCi_LSTlErase(c);
	if (c >= MemCell->c[1].cell)  lcd = LCD_TOP;
	DWCi_QUElPushBack(MemCell->c[lcd].unused, c);

	#ifdef  CS_CELL_DEBUG
	{
		DWC_Printf(DWC_REPORTFLAG_UTIL
			     , "DWCi_CELLlDelete : %d - %02d - %08X\n"
			     , lcd, (-- ActiveNum[lcd]), cell);
	}
	#endif     // CS_CELL_DEBUG
}

//*****************************************************************************
// 機能 : セル内の OBJ アドレスを取得
// 引数 : cell  - セルハンドラ
//        idx   - セル内の OBJ インデックス
// 返値 :
//*****************************************************************************
OBJ  DWCi_CELLlGetObj(CELL cell, int idx)
{
	CELLINFO*   c   = cell;
	GXOamAttr*  oam = c->obj;

	return  &oam[idx];
}

//*****************************************************************************
// 機能 : セルの 構成 OBJ 数を取得
// 引数 : cell  - セルハンドラ
// 返値 : int   - OBJ 数
//*****************************************************************************
int  DWCi_CELLlGetObjNum(CELL cell)
{
	CELLINFO*   c   = cell;

	return  c->num;
}

//*****************************************************************************
// 機能 : セルに OBJ アトリビュートをセット
// 引数 : cell  - セルハンドラ
//        idx   - セル内の OBJ インデックス (-1 : 全て)
//        attr  - OBJ アトリビュート
// 返値 :
//*****************************************************************************
void  DWCi_CELLlSetAttr(CELL cell, int idx, const OBJATTR* attr)
{
	CELLINFO*   c   = cell;
	GXOamAttr*  oam = c->obj;
	int         i;

	if (idx >= 0) {
		DWCi_OBJlSetAttr(&oam[idx], attr);
		return;
	}

	for (i = 0; i < c->num; ++ i)  	DWCi_OBJlSetAttr(&oam[i], attr);
}

//*****************************************************************************
// 機能 : セルに OBJ エフェクトの種類をセット
// 引数 : cell    - セルハンドラ
//        idx     - セル内の OBJ インデックス (-1 : 全て)
//        effect  - エフェクトの種類
//        affine  - アフィン変換パラメータ
// 返値 :
//*****************************************************************************
void  DWCi_CELLlSetEffect(CELL cell, int idx, GXOamEffect effect, int affine)
{
	CELLINFO*   c   = cell;
	GXOamAttr*  oam = c->obj;
	int         i;

	if (idx >= 0) {
		G2_SetOBJEffect(&oam[idx], effect, affine);
		return;
	}

	for (i = 0; i < c->num; ++ i)  	G2_SetOBJEffect(&oam[i], effect, affine);
}

//*****************************************************************************
// 機能 : セルに OBJ パレットをセット
// 引数 : cell  - セルハンドラ
//        idx   - セル内の OBJ インデックス (-1 : 全て)
//        mode  - OBJ モード
//        plt   - カラーパレット
// 返値 :
//*****************************************************************************
void  DWCi_CELLlSetPalette(CELL cell, int idx, GXOamMode mode, int plt)
{
	CELLINFO*   c   = cell;
	GXOamAttr*  oam = c->obj;
	int         i;

	if (idx >= 0) {
		G2_SetOBJMode(&oam[idx], mode, plt);
		return;
	}

	for (i = 0; i < c->num; ++ i)  	G2_SetOBJMode(&oam[i], mode, plt);
}

//*****************************************************************************
// 機能 : セルに OBJ 座標をセット
// 引数 : cell  - セルハンドラ
//        idx   - セル内の OBJ インデックス (-1 : 全て)
//        x, y  - 座標
// 返値 :
//*****************************************************************************
void  DWCi_CELLlSetPosition(CELL cell, int idx, int x, int y)
{
	CELLINFO*   c   = cell;
	GXOamAttr*  oam = c->obj;
	int         i;
	int         dx, dy;
	int         x0, y0, x1, y1;

	if (idx >= 0) {
		G2_SetOBJPosition(&oam[idx], x, y);
		return;
	}

	G2_GetOBJPosition(oam, (u32*)&x0, (u32*)&y0);
	G2_SetOBJPosition(oam, x, y);
	dx = x - x0;
	dy = y - y0;
	for (i = 1; i < c->num; ++ i) {
		G2_GetOBJPosition(&oam[i], (u32*)&x1, (u32*)&y1);
		G2_SetOBJPosition(&oam[i], (x1 + dx), (y1 + dy));
	}
}

//*****************************************************************************
// 機能 : セルに OBJ 先頭キャラクタネームをセット
// 引数 : cell  - セルハンドラ
//        idx   - セル内の OBJ インデックス (-1 : 全て)
//        name  - 先頭キャラクタネーム
// 返値 :
//*****************************************************************************
void  DWCi_CELLlSetName(CELL cell, int idx, int name)
{
	CELLINFO*   c   = cell;
	GXOamAttr*  oam = c->obj;
	int         i;

	if (idx >= 0) {
		G2_SetOBJCharName(&oam[idx], name);
		return;
	}

	for (i = 0; i < c->num; ++ i)  	G2_SetOBJCharName(&oam[i], name);
}

//*****************************************************************************
// 機能 : セルに OBJ 表示優先順位をセット
// 引数 : cell      - セルハンドラ
//        idx       - セル内の OBJ インデックス (-1 : 全て)
//        priority  - 表示優先順位
// 返値 :
//*****************************************************************************
void  DWCi_CELLlSetPriority(CELL cell, int idx, int priority)
{
	CELLINFO*   c   = cell;
	GXOamAttr*  oam = c->obj;
	int         i;

	if (idx >= 0) {
		G2_SetOBJPriority(&oam[idx], priority);
		return;
	}

	for (i = 0; i < c->num; ++ i)  	G2_SetOBJPriority(&oam[i], priority);
}

//*****************************************************************************
// 機能 : セルの OBJ 座標を取得
// 引数 : cell  - セルハンドラ
//        idx   - セル内の OBJ インデックス
//        x, y  - 座標  <<-- 返値
// 返値 :
//*****************************************************************************
void  DWCi_CELLlGetPosition(CELL cell, int idx, int* x, int* y)
{
	CELLINFO*   c   = cell;
	GXOamAttr*  oam = c->obj;

	G2_GetOBJPosition(&oam[idx], (u32*)x, (u32*)y);
}

//*****************************************************************************
// 機能 : セルの OBJ 形状を取得
// 引数 : cell        - セルハンドラ
//        idx         - セル内の OBJ インデックス
// 返値 : GXOamShape  - OBJ 形状
//*****************************************************************************
GXOamShape  DWCi_CELLlGetShape(CELL cell, int idx)
{
	CELLINFO*   c   = cell;
	GXOamAttr*  oam = c->obj;

	return  G2_GetOBJShape(&oam[idx]);
}
