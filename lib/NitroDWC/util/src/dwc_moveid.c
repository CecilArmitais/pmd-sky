/*****************************************************************************
	Wi-Fiユーザー情報移行ライブラリ（MOV）
	File:     dwc_moveid.c
	ver. 0.0 
*****************************************************************************/

//============================================================================
//  インクルード
//============================================================================
#include <base/dwc_report.h>
#include <nitro.h>
#include <nitro/wm.h>
#include <nitro/mb.h>
#include "dwc_moveid.h"
#include "dwc_mov_wh.h"
#include "dwc_mov_mbp.h"
#include "dwc_local.h"
#include <stdbool.h>
#include "setting.h"

//=============================================================================
// 定数
//=============================================================================
#define	MOVEID_SENDDATA_SIZE	64	//送信データサイズ。（子機側のMOVEID_RECVDATA_SIZEと同じ）

//============================================================================
//  定義
//============================================================================
//#define	DEB_P デバッグ用表示

#define	MOVEID_RESET_KIND_NONE	0x00
#define	MOVEID_RESET_KIND_RESTART	0x01
#define	MOVEID_RESET_KIND_FINALIZE	0x02

//送信データ種類
#define	HEAD_REQ_LANG	0x00
#define	HEAD_LANG_GOT	0xBD
#define	HEAD_REQ_DATA	0x10
#define	HEAD_DATA_GOT	0x20
#define	HEAD_ALLFINISH	0x40
#define	HEAD_TRANSQUIT	0x50
#define	HEAD_FLASHERR	0x60
#define	HEAD_TUUSHINERR	0x70
#define	HEAD_ERROR		0xFF
//============================================================================
//   変数定義
//============================================================================
typedef struct
{
	u16 kind;		//データ種類
	u16 counter;	//シーケンス番号
	u8 data[MOVEID_SENDDATA_SIZE];	//データ
}
GShareData;

typedef struct
{

//データシェアリング用
	u8 sSendBuf[256] ATTRIBUTE_ALIGN(32);    // 送信バッファ( 要32バイトアライン )
	u8 sRecvBuf[256] ATTRIBUTE_ALIGN(32);    // 受信バッファ( 要32バイトアライン )

	u16	data_seq_num;
	u16	send_data_kind;
	u32	parent_step_data_share_error_cnt;
	BOOL sRecvFlag[1 + WM_NUM_MAX_CHILD];    // 受信フラグ
	u8 parent_recvd_userinfo_buf[0x400];

	u16 moveid_tgid;
	u16 moveid_sChannel;

	DWCMemMap dummy_userinfo;//size = 0x400
	const	GShareData dummy_gShareData;

	u8		mov_stt;
	u8		mov_stt_old;
	u8		language;
	u8		language_send_f;
	u32		data_send_cnt;
	u32		start_wait_child_cnt;
	u32		cnt;

	const DWCi_MOV_MBPChildInfo *sChildInfo[DWCi_MOV_MBP_CHILD_MAX];

	const DWCMemMap*  p_user_info;
	const DWC_MOV_DATA *p_mov_data;//ダウンロード用情報。
	u8	reset_kind;
	GShareData *sShareDataPtr;
	MBGameRegistry game_registry;//マルチブートゲーム登録情報

} DWCi_MOV_MOVEID_WORK;

static DWCi_MOV_MOVEID_WORK	*wk;//構造体のアドレス

//============================================================================
//  プロトタイプ宣言
//============================================================================
static void 	_DWCi_MOVSearchChannel(void);			//無線チャンネル検索
static void 	_DWCi_MOVStartWaitChild(void);			//子機エントリー待ち
static void 	_DWCi_MOV_WaitandDownloadandBoot_Child(void);//子機待機からブートまで
static void 	_DWCi_MOV_ReadyMovUserID(void);		//ユーザ情報移行開始待ち
static void 	_DWCi_MOV_MovUserID(void);				//ユーザ情報移行
static void 	_DWCi_MOV_EraseFlashData(void);			//フラッシュデータ消去
static BOOL 	_DWCi_MOVEnd(void);					//終了し、ニュートラル状態へ移行

static BOOL 	JudgeConnectableChild(WMStartParentCallback *cb);
static void 	Parent_InitDataShare(void);
static void 	Parent_StepDataShare(u16 kind, u16 counter, u8 *data);
static void 	Parent_data_receive_progress(void);
static u16	Parent_get_child_data_kind(void);

