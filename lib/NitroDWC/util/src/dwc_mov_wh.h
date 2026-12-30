/*---------------------------------------------------------------------------*
  Project:  MOV
  File:    dwc_mov_wh.h
 *---------------------------------------------------------------------------*/


#ifndef __DWC_MOV_WH_H__
#define __DWC_MOV_WH_H__

#include "dwc_mov_wh_config.h"

//ワークエリアサイズ
#define	DWCi_MOV_WH_WORK_SIZE		0x2620//0x26A0//0x2860//0x27A0

// WM_Initializeを使用して初期化する場合はOFF
// WM_Init, WM_Enable, WM_PowerOnを個別に使用して細かく制御する必要がある場合にはONに設定する。
// #define DWCi_MOV_WH_USE_DETAILED_INITIALIZE

enum
{
    DWCi_MOV_WH_SYSSTATE_STOP,                  // 初期状態
    DWCi_MOV_WH_SYSSTATE_IDLE,                  // 待機中
    DWCi_MOV_WH_SYSSTATE_SCANNING,              // スキャン中
    DWCi_MOV_WH_SYSSTATE_BUSY,                  // 接続作業中
    DWCi_MOV_WH_SYSSTATE_CONNECTED,             // 接続完了（この状態で通信可能）
    DWCi_MOV_WH_SYSSTATE_DATASHARING,           // data-sharing有効で接続完了
    DWCi_MOV_WH_SYSSTATE_KEYSHARING,            // key-sharing有効で接続完了
    DWCi_MOV_WH_SYSSTATE_MEASURECHANNEL,        // チャンネルの電波使用率をチェック
    DWCi_MOV_WH_SYSSTATE_CONNECT_FAIL,          // 親機への接続失敗
    DWCi_MOV_WH_SYSSTATE_ERROR,                 // エラー発生
    DWCi_MOV_WH_SYSSTATE_FATAL,                 // FATALエラー発生
    DWCi_MOV_WH_SYSSTATE_NUM
};

enum
{
    DWCi_MOV_WH_CONNECTMODE_MP_PARENT,          // 親機 MP 接続モード
    DWCi_MOV_WH_CONNECTMODE_MP_CHILD,           // 子機 MP 接続モード
    DWCi_MOV_WH_CONNECTMODE_KS_PARENT,          // 親機 key-sharing 接続モード
    DWCi_MOV_WH_CONNECTMODE_KS_CHILD,           // 子機 key-sharing 接続モード
    DWCi_MOV_WH_CONNECTMODE_DS_PARENT,          // 親機 data-sharing 接続モード
    DWCi_MOV_WH_CONNECTMODE_DS_CHILD,           // 子機 data-sharing 接続モード
    DWCi_MOV_WH_CONNECTMODE_NUM
};

enum
{
    // 自前のエラーコード
    DWCi_MOV_WH_ERRCODE_DISCONNECTED = WM_ERRCODE_MAX,   // 親から切断された
    DWCi_MOV_WH_ERRCODE_PARENT_NOT_FOUND,       // 親がいない
    DWCi_MOV_WH_ERRCODE_NO_RADIO,               // 無線使用不可
    DWCi_MOV_WH_ERRCODE_LOST_PARENT,            // 親を見失った
    DWCi_MOV_WH_ERRCODE_NOMORE_CHANNEL,         // すべてのチャンネルの調査を終えた
    DWCi_MOV_WH_ERRCODE_MAX
};

typedef void (*DWCi_MOV_WHStartScanCallbackFunc) (WMBssDesc *bssDesc);

/* 親機受信バッファのサイズ */
#define DWCi_MOV_WH_PARENT_RECV_BUFFER_SIZE  WM_SIZE_MP_PARENT_RECEIVE_BUFFER( DWCi_MOV_WH_CHILD_MAX_SIZE, DWCi_MOV_WH_CHILD_MAX, FALSE )
/* 親機送信バッファのサイズ */
#define DWCi_MOV_WH_PARENT_SEND_BUFFER_SIZE  WM_SIZE_MP_PARENT_SEND_BUFFER( DWCi_MOV_WH_PARENT_MAX_SIZE, FALSE )

