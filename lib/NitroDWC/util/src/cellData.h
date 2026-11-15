/*****************************************************************************/
/*                                                                           */
/*  セルデータ ヘッダファイル                                                */
/*      cellData.h                                                           */
/*          ver. 1.2                                                         */
/*                                                                           */
/*****************************************************************************/
#ifndef  CELLDATA_H
#define  CELLDATA_H

//=============================================================================
// 定数
//=============================================================================
// 上画面
enum  tagCELLDATAUP {
	CELL_U_ARROW,              // 右矢印
	CELL_U_SETP1ON,            // STEP 1 - ON
	CELL_U_SETP2ON,            // STEP 2 - ON
	CELL_U_SETP3ON,            // STEP 3 - ON
	CELL_U_SETP1OFF,           // STEP 1 - OFF
	CELL_U_SETP2OFF,           // STEP 2 - OFF
	CELL_U_SETP3OFF,           // STEP 3 - OFF
};

// 下画面
enum  tagCELLDATABOTTOM {
	CELL_B_WINDOW,             // ウィンドウ
	CELL_B_BUTTON_BACK,        // ボタン下
	CELL_B_FOCUS_OPT_L,        // フォーカス：オプション－左
	CELL_B_FOCUS_OPT_R,        // フォーカス：オプション－右
	CELL_B_FOCUS_LIST_L,       // フォーカス：リスト－左
	CELL_B_FOCUS_LIST_R,       // フォーカス：リスト－右
	CELL_B_FOCUS_4_LT,         // フォーカス：4－左上
	CELL_B_FOCUS_4_RT,         // フォーカス：4－右上
	CELL_B_FOCUS_4_LB,         // フォーカス：4－左下
	CELL_B_FOCUS_4_RB,         // フォーカス：4－右下
	CELL_B_FOCUS_BTN_L,        // フォーカス：ボタン－左
	CELL_B_FOCUS_BTN_R,        // フォーカス：ボタン－右
	CELL_B_FOCUS_RECT_L,       // フォーカス：四角－左
	CELL_B_FOCUS_RECT_R,       // フォーカス：四角－右
	CELL_B_BAR_S,              // スクロールバー－小
	CELL_B_BAR_M,              // スクロールバー－中
	CELL_B_BAR_L,              // スクロールバー－大
	CELL_B_CLEAR,              // 設定クリア
	CELL_B_SET_RAKU,           // らくらく無線スタート
	CELL_B_SET_DONE,           // 設定済み
	CELL_B_SET_AOSS,           // AOSS
	CELL_B_LEVEL3,             // 電波強度3
	CELL_B_LEVEL2,             // 電波強度2
	CELL_B_LEVEL1,             // 電波強度1
	CELL_B_LEVEL0,             // 電波強度0
	CELL_B_WBUTTON_YES,        // ウィンドウボタン：はい
	CELL_B_WBUTTON_YES_P,      // ウィンドウボタン：はい押
	CELL_B_WBUTTON_NO,         // ウィンドウボタン：いいえ
	CELL_B_WBUTTON_NO_P,       // ウィンドウボタン：いいえ押
	CELL_B_BUTTON_YES,         // ボタン：はい
	CELL_B_BUTTON_YES_P,       // ボタン：はい押
	CELL_B_BUTTON_OK,          // ボタン：決定
	CELL_B_BUTTON_OK_P,        // ボタン：決定押
	CELL_B_BUTTON_NEXT,        // ボタン：次へ
	CELL_B_BUTTON_NEXT_P,      // ボタン：次へ押
	CELL_B_BUTTON_NO,          // ボタン：いいえ
	CELL_B_BUTTON_NO_P,        // ボタン：いいえ押
	CELL_B_BUTTON_CANCEL,      // ボタン：キャンセル
	CELL_B_BUTTON_CANCEL_P,    // ボタン：キャンセル押
	CELL_B_BUTTON_RETURN,      // ボタン：もどる
	CELL_B_BUTTON_RETURN_P,    // ボタン：もどる押
	CELL_B_EDIT_P,             // 編集押
	CELL_B_YES_P,              // する押
	CELL_B_NO_P,               // しない押
	CELL_B_EDIT_N,             // 編集不可
	CELL_B_WEP,                // WEP有
	CELL_B_WEP_N,              // WEP無
	CELL_B_WINDOW1,            // ウィンドウ1
	CELL_B_YES_N,              // する不可
	CELL_B_WIFI,               // WiFiアイコン
	CELL_B_SET_CLEAR_P,        // 設定クリア
	CELL_B_WEP_S,              // WEP不可
	CELL_B_KB_KEY,             // キーボード：キー
	CELL_B_KB_SPACE,           // キーボード：SPACE
	CELL_B_KB_10,              // キーボード：10キー
	CELL_B_KB_10L,             // キーボード：10キー左
	CELL_B_KB_10R,             // キーボード：10キー右
	CELL_B_KB_L,               // キーボード：左
	CELL_B_KB_CAPS,            // キーボード：CAPS
	CELL_B_KB_SHIFT,           // キーボード：SHIFT
	CELL_B_KB_CANCEL,          // キーボード：キャンセル
	CELL_B_KB_OK,              // キーボード：OK
	CELL_B_KB_CARET_L,         // キーボード：キャレット大
	CELL_B_KB_CARET,           // キーボード：キャレット
	CELL_B_KB_CSR_KEY,         // キーボード：カーソルキー
	CELL_B_KB_CSR_SHIFT,       // キーボード：カーソルSHIFT
	CELL_B_KB_CSR_CAPS,        // キーボード：カーソルCAPS
	CELL_B_KB_CSR_SPACE,       // キーボード：カーソルSPACE
	CELL_B_KB_CSR_10,          // キーボード：カーソル10
	CELL_B_KB_CSR_BTN,         // キーボード：カーソルボタン
	CELL_B_KB_WINDOW,          // キーボード：ウィンドウ
	CELL_B_KB_ANIME0,          // アニメ0
	CELL_B_KB_ANIME1,          // アニメ1
	CELL_B_KB_ANIME2,          // アニメ2
	CELL_B_KB_ANIME3,          // アニメ3
	CELL_B_KB_ANIME4,          // アニメ4
	CELL_B_KB_ANIME5,          // アニメ5
	CELL_B_KB_ANIME6,          // アニメ6
	CELL_B_KB_ANIME7,          // アニメ7
	CELL_B_WINDOW2,            // ウィンドウ2
	CELL_B_ICON_AOSS,          // アイコン：AOSS
	CELL_B_ICON_RAKU,          // アイコン：らくらく無線スタート
	CELL_B_YES1,               // する1
	CELL_B_YES1_P,             // する1押
	CELL_B_NO1,                // しない1
	CELL_B_NO1_P,              // しない1押
	CELL_B_SETTING_NONE,       // 未設定
	CELL_B_WBUTTON_YESOK,      // ウィンドウボタン：はいOK
	CELL_B_WBUTTON_YESOK_P,    // ウィンドウボタン：はいOK押
	CELL_B_BUTTON_YESOK,       // ボタン：はいOK
	CELL_B_BUTTON_YESOK_P,     // ボタン：はいOK押
	CELL_B_WIRELESS,           // ワイヤレスアイコン
	CELL_B_WLEVEL3,            // 電波強度3
	CELL_B_WLEVEL2,            // 電波強度2
	CELL_B_WLEVEL1,            // 電波強度1
	CELL_B_WLEVEL0,            // 電波強度0
};


#endif         // CELLDATA_H