//============================================================================
//   関数定義
//============================================================================
/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVInit
説明：初期化。内部で使用するワークメモリを受け取る。
　　　内部変数の初期化も行う。
引数：DWCi_MOV_WORK *wm：ライブラリに渡すワークメモリのアドレス。
　　　DWC_MOV_DATA *md：マルチブートゲーム情報のアドレス。
返値：none
----------------------------------------------------------------------------------------------*/
void DWCi_MOVInit( DWCi_MOV_WORK *wm, DWC_MOV_DATA *md )
{
	int	size;
//	u32	i;
//	u8 *p;
	OSTick tick;

	//moveidへメモリを渡す。----------------
	wk = (DWCi_MOV_MOVEID_WORK *)wm;

	size = sizeof(DWCi_MOV_MOVEID_WORK) ;
	DWC_Printf(DWC_REPORTFLAG_UTIL, "size = %04x\n", size);
	//mbpへメモリを渡す。（内部でwhへも渡す）----------------
	DWCi_MOV_MBP_MemInit( (void *)((u32)wm + DWCi_MOV_MOVEID_WORK_SIZE ) );
	
	//各変数初期化処理--------------------
	//moveidについて
	(wk->moveid_tgid) = 0;
	(wk->moveid_sChannel) = 0;
	(wk->mov_stt) = DWCi_MOV_STT_NEUTRAL;
	(wk->mov_stt_old) = DWCi_MOV_STT_NEUTRAL;
	(wk->cnt) = 0;
	
	Parent_InitDataShare();//送受信バッファ初期化
	//マルチブートゲーム情報登録。---------------------------------
	(wk->game_registry).romFilePathp = md->pfile_name;
	(wk->game_registry).gameNamep = md->pgame_name;
	(wk->game_registry).gameIntroductionp = md->pgame_inst;
	(wk->game_registry).iconCharPathp = md->picon_charname;
	(wk->game_registry).iconPalettePathp = md->picon_plttname;
	(wk->game_registry).ggid = md->ggid;
	(wk->language) = md->language;
	(wk->game_registry).maxPlayerNum = DWCi_MOV_MBP_CHILD_MAX + 1;

	tick = OS_GetTick();
	//フラッシュからユーザ情報を読み出す。
	DWCi_BACKUPlRead(&(wk->dummy_userinfo));

	tick = OS_GetTick() - tick;
	DWC_Printf(DWC_REPORTFLAG_UTIL, "flash read time = %8dmicrosec\n", OS_TicksToMicroSeconds(tick));
	//ユーザー情報へのポインタを取得
	(wk->p_user_info) = DWCi_SETTINGlGetMemMap();	//←これに置き換える。下の行は使わない。
	//仮データをつくる。（仮）---------------------------
/*	p = (u8 *)&(wk->dummy_userinfo);
	i = 0;
	for (i = 0; i < 0x400; i++, p++)
	{
		*p = i % 0x30;
	}
	//ポインタを渡す。
	(wk->p_user_info) = &(wk->dummy_userinfo);
	//--------ココマデ------------
*/

	//バージョン表示
	DWC_Printf(DWC_REPORTFLAG_UTIL, __TIME__"dwc_moveid library"__DATE__"\n");

}

/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVFinalize
説明：終了処理。無線を停止し、内部ステータスをDWCi_MOV_STT_FINALIZE_A
　　　にする。
引数：none
返値：BOOL  True－成功。False－失敗。
----------------------------------------------------------------------------------------------*/
BOOL DWCi_MOVFinalize(void)
{
	if ( (wk->mov_stt) == DWCi_MOV_STT_NEUTRAL || 
		(wk->mov_stt) == DWCi_MOV_STT_DL_CNCL_BY_CLD_A || 
		(wk->mov_stt) == DWCi_MOV_STT_MOVE_STOP_BY_CHILD_A ||
		(wk->mov_stt) == DWCi_MOV_STT_MOVE_FLSHWR_ERR_A || 
		(wk->mov_stt) == DWCi_MOV_STT_TUUSHIN_ERROR_A
		
	)
	{
		//無線に対して何もせず、ステートの変更のみ。
		(wk->mov_stt) = DWCi_MOV_STT_FINALIZE_A;
		(wk->reset_kind) = MOVEID_RESET_KIND_NONE;
		return TRUE;	
	}
	else if ( (wk->mov_stt) == DWCi_MOV_STT_WAIT_CHILD || 
			(wk->mov_stt) == DWCi_MOV_STT_HAVE_CHILD || 
			(wk->mov_stt) == DWCi_MOV_STT_DLANDBOOT ||
			(wk->mov_stt) == DWCi_MOV_STT_HAVE_CHILD_CNCL_BY_CHILD
	)
	{
		 if ( (wk->mov_stt) == DWCi_MOV_STT_WAIT_CHILD && 
		 		(wk->start_wait_child_cnt) < 6) 
		{
			DWC_Printf(DWC_REPORTFLAG_UTIL, "DWCi_MOVFinalize STT_WAIT_CHILD\n");
		 	return FALSE;
		 }
		//マルチブート状態からの無線の停止。
		MB_EndToIdle();
		(wk->mov_stt) = DWCi_MOV_STT_GOTO_STOP;
		(wk->reset_kind) = MOVEID_RESET_KIND_FINALIZE;
		return TRUE;
	}
	else if ( (wk->mov_stt) == DWCi_MOV_STT_WAIT_C_REQ_FOR_MOVE || 
			(wk->mov_stt) == DWCi_MOV_STT_MOVEUSERID //||
//			(wk->mov_stt) == DWCi_MOV_STT_ALL_FINISHED
	)
	{
		//マルチポール状態からの無線の停止。
		(wk->mov_stt) = DWCi_MOV_STT_FINALIZE;
		return TRUE;
	}
	else if ( (wk->mov_stt) == DWCi_MOV_STT_ALL_FINISHED )//すべての処理が完了
	{
		(wk->mov_stt) = DWCi_MOV_STT_FINALIZE_A;//最後は必ずTRUEを返す。
		return TRUE;
	}
	
	else if ( (wk->mov_stt) == DWCi_MOV_STT_SRCHCHANNEL) 
	{
		//何もしない
    DWC_Printf(DWC_REPORTFLAG_UTIL, "DWCi_MOVFinalize STT_SRCHCHANNEL\n");
		return FALSE;
	}
	else if ( (wk->mov_stt) == DWCi_MOV_STT_START_WAIT_CHILD) 
	{
		//何もしない
    DWC_Printf(DWC_REPORTFLAG_UTIL, "DWCi_MOVFinalize STT_START_WAIT_CHILD\n");
		return FALSE;
	}
	
	else 
	{
		return FALSE;
	}
}

/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVPrepare
説明：ユーザ情報移行開始前準備。（GGIDの設定等）
引数：none
返値：none
----------------------------------------------------------------------------------------------*/
static void _DWCi_MOVPrepare(void)
{
	// WH に情報を設定
	DWCi_MOV_WH_SetGgid( (wk->game_registry.ggid) );
	
	(wk->mov_stt) = DWCi_MOV_STT_NEUTRAL;
	wk->moveid_tgid = WM_GetNextTgid();

	MI_CpuCopy8((wk->p_user_info), (void *)&(wk->dummy_gShareData).data[0], MOVEID_SENDDATA_SIZE);//送信バッファへセット準備

	//変数初期化
	(wk->language_send_f) = 0;
	(wk->parent_step_data_share_error_cnt) = 0;	

	++(wk->moveid_tgid);//ggidを毎回変更する。

}

