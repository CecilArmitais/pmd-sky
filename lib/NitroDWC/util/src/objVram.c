/*****************************************************************************/
/*                                                                           */
/*  OBJ 用 VRAM                                                              */
/*      objVram.c                                                            */
/*          ver. 1.1                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[1] 2005.09.13 14:00
	アサートを追加

	[0] 2005.07.09 20:33
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  <nitro.h>
#include  <stdbool.h>
#include  "define.h"
#include  "deque.h"
#include  "heap.h"
#include  "list.h"
#include  "objVram.h"

//=============================================================================
// 定数
//=============================================================================
// キャラクタ最大数
#define  CHAR_MAX       32
// 開始キャラクタネーム
#define  START_NAME    768
// 最終キャラクタネーム
#define  END_NAME     1024

//=============================================================================
// 定義
//=============================================================================

//=============================================================================
// 構造体
//=============================================================================
// VRAM 情報
typedef struct  tagOVRINFO {
	LISTNODE  node;            // リストノード
	u16       name;            // 先頭 キャラクタネーム
	u16       num;             // キャラクタ数
}  OVRINFO;

// VRAM パラメータ
typedef struct  tagOVRPRM {
	OVRINFO  info[CHAR_MAX];   // VRAM 情報
	OVRINFO  head;             // 先頭
	OVRINFO  tail;             // 末尾
	LIST    list;              // リストハンドラ
	QUEUE   unused;            // 未使用 VRAM 情報格納スタック
}  OVRPRM;

// メモリ
typedef struct  tagMEMOV {
	OVRPRM  prm[2];            // VRAM パラメータ
}  MEMOVR;

//=============================================================================
// 変数
//=============================================================================
static MEMOVR*  MemOvr;        // メモリ

//=============================================================================
// プロトタイプ宣言
//=============================================================================

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : OBJ 用 VRAM 初期化
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_OVRlInit()
{
	int  i;

	// メモリ確保
	MemOvr = DWCi_HEAPlAllocEx(sizeof(MEMOVR), 4);
	for (i = 0; i < 2; ++ i) {
		// 未使用 VRAM 情報格納スタック初期化
		MemOvr->prm[i].unused = DWCi_QUElFormEx(CHAR_MAX, MemOvr->prm[i].info
			                                 , sizeof(OVRINFO));
		// リスト初期化
		MemOvr->prm[i].list = DWCi_LSTlForm();
		MemOvr->prm[i].head.name = START_NAME;
		MemOvr->prm[i].tail.name = END_NAME;
		DWCi_LSTlPushFront(MemOvr->prm[i].list, &MemOvr->prm[i].head);
		DWCi_LSTlPushBack (MemOvr->prm[i].list, &MemOvr->prm[i].tail);
	}
}

//*****************************************************************************
// 機能 : OBJ 用 VRAM 終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_OVRlEnd()
{
	int  i;

	for (i = 0; i < 2; ++ i) {
		// リスト終了
		DWCi_LSTlDelete(MemOvr->prm[i].list);
		// スタック終了
		DWCi_QUElDelete(MemOvr->prm[i].unused);
	}

	// メモリ解放
	DWCi_HEAPlFree(MemOvr);
}

//*****************************************************************************
// 機能 : OBJ 用 VRAM 割り当て
// 引数 : lcd   - LCD
//        num   - キャラクタ数
//        head  - 先頭から割り当てるか？
//        name  - キャラクタネーム       <<-- 返値
// 返値 : OVR   - OBJ 用 VRAM ハンドラ
//*****************************************************************************
OVR  DWCi_OVRlAlloc(int lcd, int num, bool head, int* name)
{
	OVRINFO*   info = DWCi_QUElPopBack(MemOvr->prm[lcd].unused);
	OVRINFO*   c;
	OVRINFO*   n;
	OSIrqMask  irq;
	int        nx;
	int        nu = MATH_ROUNDUP(num, 4) >> 2;

	SDK_ASSERTMSG(info, "fail : DWCi_OVRlAlloc\n");

	info->num = (u16)nu;
	// 挿入する位置を決定
	irq = OS_DisableIrqMask(OS_IE_V_BLANK);
	if (head) {
		for (c = &MemOvr->prm[lcd].head; c != &MemOvr->prm[lcd].tail; c = n) {
			n  = DWCi_LSTlNext(c);
			nx = c->name + c->num;
			if ((nx + nu) > n->name)  continue;
			info->name = (u16)nx;
			DWCi_LSTlInsert(n, info);
			break;
		}
		if (c == &MemOvr->prm[lcd].tail)  OS_Panic("fail : DWCi_OVRlAlloc\n");
	}
	else {
		for (c = &MemOvr->prm[lcd].tail; c != &MemOvr->prm[lcd].head; c = n) {
			n  = DWCi_LSTlPrevious(c);
			nx = c->name - nu;
			if (nx < (n->name + n->num))  continue;
			info->name = (u16)nx;
			DWCi_LSTlInsert(c, info);
			break;
		}
		if (c == &MemOvr->prm[lcd].head)  OS_Panic("fail : DWCi_OVRlAlloc\n");
	}
	*name = info->name;
	OS_EnableIrqMask(irq);
	return  info;
}

//*****************************************************************************
// 機能 : OBJ 用 VRAM 解放
// 引数 : ovram  - OBJ 用 VRAM ハンドラ
// 返値 :
//*****************************************************************************
void  DWCi_OVRlFree(OVR ovram)
{
	OVRINFO*  info = ovram;
	int       lcd  = LCD_BOTTOM;

	DWCi_LSTlErase(info);
	if (info >= MemOvr->prm[1].info)  lcd = LCD_TOP;
	DWCi_QUElPushBack(MemOvr->prm[lcd].unused, info);
}
