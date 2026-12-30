/*---------------------------------------------------------------------------*
  Project:  MOV
  File:     dwc_mov_mbp.h
 *---------------------------------------------------------------------------*/

#ifndef _DWCi_MOV_MBP_H_
#define _DWCi_MOV_MBP_H_

#ifdef __cplusplus
extern "C" {
#endif

#include <nitro/mb.h>


/******************************************************************************/
/* constant */

//ワークエリアサイズ
#define	DWCi_MOV_WBP_WORK_SIZE		0x1B160//0x1A960//0xA960//0x0040

/* 接続可能な子機最大数 */
#define DWCi_MOV_MBP_CHILD_MAX       (1)//(15)

/* MB ライブラリに割り当てる DMA 番号 */
#define DWCi_MOV_MBP_DMA_NO          (2)

/*
 * MB ライブラリで MB_StartParentFromIdle() / MB_EndToIdle() を使用するスイッチ.
 * マルチブート処理を IDLE 状態で経由することができます.
 */
#define DWCi_MOV_MBP_USING_MB_EX

/*
 * エントリーして来た子機に対して、あらかじめデータ送信を開始しておくスイッチ.
 * エントリーすると即座にデータ送信を開始するため、子機がMAX人数になる前開始する場合には
 * ダウンロードの為の待ち時間を短縮することができます。
 */
//#define DWCi_MOV_MBP_USING_PREVIOUS_DOWNLOAD


/* MB親機状態 */
typedef struct
{
    u16 state;                         // 親機状態
    u16 connectChildBmp;               // 接続中の全子機フラグ
    u16 requestChildBmp;               // エントリーリクエスト中の子機フラグ
    u16 entryChildBmp;                 // データ待ち中の子機フラグ
    u16 downloadChildBmp;              // データダウンロード中の子機フラグ
    u16 bootableChildBmp;              // ダウンロード完了した子機フラグ
    u16 rebootChildBmp;                // ブートを送信した子機フラグ
}
DWCi_MOV_MBPState;


/* 接続子機状態 */
typedef struct
{
    MBUserInfo user;
    u8  macAddress[6];
    u16 playerNo;
}
DWCi_MOV_MBPChildInfo;


/* シーケンス状態値 */
enum
{
    DWCi_MOV_MBP_STATE_STOP,                    // 停止状態
    DWCi_MOV_MBP_STATE_IDLE,                    // アイドル状態(Init済)
    DWCi_MOV_MBP_STATE_ENTRY,                   // 子機エントリー受付中
    DWCi_MOV_MBP_STATE_DATASENDING,             // MBデータ送信中
    DWCi_MOV_MBP_STATE_REBOOTING,               // 子機リブート中
    DWCi_MOV_MBP_STATE_COMPLETE,                // 子機リブート完了
    DWCi_MOV_MBP_STATE_CANCEL,                  // マルチブートのキャンセル処理中
    DWCi_MOV_MBP_STATE_ERROR,                   // エラー発生
    DWCi_MOV_MBP_STATE_NUM
};

/* 接続状態ビットマップのタイプ */
typedef enum
{
    DWCi_MOV_MBP_BMPTYPE_CONNECT,               // 接続子機情報
    DWCi_MOV_MBP_BMPTYPE_REQUEST,               // 接続要求中の子機情報
    DWCi_MOV_MBP_BMPTYPE_ENTRY,                 // エントリーしてダウンロード待ちの子機情報
    DWCi_MOV_MBP_BMPTYPE_DOWNLOADING,           // ダウンロード中の子機情報
    DWCi_MOV_MBP_BMPTYPE_BOOTABLE,              // ブート可能子機
    DWCi_MOV_MBP_BMPTYPE_REBOOT,                // リブート完了子機
    DWCi_MOV_MBP_BMPTYPE_NUM
}
DWCi_MOV_MBPBmpType;

/* マルチブート子機状態 */
typedef enum
{
    DWCi_MOV_MBP_CHILDSTATE_NONE,               // 接続なし
    DWCi_MOV_MBP_CHILDSTATE_CONNECTING,         // 接続中
    DWCi_MOV_MBP_CHILDSTATE_REQUEST,            // 接続要求中
    DWCi_MOV_MBP_CHILDSTATE_ENTRY,              // エントリー中
    DWCi_MOV_MBP_CHILDSTATE_DOWNLOADING,        // ダウンロード中
    DWCi_MOV_MBP_CHILDSTATE_BOOTABLE,           // ブート待機中
    DWCi_MOV_MBP_CHILDSTATE_REBOOT,             // リブート実行
    DWCi_MOV_MBP_CHILDSTATE_NUM
}
DWCi_MOV_MBPChildState;


void DWCi_MOV_MBP_MemInit(void *mw);
void DWCi_MOV_MBP_Init(u32 ggid, u16 tgid);
void DWCi_MOV_MBP_Start(const MBGameRegistry *gameInfo, u16 channel);
const DWCi_MOV_MBPState *DWCi_MOV_MBP_Main(void);
void DWCi_MOV_MBP_KickChild(u16 child_aid);
void DWCi_MOV_MBP_AcceptChild(u16 child_aid);
void DWCi_MOV_MBP_StartRebootAll(void);
void DWCi_MOV_MBP_StartDownload(u16 child_aid);
void DWCi_MOV_MBP_StartDownloadAll(void);
BOOL DWCi_MOV_MBP_IsBootableAll(void);
void DWCi_MOV_MBP_Cancel(void);
u16 DWCi_MOV_MBP_GetState(void);
u16 DWCi_MOV_MBP_GetChildBmp(DWCi_MOV_MBPBmpType bmpType);
void DWCi_MOV_MBP_GetConnectState(DWCi_MOV_MBPState * state);
const u8 *DWCi_MOV_MBP_GetChildMacAddress(u16 aid);
DWCi_MOV_MBPChildState DWCi_MOV_MBP_GetChildState(u16 aid);
u16 DWCi_MOV_MBP_GetPlayerNo(const u8 *macAddress);
const DWCi_MOV_MBPChildInfo *DWCi_MOV_MBP_GetChildInfo(u16 child_aid);


#ifdef __cplusplus
}/* extern "C" */
#endif

#endif // _DWCi_MOV_MBP_H_