/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVStatusNeutral
説明：状態をニュートラルに戻す。（但し、コール可能な状態に制限あり）
引数：none
返値：BOOL  True－成功。False－失敗。
----------------------------------------------------------------------------------------------*/
BOOL DWCi_MOVReset(void)
{
	if ((wk->mov_stt) == DWCi_MOV_STT_WAIT_CHILD ||
		(wk->mov_stt) == DWCi_MOV_STT_DL_CNCL_BY_CLD_A)//ブート前
	{
		MB_EndToIdle();
		(wk->mov_stt) = DWCi_MOV_STT_GOTO_STOP;
		(wk->reset_kind) = MOVEID_RESET_KIND_NONE;
		return TRUE;
	}
	else 
	{
		return FALSE;
	}
}

/*---------------------------------------------------------------------------*
名称：DWCi_MOVRestart
説明：現在接続中の子機との通信を切断し、
　　　再度新たな子機の受け入れ状態にする。
　　　（但し、コール可能な状態に制限あり）
引数：none
返値：BOOL  True－成功。False－失敗。
 *---------------------------------------------------------------------------*/
BOOL DWCi_MOVRejectChildandStartAdmitNewChild(void)
{
	if (	(wk->mov_stt) == DWCi_MOV_STT_HAVE_CHILD || 
		(wk->mov_stt) == DWCi_MOV_STT_HAVE_CHILD_CNCL_BY_CHILD ||
		(wk->mov_stt) == DWCi_MOV_STT_DLANDBOOT ||
		(wk->mov_stt) == DWCi_MOV_STT_DLANDBOOTDONE
		)
	{
		MB_EndToIdle();
		(wk->mov_stt) = DWCi_MOV_STT_GOTO_STOP;
		(wk->reset_kind) = MOVEID_RESET_KIND_RESTART;
		return TRUE;
	}
	else 
	{
		return FALSE;
	}
}

/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVStartAdmitChild
説明：ユーザ情報移行ルーチンをスタートし、子機の受け入れを開始する。
　　　（但し、コール可能な状態に制限あり）
引数：none
返値：BOOL  True－成功。False－失敗。
----------------------------------------------------------------------------------------------*/
BOOL DWCi_MOVStartAdmitChild(void)
{

	if ((wk->mov_stt) == DWCi_MOV_STT_NEUTRAL	||	//初期状態
		(wk->mov_stt) == DWCi_MOV_STT_MOVE_FLSHWR_ERR_A || 
		(wk->mov_stt) == DWCi_MOV_STT_TUUSHIN_ERROR_A)
	{
		_DWCi_MOVPrepare();//初期化関数

		(void)DWCi_MOV_WH_Initialize();//コール後、WMライブラリの状態はIDLE
		
		(wk->mov_stt) = DWCi_MOV_STT_SRCHCHANNEL;//まず、最良の無線チャンネルを探す。
		
		return TRUE;
	}
	else 
	{
		return FALSE;
	}

}

/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVStartDownloadandBootChild
説明：子機へダウンロードプログラムを転送後、子機のブートを行う。
　　　（但し、コール可能な状態に制限あり）
引数：none
返値：BOOL  True－成功。False－失敗。
----------------------------------------------------------------------------------------------*/
BOOL DWCi_MOVStartDownloadandBootChild(void)
{
	if ((wk->mov_stt) == DWCi_MOV_STT_HAVE_CHILD)
	{
		(wk->mov_stt) = DWCi_MOV_STT_DLANDBOOT;
//		// ダウンロード開始
		DWCi_MOV_MBP_StartDownloadAll();
		return TRUE;
	}
	else return FALSE;
}