/* 子機受信バッファのサイズ */
#define DWCi_MOV_WH_CHILD_RECV_BUFFER_SIZE   WM_SIZE_MP_CHILD_RECEIVE_BUFFER( DWCi_MOV_WH_PARENT_MAX_SIZE, FALSE )
/* 子機送信バッファのサイズ */
#define DWCi_MOV_WH_CHILD_SEND_BUFFER_SIZE   WM_SIZE_MP_CHILD_SEND_BUFFER( DWCi_MOV_WH_CHILD_MAX_SIZE, FALSE )

/* GGID を定義するマクロ */
#define DWCi_MOV_MAKEGGID_SYSTEM(num)    (0x003FFF00 | (num))

/* 未接続, または親機しかいない状態を示すビットマップ値 */
#define DWCi_MOV_WH_BITMAP_EMPTY           1

// 送信コールバック型 (for data-sharing model)
typedef void (*DWCi_MOV_WHSendCallbackFunc) (BOOL result);

// 接続許可判定関数型 (for multiboot model)
typedef BOOL (*DWCi_MOV_WHJudgeAcceptFunc) (WMStartParentCallback *);

// 受信コールバック型
typedef void (*DWCi_MOV_WHReceiverFunc) (u16 aid, u16 *data, u16 size);

// WEP Key 生成関数
typedef u16 (*DWCi_MOV_WHParentWEPKeyGeneratorFunc) (u16* wepkey, const WMParentParam* parentParam);
typedef u16 (*DWCi_MOV_WHChildWEPKeyGeneratorFunc) (u16* wepkey, const WMBssDesc* bssDesc);



/**************************************************************************
 * 初期化関数
 **************************************************************************/
void DWCi_MOV_WH_MemInit(void *mw);
/**************************************************************************
 * 以下は、WH の各種設定値を変更する関数です。
 **************************************************************************/

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_SetGgid

  Description:  ゲームグループIDを設定します。
                親機の接続前に呼び出します。

  Arguments:    ggid    設定するゲームグループID.

  Returns:      None.
 *---------------------------------------------------------------------------*/
extern void DWCi_MOV_WH_SetGgid(u32 ggid);

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_SetUserGameInfo

  Description:  ユーザ定義の親機情報を設定します。
                親機の接続前に呼び出します。

  Arguments:    userGameInfo  ユーザ定義の親機情報へのポインタ
                length        ユーザ定義の親機情報のサイズ

  Returns:      None.
 *---------------------------------------------------------------------------*/
extern void DWCi_MOV_WH_SetUserGameInfo( u16* userGameInfo, u16 length );

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_SetDebugOutput

  Description:  デバッグ文字列出力用の関数を設定します。

  Arguments:    func    設定するデバッグ文字列出力用の関数.

  Returns:      None.
 *---------------------------------------------------------------------------*/
void DWCi_MOV_WH_SetDebugOutput(void (*func) (unsigned long x, const char *, ...));

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_SetParentWEPKeyGenerator

  Description:  WEP Key を生成する関数を設定します。
                この関数を呼び出すと、接続時の認証に WEP が使われます。
                ゲームアプリケーションごとのアルゴリズムで
                接続前に親子で同一の値を設定します。
                この関数は親機用です。

  Arguments:    func    WEP Key を生成する関数へのポインタ
                        NULL を指定すると WEP Key を使用しない

  Returns:      None.
 *---------------------------------------------------------------------------*/
extern void DWCi_MOV_WH_SetParentWEPKeyGenerator(DWCi_MOV_WHParentWEPKeyGeneratorFunc func);

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_SetChildWEPKeyGenerator

  Description:  WEP Key を生成する関数を設定します。
                この関数を呼び出すと、接続時の認証に WEP が使われます。
                ゲームアプリケーションごとのアルゴリズムで
                接続前に親子で同一の値を設定します。
                この関数は子機用です。

  Arguments:    func    WEP Key を生成する関数へのポインタ
                        NULL を指定すると WEP Key を使用しない

  Returns:      None.
 *---------------------------------------------------------------------------*/
