/*---------------------------------------------------------------------------*
  Project:  NitroWiFi - apc
  File:     apc.h

  Copyright 2003-2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: apc.h,v $
  Revision 1.3  2005/09/14 14:14:02  tsukada
  更新

  Revision 1.1  2005/04/11 08:02:59  miya
  initial check-in.

  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef APC_H_
#define APC_H_

#ifdef  __cplusplus
extern "C" {
#endif

/*===========================================================================*/
#include        <nitro/types.h>
#include        <nitroWiFi.h>

/*---------------------------------------------------------------------------*
	定数定義
 *---------------------------------------------------------------------------*/

#define APC_WEPKEY_BUF_SIZE                  IW_WEP_SIZE


#define APC_BSSDESC_CAPAINFO_MASK 0x03
#define APC_BSSDESC_CAPAINFO_ESS  0x01
#define APC_BSSDESC_CAPAINFO_IBSS 0x02

#define APC_BSSDESC_BASICRATE_NUM  12
#define APC_BSSDESC_BASICRATE_MASK 0xffff
#define APC_BSSDESC_BASICRATE_1M   0x0001
#define APC_BSSDESC_BASICRATE_2M   0x0002
#define APC_BSSDESC_BASICRATE_5M5  0x0004
#define APC_BSSDESC_BASICRATE_6M   0x0008
#define APC_BSSDESC_BASICRATE_9M   0x0010
#define APC_BSSDESC_BASICRATE_11M  0x0020
#define APC_BSSDESC_BASICRATE_12M  0x0040
#define APC_BSSDESC_BASICRATE_18M  0x0080
#define APC_BSSDESC_BASICRATE_24M  0x0100
#define APC_BSSDESC_BASICRATE_36M  0x0200
#define APC_BSSDESC_BASICRATE_48M  0x0400
#define APC_BSSDESC_BASICRATE_54M  0x0800


//  サーチオプション
#define APC_OPT_SCANTYPE_PASSIVE IW_OPT_SCANTYPE_PASSIVE
#define APC_OPT_SCANTYPE_ACTIVE  IW_OPT_SCANTYPE_ACTIVE

#define APC_OPT_SCANCHANNEL_1   IW_OPT_CHANNEL_1
#define APC_OPT_SCANCHANNEL_2   IW_OPT_CHANNEL_2
#define APC_OPT_SCANCHANNEL_3   IW_OPT_CHANNEL_3
#define APC_OPT_SCANCHANNEL_4   IW_OPT_CHANNEL_4
#define APC_OPT_SCANCHANNEL_5   IW_OPT_CHANNEL_5
#define APC_OPT_SCANCHANNEL_6   IW_OPT_CHANNEL_6  
#define APC_OPT_SCANCHANNEL_7   IW_OPT_CHANNEL_7
#define APC_OPT_SCANCHANNEL_8   IW_OPT_CHANNEL_8  
#define APC_OPT_SCANCHANNEL_9   IW_OPT_CHANNEL_9
#define APC_OPT_SCANCHANNEL_10  IW_OPT_CHANNEL_10 
#define APC_OPT_SCANCHANNEL_11  IW_OPT_CHANNEL_11
#define APC_OPT_SCANCHANNEL_12  IW_OPT_CHANNEL_12 
#define APC_OPT_SCANCHANNEL_13  IW_OPT_CHANNEL_13
#define APC_OPT_SCANCHANNEL_ALL IW_OPT_CHANNEL_ALL
#define APC_OPT_SCANCHANNEL_RDC IW_OPT_CHANNEL_RDC


// 接続オプション
#define APC_OPT_CONNECT_AUTHMODE_OPENSYSTEM  IW_OPT_AUTHMODE_OPENSYSTEM
#define APC_OPT_CONNECT_AUTHMODE_OPEN_SYSTEM IW_OPT_AUTHMODE_OPEN_SYSTEM
#define APC_OPT_CONNECT_AUTHMODE_SHAREDKEY   IW_OPT_AUTHMODE_SHAREDKEY
#define APC_OPT_CONNECT_POWER_SAVE           IW_OPT_POWER_SAVE
#define APC_OPT_CONNECT_POWER_FULL           IW_OPT_POWER_FULL


#define APC_WORK_SIZE                        (IW_WORK_SIZE + \
                                               IW_WEP_SIZE + \
                                               sizeof(WMBssDesc) + \
                                               sizeof(IWConfig) + \
                                               96 )

#define APC_CALC_WORKBUF_SIZE( max_ap_list ) ((max_ap_list)*IW_BSS_SIZE+ APC_WORK_SIZE)



/*---------------------------------------------------------------------------*
	型定義
 *---------------------------------------------------------------------------*/

/* APCコールバック関数型 */
typedef void (*APCCallback) (int event, void *);


/* APCステータス番号 */
typedef enum {
  APC_STATE_NONE = 0,         /* なにもできない状態                   */
  APC_STATE_INIT,             /* 初期（メモリリソースを確保した）状態 */
  APC_STATE_TO_INIT,          /* 初期状態に移行中                     */
  APC_STATE_IDLE,             /* （サーチ、コネクトなど）コマンド受付可能状態 */
  APC_STATE_TO_IDLE,          /* コマンド受付可能状態に移行中         */
  APC_STATE_SEARCH,           /* アクセスポイントサーチ状態           */
  APC_STATE_TO_SEARCH,        /* アクセスポイントサーチ状態に移行中   */
  APC_STATE_CONNECT,          /* 接続状態                             */
  APC_STATE_TO_CONNECT,       /* 接続状態に移行中                     */
  APC_STATE_END               /* ステート番号の最後を表すため(未使用) */
} APC_STATE;


