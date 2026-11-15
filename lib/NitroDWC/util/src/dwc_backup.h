/*****************************************************************************/
/*                                                                           */
/*  DS 内蔵バックアップメモリ ヘッダファイル                                 */
/*      dwc_backup.h                                                         */
/*          ver. 0.0                                                         */
/*                                                                           */
/*****************************************************************************/
#ifndef  DWC_BACKUP_H
#define  DWC_BACKUP_H

#ifdef  __cplusplus
extern  "C" {
#endif         // __cplusplus

//=============================================================================
// 定義
//=============================================================================
// WEP モード
enum  tagDWCWepMode {
	DWC_WEP_MODE_NONE,                 // 暗号化無し
	DWC_WEP_MODE_40,                   //  40bit データ
	DWC_WEP_MODE_104,                  // 104bit データ
	DWC_WEP_MODE_128                   // 128bit データ
};

// 設定方法
enum  tagDWCSetType {
	DWC_SETTYPE_MANUAL,                // 手動
	DWC_SETTYPE_AOSS,                  // AOSS
	DWC_SETTYPE_RAKURAKU,              // らくらく無線スタート
	DWC_SETTYPE_NOT       = 0xFF       // 未設定
};

// WiFi 情報書き込み関数ワークメモリサイズ
#define  DWC_SET_WIFI_WORK_SIZE    0x400

//=============================================================================
// 構造体
//=============================================================================
// アクセスポイント接続情報
typedef struct  tagDWCApInfo {
	u8  ispId    [0x20];       // ISP 用 ID
	u8  ispPass  [0x20];       // ISP 用パスワード
	u8  ssid  [2][0x20];       // SSID (ssid[1] : AOSS 用)
	u8  wep   [4][0x10];       // WEP キー
	u8  ip       [0x04];       // IP アドレス
	u8  gateway  [0x04];       // デフォルトゲートウェイ
	u8  dns   [2][0x04];       // DNS
	u8  netmask;               // サブネットマスク
	u8  wep2  [4][0x05];       // WEP キー (AOSS 用)
	u8  authType;              // 認証方法
	u8  wepMode      : 2;      // WEP モード
	u8  wepNotation  : 6;      // WEP 表記
	u8  setType;               // 設定方法
	u8  rsv      [0x07];       // 予備
	u8  state;                 // 使用状況
}  DWCApInfo;

// WiFi 情報
typedef struct  tagDWCWiFiInfo {
	u64  attestedUserId;       // ユーザ ID (認証済み)
	u64  notAttestedId;        // ユーザ ID (認証前)
	u16  pass;                 // パスワード
	u16  randomHistory;        // 乱数履歴
}  DWCWiFiInfo;

// 内蔵バックアップメモリ 1 ページ
typedef struct  tagDWCMemPage {
	DWCApInfo  ap;             // アクセスポイント接続情報
	u8         wifi[0x0E];     // WiFi 情報
	u16        crc;            // CRC
}  DWCMemPage;

// 内蔵バックアップメモリマップ
typedef struct  tagDWCMemMap {
	DWCMemPage  page[4];       // 内蔵バックアップメモリ 1 ページ
}  DWCMemMap;

//=============================================================================
// 関数
//=============================================================================
//-----------------------------------------------------------------------------
// 機能 : アクセスポイント接続情報取得
//        ※ <sizeof(DWCMemPage) * 3> 分のサイズでかつ
//           32 バイトアラインされているバッファを確保してください
// 引数 : buf   - データ格納バッファ
// 返値 : BOOL  - TRUE  : 成功
//                FALSE : 失敗
//-----------------------------------------------------------------------------
BOOL  DWCi_BM_GetApInfo(DWCMemPage* buf);

//-----------------------------------------------------------------------------
// 機能 : WiFi 情報取得
// 引数 : buf   - データ格納バッファ
// 返値 :
//-----------------------------------------------------------------------------
void  DWCi_BM_GetWiFiInfo(DWCWiFiInfo* buf);

//-----------------------------------------------------------------------------
// 機能 : WiFi 情報書き込み
//        ※ ワークメモリは DWC_SET_WIFI_WORK_SIZE 以上でかつ
//           32 バイトアラインされている必要があります
//        ※ 関数終了後にワークメモリは破棄してかまいません
// 引数 : info  - WiFi 情報
//        work  - ワークメモリ
// 返値 : BOOL  - TRUE  : 成功
//                FALSE : 失敗
//-----------------------------------------------------------------------------
BOOL  DWCi_BM_SetWiFiInfo(const DWCWiFiInfo* info, void* work);


#ifdef  __cplusplus
}
#endif         // __cplusplus

#endif         // DWC_BACKUP_H
