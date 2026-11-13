/*****************************************************************************
	Wi-Fiユーザー情報移行ライブラリ（MOV）ヘッダファイル
	File:     dwc_moveid.c
	ver. 0.0 
*****************************************************************************/
#ifndef  _DWC_MOVEID_H_
#define  _DWC_MOVEID_H_

#include "dwc_backup.h"
#include "dwc_mov_wh.h"
#include "dwc_mov_mbp.h"
//=============================================================================
// 定義
//=============================================================================
#define	DWCi_MOV_MOVEID_WORK_SIZE	0x0B00//0x0AE0	//ローカルワークサイズ

//■必要ワークサイズ-------------------------------------------------
#define	DWCi_MOV_WORK_SIZE	\
			( 	DWCi_MOV_MOVEID_WORK_SIZE + \
				DWCi_MOV_WBP_WORK_SIZE + \
				DWCi_MOV_WH_WORK_SIZE	)
	//0x00AC0 + 0x1A960 + 0x02660 = 0x1DA80 bytes
//-------------------------------------------------------------------------

//-------------------------------------------------------------------------
//■このライブラリで使用するワーク。
//コール元で宣言し、初期化関数DWCi_MOVInit()に渡す。
//size = DWCi_MOV_WORK_SIZE (byte)
typedef struct 
{
	u32	work[DWCi_MOV_WORK_SIZE / 4];
} DWCi_MOV_WORK;
//--------------------------------------------------------------------------

//--------------------------------------------------------------------------
//マルチブート用情報。
typedef struct
{
	const char *pfile_name;
	u16 *pgame_name;
	u16 *pgame_inst;
	const char *picon_charname;
	const char *picon_plttname;
	u32 ggid;
	u8 language;
	u8	dummy[3];
} DWC_MOV_DATA;
//--------------------------------------------------------------------------

//--------------------------------------------------------------------------
//■ステータス
enum  MOVEID_STATUS {
	DWCi_MOV_STT_ENTRANCE,
	DWCi_MOV_STT_NEUTRAL,	
	DWCi_MOV_STT_SRCHCHANNEL,
	DWCi_MOV_STT_START_WAIT_CHILD,
	DWCi_MOV_STT_WAIT_CHILD,
	DWCi_MOV_STT_HAVE_CHILD,
	DWCi_MOV_STT_DLANDBOOT,
	DWCi_MOV_STT_DLANDBOOTDONE,
	DWCi_MOV_STT_SENDING_LANG,
	DWCi_MOV_STT_WAIT_C_REQ_FOR_MOVE,
	DWCi_MOV_STT_MOVEUSERID,
	
	DWCi_MOV_STT_MOVEUSERIDDONE,	//10
	DWCi_MOV_STT_ALL_FINISHED,	//11
	
	DWCi_MOV_STT_HAVE_CHILD_CNCL_BY_CHILD,
	DWCi_MOV_STT_MOVEUSERIDCANCEL,
	DWCi_MOV_STT_MOVEUSERIDFAILED,
	DWCi_MOV_STT_GOTO_STOP,
	DWCi_MOV_STT_GOTO_STOP1,
	DWCi_MOV_STT_DL_CNCL_BY_CLD,
	DWCi_MOV_STT_DL_CNCL_BY_CLD2,
	DWCi_MOV_STT_DL_CNCL_BY_CLD_A,
	DWCi_MOV_STT_MOVE_STOP_BY_CHILD,

	DWCi_MOV_STT_MOVE_STOP_BY_CHILD2,
	DWCi_MOV_STT_MOVE_STOP_BY_CHILD_A,
	DWCi_MOV_STT_MOVE_FLSHWR_ERR,	
	DWCi_MOV_STT_MOVE_FLSHWR_ERR2,
	DWCi_MOV_STT_MOVE_FLSHWR_ERR_A,
	DWCi_MOV_STT_TUUSHIN_ERROR,
	DWCi_MOV_STT_TUUSHIN_ERROR2,
	DWCi_MOV_STT_TUUSHIN_ERROR_A,
	DWCi_MOV_STT_END,
	DWCi_MOV_STT_ERROR,
	DWCi_MOV_STT_FINALIZE,
	DWCi_MOV_STT_FINALIZE2,
	DWCi_MOV_STT_FINALIZE_A
};

//=============================================================================
// 関数
//=============================================================================
/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVInit
説明：初期化。内部で使用するワークメモリを受け取る。
　　　内部変数の初期化も行う。
引数：DWCi_MOV_WORK *wm：ライブラリに渡すワークメモリのアドレス。
　　　DWC_MOV_DATA *md：マルチブートゲーム情報のアドレス。
返値：none
----------------------------------------------------------------------------------------------*/
void DWCi_MOVInit( DWCi_MOV_WORK *wm, DWC_MOV_DATA *md );

/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVFinalize
説明：終了処理。無線を停止し、内部ステータスをDWCi_MOV_STT_FINALIZE_A
　　　にする。
引数：none
返値：none
----------------------------------------------------------------------------------------------*/
BOOL DWCi_MOVFinalize(void);

/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVStartAdmitChild
説明：ユーザ情報移行ルーチンをスタートし、子機の受け入れを開始する。
　　　（但し、コール可能な状態に制限あり）
引数：none
返値：BOOL  True－成功。False－失敗。
----------------------------------------------------------------------------------------------*/
BOOL DWCi_MOVStartAdmitChild(void);

/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVStartDownloadandBootChild
説明：子機へダウンロードプログラムを転送後、子機のブートを行う。
　　　（但し、コール可能な状態に制限あり）
引数：none
返値：BOOL  True－成功。False－失敗。
----------------------------------------------------------------------------------------------*/
BOOL DWCi_MOVStartDownloadandBootChild(void);

/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVStatusNeutral
説明：状態をニュートラルに戻す。（但し、コール可能な状態に制限あり）
引数：none
返値：BOOL  True－成功。False－失敗。
----------------------------------------------------------------------------------------------*/
BOOL DWCi_MOVReset(void);

/*---------------------------------------------------------------------------*
名称：DWCi_MOVRestart
説明：現在接続中の子機との通信を切断し、
　　　再度新たな子機の受け入れ状態にする。
　　　（但し、コール可能な状態に制限あり）
引数：none
返値：BOOL  True－成功。False－失敗。
 *---------------------------------------------------------------------------*/
BOOL DWCi_MOVRejectChildandStartAdmitNewChild(void);

/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVFramework
説明：マイフレームコールする関数。
引数：none
返値：none
----------------------------------------------------------------------------------------------*/
void DWCi_MOVFramework(void);

/*---------------------------------------------------------------------------------------------
名称：DWCi_GetChildInfo
説明：エントリーに来た子機の情報を取得する。
引数：none
返値：MBUserInfo* 子機情報を格納したアドレス。
----------------------------------------------------------------------------------------------*/
const MBUserInfo* DWCi_GetChildInfo(void);

/*---------------------------------------------------------------------------------------------
名称：DWCi_MOVGetStatus
説明：状態と、前回コール時からの状態変化を取得する。
引数：u8 *stt - 状態を格納するアドレス。
　　　u8 *change_f - 状態が変化した直後：１／前の状態のまま：０
返値：none
----------------------------------------------------------------------------------------------*/
void DWCi_MOVGetStatus(u8 *stt, u8 *change_f);

//デバッグ用
//フラッシュ内のデータを読み出したバッファのアドレスを取得。
u8* DWCi_MOV_GetFlashDataBufAdr(void);

#endif         // _DWC_MOVEID_H_
