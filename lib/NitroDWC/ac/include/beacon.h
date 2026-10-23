/*---------------------------------------------------------------------------*
  Project:  NitroDWC - ac - beacon
  File:     beacon.h

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  Revision 1.3  2005/08/20 06:59:52  sasakit
  ヘッダインクルードガードの書式を統一した。
  bm/dwc_init.h -> bm/dwc_bm_init.hに変更
  ヘッダにCopyrightをつけた。
  構造体の名前空間をできるだけルールにちかづけた。
  util_wifiidtool.hとdwc_backup.hの関係を若干修正。


  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_BEACON_H_
#define DWC_BEACON_H_

#ifdef __cplusplus
extern "C" {
#endif

/*---------------------------------------------------------------------------*
 *	関数定義
 *---------------------------------------------------------------------------*/
void DWCi_AC_GetBeacon        ( WMBssDesc *bssdesc );
int  DWCi_AC_CheckNintendoSSID( WMBssDesc *bssdesc );

#ifdef __cplusplus
}
#endif


#endif // DWC_BEACON_H_