/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVFramework
説明：マイフレームコールする関数。
引数：none
返値：none
----------------------------------------------------------------------------------------------*/
void DWCi_MOVFramework(void)
{
	switch((wk->mov_stt))
	{
	case DWCi_MOV_STT_NEUTRAL:
		if ((wk->reset_kind) == MOVEID_RESET_KIND_RESTART)
		{
			(wk->reset_kind) = MOVEID_RESET_KIND_NONE;
			DWCi_MOVStartAdmitChild();
		}
		else if ((wk->reset_kind) == MOVEID_RESET_KIND_FINALIZE)
		{
			(wk->reset_kind) = MOVEID_RESET_KIND_NONE;
			(wk->mov_stt) = DWCi_MOV_STT_FINALIZE_A;
		}
		break;
	//最良の無線チャンネルを探す
	case DWCi_MOV_STT_SRCHCHANNEL:
		_DWCi_MOVSearchChannel();//無線チャンネル検索
		break;
	//子機からの接続待機スタート
	case DWCi_MOV_STT_START_WAIT_CHILD:
//		(wk->start_wait_child_cnt)++;
//		if ( (wk->start_wait_child_cnt) == 1)//１回目
//		{
			_DWCi_MOVStartWaitChild();//子機エントリー待ち
//		}
//		else if ( (wk->start_wait_child_cnt) == 120)//３回目まで待機。
//		{
			(wk->mov_stt) = DWCi_MOV_STT_WAIT_CHILD;//ステートを移行
//		}
		break;
	//子機からの接続待機状態、接続状態、ソフトダウンロード＆ブート状態
	case DWCi_MOV_STT_WAIT_CHILD:
		(wk->start_wait_child_cnt)++;//待ち始めてからの時間
		_DWCi_MOV_WaitandDownloadandBoot_Child();//子機待機からブートまで
		break;
	case DWCi_MOV_STT_HAVE_CHILD:
	case DWCi_MOV_STT_DLANDBOOT:
		_DWCi_MOV_WaitandDownloadandBoot_Child();//子機待機からブートまで
		break;
	case DWCi_MOV_STT_DLANDBOOTDONE:
		_DWCi_MOV_ReadyMovUserID();//ユーザ情報移行開始待ち
		break;
	case DWCi_MOV_STT_SENDING_LANG:
	case DWCi_MOV_STT_WAIT_C_REQ_FOR_MOVE:
	case DWCi_MOV_STT_MOVEUSERID:
		_DWCi_MOV_MovUserID();//ユーザ情報移行
		break;
	case DWCi_MOV_STT_MOVEUSERIDDONE:
		_DWCi_MOV_EraseFlashData();
		break;
	case DWCi_MOV_STT_MOVEUSERIDCANCEL:
		break;
	case DWCi_MOV_STT_MOVEUSERIDFAILED:
		break;
	case DWCi_MOV_STT_GOTO_STOP://終了処理
		(wk->cnt) = 0;
		(wk->mov_stt) = DWCi_MOV_STT_GOTO_STOP1;
		break;
	case DWCi_MOV_STT_GOTO_STOP1://終了処理
		if ((wk->cnt)++ > 30)
		{
			_DWCi_MOVEnd();
		}
		break;
	//子機によるダウンロードの強制終了。
	case DWCi_MOV_STT_DL_CNCL_BY_CLD:
		MB_EndToIdle();
		(wk->cnt) = 0;
		(wk->mov_stt) = DWCi_MOV_STT_MOVE_STOP_BY_CHILD2;
		break;
	case DWCi_MOV_STT_DL_CNCL_BY_CLD2:
		if ((wk->cnt)++ > 30)
		{
			if (DWCi_MOV_WH_GetSystemState() == DWCi_MOV_WH_SYSSTATE_IDLE)
			{
				DWCi_MOV_WH_End();
				(wk->mov_stt) = DWCi_MOV_STT_DL_CNCL_BY_CLD_A;
			}
		}
		break;
	case DWCi_MOV_STT_DL_CNCL_BY_CLD_A:
		break;
	//子機による強制終了。
	case DWCi_MOV_STT_MOVE_STOP_BY_CHILD://子機による終了。
		DWCi_MOV_WH_Finalize();
		(wk->cnt) = 0;
		(wk->mov_stt) = DWCi_MOV_STT_MOVE_STOP_BY_CHILD2;
		break;
	case DWCi_MOV_STT_MOVE_STOP_BY_CHILD2:
		if ((wk->cnt)++ > 30)
		{
			if (DWCi_MOV_WH_GetSystemState() == DWCi_MOV_WH_SYSSTATE_IDLE)
			{
				DWCi_MOV_WH_End();
				(wk->mov_stt) = DWCi_MOV_STT_MOVE_STOP_BY_CHILD_A;
			}
		}
		break;
	case DWCi_MOV_STT_MOVE_STOP_BY_CHILD_A:
		break;
		
	//子機のフラッシュ書き込みエラー
	case DWCi_MOV_STT_MOVE_FLSHWR_ERR://子機による終了。
		DWCi_MOV_WH_Finalize();
		(wk->cnt) = 0;
		(wk->mov_stt) = DWCi_MOV_STT_MOVE_FLSHWR_ERR2;
		break;
	case DWCi_MOV_STT_MOVE_FLSHWR_ERR2:
		if ((wk->cnt)++ > 30)
		{
			if (DWCi_MOV_WH_GetSystemState() == DWCi_MOV_WH_SYSSTATE_IDLE)
			{
				DWCi_MOV_WH_End();
				(wk->mov_stt) = DWCi_MOV_STT_MOVE_FLSHWR_ERR_A;
			}
		}
		break;
	case DWCi_MOV_STT_MOVE_FLSHWR_ERR_A:
		break;
	
	//通信エラー	
	case DWCi_MOV_STT_TUUSHIN_ERROR:
		DWCi_MOV_WH_Finalize();
		(wk->cnt) = 0;
		(wk->mov_stt) = DWCi_MOV_STT_TUUSHIN_ERROR2;
		break;
	case DWCi_MOV_STT_TUUSHIN_ERROR2:
		if ((wk->cnt)++ > 30)
		{
//			if ((wk->cnt) == 31)
//			{
//				DWCi_MOV_WH_Finalize();
//				break;
//			}
			if (DWCi_MOV_WH_GetSystemState() == DWCi_MOV_WH_SYSSTATE_IDLE)
			{
DWC_Printf(DWC_REPORTFLAG_UTIL, "///DWCi_MOV_STT_TUUSHIN_ERROR2 DWCi_MOV_WH_End\n");
				DWCi_MOV_WH_End();
				(wk->mov_stt) = DWCi_MOV_STT_TUUSHIN_ERROR_A;
			}
			else if ((wk->cnt) % 30 == 1 && (wk->cnt) > 55)// if ( DWCi_MOV_WH_GetSystemState() == DWCi_MOV_WH_SYSSTATE_BUSY)
			{
DWC_Printf(DWC_REPORTFLAG_UTIL, "///DWCi_MOV_STT_TUUSHIN_ERROR2 DWCi_MOV_WH_Finalize call again \n");
				DWCi_MOV_WH_Finalize();//再呼び出し
			}
		}
		break;
	case DWCi_MOV_STT_TUUSHIN_ERROR_A:
		break;
	//強制終了
	case DWCi_MOV_STT_FINALIZE://子機による終了。
		DWCi_MOV_WH_Finalize();
		(wk->cnt) = 0;
		(wk->mov_stt) = DWCi_MOV_STT_FINALIZE2;
		break;
	case DWCi_MOV_STT_FINALIZE2:
		if ((wk->cnt)++ > 30)
		{
			if (DWCi_MOV_WH_GetSystemState() == DWCi_MOV_WH_SYSSTATE_IDLE)
			{
				DWCi_MOV_WH_End();
				(wk->mov_stt) = DWCi_MOV_STT_FINALIZE_A;
			}
		}
		break;
	case DWCi_MOV_STT_FINALIZE_A:
		break;
	case DWCi_MOV_STT_END:
		DWCi_MOV_WH_Finalize();
		break;
	}
	
}

