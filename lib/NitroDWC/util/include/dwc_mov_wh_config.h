/*
  Project: MOV
  File:     dwc_mov_wh_config.h
 */

#ifndef __DWC_MOV_WH_CONFIG_H__
#define __DWC_MOV_WH_CONFIG_H__


// 無線で使用するDMA番号
#define DWCi_MOV_WH_DMA_NO                 2

// 子機最大数（親機を含まない数）
#define DWCi_MOV_WH_CHILD_MAX              2

// シェア出来るデータの最大サイズ
#define DWCi_MOV_WH_DS_DATA_SIZE           68//12

// 1回の通信で送れるデータの最大サイズ
// データシェアリングに加えて通常の通信をする場合は、その分だけ
// ここの値を増やしてください。その際は、複数パケット送信による追加の
// ヘッダフッタ分を加算する必要があります。
// 詳しくは docs/TechnicalNotes/WirelessManager.doc を参照してください。
// GUIDELINE : ガイドライン準拠ポイント(6.3.2)
// リファレンスのワイヤレスマネージャ(WM)→図表・情報→無線通信時間計算シート
// で計算した MP 通信1回分の所要時間が 5600 μ秒以下となることを推奨しています。
#define DWCi_MOV_WH_PARENT_MAX_SIZE      (DWCi_MOV_WH_DS_DATA_SIZE * (1 + DWCi_MOV_WH_CHILD_MAX) + 4)
#define DWCi_MOV_WH_CHILD_MAX_SIZE       (DWCi_MOV_WH_DS_DATA_SIZE)

// 通常の MP 通信で使用するポート
#define DWCi_MOV_WH_DATA_PORT              14

// 通常の MP 通信で使用する優先度
#define DWCi_MOV_WH_DATA_PRIO              WM_PRIORITY_NORMAL

// データシェアリングで使用するポート
#define DWCi_MOV_WH_DS_PORT                13


#endif // __DWCi_MOV_WH_CONFIGH_H__
