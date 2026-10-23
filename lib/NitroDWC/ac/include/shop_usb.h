/*---------------------------------------------------------------------------*
  Project:  NitroDWC - ac - shop_usb
  File:     shop_usb.h

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  Revision 1.2  2005/08/20 06:59:53  sasakit
  ヘッダインクルードガードの書式を統一した。
  bm/dwc_init.h -> bm/dwc_bm_init.hに変更
  ヘッダにCopyrightをつけた。
  構造体の名前空間をできるだけルールにちかづけた。
  util_wifiidtool.hとdwc_backup.hの関係を若干修正。


  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_SHOP_USB_H_
#define DWC_SHOP_USB_H_

#define NINTENDO_SHOP_SSID			"NDWCSHAP"
#define NINTENDO_SHOP_SSID_LENGTH	8
#define NINTENDO_USB_SSID			"NWCUSBAP"
#define NINTENDO_USB_SSID_LENGTH	8
#define NINTENDO_USB_CONNECT_FLAG	9
/*---------------------------------------------------------------------------*
 *	Project		: Wi-Fi Connection
 *	Description	: 任天堂SHOPAP、USBAPのssidを変換用ヘッダファイル
 *	File		: actool.h
 *---------------------------------------------------------------------------*/

/*---------------------------------------------------------------------------*
 * Name			: DWCi_AC_CheckNintendoShopAP
 * Description	: 店頭APのSSIDであるか調べる
 * Arguments	: ssid - 確認するSSID
 * Returns		: BOOL - TRUE:店頭AP  FALSE:店頭APではない
 *---------------------------------------------------------------------------*/
BOOL DWCi_AC_CheckNintendoShopAP( const char *ssid );

/*---------------------------------------------------------------------------*
 * Name			: DWCi_AC_GetNintendoShopWepKey
 * Description	: 店頭APのSSIDからWepKeyを生成する
 * Arguments	: ssid - 生成もとのSSID
 *				: wep  - 生成したWepKeyの格納先
 * Returns		: None.
 *---------------------------------------------------------------------------*/
void DWCi_AC_GetNintendoShopWepKey( const char *ssid, u8 wep[13] );

/*---------------------------------------------------------------------------*
 * Name			: DWCi_AC_GetPostalCode
 * Description	: 店頭APかどうかを判断して、SSIDから郵便コードを生成する
 *				: 店頭APで無い場合は生成しない
 * Arguments	: ssid - 生成するもとのSSID
 *				: pos  - 生成した郵便コードの格納先
 * Returns		: None.
 *---------------------------------------------------------------------------*/
void DWCi_AC_GetPostalCode( const char *ssid, u8 pos[10] );

/*---------------------------------------------------------------------------*
 * Name			: DWCi_AC_CheckNintendoUsbAP
 * Description	: USBAPのSSIDであるか調べる
 * Arguments	: ssid - 確認するSSID
 * Returns		: BOOL - TRUE:USBAP  FALSE:USBAPではない
 *---------------------------------------------------------------------------*/
BOOL DWCi_AC_CheckNintendoUsbAP( const char *ssid );

/*---------------------------------------------------------------------------*
 * Name			: DWCi_AC_GetNintendoUSBWepKey
 * Description	: 任天堂USBAPのSSIDからWepkeyを生成する
 * Arguments	: ssid   - 生成もとのssid
 *				: wepkey - 生成したWepKeyの格納先
 * Returns		: None.
 *---------------------------------------------------------------------------*/
void DWCi_AC_GetNintendoUSBWepKey( const char *ssid, u8 wep[13] );


#endif // DWC_SHOP_USB_H_