/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVGetStatus
説明：状態と、前回コール時からの状態変化を取得します。
引数：u8 *stt - 状態を格納するアドレス。
　　　u8 *change_f - 状態が変化した直後：１／前の状態のまま：０
返値：none
----------------------------------------------------------------------------------------------*/
void DWCi_MOVGetStatus(u8 *stt, u8 *change_f)
{
	
	//ステータスセット
	*stt = (wk->mov_stt);
	if ( (wk->mov_stt) != (wk->mov_stt_old) )
	{
		*change_f = 1;
	}
	else 
	{
		*change_f = 0;
	}
	(wk->mov_stt_old) = (wk->mov_stt);
}

/*---------------------------------------------------------------------------------------------
名称：DWCi_GetChildInfo
説明：エントリーに来た子機の情報を取得する。
引数：none
返値：MBUserInfo* 子機情報を格納したアドレス。
----------------------------------------------------------------------------------------------*/
const MBUserInfo* DWCi_GetChildInfo(void)
{
	return MB_CommGetChildUser(1);
}


//=============================================================================
// 内部使用関数
//=============================================================================
/*---------------------------------------------------------------------------------------------
名称：_DWCi_MOVSearchChannel
説明：無線チャンネル検索
引数：none
返値：none
----------------------------------------------------------------------------------------------*/
static void _DWCi_MOVSearchChannel()
{
        switch (DWCi_MOV_WH_GetSystemState())
        {
            //-----------------------------------------
            // 初期化完了
        case DWCi_MOV_WH_SYSSTATE_IDLE:
            (void)DWCi_MOV_WH_StartMeasureChannel();
           break;
            //-----------------------------------------
            // チャンネル検索完了
        case DWCi_MOV_WH_SYSSTATE_MEASURECHANNEL:
            {
                wk->moveid_sChannel = DWCi_MOV_WH_GetMeasureChannel();
#if !defined(DWCi_MOV_MBP_USING_MB_EX)
                (void)DWCi_MOV_WH_End();
#else
                /* IDLE 状態を維持したままマルチブート処理へ */
                	(wk->start_wait_child_cnt) = 0;//カウンタリセット
			(wk->mov_stt) = DWCi_MOV_STT_START_WAIT_CHILD;
			return;
#endif
            }
            break;
            //-----------------------------------------
            // WM終了
        case DWCi_MOV_WH_SYSSTATE_STOP:
            /* WM_Endが完了したらマルチブート処理へ */
            (wk->start_wait_child_cnt) = 0;//カウンタリセット
            (wk->mov_stt) = DWCi_MOV_STT_START_WAIT_CHILD;
            return;
            //-----------------------------------------
            // ビジー中
        case DWCi_MOV_WH_SYSSTATE_BUSY:
            break;
            //-----------------------------------------
            // エラー発生
        case DWCi_MOV_WH_SYSSTATE_ERROR:
            (void)DWCi_MOV_WH_Reset();
            break;
            //-----------------------------------------
        default:
            OS_Panic("Illegal State\n");
        }
}

/*---------------------------------------------------------------------------------------------
名称：_DWCi_MOVStartWaitChild
説明：子機エントリー待ち
引数：none
返値：none
----------------------------------------------------------------------------------------------*/
static void _DWCi_MOVStartWaitChild()
{
    DWCi_MOV_MBP_Init((wk->game_registry).ggid, wk->moveid_tgid);
//    (wk->mov_stt) = DWCi_MOV_STT_WAIT_CHILD;
}