extern void DWCi_MOV_WH_SetChildWEPKeyGenerator(DWCi_MOV_WHChildWEPKeyGeneratorFunc func);


/**************************************************************************
 * 以下は、低レイヤ WM ライブラリの状態を取得するラッパー関数です。
 **************************************************************************/

/* ----------------------------------------------------------------------
  Name:        DWCi_MOV_WH_GetLinkLevel
  Description: 電波の受信強度を取得します。
  Arguments:   none.
  Returns:     WMLinkLevel の数値を返します。
  ---------------------------------------------------------------------- */
extern int DWCi_MOV_WH_GetLinkLevel(void);

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_GetAllowedChannel
   Description: 接続に使用出来るチャンネルのビットパターンを取得します。
   Arguments:   none.
   Returns:     channel pattern
   ---------------------------------------------------------------------- */
extern u16 DWCi_MOV_WH_GetAllowedChannel(void);


/**************************************************************************
 * 以下は、WH の状態を取得する関数です。
 **************************************************************************/

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_GetBitmap
   Description: 接続状態を示すビットパターンを取得します。
   Arguments:   none.
   Returns:     bitmap pattern
   ---------------------------------------------------------------------- */
extern u16 DWCi_MOV_WH_GetBitmap(void);

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_GetSystemState
   Description: WH の内部状態を取得します。
   Arguments:   none.
   Returns:     内部状態（DWCi_MOV_WH_SYSSTATE_XXXX）。
   ---------------------------------------------------------------------- */
extern int DWCi_MOV_WH_GetSystemState(void);

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_GetConnectMode
   Description: 接続情報を取得します。
   Arguments:   none.
   Returns:     接続情報（DWCi_MOV_WH_CONNECTMODE_XX_XXXX）。
   ---------------------------------------------------------------------- */
extern int DWCi_MOV_WH_GetConnectMode(void);

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_GetLastError
   Description: 最も最近に起きたエラーのコードを取得します。
   Arguments:   none.
   Returns:     エラーコード。
   ---------------------------------------------------------------------- */
extern int DWCi_MOV_WH_GetLastError(void);

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_PrintBssDesc

  Description:  WMBssDesc 構造体のメンバをデバッグ出力する。

  Arguments:    info    デバッグ出力したいBssDescへのポインタ.

  Returns:      None.
 *---------------------------------------------------------------------------*/
extern void DWCi_MOV_WH_PrintBssDesc(WMBssDesc *info);


/**************************************************************************
 * 以下は、チャンネルに関する処理を行う関数です。
 **************************************************************************/

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_StartMeasureChannel

  Description:  使用可能な全チャンネルで電波使用率の調査を開始します。
                調査が完了すると、使用率が最低のチャンネルを内部で計算し
                状態を DWCi_MOV_WH_SYSSTATE_MEASURECHANNEL に移行します。

  Arguments:    None.

  Returns:      None.
 *---------------------------------------------------------------------------*/
extern BOOL DWCi_MOV_WH_StartMeasureChannel(void);

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_GetMeasureChannel

  Description:  利用可能な中から一番使用率の低いチャンネルを返します。
                DWCi_MOV_WH_MeasureChannelの動作が完了しDWCi_MOV_WH_SYSSTATE_MEASURECHANNEL状態
                になっている必要があります。
                この関数がコールされると一番使用率の低いチャンネルを返し
                DWCi_MOV_WH_SYSSTATE_IDLE状態に遷移します。
                
  Arguments:    None.

  Returns:      もっとも使用率の低い利用可能なチャンネル番号.
 *---------------------------------------------------------------------------*/
extern u16 DWCi_MOV_WH_GetMeasureChannel(void);


/**************************************************************************
 * 以下は、無線を初期化して通信可能状態まで遷移する関数です。
 **************************************************************************/

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_Initialize
   Description: 初期化作業を行い、初期化シーケンスを開始します。
   Arguments:   None.
   Returns:     シーケンス開始に成功すれば真。
   ---------------------------------------------------------------------- */
