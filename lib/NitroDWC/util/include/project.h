/*****************************************************************************/
/*                                                                           */
/*  DWC ユーティリティ プロジェクトファイル                                  */
/*      project.h                                                            */
/*          ver. 1.1                                                         */
/*                                                                           */
/*****************************************************************************/
#ifndef  PROJECT_H
#define  PROJECT_H

//=============================================================================
// コンパイル設定
//=============================================================================
// デバッグ
//#define  CS_DEBUG
// スタンドアローン
//#define  CS_ALONE
// サウンド開発用
//#define  CS_SOUND

//=============================================================================
// インクルード
//=============================================================================
#include  <nitro.h>
#include  <nnsys.h>
#include  <nitroWiFi.h>
#include  <stdlib.h>
#include  <stdbool.h>
#include  <wchar.h>
#include  <cstring>
#include  <base/dwc_report.h>
#include  <bm/dwc_bm_init.h>
#include  "dwc_backup.h"
#include  "dwc_local.h"
#include  "tkd.h"

#include  "anime.h"
#include  "binary.h"
#include  "button.h"
#include  "cellData.h"
#include  "comment.h"
#include  "common.h"
#include  "dwc_utility.h"
#include  "focus.h"
#include  "headline.h"
#include  "icon.h"
#include  "keyboard.h"
#include  "keyboard10.h"
#include  "libAoss.h"
#include  "main.h"
#include  "message.h"
#include  "move.h"
#include  "msg.h"
#include  "rakuraku.h"
#include  "sceneEnd.h"
#include  "sceneInit.h"
#include  "sceneOptErase.h"
#include  "sceneOptErase1.h"
#include  "sceneOptInfo.h"
#include  "sceneOptMenu.h"
#include  "sceneOptMovComm.h"
#include  "sceneOptMovComplete.h"
#include  "sceneOptMovConfirm.h"
#include  "sceneOptMovConfirm1.h"
#include  "sceneOptMovDisconnect.h"
#include  "sceneOptMovFailure.h"
#include  "sceneOptMovUser.h"
#include  "sceneOptMovWait.h"
#include  "sceneSetAossButton.h"
#include  "sceneSetAossComplete.h"
#include  "sceneSetApList.h"
#include  "sceneSetEdit32.h"
#include  "sceneSetEditAddress.h"
#include  "sceneSetError.h"
#include  "sceneSetList.h"
#include  "sceneSetListSave.h"
#include  "sceneSetRakuButton.h"
#include  "sceneSetRakuButton1.h"
#include  "sceneSetRakuComplete.h"
#include  "sceneSetRakuReady.h"
#include  "sceneSetSearch.h"
#include  "sceneSetSelectAp.h"
#include  "sceneSetSelectWay.h"
#include  "sceneSetTest.h"
#include  "sceneSetTestComplete.h"
#include  "sceneSetTestConfirm.h"
#include  "sceneSetUsbComplete.h"
#include  "sceneSetUsbReady.h"
#include  "sceneSetUsbReady1.h"
#include  "sceneMenu.h"
#include  "screen.h"
#include  "scrollBar.h"
#include  "search.h"
#include  "setting.h"
#include  "sound.h"
#include  "sound_data.h"
#include  "step.h"
#include  "usbap.h"
#include  "window.h"


#endif         // PROJECT_H
