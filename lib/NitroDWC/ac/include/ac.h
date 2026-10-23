/*---------------------------------------------------------------------------*
  Project:  NitroDWC - ac - ac.h
  File:     ac.h

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  Revision 1.22  2005/08/25 13:06:50  sasakit
  NVRAM読み込みエリアが32Bytesアライメントになるように修正。

  Revision 1.21  2005/08/24 12:48:29  uemura
  DWC_AC_Create､ﾎDWCACConfigｹｽﾂ､ﾂﾎ､ﾋoption､ﾉｲﾃ
  DWC_AC_Process､ﾎﾌ皃�ﾃﾍ､ﾋ=2｡ﾊﾀﾜﾂｳﾀｮｸ｢､ｿ､ﾀ､ｷﾆｱﾌｾ､ﾎSSID､｣ｿｯｸｫ｡ﾋ､ﾉｲﾃ
  ｡ｦspecifications.txt､ﾉｲﾃ

  Revision 1.18  2005/08/20 06:59:52  sasakit
  ヘッダインクルードガードの書式を統一した。
  bm/dwc_init.h -> bm/dwc_bm_init.hに変更
  ヘッダにCopyrightをつけた。
  構造体の名前空間をできるだけルールにちかづけた。
  util_wifiidtool.hとdwc_backup.hの関係を若干修正。


  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_AC_PRIVATE_H_
#define DWC_AC_PRIVATE_H_

/*---------------------------------------------------------------------------*
 *	インクルード
 *---------------------------------------------------------------------------*/
#include <nitro.h>
#include <nitroWiFi.h>
#include <string.h>
#include <ac/dwc_ac.h>
#include <auth/dwc_netcheck.h>
#include <base/dwc_report.h>
#include "bm/dwc_backup.h"
#include "shop_usb.h"
#include "start.h"
#include "search.h"
#include "connect.h"
#include "retry.h"
#include "test.h"
#include "callback.h"
#include "makelist.h"
#include "beacon.h"
#include "close.h"
#include "error.h"

/*---------------------------------------------------------------------------*
 *	定義
 *---------------------------------------------------------------------------*/
// APへの接続リトライ回数
#define 	DWC_AC_CONNECT_RETRY_TIME		3					// APへの接続リトライ回数
// タイムアウト時間
#define 	DWC_AC_GET_IP_ADDRESS_TIME_OUT	10					// DHCPでIPアドレスを取得している際のタイムアウト時間（秒）
// allocのName
#define		ALLOC_NAME_HOLD					0x0001
#define		ALLOC_NAME_WCM_BUFFER			0x0002
#define		ALLOC_NAME_SOC_CONFIG			0x0004
#define		ALLOC_NAME_NET_CHECK			0x0008
#define		ALLOC_NAME_WORK					0x0010
// 検索APリストの大きさ(６箇所＋Aoss用３箇所)
#define		SEARCH_AP_LIST_NUM				9
// 発見したAPの保持数
#define		FOUND_AP_LIST_NUM				10
// 各チャンネルで検索する時間（ms）
#define		SEARCH_AROUND_TIME_OUT			300					// 巡廻検索時
#define		SEARCH_CHANNEL_TIME_OUT			150					// チャンネル違い検索時
#define		SEARCH_STEALTH_TIME_OUT			150					// ステルスID検索時
// 接続を許可する電波強度の値
#define		CONNECT_PERMIT_RSSI_POWER		20
// 検索を開始するチャンネルNo
#define		DWC_AC_SEARCH_START_CHANNEL1	0					// １周目 1,3,5,7,9,11,13ch
#define		DWC_AC_SEARCH_START_CHANNEL2	1					// ２周目   2,4,6,8,10,12ch
// 巡廻サーチの最大周回数
#define		AROUND_SEARCH_NUM_MAX			1					// ２周
// DWC_ACのエラーコード、ただし下２桁はAPのtypeに変る
#define		DWC_AC_ERROR_DISCONNECT			-50000
#define		DWC_AC_ERROR_NO_AP_AROUND		-50099
#define		DWC_AC_ERROR_NO_MACTH_SSID		-51099
#define		DWC_AC_ERROR_WEP_MISS			-51100
#define		DWC_AC_ERROR_OVER_CAPACITY  	-51200
#define		DWC_AC_ERROR_NOT_CONNECT		-51300
#define		DWC_AC_ERROR_DHCP				-52000
#define		DWC_AC_ERROR_NETCHECK_DNS		-52100
#define		DWC_AC_ERROR_NETCHECK_1			-52200
#define		DWC_AC_ERROR_NETCHECK_2			-52300
#define		DWC_AC_ERROR_AUTH_1				-53000
#define		DWC_AC_ERROR_AUTH_2				-53100
#define		DWC_AC_ERROR_AUTH_3				-53200