extern BOOL DWCi_MOV_WH_Initialize(void);


/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_TurnOnPictoCatch

  Description:  ピクトチャットサーチ機能を有効にする。
                DWCi_MOV_WH_StartScanにてスキャン中に、ピクトチャットを発見した場合にも
                コールバック関数が呼ばれるようになる。

  Arguments:    None.

  Returns:      None.
 *---------------------------------------------------------------------------*/
extern void DWCi_MOV_WH_TurnOnPictoCatch(void);

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_TurnOffPictoCatch

  Description:  ピクトチャットサーチ機能を無効にする。
                DWCi_MOV_WH_StartScanにてスキャン中に、ピクトチャットを発見した場合でも
                無視されるようになる。

  Arguments:    None.

  Returns:      None.
 *---------------------------------------------------------------------------*/
extern void DWCi_MOV_WH_TurnOffPictoCatch(void);

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_StartScan

  Description:  親機のビーコンを取得する関数

  Arguments:    callback - 親機発見時に返すコールバックを設定する。
                
                macAddr  - 接続する親機のMACアドレスを指定
                           0xFFFFFFならばすべての親機を検索する。
                           
                channel  - 親を検索するチャンネルを指定
                           0ならばすべてのチャンネルを検索する。

  Returns:      None.
 *---------------------------------------------------------------------------*/
extern BOOL DWCi_MOV_WH_StartScan(DWCi_MOV_WHStartScanCallbackFunc callback, const u8 *macAddr, u16 channel);

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_EndScan

  Description:  親機のビーコンを取得する関数

  Arguments:    None.

  Returns:      None.
 *---------------------------------------------------------------------------*/
extern BOOL DWCi_MOV_WH_EndScan(void);

/* ----------------------------------------------------------------------
  Name:        DWCi_MOV_WH_ParentConnect
  Description: 接続シーケンスを開始します。
  Arguments:   mode    - DWCi_MOV_WH_CONNECTMODE_MP_PARENT ならば親機としてMP開始。
                         DWCi_MOV_WH_CONNECTMODE_DS_PARENT ならば親機としてDataSharing開始。
                         DWCi_MOV_WH_CONNECTMODE_KS_PARENT ならば親機としてKeySharing開始。
               tgid    - 親機通信tgid
               channel - 親機通信channel
  Returns:     接続シーケンス開始に成功すれば真。
  ---------------------------------------------------------------------- */
extern BOOL DWCi_MOV_WH_ParentConnect(int mode, u16 tgid, u16 channel);

/* ----------------------------------------------------------------------
  Name:        DWCi_MOV_WH_ChildConnect
  Description: 接続シーケンスを開始します。
  Arguments:   mode -    DWCi_MOV_WH_CONNECTMODE_MP_CHILD ならば子機としてMP開始。
                         DWCi_MOV_WH_CONNECTMODE_DS_CHILD ならば子機としてDataSharing開始。
                         DWCi_MOV_WH_CONNECTMODE_KS_CHILD ならば子機としてKeySharing開始。
               bssDesc - 接続する親機のbssDesc
               
  Returns:     接続シーケンス開始に成功すれば真。
  ---------------------------------------------------------------------- */
extern BOOL DWCi_MOV_WH_ChildConnect(int mode, WMBssDesc *bssDesc);

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_ChildConnectAuto
   Description: 子機接続シーケンスを開始します。
                ただし、DWCi_MOV_WH_ParentConnect や DWCi_MOV_WH_ChildConnect で指定する
                各種設定を内部の自動処理に任せます。
   Arguments:   mode    - DWCi_MOV_WH_CONNECTMODE_MP_CHILD ならば子機としてMP開始。
                          DWCi_MOV_WH_CONNECTMODE_DS_CHILD ならば子機としてDataSharing開始。
                          DWCi_MOV_WH_CONNECTMODE_KS_CHILD ならば子機としてKeySharing開始。

                macAddr - 接続する親機のMACアドレスを指定
                          0xFFFFFFならばすべての親機を検索する。
                          
                channel - 親を検索するチャンネルを指定
                          0ならばすべてのチャンネルを検索する。

  Returns:     接続シーケンス開始に成功すれば真。
   ---------------------------------------------------------------------- */