/*---------------------------------------------------------------------------------------------
名称：_DWCi_MOV_WaitandDownloadandBoot_Child
説明：子機待機からブートまで
引数：none
返値：none
----------------------------------------------------------------------------------------------*/
static void _DWCi_MOV_WaitandDownloadandBoot_Child()
{
        switch (DWCi_MOV_MBP_GetState())
        {
            //-----------------------------------------
            // アイドル状態
        case DWCi_MOV_MBP_STATE_IDLE:
            {
                DWCi_MOV_MBP_Start(&(wk->game_registry), wk->moveid_sChannel);
            }
            break;

            //-----------------------------------------
            // 子機からのエントリー受付中
        case DWCi_MOV_MBP_STATE_ENTRY:
            {
#ifdef DEB_P
   		     BgPutString(1, 21, PLTT_YELLOW, "Waiting for DS to answer. Please Download the soft from child");
#endif
			if (DWCi_MOV_MBP_GetChildBmp(DWCi_MOV_MBP_BMPTYPE_ENTRY) )
			{
#ifdef DEB_P
				BgSetMessage(PLTT_WHITE, " Now HAVE_CHILD");
#endif
				(wk->mov_stt) = DWCi_MOV_STT_HAVE_CHILD;
			}
			else if (DWCi_MOV_MBP_GetChildBmp(DWCi_MOV_MBP_BMPTYPE_DOWNLOADING) ||
					DWCi_MOV_MBP_GetChildBmp(DWCi_MOV_MBP_BMPTYPE_BOOTABLE) )
			{
#ifdef DEB_P
				BgSetMessage(PLTT_WHITE, " Now Downloading and Boot");
#endif
				(wk->mov_stt) = DWCi_MOV_STT_DLANDBOOT;
			}
			//エントリー後、子機のキャンセルにより接続が途切れたとき
			else if ( (wk->mov_stt) == DWCi_MOV_STT_HAVE_CHILD )
			{
				if ( ! DWCi_MOV_MBP_GetChildBmp(DWCi_MOV_MBP_BMPTYPE_ENTRY) )
				{
					(wk->mov_stt) = DWCi_MOV_STT_HAVE_CHILD_CNCL_BY_CHILD;
				}
			}

            }
            break;

            //-----------------------------------------
            // プログラム配信処理
        case DWCi_MOV_MBP_STATE_DATASENDING:
            {
#ifdef DEB_P
			BgSetMessage(PLTT_WHITE, "Downloading now                ");
#endif
             // 全員がダウンロード完了しているならばスタート可能.
			if (DWCi_MOV_MBP_IsBootableAll())
			{
				// ブート開始
				DWCi_MOV_MBP_StartRebootAll();
			}
			//ダウンロード開始後、子機のキャンセルにより接続が途切れたとき
			else if ( (wk->mov_stt) == DWCi_MOV_STT_DLANDBOOT ||
			 	(wk->mov_stt) == DWCi_MOV_STT_DLANDBOOTDONE )
			{
				if ( ! DWCi_MOV_MBP_GetChildBmp(DWCi_MOV_MBP_BMPTYPE_DOWNLOADING) )
				{
					(wk->mov_stt) = DWCi_MOV_STT_DL_CNCL_BY_CLD;
				}
			}
            }
            break;

            //-----------------------------------------
            // リブート処理
        case DWCi_MOV_MBP_STATE_REBOOTING:
            {
#ifdef DEB_P
                BgSetMessage(PLTT_WHITE, " Rebooting now                ");
#endif
            }
            break;

            //-----------------------------------------
            // 再接続処理
        case DWCi_MOV_MBP_STATE_COMPLETE:
            {
                // 全員無事に接続完了したらマルチブート処理は終了し
                // 通常の親機として無線を再起動する。
#ifdef DEB_P
                BgSetMessage(PLTT_RED, " Reconnecting now             ");
#endif
			(wk->mov_stt) = DWCi_MOV_STT_DLANDBOOTDONE;
            }
            break;

            //-----------------------------------------
            // エラー発生
        case DWCi_MOV_MBP_STATE_ERROR:
            {
                // 通信をキャンセルする
                DWCi_MOV_MBP_Cancel();
                (wk->mov_stt) = DWCi_MOV_STT_NEUTRAL;//ニュートラル状態へ戻す。
            }
            break;

            //-----------------------------------------
            // 通信キャンセル処理中
        case DWCi_MOV_MBP_STATE_CANCEL:
            // None
            break;

            //-----------------------------------------
            // 通信異常終了
        case DWCi_MOV_MBP_STATE_STOP:
#ifdef DWCi_MOV_MBP_USING_MB_EX
            switch (DWCi_MOV_WH_GetSystemState())
            {
            case DWCi_MOV_WH_SYSSTATE_IDLE:
                (void)DWCi_MOV_WH_End();
                break;
            case DWCi_MOV_WH_SYSSTATE_BUSY:
                break;
            case DWCi_MOV_WH_SYSSTATE_STOP:
            		(wk->mov_stt) = DWCi_MOV_STT_ERROR;
  	       	break;
            default:
 //               OS_Panic("illegal state\n");
           		(wk->mov_stt) = DWCi_MOV_STT_ERROR;
           }
#else
		(wk->mov_stt) = DWCi_MOV_STT_ERROR;
//            return FALSE;
#endif
        }
}


/*---------------------------------------------------------------------------------------------
名称：_DWCi_MOV_ReadyMovUserID
説明：ユーザ情報移行開始待ち
引数：none
返値：none
----------------------------------------------------------------------------------------------*/
static void _DWCi_MOV_ReadyMovUserID(void)
{
	// データシェアリング通信用にバッファを設定
	Parent_InitDataShare();

	#if !defined(DWCi_MOV_MBP_USING_MB_EX)
		(void)DWCi_MOV_WH_Initialize();
	#endif

	// 接続子機の判定用関数を設定
	DWCi_MOV_WH_SetJudgeAcceptFunc(JudgeConnectableChild);

	(wk->mov_stt) = DWCi_MOV_STT_SENDING_LANG;
}