/* APCイベント番号 */
enum {
  APC_EVENT_NONE = 0,           /* イベントはない */
  APC_EVENT_UNKNOWN_EVENT,      /* 予期しないイベントが発生した */
  APC_EVENT_WM_ERROR,           /*  */
  APC_EVENT_FATAL_ERROR,        /* リカバリー不能のエラーが発生した */
  APC_EVENT_BEACON_LOST,        /* 接続中のアクセスポイントのビーコン取得に失敗した */
  APC_EVENT_AP_FOUND,                     /* アクセスポイントを発見した（サーチ中のみ） */
  APC_EVENT_COMMAND_SUCCESS_STARTUP,      /* コマンド受付可能状態になった */
  APC_EVENT_COMMAND_FAILURE_STARTUP,      /* コマンド受付可能状態になれなかった（失敗した） */
  APC_EVENT_COMMAND_SUCCESS_SEARCH_START, /* アクセスポイントサーチ中になった */
  APC_EVENT_COMMAND_FAILURE_SEARCH_START, /* アクセスポイントサーチ状態になれなかった
					     （失敗した） */
  APC_EVENT_COMMAND_SUCCESS_SEARCH_END,   /* アクセスポイントサーチを終了した */
  APC_EVENT_COMMAND_FAILURE_SEARCH_END,   /* アクセスポイントサーチ終了ができなかった */
  APC_EVENT_COMMAND_SUCCESS_CONNECT,      /* 接続状態になった */
  APC_EVENT_COMMAND_FAILURE_CONNECT,      /* 接続状態になれなかった（失敗した） */
  APC_EVENT_COMMAND_SUCCESS_DISCONNECT,   /* 接続を切断した */
  APC_EVENT_COMMAND_FAILURE_DISCONNECT,   /* 接続を切断できなかった */
  APC_EVENT_USER_RESERVED1,               /* ユーザー予約１ */
  APC_EVENT_USER_RESERVED2,               /* ユーザー予約２ */
  APC_EVENT_CONNECT_TIMER,                /* ユーザー予約３ */
  APC_EVENT_SEARCH_TIMER,                 /* ユーザー予約４ */
  APC_EVENT_END                           /*  */
};


/*---------------------------------------------------------------------------*
	関数定義
 *---------------------------------------------------------------------------*/

/*
  APCライブラリの初期化をする。
  コールバックで成功が返ってきたら
  コマンド（サーチ、コネクトなど）発行可能状態になっている。
  user_callback - APCイベント発生時にAPCライブラリから呼び出されるコールバック関数
  workbuffer    - ワークバッファのポインタ
  work_size     - ワークバッファの大きさ
*/
BOOL APC_Init( APCCallback user_callback, void *workbuffer , int work_size);


/* 
   APCライブラリを終了する
*/
BOOL APC_End( void );


/*
  アクセスポイントのサーチを開始する
   bssid      - 指定されたMACアドレスのアクセスポイントのみサーチする
   essid      - 指定されたESSIDのアクセスポイントのみサーチする
   essid_len  - 上記Essidのバイト数
   option     - サーチ時のオプションパラメータ
      APC_OPT_SCANTYPE_PASSIVE
      APC_OPT_SCANTYPE_ACTIVE

      APC_OPT_SCANCHANNEL_1
      APC_OPT_SCANCHANNEL_XXX 
      APC_OPT_SCANCHANNEL_13
      APC_OPT_SCANCHANNEL_ALL
      APC_OPT_SCANCHANNEL_RDC
 */
BOOL APC_SearchStart( u8 *bssid, u8 *essid, int essid_len , u32 option);


/* 
   サーチしたアクセスポイントリストを取得する
   WMBssdescBuf  -  取得したアクセスポイント情報を格納する配列へのポインタ
   list_max      -  配列の最大数
 */
int  APC_GetAPList(WMBssDesc *WMBssdescBuf, int list_max);


/* 
   アクセスポイントのサーチを終了する
*/
BOOL APC_SearchEnd( void );


/* 
   アクセスポイントに接続する
   wmbssdesc  - 接続対象のアクセスポイント情報のポインタ
   wep_buf    - WEPキー
   option     - 接続時のオプションパラメータ
      APC_OPT_CONNECT_AUTHMODE_OPENSYSTEM
      APC_OPT_CONNECT_AUTHMODE_OPEN_SYSTEM
      APC_OPT_CONNECT_AUTHMODE_SHAREDKEY
      APC_OPT_CONNECT_POWER_SAVE
      APC_OPT_CONNECT_POWER_FULL
*/
BOOL APC_Connect( WMBssDesc *wmbssdesc, u8 *wep_buf , u32 option);


/* 
   アクセスポイントとの接続を切断する
*/
BOOL APC_Disconnect( void );



/*===========================================================================*/

/*===========================================================================*/

#ifdef  __cplusplus
}       /* extern "C" */
#endif

#endif  /* APC_H_ */

/*---------------------------------------------------------------------------*
  End of file
 *---------------------------------------------------------------------------*/
