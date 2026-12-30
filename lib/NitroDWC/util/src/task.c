/*****************************************************************************/
/*                                                                           */
/*  タスク                                                                   */
/*      task.c                                                               */
/*          ver. 1.2                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[2] 2005.09.12 22:12
	デバッグ出力を変更

	[1] 2005.09.06 13:25
	デバッグ用処理を追加

	[0] 2005.06.06 18:44
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  <nitro.h>
#include  <stdbool.h>
#include  <base/dwc_report.h>
#include  "deque.h"
#include  "heap.h"
#include  "list.h"
#include  "task.h"

//=============================================================================
// コンパイル設定
//=============================================================================
// デバッグモード
//#define  CS_TASK_DEBUG

//=============================================================================
// 定数
//=============================================================================
// タスク数
static const u8  TSK_NUM[] = { 128, 32 };

//=============================================================================
// 構造体
//=============================================================================
// タスクコントロールブロック
typedef struct  tagTCB {
	LISTNODE  node;            // リストノード
	FUNCTASK  func;            // 処理関数
	void*     work;            // ワークエリアへのポインタ
	u8        prio;            // 処理優先度
	bool      alloc;           // メモリ確保フラグ
}  TCB;

// タスクパラメータ
typedef struct  tagTSKPRM {
	QUEUE  unused;             // 未使用   TCB 格納スタック
	QUEUE  del;                // 削除する TCB 格納スタック
	LIST   list;               // リストハンドラ
	TCB    head;               // 先頭 TCB
	TCB    tail;               // 末尾 TCB
	int    size;               // タスク数
	bool   active;
	TCB*   tcb;                // タスクコントロールブロック
}  TSKPRM;

// メモリ
typedef struct  tagMEMTASK {
	TSKPRM  task[2];           // タスク
}  MEMTASK;

//=============================================================================
// 変数
//=============================================================================
static MEMTASK*  MemTask;      // メモリ

//=============================================================================
// デバッグ用
//=============================================================================
#ifdef  CS_TASK_DEBUG
static u32  ActiveNum[2];
#endif         // CS_TASK_DEBUG

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// タスク生成
static TASK  formTask(int kind, FUNCTASK func, void* work, u8 prio
					, bool alloc);
// TCB 削除
static void  deleteTcb(int kind, TCB* tcb);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : タスク初期化
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_TSKlInit()
{
	int  i;

	// メモリ確保
	MemTask = DWCi_HEAPlAllocEx(sizeof(MEMTASK), 4);

	for (i = 0; i < 2; ++ i) {
		MemTask->task[i].size = TSK_NUM[i];
		MemTask->task[i].tcb  = DWCi_HEAPlAllocEx((sizeof(TCB) * TSK_NUM[i]), 4);
		// 未使用 TCB 格納スタックの初期化
		MemTask->task[i].unused = DWCi_QUElFormEx(TSK_NUM[i]
		                                        , MemTask->task[i].tcb
												, sizeof(TCB));
		// 削除する TCB 格納スタックの初期化
		MemTask->task[i].del = DWCi_QUElForm(TSK_NUM[i]);
		// リスト初期化
		MemTask->task[i].list = DWCi_LSTlForm();
		// タスクパラメータ初期化
		MemTask->task[i].head.prio = 0;
		MemTask->task[i].tail.prio = 0xFF;
		DWCi_LSTlPushFront(MemTask->task[i].list, &MemTask->task[i].head);
		DWCi_LSTlPushBack (MemTask->task[i].list, &MemTask->task[i].tail);
		MemTask->task[i].active = 1;
	}
}

//*****************************************************************************
// 機能 : タスク終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_TSKlEnd()
{
	int  i;

	for (i = 0; i < 2; ++ i) {
		// リスト終了
		DWCi_LSTlDelete(MemTask->task[i].list);
		// スタック終了
		DWCi_QUElDelete(MemTask->task[i].unused);
	}

	// メモリ解放
	DWCi_HEAPlFree(MemTask);
}

//*****************************************************************************
// 機能 : タスク実行関数
// 引数 : kind  - 種類
// 返値 :
//*****************************************************************************
void  DWCi_TSKlAct(int kind)
{
	if (! MemTask->task[kind].active)  return;

	TCB*  t = DWCi_LSTlNext(&MemTask->task[kind].head);
	int   i;

	// 処理関数実行
	for ( ; t != &MemTask->task[kind].tail; t = DWCi_LSTlNext(t)) {
		t->func((TASK)t, t->work);
	}

	// TCB 削除
	for (i = 0; i < MemTask->task[kind].size; ++ i) {
		if (! (t = DWCi_QUElPopBack(MemTask->task[kind].del)))  break;
		deleteTcb(kind, t);
	}
}

//*****************************************************************************
// 機能 : タスク生成
// 引数 : kind  - 種類
//        func  - 処理関数
//        work  - ワークエリアへのポインタ
//        prio  - 優先度 (1 - 254)
// 返値 : TASK  - 生成したタスクポインタ
//*****************************************************************************
TASK  DWCi_TSKlForm(int kind, FUNCTASK func, void* work, u8 prio)
{
	return  formTask(kind, func, work, prio, false);
}
//*****************************************************************************
// 機能 : タスク生成 (内部でメモリ確保)
// 引数 : kind  - 種類
//        func  - 処理関数
//        size  - ワークエリアのサイズ
//        prio  - 優先度 (1 - 254)
// 返値 : TASK  - 生成したタスクポインタ
//*****************************************************************************
TASK  DWCi_TSKlFormEx(int kind, FUNCTASK func, u32 size, u8 prio)
{
	void*  work  = NULL;
	bool   alloc = false;

	if (size) {
		work = DWCi_HEAPlAlloc(size, 4);
		alloc = true;
	}

	return  formTask(kind, func, work, prio, alloc);
}
//-----------------------------------------------------------------------------
// 機能 : タスク生成
// 引数 : kind   - 種類
//        func   - 処理関数
//        work   - ワークエリアへのポインタ
//        prio   - 優先度 (1 - 254)
//        alloc  - メモリ確保を行ったか？
// 返値 : TASK   - 生成したタスクポインタ
//-----------------------------------------------------------------------------
static TASK  formTask(int kind, FUNCTASK func, void* work, u8 prio
					, bool alloc)
{
	TCB*       tcb = DWCi_QUElPopBack(MemTask->task[kind].unused);
	TCB*       t;
	OSIrqMask  irq;

	SDK_ASSERTMSG(tcb, "fail : formTask\n");
	#ifdef  CS_TASK_DEBUG
	{
		DWC_Printf(DWC_REPORTFLAG_UTIL, "formTask  : %d - %02d - %08X - %03d\n"
			     , kind, (++ ActiveNum[kind]), func, prio);
	}
	#endif     // CS_TASK_DEBUG

	tcb->func  = func;
	tcb->work  = work;
	tcb->prio  = prio;
	tcb->alloc = alloc;

	// 優先度を比較し挿入する位置を決定
	irq = OS_DisableIrqMask(OS_IE_V_BLANK);
	for (t = DWCi_LSTlNext(&MemTask->task[kind].head);
		 true;
		 t = DWCi_LSTlNext(t))
	{
		if (prio >= t->prio)  continue;
		DWCi_LSTlInsert(t, tcb);
		break;
	}
	OS_EnableIrqMask(irq);

	return  (TASK)tcb;
}

//*****************************************************************************
// 機能 : タスク処理関数の変更
// 引数 : task  - タスクポインタ
//        func  - 処理関数
// 返値 :
//*****************************************************************************
void  DWCi_TSKlChangeFunc(TASK task, FUNCTASK func)
{
	((TCB*)task)->func = func;
}

//*****************************************************************************
// 機能 : タスク削除
// 引数 : kind  - 種類
//        task  - 削除するタスクポインタ
// 返値 :
//*****************************************************************************
void  DWCi_TSKlDelete(int kind, TASK task)
{
	DWCi_QUElPushBack(MemTask->task[kind].del, task);
}

//*****************************************************************************
// 機能 : タスク即時削除
// 引数 : kind  - 種類
//        task  - 削除するタスクポインタ
// 返値 :
//*****************************************************************************
void  DWCi_TSKlDeleteEx(int kind, TASK task)
{
	deleteTcb(kind, task);
}

//-----------------------------------------------------------------------------
// 機能 : TCB 削除
// 引数 : kind  - 種類
//        tcb   - タスクコントロールブロック
// 返値 :
//-----------------------------------------------------------------------------
static void  deleteTcb(int kind, TCB* tcb)
{
	SDK_ASSERTMSG(tcb, "fail : deleteTcb\n");
	#ifdef  CS_TASK_DEBUG
	{
		DWC_Printf(DWC_REPORTFLAG_UTIL, "deleteTcb : %d - %02d - %08X - %03d\n"
			     , kind, (-- ActiveNum[kind]), tcb->func, tcb->prio);
	}
	#endif     // CS_TASK_DEBUG

	if (tcb->alloc)  DWCi_HEAPlFree(tcb->work);

	DWCi_LSTlErase(tcb);
	DWCi_QUElPushBack(MemTask->task[kind].unused, tcb);
}

void  DWCi_TSKlOperate(int kind, bool active)
{
	MemTask->task[kind].active = active;
}