/*---------------------------------------------------------------------------------------------
名称：_DWCi_MOV_EraseFlashData
説明：ユーザ情報移行
引数：none
返値：none
----------------------------------------------------------------------------------------------*/
static void _DWCi_MOV_MovUserID(void)
{

#ifdef DEB_P
	BgClear();
#endif
        switch (DWCi_MOV_WH_GetSystemState())
        {
        case DWCi_MOV_WH_SYSSTATE_IDLE:
		DWC_Printf(DWC_REPORTFLAG_UTIL, "///DWCi_MOV_WH_SYSSTATE_IDLE\n");
		//子機へ接続
            (void)DWCi_MOV_WH_ParentConnect(DWCi_MOV_WH_CONNECTMODE_DS_PARENT, (u16)(wk->moveid_tgid + 1), wk->moveid_sChannel);

            break;

        case DWCi_MOV_WH_SYSSTATE_CONNECTED:
        case DWCi_MOV_WH_SYSSTATE_KEYSHARING:
        case DWCi_MOV_WH_SYSSTATE_DATASHARING:
		{
			DWC_Printf(DWC_REPORTFLAG_UTIL, "///DWCi_MOV_WH_SYSSTATE_DATASHARING\n");
            
#ifdef DEB_P
                BgPutString(8, 1, 0x2, "Parent mode");
#endif
			//データを送信する。
//			Parent_StepDataShare(0, wk->data_seq_num, ((u8 *)((u8 *)(wk->p_user_info) + (wk->data_seq_num * MOVEID_SENDDATA_SIZE))));
				//二重に送る
			Parent_StepDataShare(0, wk->data_seq_num, ((u8 *)((u8 *)(wk->p_user_info) + ( ( (wk->data_seq_num) % 16) * MOVEID_SENDDATA_SIZE))));
			Parent_data_receive_progress();

			if ( (wk->mov_stt) == DWCi_MOV_STT_TUUSHIN_ERROR)
			{
				//通信エラー時。Parent_StepDataShare内で接続ビットマップチェック（子機のスリープ）に対応。
			}
	               //通信が切断されたとき。
			else if (wk->parent_step_data_share_error_cnt > 480)//状況により、2秒又は8秒
			{
				DWC_Printf(DWC_REPORTFLAG_UTIL, "Data Share TimeOut Error \n");
	              	(wk->mov_stt) = DWCi_MOV_STT_TUUSHIN_ERROR;
			}
	              //それ以外
			else if ( (Parent_get_child_data_kind() == HEAD_REQ_DATA)
					|| (Parent_get_child_data_kind() == HEAD_DATA_GOT)
			)
			{
				if (Parent_get_child_data_kind() == HEAD_DATA_GOT)
				{
					DWC_Printf(DWC_REPORTFLAG_UTIL, "HEAD_DATA_GOT received\n");
				}
				(wk->mov_stt) = DWCi_MOV_STT_MOVEUSERID;
			}
			else if (Parent_get_child_data_kind() == HEAD_ALLFINISH)
			{
	               	(wk->mov_stt) = DWCi_MOV_STT_MOVEUSERIDDONE;
			}
			else if (Parent_get_child_data_kind() == HEAD_ERROR)
			{
				DWC_Printf(DWC_REPORTFLAG_UTIL, "HEAD_ERROR received\n");
//			  	(wk->mov_stt) = DWCi_MOV_STT_ERROR;
			  	(wk->mov_stt) = DWCi_MOV_STT_TUUSHIN_ERROR;
			}
			else if (Parent_get_child_data_kind() == HEAD_TRANSQUIT)
			{
			  	(wk->mov_stt) = DWCi_MOV_STT_MOVE_STOP_BY_CHILD;
			}
			else if (Parent_get_child_data_kind() == HEAD_FLASHERR)
			{
			  	(wk->mov_stt) = DWCi_MOV_STT_MOVE_FLSHWR_ERR;
			}
			else if (Parent_get_child_data_kind() == HEAD_TUUSHINERR)
			{
				DWC_Printf(DWC_REPORTFLAG_UTIL, "HEAD_TUUSHINERROR received\n");
			  	(wk->mov_stt) = DWCi_MOV_STT_TUUSHIN_ERROR;
			}
			else if (Parent_get_child_data_kind() == HEAD_REQ_LANG)
			{
				(wk->mov_stt) = DWCi_MOV_STT_SENDING_LANG;
			}
			else if (Parent_get_child_data_kind() == HEAD_LANG_GOT)
			{
	               	(wk->mov_stt) = DWCi_MOV_STT_WAIT_C_REQ_FOR_MOVE;
			}
			else 
			{
				(wk->mov_stt) = DWCi_MOV_STT_ERROR;
			}
              
		}
		break;
	}
}

/*---------------------------------------------------------------------------------------------
名称：_DWCi_MOV_EraseFlashData
説明：フラッシュ消去
引数：none
返値：none
----------------------------------------------------------------------------------------------*/
static void _DWCi_MOV_EraseFlashData(void)
{
	//フラッシュを消去
	//・・・・（ここではフラッシュ消去しないことになった。）

	(wk->mov_stt) = DWCi_MOV_STT_ALL_FINISHED;
}

/*---------------------------------------------------------------------------------------------
名称：_DWCi_MOVEnd
説明：終了し、ニュートラル状態へ移行
引数：none
返値：none
----------------------------------------------------------------------------------------------*/
static BOOL _DWCi_MOVEnd(void)
{
	if (DWCi_MOV_WH_GetSystemState() == DWCi_MOV_WH_SYSSTATE_IDLE)
	{
		DWCi_MOV_WH_End();
		(wk->mov_stt) = DWCi_MOV_STT_NEUTRAL;
		return TRUE;
	}
	else 
	{
		return FALSE;
	}
}

/*---------------------------------------------------------------------------------------------
名称：JudgeConnectableChild
説明：再接続時に接続可能な子機かどうかを判定する。
引数：WMStartParentCallback cbー接続してきた子機の情報.
返値：BOOL TRUE-接続を受け付ける／FALSE-接続を受け付けない。
----------------------------------------------------------------------------------------------*/
static BOOL JudgeConnectableChild(WMStartParentCallback *cb)
{
    u16 playerNo;

    /*  cb->aid の子機のマルチブート時のaidをMACアドレスから検索します */
    playerNo = DWCi_MOV_MBP_GetPlayerNo(cb->macAddress);

    DWC_Printf(DWC_REPORTFLAG_UTIL, "MB child(%d) -> DS child(%d)\n", playerNo, cb->aid);

    if (playerNo == 0)
    {
        return FALSE;
    }

    (wk->sChildInfo)[playerNo - 1] = DWCi_MOV_MBP_GetChildInfo(playerNo);
    return TRUE;
}

/*---------------------------------------------------------------------------------------------
名称：Child_GInitDataShare
説明：データシェアリング設定。
引数：none
返値：none
----------------------------------------------------------------------------------------------*/
static void Parent_InitDataShare(void)
{

	MI_CpuClear8(wk->sRecvBuf, sizeof(wk->sRecvBuf));//受信バッファをクリアする。
	MI_CpuClear8(wk->sSendBuf, sizeof(wk->sSendBuf));//送信バッファをクリアする。
 
	(wk->sShareDataPtr) = (GShareData *)(wk->sSendBuf);

//    DC_FlushRange(wk->sSendBuf, 4);
}