// Ac関数群のフェーズ
enum{
	AC_PHASE_NULL,												// 初期状態
	AC_PHASE_START,												// 自動接続開始
	AC_PHASE_SEARCH_START,										// 検索開始
	AC_PHASE_SEARCH_AROUND,										// 巡廻検索中
	AC_PHASE_SEARCH_DIFFER_CHANNEL,								// チャンネル違いをスポット検索中
	AC_PHASE_SEARCH_STEALTH,									// ステルスビーコンをアクティブスキャン中
	AC_PHASE_SEARCH_END,										// 検索終了
	AC_PHASE_CONNECT_START,										// ＡＰへ接続開始
	AC_PHASE_CONNECT_AP,										// ＡＰへ接続中
	AC_PHASE_CONNECT_RETRY,										// ＡＰへの再接続処理
	AC_PHASE_TEST_START,										// インターネットへの接続確認を開始
	AC_PHASE_TEST_RETRY,										// 接続性確認のリトライ
	AC_PHASE_TEST_GET_IP,										// ＩＰアドレスの取得中
	AC_PHASE_TEST_CONNECT_CREATE,								// 接続性テストの開始
	AC_PHASE_TEST_CONNECT_PROCESS,								// 接続性テスト中
	AC_PHASE_TEST_END,											// インターネットへの接続確認を終了
	AC_PHASE_COMPLETE,											// 接続成功
	AC_PHASE_ERROR_OCCURED,										// エラー発生
	AC_PHASE_ERROR												// エラー
};
// 接続失敗時の結果コード
enum{
	AC_CONNECT_START,											// 初期状態
	AC_CONNECT_FAILURE_AUTH,									// 認証モード違い
	AC_CONNECT_FAILURE_WEP,										// WEPキー間違い、WepMode違い、USBAPの接続未許可
	AC_CONNECT_FAILURE_CAPACITY,								// APに許可されている子機数をオーバーした
	AC_CONNECT_FAILURE											// その他の接続失敗
};
// Ac関数群のエラー
enum{
	AC_ERROR_WCM_FATAL,											// WCMの復帰不可能なエラー
	AC_ERROR_WCM_START_UP,										// WCM_Startupエラー
	AC_ERROR_SOC_START_UP,										// SOC_Startupエラー
	AC_ERROR_NETCHECK_CREATE,									// DWC_Netcheck_Createエラー
	AC_ERROR_WCM_IRREGULAR,										// WCMの状態がIRREGULARになった
	AC_ERROR_NOT_FOUND_AP,										// APが見つからなかった
	AC_ERROR_NOT_FOUND_INET										// インターネットに接続できるAPが見つからなかった
};
// 作製する検索リストの種類
enum{
	SEARCH_LIST_AROUND,											// 巡廻検索用リスト
	SEARCH_LIST_DIFFER_CHANNEL,									// チャンネル違い検索用リスト
	SEARCH_LIST_STEALTH,										// ステルスID検索用リスト
	SEARCH_LIST_USB,											// 任天堂USBAP検索用リスト
	SEARCH_LIST_WAYPORT											// WayPort検索用リスト
};
// APの種類
enum{
	AP_TYPE_USER1,												// ユーザー設定１
	AP_TYPE_USER2,												// ユーザー設定２
	AP_TYPE_USER3,												// ユーザー設定３
	AP_TYPE_AOSS_USER1,											// ユーザー設定１ AOSSの２つ目のSSID
	AP_TYPE_AOSS_USER2,											// ユーザー設定２ AOSSの２つ目のSSID
	AP_TYPE_AOSS_USER3,											// ユーザー設定３ AOSSの２つ目のSSID
	AP_TYPE_USB,												// 任天堂USBAP
	AP_TYPE_SHOP,												// 任天堂SHOPAP
	AP_TYPE_FREESPOT,											// FreeSpot
	AP_TYPE_WAYPORT,											// WayPort
	AP_TYPE_NINTENDOWFC											// NINTENDOWFC
};
// APへの接続許可・不許可
enum{
	AP_CONNECT_OK,												// 接続可能 
	AP_CONNECT_NG,												// 接続不可
	AP_DISCONNECT,												// 通信切断
	AP_WEP_MISS,												// 接続モードの違い、WEPミス
	AP_OVER_CAPACITY											// キャパシティオーバー
};