extern BOOL DWCi_MOV_WH_ChildConnectAuto(int mode, const u8 *macAddr, u16 channel);

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_SetJudgeAcceptFunc

  Description:  子機の接続受け入れを判定するための関数をセットします。

  Arguments:    子機の接続判定関数を設定.

  Returns:      None.
 *---------------------------------------------------------------------------*/
extern void DWCi_MOV_WH_SetJudgeAcceptFunc(DWCi_MOV_WHJudgeAcceptFunc func);


/**************************************************************************
 * 以下は、DWCi_MOV_WH_DATA_PORT ポートを使用する直接的な MP 通信の関数です。
 **************************************************************************/

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_SetReceiver
   Description: DWCi_MOV_WH_DATA_PORT ポートにデータ受信コールバックを設定します。
   Arguments:   proc - データ受信コールバック
   Returns:     none.
   ---------------------------------------------------------------------- */
extern void DWCi_MOV_WH_SetReceiver(DWCi_MOV_WHReceiverFunc proc);

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_SendData
   Description: DWCi_MOV_WH_DATA_PORT ポートにデータ送信を開始します。
               （MP通信用。データシェアリング中などに呼ぶ必要はありません）
   Arguments:   size - データサイズ
   Returns:     送信開始に成功すれば真。
   ---------------------------------------------------------------------- */
extern BOOL DWCi_MOV_WH_SendData(void *data, u16 datasize, DWCi_MOV_WHSendCallbackFunc callback);


/**************************************************************************
 * 以下は、データシェアリング通信を制御する関数です。
 **************************************************************************/

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_GetKeySet
   Description: 共有キーデータを読み出します。
   Arguments:   keyset - データ格納先指定
   Returns:     成功すれば真。
   ---------------------------------------------------------------------- */
extern BOOL DWCi_MOV_WH_GetKeySet(WMKeySet *keyset);

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_GetSharedDataAdr
  Description: 指定の aid を持つマシンから得たデータのアドレスを
                共有データのアドレスから計算し取得します。
   Arguments:   aid - マシンの指定
   Returns:     失敗時は NULL 。
   ---------------------------------------------------------------------- */
extern u16 *DWCi_MOV_WH_GetSharedDataAdr(u16 aid);

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_StepDS
   Description: データシェアリングの同期を1つ進めます。
                毎フレーム通信するなら、この関数も毎フレーム呼ぶ必要が
                あります。
   Arguments:   data - 送信するデータ
   Returns:     成功すれば真。
   ---------------------------------------------------------------------- */
extern BOOL DWCi_MOV_WH_StepDS(void *data);


/**************************************************************************
 * 以下は、通信を終了して初期化状態まで遷移させる関数です。
 **************************************************************************/

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_Reset
   Description: リセットシーケンスを開始します。
                この関数を呼ぶと、今の状態に構わずリセットします。
        エラーからの強制復帰用です。
   Arguments:   none.
   Returns:     処理開始に成功すれば真。
   ---------------------------------------------------------------------- */
extern void DWCi_MOV_WH_Reset(void);

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_Finalize
   Description: 後処理・終了シーケンスを開始します。
                この関数を呼ぶと、今の状態を見て適切な終了シーケンスを
                実行します。
                通常の終了処理には（DWCi_MOV_WH_Resetではなく）この関数を使用します。
   Arguments:   None.
   Returns:     None.
   ---------------------------------------------------------------------- */
extern void DWCi_MOV_WH_Finalize(void);

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_End

  Description:  無線通信を終了する。

  Arguments:    None.

  Returns:      None.
 *---------------------------------------------------------------------------*/
extern BOOL DWCi_MOV_WH_End(void);

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_GetCurrentAid

  Description:  現在の自分のAIDを取得します。
                子機は接続・切断時に変化する可能性があります。

  Arguments:    None.

  Returns:      AIDの値
 *---------------------------------------------------------------------------*/
extern u16 DWCi_MOV_WH_GetCurrentAid(void);

#endif