/*---------------------------------------------------------------------------------------------
名称：Parent_StepDataShare
説明：データシェアリングの同期を一つ進める。
引数：none
返値：none
----------------------------------------------------------------------------------------------*/
static void 	Parent_StepDataShare(u16 kind, u16 counter, u8 *data)
{

	if ( (wk->language_send_f) == 1 )//言語情報送信済みのとき。
	{
		//シーケンス番号セット
		(wk->sShareDataPtr)->kind = kind;
		(wk->sShareDataPtr)->counter = counter;
		//送信データセット
		MI_CpuCopy8((void *)data, (void *)&((wk->sShareDataPtr)->data[0]), MOVEID_SENDDATA_SIZE);
	}
	else //言語情報送信まだのとき
	{
		//子機が接続に失敗している可能性があるので、カウントする。
		wk->parent_step_data_share_error_cnt++;
		//データ種類
		(wk->sShareDataPtr)->kind = (u32)0xBC;
		//データは、言語情報番号をセットする。
		(wk->sShareDataPtr)->data[0] = (wk->language);
	}

    switch (DWCi_MOV_WH_GetSystemState())
    {
        //------------------------------
        // データシェアリング通信
    case DWCi_MOV_WH_SYSSTATE_DATASHARING:
        {
            u16 i;
            u8 *adr;

		if (!DWCi_MOV_WH_StepDS(wk->sSendBuf))
		{
			// データシェア通信失敗
			wk->parent_step_data_share_error_cnt += 4;//4追加
			return;
		}
		else if ( ! (wk->language_send_f)  )//言語情報をまだ送信済みでないとき。
		{
			(wk->parent_step_data_share_error_cnt) ++;
		}
		else 
		{
			(wk->parent_step_data_share_error_cnt) = 0;//データシェア成功時。
			
			DWC_Printf(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_GetBitmap = %04x\n", DWCi_MOV_WH_GetBitmap());
			if ( DWCi_MOV_WH_GetBitmap() != 0x03)
			{
				(wk->mov_stt) = DWCi_MOV_STT_TUUSHIN_ERROR;
				return;
			}
		}

		for (i = 0; i < DWCi_MOV_WH_CHILD_MAX; ++i)
            {
                adr = (u8 *)DWCi_MOV_WH_GetSharedDataAdr(i);
                if (adr != NULL)
                {
                    MI_CpuCopy8(adr, &(wk->sRecvBuf[i * sizeof(GShareData)]), sizeof(GShareData));
                    wk->sRecvFlag[i] = TRUE;
                }
                else
                {
                    wk->sRecvFlag[i] = FALSE;
                }
            }
        }
        break;
	}

}


/*---------------------------------------------------------------------------------------------
名称：Parent_data_receive_progress
説明：データ受信進行。
引数：none
返値：none
----------------------------------------------------------------------------------------------*/
static void Parent_data_receive_progress(void)
{
       s32 i;
//       s32 j, k;

#ifdef DEB_P
	//送信データ表示
	for (j = 0; j < 0x08; j++)
	{
		BgPrintStr(0, 4 + (s16)(6 + j), 0x4, "%02x",  (wk->sShareDataPtr)->data[j]);
	}
#endif

    {
 
#ifdef DEB_P
	//子のときに、受信時に表示が順次更新されていくはず。
 	for (j = 0; j < 0x10; j++)
	{
		for (k = 0; k < 0x08; k++)
		{
//			wk->parent_recvd_userinfo_buf[j * 0x08 + k] = j * 0x08 + k;//テスト表示用
			BgPrintStr(8 + k * 2, 2 + (s16)(1 + j), 0x4, "%02x", wk->parent_recvd_userinfo_buf[j * 0x40 + k]);
		}
	}
#endif

        for (i = 0; i < (WM_NUM_MAX_CHILD + 1); i++)
        {
            if (wk->sRecvFlag[i])
            {
                GShareData *sd;
                sd = (GShareData *) (&(wk->sRecvBuf[i * sizeof(GShareData)]));
#ifdef DEB_P
			BgPrintStr(3 + i * 3, 4, 0x4, "%02x", sd->count);

		 	for (j = 0; j < 16; j++)
			{
				BgPrintStr(3 + i * 3, 4 + (s16)(j), 0x4, "%02x", sd->data[j]);
			}
#endif
 			//子のデータについて
 			if (i == 1)
 			{	
				if ( (wk->language_send_f) == 1 ) //言語情報送信済みのとき。
				{
					if (sd->kind != 0x10)//データリクエスト要求ではないとき
						break;
//					(wk->data_seq_num) = sd->counter;//親は、子から送られてきた番号のデータを送信する。
					//データリクエストのとき
					if ( ! ( ++(wk->data_send_cnt) % 2) )
					{
						(wk->data_seq_num)++;
						if ( (wk->data_seq_num) >= 36 ) //データは３１まで。時間的余裕をもって。
						{
							(wk->data_seq_num) = 0;
						}
					}
				}
				else //言語情報をまだ送信できていないとき。
				{
					(wk->send_data_kind) = 0xBC;
					if ( (sd->kind) == 0xBD ) //言語情報受信完了通知受信時
					{
						(wk->language_send_f) = 1;
						(wk->data_seq_num) = 0;
						(wk->data_send_cnt) = 0;
					}
				}
 			}
 			
           }
        }
    }

}

/*---------------------------------------------------------------------------------------------
名称：Parent_get_child_data_kind
説明：子機データのデータ種を取得する。
引数：none
返値：子機から受信したデータのデータ種類ヘッダ情報
----------------------------------------------------------------------------------------------*/
static u16 Parent_get_child_data_kind(void)
{
	GShareData *sd;
	sd = (GShareData *) (&(wk->sRecvBuf[1 * sizeof(GShareData)]));
	return sd->kind;
}

//デバッグ用
//フラッシュ内のデータを読み出したバッファのアドレスを取得。
u8* DWCi_MOV_GetFlashDataBufAdr(void)
{
	return (u8 *)(wk->p_user_info);
}