/*---------------------------------------------------------------------------*
 *	構造体定義
 *---------------------------------------------------------------------------*/
// ACライブラリで保持するエリア
typedef struct tagACHOLD{
	void*       (* alloc )( u32 name, s32 size );				// ライブラリ内部で使用するalloc関数
	void        (* free  )( u32 name, void *ptr, s32 size );	// ライブラリ内部で使用するfree関数
	u8          allocState;										// alloc管理用
	u8	        phase;											// 関数全体のフェーズ管理
	u8          phaseError;										// エラー発生時の切断用管理フェーズ
	u8          findAP;											// 付近にAPがあるかどうかの判定
	int         error;											// 関数で発生したエラー
	int         errorTest;										// 接続性テストで発生したエラー
	u8          endState;										// 最終到達点の接続状態
	u8          endType;										// 最終到達点のAPタイプ
	u8          endSequence;									// 最終到達点のシーケンス
	u8          type;											// 接続先APのタイプ
} ACHOLD;
// SearchList(検索するAPのリスト)
typedef struct tagACSL{
	u8          find:4;											// 発見フラグ
	u8          duplicate:4;									// 重複フラグ
	u8          type;											// AOSSの２つ目のSSID判定フラグ
	u8          channel;										// チャンネル
	u8          length;											// SSIDの長さ
    u8          ssid               [ WM_SIZE_SSID ];			// SSID
} ACSL;
// FindList(発見したAPのリスト)
typedef struct tagACFL{
	u8          state;											// 接続の許可、不許可、接続モードの違い、WEPミス
	u8          type;											// APの種類
	u8          rssi;											// 電波強度
	u8          channel;										// 発見したチャンネル
} ACFL;
// ACライブラリで使用するワークエリア
typedef struct tagACWORK{
	DWCMemPage  userInfo                      [ 3 ];			// APのユーザー設定
	ACSL        searchList   [ SEARCH_AP_LIST_NUM ];			// スキャンするAPリスト
	ACFL        findList  [ FOUND_AP_LIST_NUM + 1 ];			// 発見した接続候補APリスト
	WMBssDesc   bssDesc   [ FOUND_AP_LIST_NUM + 1 ];			// 発見したAPのBssDesc
	OSTick      timeOut;										// タイムアウト検出用の汎用カウンタ
	WCMWepDesc  wepKey;											// 接続するAPのWepKey
	u8          dmaNo;											// 使用可能なDMANo
	u8          powerMode:2;									// 接続時の電力モード
	u8          authMode:2;										// 接続時の認証モード
	u8          aroundCount:4;									// 巡廻検索の周回数
	u8          connectType:4;									// 接続先タイプの指定
	u8          skipNetCheck:2;									// ネットチェックのスキップ
	u8          duplicateFlag:2;								// 重複フラグ
	u8          connectApType;									// 接続中APのType
	u8          phaseBak;										// 接続失敗時の戻り先フェーズ
	u8          searchListNo;									// 検索するリストNo
	u8	        searchListNum;									// スキャンするAPリストの数
	s8          searchChannel;									// 検索中のチャンネル
	u8	        findListNum;									// 発見した接続可能APリストの数
	u8          connectNo;										// 接続するAPのリストNo
	u8          connectResult;									// 接続の結果
	u8          count;											// 汎用のカウンタ
	u16         stealthChannel;									// 検索中に発見したステルスIDのチャンネル（Bitフィールド）
} ACWORK;

/*---------------------------------------------------------------------------*
 *	関数定義
 *---------------------------------------------------------------------------*/
void  DWCi_AC_InsertApInfo  ( int no, DWCBMApInfo *info );
u8    DWCi_AC_GetPhase      ( void );
void *DWCi_AC_Alloc         ( u32 name, s32 size );
void  DWCi_AC_Free          ( u32 name, void *ptr, s32 size );
void  DWCi_AC_FreeAll       ( void );
void  DWCi_AC_SetPhase      ( u8 phase );
void *DWCi_AC_GetMemPtr     ( u32 name );
void  DWCi_AC_SetError      ( int error );
int   DWCi_AC_GetError      ( void );
void  DWCi_AC_SetApType     ( u8 type );
u8    DWCi_ConvConnectAPType( u8 type );

/*---------------------------------------------------------------------------*
 *	外部関数定義
 *---------------------------------------------------------------------------*/
extern u8* WCM_GetApMacAddress( void );
extern u8* WCM_GetApEssid     ( u16* length );

#endif // DWC_AC_PRIVATE_H_
